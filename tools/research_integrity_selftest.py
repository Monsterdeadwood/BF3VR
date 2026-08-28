#!/usr/bin/env python3
from __future__ import annotations
import hashlib, json, tempfile
from pathlib import Path
import research_integrity as ri
EXPECTED_CHECKER_GIT_BLOB="7a35741e525755ccefc3d4b79c32aba420bb9bd0"; CLOSED={"PROVEN","FALSIFIED","SUPERSEDED"}; ROOT=Path(__file__).resolve().parents[1]
def die(m):raise SystemExit("SELFTEST_FAIL: "+m)
def git_blob_sha(p):
 d=p.read_bytes();return hashlib.sha1(b"blob "+str(len(d)).encode()+b"\0"+d).hexdigest()
def reqerr(l,e):
 if not e:die(l+" was incorrectly accepted")
def reqclean(l,e):
 if e:die(l+" unexpectedly failed: "+" | ".join(e))
def main():
 actual=git_blob_sha(ROOT/"tools"/"research_integrity.py")
 if actual!=EXPECTED_CHECKER_GIT_BLOB:die(f"checker drift: expected {EXPECTED_CHECKER_GIT_BLOB}, got {actual}")
 g=json.loads((ROOT/"CLAIM_GRAPH.json").read_text(encoding="utf-8"));debt=[r.get("id") for r in g.get("claims",[]) if r.get("status") in CLOSED and not r.get("evidence_ids")]
 if debt:die("closed claims without evidence: "+", ".join(map(str,debt)))
 old=ri.ROOT
 try:
  with tempfile.TemporaryDirectory() as td:
   root=Path(td);ri.ROOT=root;exp=root/"experiments"/"probe";exp.mkdir(parents=True)
   (exp/"PREFLIGHT_5_LINES.txt").write_text("MISSING FACT: x\nWHY NOT COLD: y\nPASS: z\nFAIL: q\n",encoding="utf-8");e=[];ri.preflight(exp,e);reqerr("four-line preflight",e)
   (exp/"PREFLIGHT_5_LINES.txt").write_text("MISSING FACT: one exact fact\nWHY NOT COLD: runtime ownership is required\nPASS: exact positive discriminator\nFAIL: exact negative discriminator\nBASELINE MUST HOLD: protected baseline remains unchanged\n",encoding="utf-8");e=[];ri.preflight(exp,e);reqclean("valid five-line preflight",e)
   (exp/"REOPEN_RATIONALE.md").write_text("\n",encoding="utf-8");e=[];ri.reopen(exp,"CLOSED-CLAIM",e);reqerr("empty reopen rationale",e)
   (exp/"REOPEN_RATIONALE.md").write_text("WHY_REOPEN: a prior causal assumption is contradicted by a new exact-retail result\nNEW_EVIDENCE: RESULT-NEW proves a different owner at the previously closed seam\n",encoding="utf-8");e=[];ri.reopen(exp,"CLOSED-CLAIM",e);reqclean("concrete reopen rationale",e)
   d=root/"research"/"RESULT_DELTA_TEST.md";d.parent.mkdir(parents=True);d.write_text("# delta without machine identity\n",encoding="utf-8");e=[];ri.delta(d,{"EV-1":{"id":"EV-1"}},{"CL-1":{"evidence_ids":["EV-1"]}},e);reqerr("delta without IDs",e)
   d.write_text("EVIDENCE_ID: EV-1\nCLAIM_ID: CL-1\n",encoding="utf-8");e=[];ri.delta(d,{"EV-1":{"id":"EV-1"}},{"CL-1":{"evidence_ids":["EV-1"]}},e);reqclean("registered evidence delta",e)
   (root/"CLAIM_GRAPH.json").write_text(json.dumps({"schema_version":1,"project":"SELFTEST","claims":[{"id":"A","status":"ACTIVE","summary":"same semantic question","fingerprints":["identical owner question"],"evidence_ids":[]},{"id":"B","status":"QUEUED","summary":"different words","fingerprints":["identical owner question"],"evidence_ids":[]}],"evidence":[]}),encoding="utf-8");e=[];ri.graph_check({"project":"SELFTEST","claim_graph":"CLAIM_GRAPH.json","active_claim_ids":["A"],"pending_evidence_refs":[]},e);reqerr("duplicate claim fingerprint",e)
   (exp/"CLAIM_ID.txt").write_text("A\n",encoding="utf-8");(exp/"EXPERIMENT_CLASS.txt").write_text("COLD\n",encoding="utf-8");pf=exp/"PRIMARY_FACT.txt";e=[];ri.expmeta(exp,{"A":{"status":"ACTIVE"}},e);reqerr("experiment without PRIMARY_FACT",e)
   pf.write_text("PRIMARY_FACT: one bounded owner identity\n",encoding="utf-8");e=[];_,k=ri.expmeta(exp,{"A":{"status":"ACTIVE"}},e);reqclean("valid experiment metadata",e)
   if k!="COLD":die("explicit EXPERIMENT_CLASS was not authoritative")
 finally:ri.ROOT=old
 print("RESEARCH_INTEGRITY_SELFTEST=PASS");print("CHECKER_GIT_BLOB="+actual);return 0
if __name__=="__main__":raise SystemExit(main())
