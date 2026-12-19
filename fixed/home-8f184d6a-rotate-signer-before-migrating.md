---
id: home-8f184d6a-rotate-signer-before-migrating
format: 2
title: 'Home: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f184d6aa1977fd2f9d9024317d0ea5cf5815b6f'
  name: Home
  code: verified
  code_url: https://etherscan.io/address/0x8f184d6aa1977fd2f9d9024317d0ea5cf5815b6f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa5bd5c661f373256c0ccfbc628fd52de74f9bb55'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setUpdater before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8f184d6aa1977fd2f9d9024317d0ea5cf5815b6f'
  file: contracts/NomadBase.sol
  line: 205
  has: return (ECDSA.recover(_digest, _signature) == updater);
  says: _isUpdaterSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8f184d6aa1977fd2f9d9024317d0ea5cf5815b6f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8f184d6aa1977fd2f9d9024317d0ea5cf5815b6f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8f184d6aa1977fd2f9d9024317d0ea5cf5815b6f'
  file: contracts/Home.sol
  line: 121
  has: function setUpdater
  says: setUpdater changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8f184d6aa1977fd2f9d9024317d0ea5cf5815b6f'
  fn: updater()(address)
  is: '0x71dc76c07e92325e7cc09117ab94310da63fc2b9'
  says: The signer it keeps in storage is 0x71dc76c07e92325e7cc09117ab94310da63fc2b9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x71dc76c07e92325e7cc09117ab94310da63fc2b9'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: NomadBase.sol:205 compares ECDSA.recover with stored updater 0x71dc\u2026c2b9 (no code); no 1271 selector; setUpdater rotates it, and the live EOA owner can repoint updaterManager."
  claims: "248f1241fb9b114041d85e2cd204ac4c401ce48e31d5683c1c50df9a4d2f4642"
related: []
---

## What happens

Home checks an ECDSA signature in _isUpdaterSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setUpdater changes the signer.

## Evidence

- [_isUpdaterSignature](https://etherscan.io/address/0x8f184d6aa1977fd2f9d9024317d0ea5cf5815b6f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setUpdater](https://etherscan.io/address/0x8f184d6aa1977fd2f9d9024317d0ea5cf5815b6f#code) changes the signer (through _setUpdater).
- The signer at the block is [0x71dc…c2b9](https://etherscan.io/address/0x71dc76c07e92325e7cc09117ab94310da63fc2b9), an account without code.

## Reviewer notes

### Mechanism

_isUpdaterSignature (contracts/NomadBase.sol, line 196) recovers a signer on line 205 and tests it on line 205 against the signer it keeps in storage (updater() returns 0x71dc76c07e92325e7cc09117ab94310da63fc2b9). Neither isValidSignature selector is in the code, so that account is never asked. _setUpdater (contracts/NomadBase.sol, line 183) writes it, called by setUpdater. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
