---
id: headtoheadmatches-c29f90ec-signed-shortcut-lost
format: 2
title: Head-to-head game refuses scores once the cabinet signer's account takes code
status: candidate
severity: INFORMATIONAL
justification: The game is not live, but the deployer can still start it; then submit accepts only the stored cabinet
  signer's key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc29f90ec54b1adb5fb7201382d0186c695692ab3'
  name: HeadToHeadMatches
  code: verified
  code_url: https://etherscan.io/address/0xc29f90ec54b1adb5fb7201382d0186c695692ab3#code
  copies: 2
  family: 1b36827af99599f1f7c4dde3ad57f8a0
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: When wiring the game, plan to replace a cabinet signer whose account takes code; submit accepts only its
  stored key.
evidence_level: source
checks:
- id: game-code
  code: '0xc29f90ec54b1adb5fb7201382d0186c695692ab3'
  is: contract
  bytes: 6445
  says: the address holds contract code of 6,445 bytes
  for:
  - notes
- id: wired-false
  call: '0xc29f90ec54b1adb5fb7201382d0186c695692ab3'
  fn: wired()(bool)
  is: false
  says: the one-time setup's flag reads false at the block
  for:
  - evidence-2
  - justification
  - what
- id: cabinets-unset
  call: '0xc29f90ec54b1adb5fb7201382d0186c695692ab3'
  fn: cabinets()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the cabinet registry address the setup would set reads zero
  for:
  - what
- id: slot-unset
  call: '0xc29f90ec54b1adb5fb7201382d0186c695692ab3'
  fn: slot()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token slot address the setup would set reads zero
  for:
  - what
- id: wire-guard
  source: '0xc29f90ec54b1adb5fb7201382d0186c695692ab3'
  file: loadgame/HeadToHeadMatches.sol
  lines:
  - 61
  - 62
  has: msg.sender != deployer || wired
  says: only the deployer may call the one-time setup, and only while the flag is false
  for:
  - evidence-2
  - justification
  - what
- id: wire-set
  source: '0xc29f90ec54b1adb5fb7201382d0186c695692ab3'
  file: loadgame/HeadToHeadMatches.sol
  lines:
  - 63
  - 66
  has: wired = true;
  says: a completed setup is what sets the flag true
  for:
  - evidence-2
- id: dare-gated
  source: '0xc29f90ec54b1adb5fb7201382d0186c695692ab3'
  file: loadgame/HeadToHeadMatches.sol
  lines:
  - 73
  - 76
  has: '!wired || stake == 0'
  says: the only function that creates a game returns 0 while the flag is false
  for:
  - notes
- id: duel-count
  call: '0xc29f90ec54b1adb5fb7201382d0186c695692ab3'
  fn: duelCount()(uint256)
  is: 0
  says: the game count reads 0 at the block
  for:
  - what
- id: submit-recovery
  source: '0xc29f90ec54b1adb5fb7201382d0186c695692ab3'
  file: loadgame/HeadToHeadMatches.sol
  lines:
  - 95
  - 103
  has: _recover(digest, sig) != signer
  says: a score is accepted only for a live game whose signature recovers the signer stored for its cabinet
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-from-registry
  source: '0xc29f90ec54b1adb5fb7201382d0186c695692ab3'
  file: loadgame/HeadToHeadMatches.sol
  lines:
  - 185
  - 188
  has: if (!ok || r.length < 192) return address(0);
  says: the expected signer comes from the registry's cabinet entry, and an unanswered read returns the zero address
  for:
  - action
  - evidence-1
  - what
- id: execute-delegate
  source: '0xc29f90ec54b1adb5fb7201382d0186c695692ab3'
  file: loadgame/HeadToHeadMatches.sol
  lines:
  - 150
  - 156
  has: address(this).delegatecall(c)
  says: the code's single delegate-call targets this same contract, so only its own functions run on this state
  for:
  - notes
- id: deployer-eoa
  code: '0x6b41bc82aca255cb53c39c14204645110fe79c11'
  is: empty
  says: the deployer holds no code
  for:
  - evidence-3
- id: deployer-acted
  nonce: '0x6b41bc82aca255cb53c39c14204645110fe79c11'
  is: 25
  says: the deployer has sent 25 transactions at the block, so its key has acted
  for:
  - evidence-3
  - justification
  - what
