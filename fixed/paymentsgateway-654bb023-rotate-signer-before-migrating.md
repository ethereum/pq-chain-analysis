---
id: paymentsgateway-654bb023-rotate-signer-before-migrating
format: 2
title: 'PaymentsGateway: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x654bb023bc21e69de646b4cf350df20d18f5093a'
  name: PaymentsGateway
  code: verified
  code_url: https://etherscan.io/address/0x654bb023bc21e69de646b4cf350df20d18f5093a#code
  copies: 3
  family: 9917a8e5df3275e9d9efe0f001514a64
  upgradeable: 'no'
  admin: '0x1629ce9df01b10e7cf8837f559037a49d983aa10'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x654bb023bc21e69de646b4cf350df20d18f5093a'
  file: src/PaymentsGateway.sol
  line: 314
  has: address recovered = digest.recover(signature);
  says: _verifyTransferStart recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x654bb023bc21e69de646b4cf350df20d18f5093a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x654bb023bc21e69de646b4cf350df20d18f5093a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x654bb023bc21e69de646b4cf350df20d18f5093a'
  file: src/PaymentsGateway.sol
  line: 315
  has: bool valid = recovered == owner() && !processed[req.transactionId];
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x654bb023bc21e69de646b4cf350df20d18f5093a'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x654bb023bc21e69de646b4cf350df20d18f5093a'
  fn: owner()(address)
  is: '0x1629ce9df01b10e7cf8837f559037a49d983aa10'
  says: Its owner is 0x1629ce9df01b10e7cf8837f559037a49d983aa10 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1629ce9df01b10e7cf8837f559037a49d983aa10'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyTransferStart recovers with ECDSA (line 314) and accepts only owner() (line 315); there is no 1271 path, transferOwnership exists, and the owner 0x1629\u2026aa10 has no code and nonce 4."
  claims: "c77f8b477c7cf8763da8eb10f3d8b29c5261e2c94128b3970436a55cfa7aabc6"
related: []
---

## What happens

PaymentsGateway checks an ECDSA signature in _verifyTransferStart and accepts only its owner. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. transferOwnership changes the signer.

## Evidence

- [_verifyTransferStart](https://etherscan.io/address/0x654bb023bc21e69de646b4cf350df20d18f5093a#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership](https://etherscan.io/address/0x654bb023bc21e69de646b4cf350df20d18f5093a#code) changes the signer; only the owner can call it.
- The signer at the block is [0x1629…aa10](https://etherscan.io/address/0x1629ce9df01b10e7cf8837f559037a49d983aa10), an account without code.

## Reviewer notes

### Mechanism

_verifyTransferStart (src/PaymentsGateway.sol, line 297) recovers a signer on line 314 and tests it on line 315 against its owner (owner() returns 0x1629ce9df01b10e7cf8837f559037a49d983aa10). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
