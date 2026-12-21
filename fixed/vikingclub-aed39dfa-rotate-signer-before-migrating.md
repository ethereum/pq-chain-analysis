---
id: vikingclub-aed39dfa-rotate-signer-before-migrating
format: 2
title: 'VikingClub: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Buy is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaed39dfa6cb15146c996ee378ca1c2153ed59464'
  name: VikingClub
  code: verified
  code_url: https://etherscan.io/address/0xaed39dfa6cb15146c996ee378ca1c2153ed59464#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf2d60018f4404180876f6b436b717e65eadcc700'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xaed39dfa6cb15146c996ee378ca1c2153ed59464'
  file: contracts/viking.sol
  line: 1527
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xaed39dfa6cb15146c996ee378ca1c2153ed59464'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xaed39dfa6cb15146c996ee378ca1c2153ed59464'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xaed39dfa6cb15146c996ee378ca1c2153ed59464'
  file: contracts/viking.sol
  line: 1595
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xaed39dfa6cb15146c996ee378ca1c2153ed59464'
  file: 'viking.sol'
  line: 1531
  has: 'require(saleLive, "SALE_CLOSED");'
  says: 'buy reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xaed39dfa6cb15146c996ee378ca1c2153ed59464'
  fn: 'saleLive()(bool)'
  is: false
  says: 'saleLive at the block: buy is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xaed39dfa6cb15146c996ee378ca1c2153ed59464'
  file: 'viking.sol'
  lines: [1591, 1592]
  has: 'function toggleSaleStatus() external onlyOwner { saleLive = !saleLive;'
  says: 'the owner can turn it on with toggleSaleStatus'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xaed39dfa6cb15146c996ee378ca1c2153ed59464'
  fn: 'owner()(address)'
  is: '0xf2d60018f4404180876f6b436b717e65eadcc700'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 1527 compares hash.recover(signature) with the stored _signerAddress, and the bytecode has no ERC-1271 selector. setSignerAddress (line 1595, onlyOwner) rewrites that signer."
  claims: "6584ebe84fb3e867a918a393ff783d761d937ad1bca20481a31ef3ce81440d1b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy is shut at the block (saleLive() read; viking.sol:1531); the owner can reopen it with toggleSaleStatus (line 1591); recovery against the signer, no 1271 selector."
  claims: "0918465fd5d523284118a14d9a47c47f55d28fdfd4615e12f83041430d41b29f"
related: []
---

## What happens

VikingClub's buy checks the stored signer's ECDSA signature, and at the block buy is shut: saleLive is off. The owner can turn it on; then a signer that takes real code breaks buy. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0xaed39dfa6cb15146c996ee378ca1c2153ed59464#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0xaed39dfa6cb15146c996ee378ca1c2153ed59464#code) changes the signer; only the owner can call it.
- At the block saleLive is off; the owner can turn it on with [toggleSaleStatus](https://etherscan.io/address/0xaed39dfa6cb15146c996ee378ca1c2153ed59464#code).

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/viking.sol, line 1526) recovers a signer on line 1527 and tests it on line 1527 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/viking.sol, line 1595) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleLive() is false at the block, so buy reverts (line 1531). The owner, an account without code that has sent transactions, can turn it on with toggleSaleStatus (line 1591); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
