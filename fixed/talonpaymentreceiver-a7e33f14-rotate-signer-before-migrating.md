---
id: talonpaymentreceiver-a7e33f14-rotate-signer-before-migrating
format: 2
title: 'TalonPaymentReceiver: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7e33f1448bc034751193f44b182a01c59d12c4c'
  name: TalonPaymentReceiver
  code: verified
  code_url: https://etherscan.io/address/0xa7e33f1448bc034751193f44b182a01c59d12c4c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xac8973fcee131766cb0a077f730b28defbaf2e79'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa7e33f1448bc034751193f44b182a01c59d12c4c'
  file: contracts/TalonPaymentReceiver.sol
  line: 140
  has: address inputSigner = ECDSA.recover(appendEthSignedMessageHash, input_.v, input_.r, input_.s);
  says: _verifyInputSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa7e33f1448bc034751193f44b182a01c59d12c4c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa7e33f1448bc034751193f44b182a01c59d12c4c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa7e33f1448bc034751193f44b182a01c59d12c4c'
  file: contracts/TalonPaymentReceiver.sol
  line: 141
  has: require(signer == inputSigner, "Invalid signer");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa7e33f1448bc034751193f44b182a01c59d12c4c'
  file: contracts/TalonPaymentReceiver.sol
  line: 160
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa7e33f1448bc034751193f44b182a01c59d12c4c'
  fn: signer()(address)
  is: '0x2c1e316113f75d44d73f7e0fa16fe32407bdeede'
  says: The signer it keeps in storage is 0x2c1e316113f75d44d73f7e0fa16fe32407bdeede at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x2c1e316113f75d44d73f7e0fa16fe32407bdeede'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 140-141 compare ECDSA.recover with the stored signer and there is no 1271 path; onlyOwner updateSigner (line 160) can replace it; signer 0x2c1e\u2026eede has no code and the owner is a live EOA."
  claims: "5e03f35dc945ddc6de0c83c8e398d83303e2c3f5b1a664e3dddc621db7336355"
related: []
---

## What happens

TalonPaymentReceiver checks an ECDSA signature in _verifyInputSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigner changes the signer.

## Evidence

- [_verifyInputSignature](https://etherscan.io/address/0xa7e33f1448bc034751193f44b182a01c59d12c4c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0xa7e33f1448bc034751193f44b182a01c59d12c4c#code) changes the signer; only the owner can call it.
- The signer at the block is [0x2c1e…eede](https://etherscan.io/address/0x2c1e316113f75d44d73f7e0fa16fe32407bdeede), an account without code.

## Reviewer notes

### Mechanism

_verifyInputSignature (contracts/TalonPaymentReceiver.sol, line 122) recovers a signer on line 140 and tests it on line 141 against the signer it keeps in storage (signer() returns 0x2c1e316113f75d44d73f7e0fa16fe32407bdeede). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/TalonPaymentReceiver.sol, line 160) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
