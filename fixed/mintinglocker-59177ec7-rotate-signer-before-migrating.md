---
id: mintinglocker-59177ec7-rotate-signer-before-migrating
format: 2
title: 'MintingLocker: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59177ec7ffe34b2dd96c9180d4e66dae661970b6'
  name: MintingLocker
  code: verified
  code_url: https://etherscan.io/address/0x59177ec7ffe34b2dd96c9180d4e66dae661970b6#code
  copies: 2
  family: e1f5f9ced448f3fc13ac8ad95018487d
  upgradeable: 'no'
  admin: '0x11eacfd71937a1ea1b919dc4b5f3fb68da4541f0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a signer's account moves to real code, use addOracleAddress so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x59177ec7ffe34b2dd96c9180d4e66dae661970b6'
  file: contracts/bridge/AbstractLocker.sol
  line: 166
  has: address recoveredAddress = ECDSA.recover(digest, _v, _r, _s);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x59177ec7ffe34b2dd96c9180d4e66dae661970b6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x59177ec7ffe34b2dd96c9180d4e66dae661970b6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x59177ec7ffe34b2dd96c9180d4e66dae661970b6'
  file: contracts/bridge/AbstractLocker.sol
  line: 167
  has: 'require(oracles[recoveredAddress], ''verify: tampered sig'');'
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x59177ec7ffe34b2dd96c9180d4e66dae661970b6'
  file: contracts/bridge/AbstractLocker.sol
  line: 79
  has: function addOracleAddress
  says: addOracleAddress changes who may sign
  for:
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify recovers with ECDSA (AbstractLocker.sol:166) and checks oracles[recovered] (167); no 1271 selector; owner-only addOracleAddress (79) rotates; owner is a live EOA"
  claims: "015d4c0da87cf9b81f3eb2518522f452ab05141ef1a71c14c43eb1e4231e97fc"
related: []
---

## What happens

MintingLocker checks an ECDSA signature in _verify and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addOracleAddress changes who may sign.

## Evidence

- [_verify](https://etherscan.io/address/0x59177ec7ffe34b2dd96c9180d4e66dae661970b6#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addOracleAddress](https://etherscan.io/address/0x59177ec7ffe34b2dd96c9180d4e66dae661970b6#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

_verify (contracts/bridge/AbstractLocker.sol, line 155) recovers a signer on line 166 and tests it on line 167 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addOracleAddress (contracts/bridge/AbstractLocker.sol, line 79) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
