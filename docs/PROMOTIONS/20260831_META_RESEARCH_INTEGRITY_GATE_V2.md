# META PROMOTION - RESEARCH INTEGRITY GATE V2 - 2026-08-31

CLAIM_ID: `META-RESEARCH-INTEGRITY-GATE-V2`
ROLE: `META`
EVIDENCE_CLASS: `CONTROL_PLANE`
RUNTIME_CLAIM_CHANGE: NONE
BASELINE_CHANGE: NONE

## Missing invariants in v1
The v1 gate checked only the `promote/*` branch name, promotion-record presence, COLD document import and canonical writes from COLD/LIVE. It did not prove that a promotion branch was reconstructed from the exact current `main`, did not reject merge-history import, and did not audit the provenance of pushes that actually landed on `main`.

## V2 additions
1. PR head must contain the exact PR base main SHA as ancestor.
2. Promotion history after that base must be linear, with no merge commits.
3. Promotion diff must contain exactly one `docs/PROMOTIONS/*.md` record.
4. Main pushes are audited through GitHub's commit-to-PR association and must resolve to a merged `promote/* -> main` PR.
5. Existing COLD/LIVE canonical write barrier remains.

## Limit
Without enforceable GitHub branch protection this remains detection/advisory after a direct main push. A repository owner can technically bypass checks, but such a push should become visibly red instead of silently entering the accepted history.

## Pilot law
Deploy on BF3VR first. Promote to the other main research repositories only if both the PR-time gate and the post-merge main-provenance audit execute successfully.
