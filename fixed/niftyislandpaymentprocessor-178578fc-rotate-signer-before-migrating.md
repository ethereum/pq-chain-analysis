---
id: niftyislandpaymentprocessor-178578fc-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x178578fc5958cf67fc45b3f4e4f38b2d354e81d0'
  name: NiftyIslandPaymentProcessor
  code: verified
  code_url: https://etherscan.io/address/0x178578fc5958cf67fc45b3f4e4f38b2d354e81d0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbd79bb6b62c182b195e06ec40f5af3db61dd6519'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setPurchaseRequestSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x178578fc5958cf67fc45b3f4e4f38b2d354e81d0'
  file: contracts/NiftyIslandPaymentProcessor.sol
  line: 150
  has: address recoveredSigner = _hashTypedDataV4(_hashPurchaseRequest(request)).recover(signature);
  says: _verifyPurchaseRequest recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x178578fc5958cf67fc45b3f4e4f38b2d354e81d0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x178578fc5958cf67fc45b3f4e4f38b2d354e81d0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x178578fc5958cf67fc45b3f4e4f38b2d354e81d0'
  file: contracts/NiftyIslandPaymentProcessor.sol
  line: 152
  has: if (recoveredSigner != purchaseRequestSigner) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x178578fc5958cf67fc45b3f4e4f38b2d354e81d0'
  file: contracts/NiftyIslandPaymentProcessor.sol
  line: 103
  has: function setPurchaseRequestSigner
  says: setPurchaseRequestSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x178578fc5958cf67fc45b3f4e4f38b2d354e81d0'
  fn: purchaseRequestSigner()(address)
  is: '0x9d743bb4cb56a2c27dcf59b67007d508a1a39141'
  says: The signer it keeps in storage is 0x9d743bb4cb56a2c27dcf59b67007d508a1a39141 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9d743bb4cb56a2c27dcf59b67007d508a1a39141'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 150 recovers with ECDSA, line 152 accepts only the stored purchaseRequestSigner, there is no 1271 selector, owner-only setPurchaseRequestSigner (line 103) rotates it, and the signer has no code."
  claims: "7b7a4854d72ce615de6cd929b397636068aed8efdf38471cf3625442b5b42fa7"
related: []
---

## What happens

This contract checks an ECDSA signature in _verifyPurchaseRequest and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setPurchaseRequestSigner changes the signer.

## Evidence

- [_verifyPurchaseRequest](https://etherscan.io/address/0x178578fc5958cf67fc45b3f4e4f38b2d354e81d0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setPurchaseRequestSigner](https://etherscan.io/address/0x178578fc5958cf67fc45b3f4e4f38b2d354e81d0#code) changes the signer (through _setPurchaseRequestSigner); only the owner can call it.
- The signer at the block is [0x9d74…9141](https://etherscan.io/address/0x9d743bb4cb56a2c27dcf59b67007d508a1a39141), an account without code.

## Reviewer notes

### Mechanism

_verifyPurchaseRequest (contracts/NiftyIslandPaymentProcessor.sol, line 137) recovers a signer on line 150 and tests it on line 152 against the signer it keeps in storage (purchaseRequestSigner() returns 0x9d743bb4cb56a2c27dcf59b67007d508a1a39141). Neither isValidSignature selector is in the code, so that account is never asked. _setPurchaseRequestSigner (contracts/NiftyIslandPaymentProcessor.sol, line 107) writes it, called by setPurchaseRequestSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
