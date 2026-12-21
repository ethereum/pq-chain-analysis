---
id: daohallregistrarv2-41743503-rotate-signer-before-migrating
format: 2
title: 'DaoHallRegistrarV2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4174350382ad5bed9582bfb6e2e32e341dbe1aef'
  name: DaoHallRegistrarV2
  code: verified
  code_url: https://etherscan.io/address/0x4174350382ad5bed9582bfb6e2e32e341dbe1aef#code
  copies: 1
  upgradeable: 'no'
  admin: '0x07a4c478afe9b879400bddb133c8f18f13982a2e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4174350382ad5bed9582bfb6e2e32e341dbe1aef'
  file: DaoHallRegistrarV2.sol
  line: 1323
  has: if(ecrecover(digest, uint8(data >> 248), r, s) != signer){
  says: buySubnode recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4174350382ad5bed9582bfb6e2e32e341dbe1aef'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4174350382ad5bed9582bfb6e2e32e341dbe1aef'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4174350382ad5bed9582bfb6e2e32e341dbe1aef'
  file: DaoHallRegistrarV2.sol
  line: 1386
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4174350382ad5bed9582bfb6e2e32e341dbe1aef'
  fn: signer()(address)
  is: '0xdc383358600dff2578af078d3b5c04bb70158c8f'
  says: The signer it keeps in storage is 0xdc383358600dff2578af078d3b5c04bb70158c8f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xdc383358600dff2578af078d3b5c04bb70158c8f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buySubnode (line 1323) checks the recovered address only against the stored signer; the owner-only setSigner (line 1386) replaces it; signer 0xdc38\u20268c8f has no code; no 1271 selector."
  claims: "4837b76c10d02cc1e30747d0de4c4e01e15099fba07ec3e754720afc0e503b2e"
related: []
---

## What happens

DaoHallRegistrarV2 accepts a call to buySubnode only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [buySubnode](https://etherscan.io/address/0x4174350382ad5bed9582bfb6e2e32e341dbe1aef#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x4174350382ad5bed9582bfb6e2e32e341dbe1aef#code) changes the signer; only the owner can call it.
- The signer at the block is [0xdc38…8c8f](https://etherscan.io/address/0xdc383358600dff2578af078d3b5c04bb70158c8f), an account without code.

## Reviewer notes

### Mechanism

buySubnode (DaoHallRegistrarV2.sol, line 1319) recovers a signer on line 1323 and tests it on line 1323 against the signer it keeps in storage (signer() returns 0xdc383358600dff2578af078d3b5c04bb70158c8f). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (DaoHallRegistrarV2.sol, line 1386) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
