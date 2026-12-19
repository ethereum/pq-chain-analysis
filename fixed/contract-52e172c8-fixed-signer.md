---
id: contract-52e172c8-fixed-signer
format: 2
title: Relayed swaps stop if the settlement's fixed attestor takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the attestor moves its account to real code; users keep direct settlement.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52e172c80cea31816ed0e3431401b60f70842333'
  code: decompiled
  code_url: code/0x90f65c0d2bc0ed13f87973f9bf1809eca665cfc088d2f7c58470ef67900644ab.sol
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Keep the attestor 0xf41a...e56e plain or on a 7702 delegation, or deploy a settlement with a new attestor
  before real code.
evidence_level: bytecode
checks:
- id: attestor
  bytecode: '0x52e172c80cea31816ed0e3431401b60f70842333'
  has: f41a73aeffe7154f4752ed6251db7221c055e56e
  says: the attestor address is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: attcode
  code: '0xf41a73aeffe7154f4752ed6251db7221c055e56e'
  is: empty
  says: the attestor has no code today
  for:
  - action
  - justification
  - what
- id: recover
  bytecode: '0x52e172c80cea31816ed0e3431401b60f70842333'
  has: '61474956'
  says: the jump into the shared ECDSA recovery, found in the two relayed bodies
  for:
  - what
- id: relay-a
  bytecode: '0x52e172c80cea31816ed0e3431401b60f70842333'
  has: 63c20f39e8
  says: relayed entry 0xc20f39e8 exists
  for:
  - what
- id: relay-b
  bytecode: '0x52e172c80cea31816ed0e3431401b60f70842333'
  has: 63f0c397ee
  says: relayed entry 0xf0c397ee exists
  for:
  - what
- id: direct-a
  bytecode: '0x52e172c80cea31816ed0e3431401b60f70842333'
  has: 6308b1c516
  says: direct settlement 0x08b1c516 exists
  for:
  - justification
  - what
- id: direct-b
  bytecode: '0x52e172c80cea31816ed0e3431401b60f70842333'
  has: 634b884f3e
  says: direct settlement 0x4b884f3e exists
  for:
  - justification
  - what
- id: direct-c
  bytecode: '0x52e172c80cea31816ed0e3431401b60f70842333'
  has: 6386ee1941
  says: direct settlement 0x86ee1941 exists
  for:
  - justification
  - what
- id: direct-d
  bytecode: '0x52e172c80cea31816ed0e3431401b60f70842333'
  has: 63b800396f
  says: direct settlement 0xb800396f exists
  for:
  - justification
  - what
- id: guardian
  bytecode: '0x52e172c80cea31816ed0e3431401b60f70842333'
  has: 03db85dca97bf47ab4f8dc23d360a700d9a882e9
  says: the GUARDIAN is a constant in the code
  for:
  - what
- id: rescue
  bytecode: '0x52e172c80cea31816ed0e3431401b60f70842333'
  has: 63839006f2
  says: rescue exists
  for:
  - what
- id: paused
  call: '0x52e172c80cea31816ed0e3431401b60f70842333'
  data: '0x5c975abb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: not paused
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x52e172c80cea31816ed0e3431401b60f70842333'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: no-1271
  bytecode: '0x52e172c80cea31816ed0e3431401b60f70842333'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-52e172c8-3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified settlement contract like BullBearSettlement: only 0xc20f39e8 and 0xf0c397ee reach
    the recovery of the constant attestor 0xf41a...e56e; four direct settlement selectors never do, and rescue()
    is GUARDIAN-gated; relayed swaps stop if the attestor takes code, users swap directly: a migration notice. Re-rated
    MEDIUM to INFORMATIONAL, PQ-17 (candidate). Three refuter rounds; the last agreed.'
related: []
---

## What happens

Two relayed swap functions need a route signed by an attestor fixed in the code. If the attestor takes real code, relayed swaps revert; an EIP-7702 delegation keeps working. Users can still swap through the direct settlement functions, and the guardian keeps rescue. Not paused; it holds no ETH.

## Evidence

- [Bytecode](https://etherscan.io/address/0x52e172c80cea31816ed0e3431401b60f70842333#code) holds the attestor 0xf41a...e56e as a constant.

## Reviewer notes

### Mechanism

Selectors 0xc20f39e8 and 0xf0c397ee (relayed entries) are nonReentrant, require not paused, require the constant attestor 0xf41a73aeffe7154f4752ed6251db7221c055e56e and a deadline, and each jumps into the shared ECDSA recovery (the byte run 61474956, PUSH2 0x4749 JUMP, appears exactly twice, once in each body). The dossier's trace window records 0xf0c397ee recovering the attestor 6 times in blocks 26,358,425 to 26,359,665. The four direct settlement selectors 0x08b1c516, 0x4b884f3e, 0x86ee1941 and 0xb800396f share the preamble but never reach that routine. rescue (0x839006f2) is gated by msg.sender == GUARDIAN 0x03db85dca97bf47ab4f8dc23d360a700d9a882e9. The fee-benchmark view 0x8bc1d750 also reads the attestor. No function writes the attestor.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the attestor: the recovered address is compared with the constant only.
- Ruled out: a lock: the contract holds no ETH, and the direct functions and the guardian rescue do not use the attestor.
- Ruled out: the old MEDIUM rating: nothing breaks unless the attestor's own account moves to real code; same reading as the BullBearSettlement copies filed under this issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
