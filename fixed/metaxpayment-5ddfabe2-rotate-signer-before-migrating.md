---
id: metaxpayment-5ddfabe2-rotate-signer-before-migrating
format: 2
title: 'MetaXPayment: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ddfabe2de7748370b4360877b4c54b9ea922598'
  name: MetaXPayment
  code: verified
  code_url: https://etherscan.io/address/0x5ddfabe2de7748370b4360877b4c54b9ea922598#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0e418a332cf54b423bb90ac0ff3b0ae19945d98b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAdminVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5ddfabe2de7748370b4360877b4c54b9ea922598'
  file: contracts/MetaXPayment.sol
  line: 98
  has: address recover = hashValue.toEthSignedMessageHash().recover(
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5ddfabe2de7748370b4360877b4c54b9ea922598'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5ddfabe2de7748370b4360877b4c54b9ea922598'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5ddfabe2de7748370b4360877b4c54b9ea922598'
  file: contracts/MetaXPayment.sol
  line: 101
  has: require(recover == adminVerifier, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5ddfabe2de7748370b4360877b4c54b9ea922598'
  file: contracts/MetaXPayment.sol
  line: 40
  has: function setAdminVerifier
  says: setAdminVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5ddfabe2de7748370b4360877b4c54b9ea922598'
  fn: adminVerifier()(address)
  is: '0xc77fb72379dbd8c79fda58022b7e2f2a77b9b7bd'
  says: The signer it keeps in storage is 0xc77fb72379dbd8c79fda58022b7e2f2a77b9b7bd at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc77fb72379dbd8c79fda58022b7e2f2a77b9b7bd'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: The source settles it: line 101 compares the recovered signer with the stored adminVerifier, and setAdminVerifier (line 40, onlyOwner) replaces it. That signer is 0xc77f\u2026b7bd, which has no code."
  claims: "e8a9084aee0a5b9f0bb3ef92959934b40fa8235f71d883370f5e7a5803a8de45"
related: []
---

## What happens

MetaXPayment checks an ECDSA signature in _validateSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAdminVerifier changes the signer.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x5ddfabe2de7748370b4360877b4c54b9ea922598#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAdminVerifier](https://etherscan.io/address/0x5ddfabe2de7748370b4360877b4c54b9ea922598#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc77f…b7bd](https://etherscan.io/address/0xc77fb72379dbd8c79fda58022b7e2f2a77b9b7bd), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (contracts/MetaXPayment.sol, line 88) recovers a signer on line 98 and tests it on line 101 against the signer it keeps in storage (adminVerifier() returns 0xc77fb72379dbd8c79fda58022b7e2f2a77b9b7bd). Neither isValidSignature selector is in the code, so that account is never asked. setAdminVerifier (contracts/MetaXPayment.sol, line 40) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