- id: eip8151-ref
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change''s written record: ecrecover returns the address only for empty code or a 7702 delegation indicator,
    and empty output otherwise'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c29f90ec, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: ''unused at the block'' does not settle the row as not affected - wire() (lines 61-66)
    is a setter and the deployer is a live key (no code, nonce 25) at block 26,438,999, so per patterns.md (''Choosing
    between patterns'') the contract keeps its finding and says it is dormant: keep the row as a dormant migration
    notice (INFORMATIONAL) stating that the score path has never run (flag false, registry and slot unset, 0 games)
    and that only the live deployer can start it; disproof (second copy): (the card was edited after this answer)'
- who: reader-102, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HeadToHeadMatches: submit accepts a game''s score only when its signature recovers the signer stored
    in the cabinet registry (lines 95-103, 185-188); the one-time wire() setup never completed (flag false, registry
    and slot unset, duelCount 0), so nothing has run, but the deployer is a live key (EOA, 25 transactions) and
    can still complete it, so the path is dormant, not closed. INFORMATIONAL PQ-17 migration notice (the code compares
    the recovery with a stored key and submit has no signature-free path), correcting the author''s proposed removal
    and the row''s placed PQ-19. I resolved the refuter''s three objections myself, keeping its answer as refute-before-edit.json
    and correcting the draft: (1) unused-at-the-block became a dormant notice because a setter one live key can
    call is a reopening condition; (2) the second same-code copy stays an open question (its address is in no shipped
    table and the gateway refuses the scan to find it) so the card files as a candidate describing only this address;
    (3) the pattern moved from PQ-19 to PQ-17 per patterns.md''s choosing rule.'
- who: "reader-102"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: submit recovers and compares with the signer stored in the cabinet registry with no signature-free path (PQ-17, correcting the placed PQ-19), the one-time setup never completed (flag false, registry and slot unset, duelCount 0), and the deployer gate is a live key (no code, 25 transactions), so the path is honestly dormant rather than closed. The card files as a candidate with the unattributed second copy left as a question."
  claims: "2a923ecbdef3671dad83a614fdaa91ab41468bc9651c53c1f3157b798dde3258"
related: []
---

## What happens

submit accepts a game's score only when its signature recovers the signer stored for its cabinet. The one-time setup never completed, so nothing has run, but the live deployer can still complete it. Once wired, a stored signer whose account takes code loses submit; no direct path scores.

## Evidence

- [submit](https://etherscan.io/address/0xc29f90ec54b1adb5fb7201382d0186c695692ab3#code) accepts a score only when the signature recovers the signer stored for the game's cabinet (lines 95-103).
- [wire](https://etherscan.io/address/0xc29f90ec54b1adb5fb7201382d0186c695692ab3#code) is one-time, open only to the deployer while the flag is false, and its flag still reads false at the block (lines 61-66).
- The [deployer](https://etherscan.io/address/0x6b41BC82acA255Cb53c39c14204645110fE79c11) holds no code and has sent 25 transactions, so the setup's gate is a live key.

## Reviewer notes

### Mechanism

wire() is the one-time setup: only the deployer may call it while the flag is false, and it sets the cabinet registry and the token slot. dare() creates a game only when the flag is true and a stake is set. submit() hashes the score, recovers the signature, and accepts it only when the recovered address equals the signer the registry stores for the game's cabinet; it has no signature-free alternative, so the stored signer is what the contract trusts (PQ-17, not the row's placed PQ-19). Under EIP-8151 the recovery returns nothing when that signer's account holds real code, so submit reverts until the key is replaced. At the block the setup never completed (flag false, registry and slot unset, duelCount 0), so the signature path has never run; the deployer key is presumed live (25 transactions sent, no code). The code's single delegate-call runs this same contract's own functions, so no other code's signature check is reachable.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The row's removal as unused: the setup's gate is a live deployer key, so the path is dormant, not closed - a setter one live key can still call is a reopening condition.
- Ruled out: PQ-19 does not fit: submit has no signature-free path beside the signature, and the code compares the recovery with a stored key, not with the user named in the call.
- Ruled out: The second same-code copy being covered here: its address appears in no shipped table, and this card describes only this address.
- Ruled out: An ERC-1271 or owner-contract ask on the signature path: the registry read returns a stored signer address, and the recovery compares addresses only.

### Questions

- Which address runs the second copy of this code, and was the family's one 90-day transaction (2026-10-14) a real game there? The row's tables attribute no address, and a scan the gateway refuses would be needed to find it; each copy in use is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
