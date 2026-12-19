---
id: snookarma-fd8a88ad-rotate-signer-before-migrating
format: 2
title: 'SnooKarma: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd8a88ad07195f603cbc48653c559b63831210d8'
  name: SnooKarma
  code: verified
  code_url: https://etherscan.io/address/0xfd8a88ad07195f603cbc48653c559b63831210d8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x65c758f3758d6041c9d5395503ce5b9b7c817e5e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeOracle before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfd8a88ad07195f603cbc48653c559b63831210d8'
  file: SnooKarma.sol
  line: 125
  has: ecrecover(
  says: redeem recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfd8a88ad07195f603cbc48653c559b63831210d8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfd8a88ad07195f603cbc48653c559b63831210d8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfd8a88ad07195f603cbc48653c559b63831210d8'
  file: SnooKarma.sol
  line: 128
  has: ) == oracle
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfd8a88ad07195f603cbc48653c559b63831210d8'
  file: SnooKarma.sol
  line: 103
  has: function changeOracle
  says: changeOracle changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfd8a88ad07195f603cbc48653c559b63831210d8'
  fn: oracle()(address)
  is: '0x5a66ddc39cc0c9f1b916ff0064104dd798c5eaf0'
  says: The signer it keeps in storage is 0x5a66ddc39cc0c9f1b916ff0064104dd798c5eaf0 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5a66ddc39cc0c9f1b916ff0064104dd798c5eaf0'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: redeem (SnooKarma.sol:125-128) accepts only ecrecover == oracle (0x5a66\u2026eaf0, no code) with no 1271 path; changeOracle (line 103) lets the live owner EOA replace it."
  claims: "81045397766444fb37aca2231cf21c9e94340cf85d5f79fd7ac1904b21544975"
related: []
---

## What happens

SnooKarma accepts a call to redeem only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeOracle changes the signer.

## Evidence

- [redeem](https://etherscan.io/address/0xfd8a88ad07195f603cbc48653c559b63831210d8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeOracle](https://etherscan.io/address/0xfd8a88ad07195f603cbc48653c559b63831210d8#code) changes the signer.
- The signer at the block is [0x5a66…eaf0](https://etherscan.io/address/0x5a66ddc39cc0c9f1b916ff0064104dd798c5eaf0), an account without code.

## Reviewer notes

### Mechanism

redeem (SnooKarma.sol, line 122) recovers a signer on line 125 and tests it on line 128 against the signer it keeps in storage (oracle() returns 0x5a66ddc39cc0c9f1b916ff0064104dd798c5eaf0). Neither isValidSignature selector is in the code, so that account is never asked. changeOracle (SnooKarma.sol, line 103) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
