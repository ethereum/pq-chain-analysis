---
id: mife-8e7babf9-rotate-signer-before-migrating
format: 2
title: 'MIFE: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The private sale is off. If the owner turns it on, a signer with real code breaks private-sale buys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e7babf9eac40fcd054acad1078a898bd17b529a'
  name: MIFE
  code: verified
  code_url: https://etherscan.io/address/0x8e7babf9eac40fcd054acad1078a898bd17b529a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2cce1db5b215ce6d15bd3e9606255df86a92a597'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerInfo before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8e7babf9eac40fcd054acad1078a898bd17b529a'
  file: contracts/BaseControl.sol
  line: 55
  has: return ecrecover(ethSignedMessageHash, v, r, s) == signerAccount;
  says: validSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8e7babf9eac40fcd054acad1078a898bd17b529a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8e7babf9eac40fcd054acad1078a898bd17b529a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8e7babf9eac40fcd054acad1078a898bd17b529a'
  file: contracts/BaseControl.sol
  line: 21
  has: function setSignerInfo
  says: setSignerInfo changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8e7babf9eac40fcd054acad1078a898bd17b529a'
  fn: signerAccount()(address)
  is: '0x8f9ab1589581250c9d0ba92d3c865e06c9ccfce0'
  says: The signer it keeps in storage is 0x8f9ab1589581250c9d0ba92d3c865e06c9ccfce0 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8f9ab1589581250c9d0ba92d3c865e06c9ccfce0'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x8e7babf9eac40fcd054acad1078a898bd17b529a'
  file: 'contracts/MIFE.sol'
  line: 45
  has: 'require(privateSaleActive, "Not active");'
  says: 'privateSale, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x8e7babf9eac40fcd054acad1078a898bd17b529a'
  fn: 'privateSaleActive()(bool)'
  is: false
  says: 'At the block privateSaleActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x8e7babf9eac40fcd054acad1078a898bd17b529a'
  file: 'BaseControl.sol'
  lines:
  - 13
  - 14
  has: 'function togglePrivateSale(bool _status) external onlyOwner {'
  says: 'The owner can turn it on with togglePrivateSale'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x8e7babf9eac40fcd054acad1078a898bd17b529a'
  fn: 'owner()(address)'
  is: '0x2cce1db5b215ce6d15bd3e9606255df86a92a597'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: BaseControl.sol:55 compares ecrecover with stored signerAccount (0x8f9a\u2026fce0, no code); no 1271 selectors; owner-only setSignerInfo (line 21) rotates it."
  claims: "0a1bf92bbe7d7fd0d7b08ca7c836be02f4721302fd6a3d3ca3689a3dbccc3d78"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(privateSaleActive, \"Not active\");') that fails at the block ( fn: 'privateSaleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function togglePrivateSale(bool _status) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "88e3c4f6e1858f4a66394a558ca8113b5378f39e468198a3f752386526d4633b"
related: []
---

## What happens

MIFE checks the signer's ECDSA signature for private-sale buys, but the private sale is off. The owner can turn it on; then a signer that takes real code breaks private-sale buys. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [validSignature](https://etherscan.io/address/0x8e7babf9eac40fcd054acad1078a898bd17b529a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerInfo and togglePrivateSale](https://etherscan.io/address/0x8e7babf9eac40fcd054acad1078a898bd17b529a#code) change the signer and turn the private sale on, which is off; only the owner can call them.
- The signer at the block is [0x8f9a…fce0](https://etherscan.io/address/0x8f9ab1589581250c9d0ba92d3c865e06c9ccfce0), an account without code.

## Reviewer notes

### Mechanism

validSignature (contracts/BaseControl.sol, line 52) recovers a signer on line 55 and tests it on line 55 against the signer it keeps in storage (signerAccount() returns 0x8f9ab1589581250c9d0ba92d3c865e06c9ccfce0). Neither isValidSignature selector is in the code, so that account is never asked. setSignerInfo (contracts/BaseControl.sol, line 21) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: privateSaleActive() is false, so privateSale, the signed entry, reverts at line 45. The owner, an account without code that has sent transactions, can turn it on with togglePrivateSale (line 13); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
