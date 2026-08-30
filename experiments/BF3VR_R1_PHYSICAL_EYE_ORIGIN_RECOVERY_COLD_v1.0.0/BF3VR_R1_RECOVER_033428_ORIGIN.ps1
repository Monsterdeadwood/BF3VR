param(
    [Parameter(Position=0)]
    [string]$ArchivePath = ""
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = "Stop"
$ExitCode = 0

$TargetName = "BF3VR_BLOODHOUND_FULL_AUTOPSY_TURBO_RESULT_20260818_033428.zip"
$ExpectedBytes = 102119286
$Stamp = Get-Date -Format "yyyyMMdd_HHmmss"
$ResultRoot = Join-Path $PSScriptRoot "RESULTS"
$ResultDir = Join-Path $ResultRoot ("BF3VR_R1_PHYSICAL_EYE_ORIGIN_RECOVERY_RESULT_" + $Stamp)
$TempRoot = Join-Path $env:TEMP ("BF3VR_R1_033428_" + $Stamp + "_" + [guid]::NewGuid().ToString("N"))
$ExtractRoot = Join-Path $TempRoot "archive"
$NestedRoot = Join-Path $TempRoot "nested"
$LogPath = Join-Path $ResultDir "RUN.log"

New-Item -ItemType Directory -Force -Path $ResultRoot,$ResultDir,$ExtractRoot,$NestedRoot | Out-Null

function Log([string]$Text) {
    $row = "[{0}] {1}" -f (Get-Date -Format "HH:mm:ss"), $Text
    Add-Content -LiteralPath $LogPath -Value $row -Encoding UTF8
    Write-Host $row
}

function RelPath([string]$Base, [string]$Full) {
    $baseFull = [IO.Path]::GetFullPath($Base).TrimEnd('\') + '\'
    $fullPath = [IO.Path]::GetFullPath($Full)
    $baseUri = New-Object System.Uri($baseFull)
    $fullUri = New-Object System.Uri($fullPath)
    return [Uri]::UnescapeDataString($baseUri.MakeRelativeUri($fullUri).ToString()).Replace('/','\')
}

function SafeName([string]$Rel) {
    return ($Rel -replace '[^A-Za-z0-9._-]', '_')
}

function CandidateArchives {
    $hits = New-Object System.Collections.Generic.List[string]
    if ($ArchivePath) {
        if (-not (Test-Path -LiteralPath $ArchivePath -PathType Leaf)) {
            throw "Explicit archive path does not exist: $ArchivePath"
        }
        $hits.Add((Resolve-Path -LiteralPath $ArchivePath).Path)
        return @($hits)
    }

    $known = @(
        (Join-Path $PWD $TargetName),
        (Join-Path $PSScriptRoot $TargetName),
        "D:\Games\BF\BF3VR_BLOODHOUND_LAB_v1.0\RESULTS\$TargetName",
        "D:\Games\BF\BF3\BF3VR_BLOODHOUND_LAB_v1.0\RESULTS\$TargetName",
        (Join-Path $env:USERPROFILE "Downloads\$TargetName"),
        (Join-Path $env:USERPROFILE "Desktop\$TargetName")
    )
    foreach ($p in $known) {
        if ($p -and (Test-Path -LiteralPath $p -PathType Leaf)) {
            $hits.Add((Resolve-Path -LiteralPath $p).Path)
        }
    }
    if ($hits.Count -gt 0) {
        return @($hits | Select-Object -Unique)
    }

    $roots = @("D:\Games\BF", (Join-Path $env:USERPROFILE "Downloads"), (Join-Path $env:USERPROFILE "Desktop"))
    foreach ($root in $roots) {
        if (-not $root -or -not (Test-Path -LiteralPath $root -PathType Container)) { continue }
        try {
            Get-ChildItem -LiteralPath $root -Filter $TargetName -File -Recurse -ErrorAction SilentlyContinue | ForEach-Object {
                $hits.Add($_.FullName)
            }
        } catch {
            Log "Search warning for $root : $($_.Exception.Message)"
        }
    }
    return @($hits | Select-Object -Unique)
}

function WriteFailure([string]$Message) {
    Log ("FAILURE: " + $Message)
    $summary = @"
# BF3VR R1 033428 recovery

AUTOMATIC_SEMANTIC_VERDICT=WITHHELD
RECOVERY_STATUS=FAILED
ERROR=$Message

No BF3/VU process was launched. No injection, build, memory write, capture or renderer mutation was performed.
"@
    Set-Content -LiteralPath (Join-Path $ResultDir "SUMMARY_FIRST.md") -Value $summary -Encoding UTF8
}

try {
    Log "BF3VR R1 physical-eye-origin recovery v1.0.0"
    Log "READ_ONLY=YES; GAME_LAUNCH=NO; INJECTION=NO; BUILD=NO; MEMORY_WRITE=NO"

    $candidates = @(CandidateArchives)
    if ($candidates.Count -eq 0) { throw "Exact archive not found. Pass its full path as the first argument or place it under the known BF3VR Bloodhound RESULTS folder." }

    $candidateRows = New-Object System.Collections.Generic.List[string]
    $valid = New-Object System.Collections.Generic.List[object]
    foreach ($p in $candidates) {
        $fi = Get-Item -LiteralPath $p
        $sha = (Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash
        $candidateRows.Add(('{0}`t{1}`t{2}' -f $fi.Length,$sha,$fi.FullName))
        if ($fi.Name -eq $TargetName -and $fi.Length -eq $ExpectedBytes) {
            $valid.Add([pscustomobject]@{ Path=$fi.FullName; Length=$fi.Length; Sha=$sha })
        }
    }
    Set-Content -LiteralPath (Join-Path $ResultDir "ARCHIVE_CANDIDATES.tsv") -Value (@("bytes`tsha256`tpath") + @($candidateRows)) -Encoding UTF8

    if ($valid.Count -eq 0) { throw "Archive candidate(s) found, but none match exact filename + expected byte size $ExpectedBytes." }
    $distinctHashes = @($valid | Select-Object -ExpandProperty Sha -Unique)
    if ($distinctHashes.Count -gt 1) { throw "Multiple exact-size copies have different SHA256 values. Re-run with an explicit archive path." }

    $chosen = $valid[0]
    $ArchivePath = $chosen.Path
    Log "Archive: $ArchivePath"
    Log "Archive bytes: $($chosen.Length)"
    Log "Archive SHA256: $($chosen.Sha)"

    @(
        "filename=$TargetName",
        "expected_bytes=$ExpectedBytes",
        "observed_bytes=$($chosen.Length)",
        "observed_sha256=$($chosen.Sha)",
        "path=$ArchivePath"
    ) | Set-Content -LiteralPath (Join-Path $ResultDir "ARCHIVE_IDENTITY.txt") -Encoding UTF8

    $sidecarCandidates = @(
        ($ArchivePath + ".sha256"),
        ($ArchivePath + ".sha256.txt"),
        ([IO.Path]::ChangeExtension($ArchivePath,"sha256")),
        (Join-Path (Split-Path -Parent $ArchivePath) "SHA256SUMS.txt")
    ) | Select-Object -Unique
    $sidecarOut = New-Object System.Collections.Generic.List[string]
    foreach ($s in $sidecarCandidates) {
        if (Test-Path -LiteralPath $s -PathType Leaf) {
            $sidecarOut.Add("===== $s =====")
            $sidecarOut.Add((Get-Content -LiteralPath $s -Raw -ErrorAction SilentlyContinue))
        }
    }
    if ($sidecarOut.Count -gt 0) {
        Set-Content -LiteralPath (Join-Path $ResultDir "SHA_SIDECAR_FOUND.txt") -Value @($sidecarOut) -Encoding UTF8
    }

    Log "Expanding primary archive..."
    Expand-Archive -LiteralPath $ArchivePath -DestinationPath $ExtractRoot -Force

    $nestedRows = New-Object System.Collections.Generic.List[string]
    $nested = @(Get-ChildItem -LiteralPath $ExtractRoot -Recurse -File -Filter *.zip -ErrorAction SilentlyContinue | Sort-Object Length)
    $expandedNested = 0
    foreach ($z in $nested) {
        $rel = RelPath $ExtractRoot $z.FullName
        $sha = (Get-FileHash -LiteralPath $z.FullName -Algorithm SHA256).Hash
        $action = "LIST_ONLY"
        if ($expandedNested -lt 8 -and $z.Length -le 134217728) {
            try {
                $dest = Join-Path $NestedRoot (SafeName $rel)
                New-Item -ItemType Directory -Force -Path $dest | Out-Null
                Expand-Archive -LiteralPath $z.FullName -DestinationPath $dest -Force
                $action = "EXPANDED_ONE_LEVEL"
                $expandedNested++
            } catch {
                $action = "EXPAND_FAILED"
            }
        }
        $nestedRows.Add(('{0}`t{1}`t{2}`t{3}' -f $z.Length,$sha,$action,$rel))
    }
    Set-Content -LiteralPath (Join-Path $ResultDir "NESTED_ARCHIVES.tsv") -Value (@("bytes`tsha256`taction`tpath") + @($nestedRows)) -Encoding UTF8

    $scanRoots = @($ExtractRoot)
    if ($expandedNested -gt 0) { $scanRoots += $NestedRoot }

    $indexRows = New-Object System.Collections.Generic.List[string]
    $allFiles = New-Object System.Collections.Generic.List[object]
    foreach ($root in $scanRoots) {
        Get-ChildItem -LiteralPath $root -Recurse -File -ErrorAction SilentlyContinue | ForEach-Object {
            $rel = RelPath $root $_.FullName
            $origin = if ($root -eq $ExtractRoot) { "PRIMARY" } else { "NESTED" }
            $indexRows.Add(('{0}`t{1}`t{2}`t{3}' -f $_.Length,$_.Extension,$origin,$rel))
            $allFiles.Add([pscustomobject]@{ FullName=$_.FullName; Rel=$rel; Origin=$origin; Length=$_.Length; Ext=$_.Extension.ToLowerInvariant() })
        }
    }
    Set-Content -LiteralPath (Join-Path $ResultDir "FILE_INDEX.tsv") -Value (@("bytes`textension`torigin`tpath") + @($indexRows)) -Encoding UTF8

    $textExt = @(".txt",".log",".tsv",".csv",".json",".md",".asm",".s",".lst",".map",".xml",".yaml",".yml",".ini",".cfg",".c",".cc",".cpp",".h",".hpp",".py",".ps1",".bat")
    $pattern = '(?i)(1018E70|6BC150|006C3A90|6C3A90|0033C240|33C240|13B9D20|13C8540|setTransform|RenderViewDesc|WorldViewDesc|setupViews|stereoSeparation|stereoConvergence|LinearTransform|\btransform\b|0x1100|0x480|\+0x030|\+0x4B0|root\s*\+\s*0x40|root\s*\+\s*0x4C0)'
    $matchRows = New-Object System.Collections.Generic.List[string]
    $contextDir = Join-Path $ResultDir "CONTEXTS"
    $matchedDir = Join-Path $ResultDir "MATCHED_FILES"
    New-Item -ItemType Directory -Force -Path $contextDir,$matchedDir | Out-Null
    $scanned = 0
    $matchedFiles = 0
    $totalMatches = 0

    foreach ($f in $allFiles) {
        if ($textExt -notcontains $f.Ext) { continue }
        if ($f.Length -gt 67108864) { continue }
        $scanned++
        try {
            $hits = @(Select-String -LiteralPath $f.FullName -Pattern $pattern -AllMatches -Context 3,3 -ErrorAction Stop)
        } catch {
            continue
        }
        if ($hits.Count -eq 0) { continue }
        $matchedFiles++
        $contextPath = Join-Path $contextDir ((SafeName ($f.Origin + "__" + $f.Rel)) + ".context.txt")
        $ctx = New-Object System.Collections.Generic.List[string]
        foreach ($h in ($hits | Select-Object -First 400)) {
            $totalMatches++
            $flat = ($h.Line -replace "`t"," " -replace "`r|`n"," ").Trim()
            $matchRows.Add(('{0}`t{1}`t{2}`t{3}' -f $f.Origin,$f.Rel,$h.LineNumber,$flat))
            $ctx.Add(("===== {0}:{1} =====" -f $f.Rel,$h.LineNumber))
            foreach ($x in $h.Context.PreContext) { $ctx.Add($x) }
            $ctx.Add(">>> " + $h.Line)
            foreach ($x in $h.Context.PostContext) { $ctx.Add($x) }
            $ctx.Add("")
        }
        Set-Content -LiteralPath $contextPath -Value @($ctx) -Encoding UTF8
        if ($f.Length -le 2097152) {
            Copy-Item -LiteralPath $f.FullName -Destination (Join-Path $matchedDir (SafeName ($f.Origin + "__" + $f.Rel))) -Force
        }
    }
    Set-Content -LiteralPath (Join-Path $ResultDir "MATCHES.tsv") -Value (@("origin`tpath`tline`ttext") + @($matchRows)) -Encoding UTF8

    $binaryExt = @(".exe",".dll",".pdb",".bin",".gzf",".gpr",".rep",".dat")
    $binaryRows = New-Object System.Collections.Generic.List[string]
    $binCandidates = @($allFiles | Where-Object {
        ($binaryExt -contains $_.Ext) -and ($_.Length -le 268435456) -and ($_.Rel -match '(?i)(bf3|vu|retail|client|server|render|image|ghidra|frostbite)')
    } | Sort-Object Length -Descending | Select-Object -First 32)
    foreach ($b in $binCandidates) {
        try { $sha = (Get-FileHash -LiteralPath $b.FullName -Algorithm SHA256).Hash } catch { $sha = "HASH_FAILED" }
        $binaryRows.Add(('{0}`t{1}`t{2}`t{3}' -f $b.Length,$sha,$b.Origin,$b.Rel))
    }
    Set-Content -LiteralPath (Join-Path $ResultDir "BINARY_CANDIDATES.tsv") -Value (@("bytes`tsha256`torigin`tpath") + @($binaryRows)) -Encoding UTF8

    $critical = @{
        "setupViews_or_1018E70"='(?i)(setupViews|1018E70)'
        "setTransform_or_33C240"='(?i)(setTransform|33C240)'
        "updateMatrices_or_6C3A90"='(?i)(updateMatrices|6C3A90)'
        "RenderViewDesc_transform"='(?i)(RenderViewDesc|LinearTransform|\btransform\b)'
        "root_ingest"='(?i)(13B9D20|13C8540|root\s*\+\s*0x40|root\s*\+\s*0x4C0)'
        "legacy_SC"='(?i)(stereoSeparation|stereoConvergence|6BC150)'
    }
    $countRows = New-Object System.Collections.Generic.List[string]
    foreach ($key in $critical.Keys) {
        $count = 0
        foreach ($row in $matchRows) { if ($row -match $critical[$key]) { $count++ } }
        $countRows.Add(('{0}`t{1}' -f $key,$count))
    }
    Set-Content -LiteralPath (Join-Path $ResultDir "CRITICAL_COUNTS.tsv") -Value (@("group`tmatch_rows") + @($countRows)) -Encoding UTF8

    $summary = @"
# BF3VR R1 physical eye-origin recovery

AUTOMATIC_SEMANTIC_VERDICT=WITHHELD
RECOVERY_STATUS=COMPLETE

PRIMARY_FACT=Recover exact retail/VU physical LEFT/RIGHT eye-origin transform writer/caller from already-executed 033428 evidence.

ARCHIVE=$ArchivePath
ARCHIVE_BYTES=$($chosen.Length)
ARCHIVE_SHA256=$($chosen.Sha)
EXPECTED_BYTES=$ExpectedBytes
TEXT_FILES_SCANNED=$scanned
MATCHED_FILES=$matchedFiles
MATCH_ROWS=$totalMatches
NESTED_ARCHIVES_EXPANDED=$expandedNested

Interpretation law:
- keyword/address presence is provenance, not semantic proof;
- beta/PDB RVA transfer is forbidden;
- PASS requires direct code/xref evidence for the physical transform writer/caller, or equally direct proof of identical center transform plus a later actuator;
- legacy +/-stereoSeparation and convergence projection writes alone do NOT close physical eye-origin ownership;
- no BF3/VU process was launched and no target state was modified.

Read first: CRITICAL_COUNTS.tsv, MATCHES.tsv, CONTEXTS/, BINARY_CANDIDATES.tsv.
"@
    Set-Content -LiteralPath (Join-Path $ResultDir "SUMMARY_FIRST.md") -Value $summary -Encoding UTF8
    Log "Recovery complete. Semantic verdict intentionally withheld."
}
catch {
    $ExitCode = 2
    WriteFailure $_.Exception.Message
}
finally {
    try {
        $zipPath = $ResultDir + ".zip"
        if (Test-Path -LiteralPath $zipPath) { Remove-Item -LiteralPath $zipPath -Force }
        Compress-Archive -Path (Join-Path $ResultDir "*") -DestinationPath $zipPath -CompressionLevel Optimal -Force
        Write-Host "RESULT_ZIP=$zipPath"
    } catch {
        $ExitCode = 3
        Write-Host "RESULT_ZIP_FAILED=$($_.Exception.Message)"
    }
    try { if (Test-Path -LiteralPath $TempRoot) { Remove-Item -LiteralPath $TempRoot -Recurse -Force } } catch {}
}

exit $ExitCode
