---
id: bapgenesis-ff274e74-rotate-signer-before-migrating
format: 2
title: 'BAPGenesis: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff274e743db86b725d749504cc801e7284781169'
  name: BAPGenesis
  code: verified
  code_url: https://etherscan.io/address/0xff274e743db86b725d749504cc801e7284781169#code
  copies: 1
  upgradeable: 'no'
  admin: '0x69fc52ffe76959f321a6fd38869829b9ca12c1a1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSecret before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xff274e743db86b725d749504cc801e7284781169'
  file: contracts/BAPGenesis.sol
  line: 373
  has: signer = ecrecover(hash, v, r, s);
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xff274e743db86b725d749504cc801e7284781169'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xff274e743db86b725d749504cc801e7284781169'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xff274e743db86b725d749504cc801e7284781169'
  file: contracts/BAPGenesis.sol
  line: 375
  has: return secret == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xff274e743db86b725d749504cc801e7284781169'
  file: contracts/BAPGenesis.sol
  line: 178
  has: function setSecret
  says: setSecret changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xff274e743db86b725d749504cc801e7284781169'
  fn: secret()(address)
  is: '0x2b251b59ca7925759b15271143cbdf962b341136'
  says: The signer it keeps in storage is 0x2b251b59ca7925759b15271143cbdf962b341136 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x2b251b59ca7925759b15271143cbdf962b341136'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Checks settle it: line 373 ecrecover, line 375 compares to stored secret, no 1271 selectors, setSecret (line 178) onlyOwner with a live owner, and the signer 0x2b25\u20261136 has no code."
  claims: "9c46d18fe21425c52eadfda5f4222018052b5bf55579840a9d465fbabdf29708"
related: []
---

## What happens

BAPGenesis checks an ECDSA signature in _verifyHashSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSecret changes the signer.

## Evidence

- [_verifyHashSignature](https://etherscan.io/address/0xff274e743db86b725d749504cc801e7284781169#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSecret](https://etherscan.io/address/0xff274e743db86b725d749504cc801e7284781169#code) changes the signer; only the owner can call it.
- The signer at the block is [0x2b25…1136](https://etherscan.io/address/0x2b251b59ca7925759b15271143cbdf962b341136), an account without code.

## Reviewer notes

### Mechanism

_verifyHashSignature (contracts/BAPGenesis.sol, line 346) recovers a signer on line 373 and tests it on line 375 against the signer it keeps in storage (secret() returns 0x2b251b59ca7925759b15271143cbdf962b341136). Neither isValidSignature selector is in the code, so that account is never asked. setSecret (contracts/BAPGenesis.sol, line 178) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
