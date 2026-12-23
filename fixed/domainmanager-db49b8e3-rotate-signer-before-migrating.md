---
id: domainmanager-db49b8e3-rotate-signer-before-migrating
format: 2
title: 'DomainManager: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb49b8e3aa2f7d44e69d70e9b71db1045e2b9bfd'
  name: DomainManager
  code: verified
  code_url: https://etherscan.io/address/0xdb49b8e3aa2f7d44e69d70e9b71db1045e2b9bfd#code
  copies: 2
  family: 10566ab0ff61b853f68bf6b62c7bea6f
  upgradeable: 'no'
  admin: '0x6049aec01176a596084fbaeb082e1a8aa68f709b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdb49b8e3aa2f7d44e69d70e9b71db1045e2b9bfd'
  file: contracts/BSN/DomainManager.sol
  line: 373
  has: return hash.recover(signature) == _signer;
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdb49b8e3aa2f7d44e69d70e9b71db1045e2b9bfd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdb49b8e3aa2f7d44e69d70e9b71db1045e2b9bfd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xdb49b8e3aa2f7d44e69d70e9b71db1045e2b9bfd'
  file: contracts/BSN/DomainManager.sol
  line: 122
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xdb49b8e3aa2f7d44e69d70e9b71db1045e2b9bfd'
  fn: _signer()(address)
  is: '0xf60690e821c7323d06581fc40ede919222d42db9'
  says: The signer it keeps in storage is 0xf60690e821c7323d06581fc40ede919222d42db9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf60690e821c7323d06581fc40ede919222d42db9'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (DomainManager.sol:373) compares the recovered address with the stored _signer (0xf606\u20262db9, which has no code), there is no 1271 path, and the owner can call updateSigner (line 122)."
  claims: "300b97f8dff9f6ca622e27af954b2622af8994efc2167a8977c01eb4d416caa6"
related: []
---

## What happens

DomainManager checks an ECDSA signature in verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigner changes the signer.

## Evidence

- [verifySignature](https://etherscan.io/address/0xdb49b8e3aa2f7d44e69d70e9b71db1045e2b9bfd#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0xdb49b8e3aa2f7d44e69d70e9b71db1045e2b9bfd#code) changes the signer; only the owner can call it.
- The signer at the block is [0xf606…2db9](https://etherscan.io/address/0xf60690e821c7323d06581fc40ede919222d42db9), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/BSN/DomainManager.sol, line 367) recovers a signer on line 373 and tests it on line 373 against the signer it keeps in storage (_signer() returns 0xf60690e821c7323d06581fc40ede919222d42db9). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/BSN/DomainManager.sol, line 122) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
