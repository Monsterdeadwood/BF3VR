param(
    [Parameter(Position=0)]
    [string]$ArchivePath = ""
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = "Stop"
$ExitCode = 0

$TargetArchiveName = "BF3VR_BLOODHOUND_FULL_AUTOPSY_TURBO_RESULT_20260818_033428.zip"
$ExpectedArchiveBytes = 102119286
$TargetRunName = "RUN_FULL_AUTOPSY_V11_TURBO_20260817_053402"
$Stamp = Get-Date -Format "yyyyMMdd_HHmmss"
$ResultRoot = Join-Path $PSScriptRoot "RESULTS"
$ResultDir = Join-Path $ResultRoot ("BF3VR_R1_PHYSICAL_EYE_ORIGIN_RECOVERY_RESULT_" + $Stamp)
$TempRoot = Join-Path $env:TEMP ("BF3VR_R1_033428_" + $Stamp + "_" + [guid]::NewGuid().ToString("N"))
$ExtractRoot = Join-Path $TempRoot "archive"
$NestedRoot = Join-Path $TempRoot "nested"
$LogPath = Join-Path $ResultDir "RUN.log"

$ReferencePattern = '(?i)(STATIC_RENDERER_PROOF|RENDERVIEW_VERIFIED_LAYOUT)'
$GeneratedPattern = '(?i)(ghidra|xref|cross.?build|snapshot|runtime|drcov|coverage|ancestor|engine.?map|symbol|function|call.?graph|pointer.?graph|decomp|disasm|\basm\b|trace|stack|memory|dump|image)'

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

function EvidenceClass([object]$File) {
    if ($File.Rel -match $ReferencePattern) { return "REFERENCE_CONTEXT" }
    if ($File.Rel -match $GeneratedPattern) { return "GENERATED_CANDIDATE" }
    return "OTHER"
}

function GeneratedRank([object]$File) {
    $rel = $File.Rel
    if ($rel -match '(?i)(vu|retail).*(xref|decomp|disasm|snapshot|memory|trace|stack|dump|image)') { return 0 }
    if ($rel -match '(?i)(xref|decomp|disasm|call.?graph|function|symbol|ancestor|engine.?map|cross.?build)') { return 1 }
    if ($rel -match '(?i)(runtime|snapshot|drcov|coverage|trace|stack|pointer.?graph|memory|dump|image)') { return 2 }
    if ($rel -match '(?i)(ghidra|\basm\b|\.map$)') { return 3 }
    return 9
}

function GeneratedReason([object]$File) {
    $rank = GeneratedRank $File
    switch ($rank) {
        0 { return "retail_or_vu_plus_instruction_or_runtime_provenance_name" }
        1 { return "instruction_or_crossbuild_map_name" }
        2 { return "runtime_snapshot_trace_or_coverage_name" }
        3 { return "ghidra_or_lowlevel_map_container" }
        default { return "unranked" }
    }
}

function KnownRunPaths {
    return @(
        "C:\GOG Games\Far Cry 2\BF3VR_BLOODHOUND_LAB_v1.0\RESULTS\$TargetRunName",
        "D:\Games\BF\BF3VR_BLOODHOUND_LAB_v1.0\RESULTS\$TargetRunName",
        "D:\Games\BF\BF3\BF3VR_BLOODHOUND_LAB_v1.0\RESULTS\$TargetRunName"
    )
}

function KnownArchivePaths {
    return @(
        (Join-Path $PWD $TargetArchiveName),
        (Join-Path $PSScriptRoot $TargetArchiveName),
        "C:\GOG Games\Far Cry 2\BF3VR_BLOODHOUND_LAB_v1.0\RESULTS\$TargetArchiveName",
        "D:\Games\BF\BF3VR_BLOODHOUND_LAB_v1.0\RESULTS\$TargetArchiveName",
        "D:\Games\BF\BF3\BF3VR_BLOODHOUND_LAB_v1.0\RESULTS\$TargetArchiveName",
        (Join-Path $env:USERPROFILE "Downloads\$TargetArchiveName"),
        (Join-Path $env:USERPROFILE "Desktop\$TargetArchiveName")
    )
}

function FindStaticRun {
    if ($ArchivePath -and (Test-Path -LiteralPath $ArchivePath -PathType Container)) {
        $resolved = (Resolve-Path -LiteralPath $ArchivePath).Path
        if ((Split-Path -Leaf $resolved) -ne $TargetRunName) {
            throw "Explicit directory is not the exact historical static RUN: $TargetRunName"
        }
        return $resolved
    }

    foreach ($p in (KnownRunPaths)) {
        if (Test-Path -LiteralPath $p -PathType Container) {
            return (Resolve-Path -LiteralPath $p).Path
        }
    }
    return $null
}

function CandidateArchives {
    $hits = New-Object System.Collections.Generic.List[string]
    if ($ArchivePath) {
        if (Test-Path -LiteralPath $ArchivePath -PathType Container) {
            return @()
        }
        if (-not (Test-Path -LiteralPath $ArchivePath -PathType Leaf)) {
            throw "Explicit source path does not exist: $ArchivePath"
        }
        $hits.Add((Resolve-Path -LiteralPath $ArchivePath).Path)
        return @($hits)
    }

    foreach ($p in (KnownArchivePaths)) {
        if ($p -and (Test-Path -LiteralPath $p -PathType Leaf)) {
            $hits.Add((Resolve-Path -LiteralPath $p).Path)
        }
    }
    if ($hits.Count -gt 0) {
        return @($hits | Select-Object -Unique)
    }

    $roots = @("C:\GOG Games\Far Cry 2\BF3VR_BLOODHOUND_LAB_v1.0\RESULTS", "D:\Games\BF", (Join-Path $env:USERPROFILE "Downloads"), (Join-Path $env:USERPROFILE "Desktop"))
    foreach ($root in $roots) {
        if (-not $root -or -not (Test-Path -LiteralPath $root -PathType Container)) { continue }
        try {
            Get-ChildItem -LiteralPath $root -Filter $TargetArchiveName -File -Recurse -ErrorAction SilentlyContinue | ForEach-Object {
                $hits.Add($_.FullName)
            }
        } catch {
            Log "Archive search warning for $root : $($_.Exception.Message)"
        }
    }
    return @($hits | Select-Object -Unique)
}

function ValidateStaticRun([string]$RunPath) {
    $proof = Join-Path $RunPath "STATIC_RENDERER_PROOF_v1.1.7.md"
    $ghidra = Join-Path $RunPath "GHIDRA_PROJECT_beta"
    $corpus = Join-Path $RunPath "CORPUS"
    $layoutDir = Join-Path $corpus "COLLECTED_KNOWLEDGE"
    $layouts = @()
    if (Test-Path -LiteralPath $layoutDir -PathType Container) {
        $layouts = @(Get-ChildItem -LiteralPath $layoutDir -File -Filter "*RENDERVIEW_VERIFIED_LAYOUT_v1.2.txt" -ErrorAction SilentlyContinue)
    }

    $hasProof = Test-Path -LiteralPath $proof -PathType Leaf
    $hasGhidra = Test-Path -LiteralPath $ghidra -PathType Container
    $hasCorpus = Test-Path -LiteralPath $corpus -PathType Container

    @(
        "source_mode=STATIC_RUN",
        "run_name=$TargetRunName",
        "path=$RunPath",
        "static_renderer_memo_present=$([bool]$hasProof)",
        "ghidra_project_beta_present=$([bool]$hasGhidra)",
        "corpus_present=$([bool]$hasCorpus)",
        "renderview_reference_layout_count=$($layouts.Count)"
    ) | Set-Content -LiteralPath (Join-Path $ResultDir "SOURCE_IDENTITY.txt") -Encoding UTF8

    if (-not $hasProof -and -not $hasGhidra -and -not $hasCorpus) {
        throw "Exact static RUN directory name exists but none of the expected Bloodhound static artifacts are present; refusing to trust this directory as the historical evidence source."
    }

    return [pscustomobject]@{
        Proof = if ($hasProof) { Get-Item -LiteralPath $proof } else { $null }
        Layouts = $layouts
    }
}

function SelectArchiveSource {
    $candidates = @(CandidateArchives)
    if ($candidates.Count -eq 0) {
        throw "Neither exact static RUN nor exact 033428 archive was found. Pass the historical RUN folder or archive as argument 1."
    }

    $candidateRows = New-Object System.Collections.Generic.List[string]
    $valid = New-Object System.Collections.Generic.List[object]
    foreach ($p in $candidates) {
        $fi = Get-Item -LiteralPath $p
        $sha = (Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash
        $candidateRows.Add(('{0}`t{1}`t{2}' -f $fi.Length,$sha,$fi.FullName))
        if ($fi.Name -eq $TargetArchiveName -and $fi.Length -eq $ExpectedArchiveBytes) {
            $valid.Add([pscustomobject]@{ Path=$fi.FullName; Length=$fi.Length; Sha=$sha })
        }
    }
    Set-Content -LiteralPath (Join-Path $ResultDir "ARCHIVE_CANDIDATES.tsv") -Value (@("bytes`tsha256`tpath") + @($candidateRows)) -Encoding UTF8

    if ($valid.Count -eq 0) {
        throw "Archive candidate(s) found, but none match exact filename + expected byte size $ExpectedArchiveBytes."
    }
    $distinctHashes = @($valid | Select-Object -ExpandProperty Sha -Unique)
    if ($distinctHashes.Count -gt 1) {
        throw "Multiple exact-size copies have different SHA256 values. Re-run with an explicit archive path."
    }
    return $valid[0]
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
    Log "BF3VR R1 physical-eye-origin recovery v1.0.2 EVIDENCE-GRADED"
    Log "READ_ONLY=YES; GAME_LAUNCH=NO; INJECTION=NO; BUILD=NO; MEMORY_WRITE=NO"

    $sourceMode = ""
    $sourceRoot = ""
    $chosen = $null
    $runPath = FindStaticRun
    $referenceFiles = New-Object System.Collections.Generic.List[object]

    if ($runPath) {
        $sourceMode = "STATIC_RUN"
        $sourceRoot = $runPath
        Log "Using exact historical static RUN first: $runPath"
        $validated = ValidateStaticRun $runPath

        if ($validated.Proof) { $referenceFiles.Add($validated.Proof) }
        foreach ($layout in $validated.Layouts) { $referenceFiles.Add($layout) }
    } else {
        $sourceMode = "ARCHIVE_FALLBACK"
        $chosen = SelectArchiveSource
        $ArchivePath = $chosen.Path
        Log "Static RUN absent; archive fallback: $ArchivePath"
        Log "Archive bytes: $($chosen.Length)"
        Log "Archive SHA256: $($chosen.Sha)"

        @(
            "source_mode=ARCHIVE_FALLBACK",
            "filename=$TargetArchiveName",
            "expected_bytes=$ExpectedArchiveBytes",
            "observed_bytes=$($chosen.Length)",
            "observed_sha256=$($chosen.Sha)",
            "path=$ArchivePath"
        ) | Set-Content -LiteralPath (Join-Path $ResultDir "SOURCE_IDENTITY.txt") -Encoding UTF8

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
        $sourceRoot = $ExtractRoot
    }

    $referenceDir = Join-Path $ResultDir "REFERENCE_CONTEXT"
    New-Item -ItemType Directory -Force -Path $referenceDir | Out-Null
    $referenceRows = New-Object System.Collections.Generic.List[string]

    if ($sourceMode -eq "STATIC_RUN") {
        foreach ($p in $referenceFiles) {
            $rel = RelPath $sourceRoot $p.FullName
            $sha = (Get-FileHash -LiteralPath $p.FullName -Algorithm SHA256).Hash
            $referenceRows.Add(('{0}`t{1}`t{2}' -f $p.Length,$sha,$rel))
            Copy-Item -LiteralPath $p.FullName -Destination (Join-Path $referenceDir (SafeName $rel)) -Force
        }
    } else {
        $foundReference = @(Get-ChildItem -LiteralPath $sourceRoot -Recurse -File -ErrorAction SilentlyContinue | Where-Object {
            $_.Name -eq "STATIC_RENDERER_PROOF_v1.1.7.md" -or $_.Name -like "*RENDERVIEW_VERIFIED_LAYOUT_v1.2.txt"
        })
        foreach ($p in $foundReference) {
            $rel = RelPath $sourceRoot $p.FullName
            $sha = (Get-FileHash -LiteralPath $p.FullName -Algorithm SHA256).Hash
            $referenceRows.Add(('{0}`t{1}`t{2}' -f $p.Length,$sha,$rel))
            Copy-Item -LiteralPath $p.FullName -Destination (Join-Path $referenceDir (SafeName $rel)) -Force
        }
    }
    Set-Content -LiteralPath (Join-Path $ResultDir "REFERENCE_CONTEXT.tsv") -Value (@("bytes`tsha256`tpath") + @($referenceRows)) -Encoding UTF8

    $nestedRows = New-Object System.Collections.Generic.List[string]
    $expandedNested = 0
    if ($sourceMode -eq "ARCHIVE_FALLBACK") {
        $nested = @(Get-ChildItem -LiteralPath $sourceRoot -Recurse -File -Filter *.zip -ErrorAction SilentlyContinue | Sort-Object Length)
        foreach ($z in $nested) {
            $rel = RelPath $sourceRoot $z.FullName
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
    }
    Set-Content -LiteralPath (Join-Path $ResultDir "NESTED_ARCHIVES.tsv") -Value (@("bytes`tsha256`taction`tpath") + @($nestedRows)) -Encoding UTF8

    $scanRoots = @($sourceRoot)
    if ($expandedNested -gt 0) { $scanRoots += $NestedRoot }

    $indexRows = New-Object System.Collections.Generic.List[string]
    $allFiles = New-Object System.Collections.Generic.List[object]
    foreach ($root in $scanRoots) {
        Get-ChildItem -LiteralPath $root -Recurse -File -ErrorAction SilentlyContinue | ForEach-Object {
            $rel = RelPath $root $_.FullName
            $origin = if ($root -eq $sourceRoot) { $sourceMode } else { "NESTED" }
            $indexRows.Add(('{0}`t{1}`t{2}`t{3}' -f $_.Length,$_.Extension,$origin,$rel))
            $allFiles.Add([pscustomobject]@{ FullName=$_.FullName; Rel=$rel; Origin=$origin; Length=$_.Length; Ext=$_.Extension.ToLowerInvariant() })
        }
    }
    Set-Content -LiteralPath (Join-Path $ResultDir "FILE_INDEX.tsv") -Value (@("bytes`textension`torigin`tpath") + @($indexRows)) -Encoding UTF8

    $generatedRows = New-Object System.Collections.Generic.List[string]
    $generatedCandidates = @($allFiles | Where-Object { (EvidenceClass $_) -eq "GENERATED_CANDIDATE" } | Sort-Object @{Expression={ GeneratedRank $_ }}, Length | Select-Object -First 128)
    foreach ($g in $generatedCandidates) {
        $rank = GeneratedRank $g
        $reason = GeneratedReason $g
        $sha = "SKIPPED_TOO_LARGE"
        if ($g.Length -le 268435456) {
            try { $sha = (Get-FileHash -LiteralPath $g.FullName -Algorithm SHA256).Hash } catch { $sha = "HASH_FAILED" }
        }
        $generatedRows.Add(('{0}`t{1}`t{2}`t{3}`t{4}`t{5}' -f $rank,$g.Length,$sha,$reason,$g.Origin,$g.Rel))
    }
    Set-Content -LiteralPath (Join-Path $ResultDir "GENERATED_CANDIDATES.tsv") -Value (@("rank`tbytes`tsha256`treason`torigin`tpath") + @($generatedRows)) -Encoding UTF8

    $textExt = @(".txt",".log",".tsv",".csv",".json",".md",".asm",".s",".lst",".map",".xml",".yaml",".yml",".ini",".cfg",".c",".cc",".cpp",".h",".hpp",".py",".ps1",".bat")
    $pattern = '(?i)(1018E70|6BC150|006C3A90|6C3A90|0033C240|33C240|13B9D20|13C8540|setTransform|getActiveCameraTransform|buildRenderViewParams|createUpdateJob|createViewStates|setView|RenderViewDesc|WorldViewDesc|setupViews|stereoSeparation|stereoConvergence|firstPersonTransform|LinearTransform|m_transform|\btransform\b|0x1100|0x480|\+0x030|\+0x4B0|root\s*\+\s*0x40|root\s*\+\s*0x4C0)'
    $matchRows = New-Object System.Collections.Generic.List[string]
    $contextDir = Join-Path $ResultDir "CONTEXTS"
    $matchedDir = Join-Path $ResultDir "MATCHED_FILES"
    New-Item -ItemType Directory -Force -Path $contextDir,$matchedDir | Out-Null
    $scanned = 0
    $matchedFiles = 0
    $totalMatches = 0

    $orderedFiles = @($allFiles | Sort-Object @{Expression={
        $class = EvidenceClass $_
        if ($class -eq "GENERATED_CANDIDATE") { return 0 }
        if ($class -eq "OTHER") { return 1 }
        return 2
    }}, @{Expression={ GeneratedRank $_ }}, Length)

    foreach ($f in $orderedFiles) {
        if ($textExt -notcontains $f.Ext) { continue }
        if ($f.Length -gt 67108864) { continue }
        $scanned++
        $class = EvidenceClass $f
        try {
            $hits = @(Select-String -LiteralPath $f.FullName -Pattern $pattern -AllMatches -Context 4,4 -ErrorAction Stop)
        } catch {
            continue
        }
        if ($hits.Count -eq 0) { continue }
        $matchedFiles++
        $contextPath = Join-Path $contextDir ((SafeName ($class + "__" + $f.Origin + "__" + $f.Rel)) + ".context.txt")
        $ctx = New-Object System.Collections.Generic.List[string]
        foreach ($h in ($hits | Select-Object -First 500)) {
            $totalMatches++
            $flat = ($h.Line -replace "`t"," " -replace "`r|`n"," ").Trim()
            $matchRows.Add(('{0}`t{1}`t{2}`t{3}`t{4}' -f $class,$f.Origin,$f.Rel,$h.LineNumber,$flat))
            $ctx.Add(("===== CLASS={0} {1}:{2} =====" -f $class,$f.Rel,$h.LineNumber))
            foreach ($x in $h.Context.PreContext) { $ctx.Add($x) }
            $ctx.Add(">>> " + $h.Line)
            foreach ($x in $h.Context.PostContext) { $ctx.Add($x) }
            $ctx.Add("")
        }
        Set-Content -LiteralPath $contextPath -Value @($ctx) -Encoding UTF8
        if ($f.Length -le 2097152) {
            Copy-Item -LiteralPath $f.FullName -Destination (Join-Path $matchedDir (SafeName ($class + "__" + $f.Origin + "__" + $f.Rel))) -Force
        }
    }
    Set-Content -LiteralPath (Join-Path $ResultDir "MATCHES.tsv") -Value (@("evidence_class`torigin`tpath`tline`ttext") + @($matchRows)) -Encoding UTF8

    $binaryExt = @(".exe",".dll",".pdb",".bin",".gzf",".gpr",".rep",".dat",".gbf")
    $binaryRows = New-Object System.Collections.Generic.List[string]
    $binCandidates = @($allFiles | Where-Object {
        ($binaryExt -contains $_.Ext) -and ($_.Length -le 268435456) -and ($_.Rel -match '(?i)(bf3|vu|retail|client|server|render|image|ghidra|frostbite|BF3VR_beta)')
    } | Sort-Object Length -Descending | Select-Object -First 32)
    foreach ($b in $binCandidates) {
        try { $sha = (Get-FileHash -LiteralPath $b.FullName -Algorithm SHA256).Hash } catch { $sha = "HASH_FAILED" }
        $binaryRows.Add(('{0}`t{1}`t{2}`t{3}`t{4}' -f $b.Length,$sha,(EvidenceClass $b),$b.Origin,$b.Rel))
    }
    Set-Content -LiteralPath (Join-Path $ResultDir "BINARY_CANDIDATES.tsv") -Value (@("bytes`tsha256`tevidence_class`torigin`tpath") + @($binaryRows)) -Encoding UTF8

    $critical = @{
        "setupViews_or_1018E70"='(?i)(setupViews|1018E70)'
        "setTransform_or_33C240"='(?i)(setTransform|33C240)'
        "upstream_camera_producer"='(?i)(getActiveCameraTransform|buildRenderViewParams)'
        "updateMatrices_or_6C3A90"='(?i)(updateMatrices|6C3A90)'
        "RenderViewDesc_transform"='(?i)(RenderViewDesc|LinearTransform|m_transform|\btransform\b)'
        "root_ingest"='(?i)(13B9D20|13C8540|root\s*\+\s*0x40|root\s*\+\s*0x4C0)'
        "viewstate_compiler"='(?i)(createViewStates|setView)'
        "legacy_SC"='(?i)(stereoSeparation|stereoConvergence|6BC150)'
    }
    $countRows = New-Object System.Collections.Generic.List[string]
    foreach ($key in $critical.Keys) {
        $generatedCount = 0
        $otherCount = 0
        $referenceCount = 0
        foreach ($row in $matchRows) {
            if ($row -notmatch $critical[$key]) { continue }
            if ($row.StartsWith("GENERATED_CANDIDATE`t")) { $generatedCount++ }
            elseif ($row.StartsWith("REFERENCE_CONTEXT`t")) { $referenceCount++ }
            else { $otherCount++ }
        }
        $countRows.Add(('{0}`t{1}`t{2}`t{3}' -f $key,$generatedCount,$otherCount,$referenceCount))
    }
    Set-Content -LiteralPath (Join-Path $ResultDir "CRITICAL_COUNTS.tsv") -Value (@("group`tgenerated_candidate`tother`treference_context") + @($countRows)) -Encoding UTF8

    $archiveSummary = if ($chosen) { "ARCHIVE=$($chosen.Path)`nARCHIVE_BYTES=$($chosen.Length)`nARCHIVE_SHA256=$($chosen.Sha)" } else { "ARCHIVE=NOT_USED_RUN_FIRST" }
    $summary = @"
# BF3VR R1 physical eye-origin recovery

AUTOMATIC_SEMANTIC_VERDICT=WITHHELD
RECOVERY_STATUS=COMPLETE
SOURCE_MODE=$sourceMode
SOURCE_ROOT=$sourceRoot
$archiveSummary

PRIMARY_FACT=Recover exact retail/VU physical LEFT/RIGHT eye-origin transform writer/caller from already-executed Bloodhound evidence.

GENERATED_CANDIDATE_FILES=$($generatedRows.Count)
REFERENCE_CONTEXT_FILES=$($referenceRows.Count)
TEXT_FILES_SCANNED=$scanned
MATCHED_FILES=$matchedFiles
MATCH_ROWS=$totalMatches
NESTED_ARCHIVES_EXPANDED=$expandedNested

Evidence grading law:
- GENERATED_CANDIDATE means filename/path provenance suggests a generated xref/disasm/decompile/runtime/snapshot/coverage/map artifact; it is a review priority, NOT automatic target proof;
- REFERENCE_CONTEXT includes STATIC_RENDERER_PROOF and RENDERVIEW_VERIFIED_LAYOUT lineage because those names are not sufficient to establish generated target evidence;
- the RENDERVIEW_VERIFIED_LAYOUT lineage is known to be generated from JetSpeedBF3 reverse-SDK structure and is interpretation/reference only;
- STATIC_RENDERER_PROOF appears in both runner and result lineage, so its title alone must never promote a claim;
- RUN-first is a provenance optimization, not a stronger evidence grade by itself;
- keyword/address presence is provenance, not semantic proof;
- beta/PDB RVA transfer is forbidden;
- GHIDRA_PROJECT_beta remains beta topology/candidate evidence unless exact retail/VU instruction provenance is independently tied to it;
- PASS requires direct exact-retail/VU code/xref/disasm/decompile/memory/snapshot provenance for the physical transform writer/caller, or equally direct proof of identical center transform plus a later exact actuator;
- legacy +/-stereoSeparation and convergence projection writes alone do NOT close physical eye-origin ownership;
- no BF3/VU process was launched and no target state was modified.

Read first: GENERATED_CANDIDATES.tsv, CRITICAL_COUNTS.tsv, MATCHES.tsv, CONTEXTS/, BINARY_CANDIDATES.tsv. Read REFERENCE_CONTEXT/ only after generated/raw candidates.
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
