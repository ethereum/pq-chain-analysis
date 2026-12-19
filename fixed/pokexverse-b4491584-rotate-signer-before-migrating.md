---
id: pokexverse-b4491584-rotate-signer-before-migrating
format: 2
title: 'PokeXVerse: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb44915849e5fafad12aa519886ef7e8d84442e56'
  name: PokeXVerse
  code: verified
  code_url: https://etherscan.io/address/0xb44915849e5fafad12aa519886ef7e8d84442e56#code
  copies: 3
  family: 48b27f1547e328f7d22f6a31ef6e47bc
  upgradeable: 'no'
  admin: '0x21c63f2ac8a99b9f00ae53ba17b0f24d834878c6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with changeDummy before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb44915849e5fafad12aa519886ef7e8d84442e56'
  file: PokeXVerse.sol
  line: 1974
  has: return dummy == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), _v, _r,
    _s);
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb44915849e5fafad12aa519886ef7e8d84442e56'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb44915849e5fafad12aa519886ef7e8d84442e56'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb44915849e5fafad12aa519886ef7e8d84442e56'
  file: PokeXVerse.sol
  line: 2054
  has: function changeDummy
  says: changeDummy changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isValidAccessMessage (line 1974) compares ecrecover with stored dummy (slot 0x19 = 0x80e4\u2026080c), no 1271 selector; live EOA owner can call changeDummy (line 2054); presale open"
  claims: "cdbdd3b489ded87071fda7db59af87173f699530fd0dcf70f0b19a1823254663"
related: []
---

## What happens

PokeXVerse checks an ECDSA signature in isValidAccessMessage and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeDummy changes the signer.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0xb44915849e5fafad12aa519886ef7e8d84442e56#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeDummy](https://etherscan.io/address/0xb44915849e5fafad12aa519886ef7e8d84442e56#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

isValidAccessMessage (PokeXVerse.sol, line 1972) recovers a signer on line 1974 and tests it on line 1974 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeDummy (PokeXVerse.sol, line 2054) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
