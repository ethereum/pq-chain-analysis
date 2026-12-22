---
id: soulgenesissale-4dc93390-rotate-signer-before-migrating
format: 2
title: 'SoulGenesisSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is Closed. If the owner reopens it, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4dc93390c0b1ddd2c4ed5c6a4f3af0de1d7ad7f3'
  name: SoulGenesisSale
  code: verified
  code_url: https://etherscan.io/address/0x4dc93390c0b1ddd2c4ed5c6a4f3af0de1d7ad7f3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaffa080613f8955612573135e7a4c3a0257c6b58'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAdminAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4dc93390c0b1ddd2c4ed5c6a4f3af0de1d7ad7f3'
  file: contracts/Sell.sol
  line: 39
  has: address signer = ECDSA.recover(message, signature);
  says: verifiedAddress recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4dc93390c0b1ddd2c4ed5c6a4f3af0de1d7ad7f3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4dc93390c0b1ddd2c4ed5c6a4f3af0de1d7ad7f3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4dc93390c0b1ddd2c4ed5c6a4f3af0de1d7ad7f3'
  file: contracts/Sell.sol
  line: 40
  has: return signer==adminAddress;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4dc93390c0b1ddd2c4ed5c6a4f3af0de1d7ad7f3'
  file: contracts/Sell.sol
  line: 101
  has: function setAdminAddress
  says: setAdminAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4dc93390c0b1ddd2c4ed5c6a4f3af0de1d7ad7f3'
  fn: adminAddress()(address)
  is: '0x4ce6552ba19a808756f3061b38e96f07f75fd394'
  says: The signer it keeps in storage is 0x4ce6552ba19a808756f3061b38e96f07f75fd394 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4ce6552ba19a808756f3061b38e96f07f75fd394'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: state-condition
  source: '0x4dc93390c0b1ddd2c4ed5c6a4f3af0de1d7ad7f3'
  file: contracts/Sell.sol
  line: 50
  has: 'require(saleState == SaleState.Restricted, "SG: sale closed");'
  says: purchasePrivate needs the Restricted sale state
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-closed
  call: '0x4dc93390c0b1ddd2c4ed5c6a4f3af0de1d7ad7f3'
  fn: saleState()(uint8)
  is: '0'
  says: saleState is 0 (Closed) at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: state-setter
  source: '0x4dc93390c0b1ddd2c4ed5c6a4f3af0de1d7ad7f3'
  file: contracts/Sell.sol
  lines:
  - 105
  - 106
  has: 'function setSaleState(SaleState newState) external onlyOwner { saleState = newState;'
  says: The owner can set the sale state
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x4dc93390c0b1ddd2c4ed5c6a4f3af0de1d7ad7f3'
  fn: owner()(address)
  is: '0xaffa080613f8955612573135e7a4c3a0257c6b58'
  says: The owner can reopen the path and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xaffa080613f8955612573135e7a4c3a0257c6b58'
  is: delegation
  says: The owner is an account with an EIP-7702 delegation
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xaffa080613f8955612573135e7a4c3a0257c6b58'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Sell.sol:39-40 checks ECDSA.recover against stored adminAddress (0x4ce6\u2026d394, no code), no 1271 selector; the owner can rotate it via setAdminAddress (line 101)."
  claims: "ef5b45457ec6acbb79c082a687a1abf79b6083f1ea329fd8da91df7d7bc942c6"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchasePrivate needs Restricted state (Closed now, Sell.sol:50) then adminAddress ECDSA (39-40); owner (7702-delegated) can setSaleState and setAdminAddress"
  claims: "048301a2237a4d42b1b4b82b3199c99a9c0b92e93c0a6e0d38bfe2c12d65e52c"
related: []
---

## What happens

SoulGenesisSale's signed purchasePrivate is dormant: the sale state is Closed. The owner can reopen it; then the stored signer's ECDSA signature is needed and fails if that account takes real code. EIP-7702 delegations still work. setAdminAddress can replace the signer first.

## Evidence

- [purchasePrivate](https://etherscan.io/address/0x4dc93390c0b1ddd2c4ed5c6a4f3af0de1d7ad7f3#code) needs the Restricted sale state before its ECDSA signature against the stored signer is accepted.
- [setSaleState](https://etherscan.io/address/0x4dc93390c0b1ddd2c4ed5c6a4f3af0de1d7ad7f3#code) reopens the path; only the owner can call it. setAdminAddress replaces the signer.
- The sale state is Closed; the owner is [0xaffa…6b58](https://etherscan.io/address/0xaffa080613f8955612573135e7a4c3a0257c6b58), an account with an EIP-7702 delegation.

## Reviewer notes

### Mechanism

verifiedAddress (contracts/Sell.sol, line 36) recovers a signer on line 39 and tests it on line 40 against the signer it keeps in storage (adminAddress() returns 0x4ce6552ba19a808756f3061b38e96f07f75fd394). Neither isValidSignature selector is in the code, so that account is never asked. setAdminAddress (contracts/Sell.sol, line 101) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleState is Closed and purchasePrivate (line 50) needs Restricted, so it reverts. The owner, an account with an EIP-7702 delegation that has sent transactions, can reopen it with setSaleState (line 105); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the Closed sale state and the owner's setSaleState that reopens it; migration notice and rating stand.
