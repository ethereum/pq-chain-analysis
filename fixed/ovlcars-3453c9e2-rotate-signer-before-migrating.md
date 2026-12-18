---
id: ovlcars-3453c9e2-rotate-signer-before-migrating
format: 2
title: 'OVLCars: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3453c9e2544c1e157c28360be3e2afc4e235d79a'
  name: OVLCars
  code: verified
  code_url: https://etherscan.io/address/0x3453c9e2544c1e157c28360be3e2afc4e235d79a#code
  copies: 2
  family: bc013303696a4b179e01a8a8c67dd9aa
  upgradeable: 'no'
  admin: '0x8b4bd1ca86acffec1dd89889b90d9431ffef72d0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3453c9e2544c1e157c28360be3e2afc4e235d79a'
  file: contracts/car/OVLCars.sol
  line: 51
  has: _ethSignedMessageHash.recover(signature) == owner(),
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3453c9e2544c1e157c28360be3e2afc4e235d79a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3453c9e2544c1e157c28360be3e2afc4e235d79a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x3453c9e2544c1e157c28360be3e2afc4e235d79a'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3453c9e2544c1e157c28360be3e2afc4e235d79a'
  fn: owner()(address)
  is: '0x8b4bd1ca86acffec1dd89889b90d9431ffef72d0'
  says: Its owner is 0x8b4bd1ca86acffec1dd89889b90d9431ffef72d0 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8b4bd1ca86acffec1dd89889b90d9431ffef72d0'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (OVLCars.sol:51) needs an ECDSA signature from owner(), a code-less account 0x8b4b\u202672d0; there is no 1271 path, and transferOwnership can replace it."
  claims: "9f8f244ac3f1df1365bd530a11ea1278701b5851b12d51277ba7e536d0cd6853"
related: []
---

## What happens

OVLCars accepts a call to mint only with an ECDSA signature of its owner. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. transferOwnership changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0x3453c9e2544c1e157c28360be3e2afc4e235d79a#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership](https://etherscan.io/address/0x3453c9e2544c1e157c28360be3e2afc4e235d79a#code) changes the signer; only the owner can call it.
- The signer at the block is [0x8b4b…72d0](https://etherscan.io/address/0x8b4bd1ca86acffec1dd89889b90d9431ffef72d0), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/car/OVLCars.sol, line 35) recovers a signer on line 51 and tests it on line 51 against its owner (owner() returns 0x8b4bd1ca86acffec1dd89889b90d9431ffef72d0). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
