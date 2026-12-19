---
id: fayresharedcollection721-49e2bf2a-rotate-signer-before-migrating
format: 2
title: 'FayreSharedCollection721: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49e2bf2a26f4559e104648364d97dfff1eb33f75'
  name: FayreSharedCollection721
  code: verified
  code_url: https://etherscan.io/address/0x49e2bf2a26f4559e104648364d97dfff1eb33f75#code
  copies: 1
  upgradeable: 'no'
  admin: '0x240a87d5ff5ebb3e6ba275f1e5293eec60a753a1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setAddressAsValidator so that another key can sign in
  its place.
evidence_level: source
checks:
- id: recover
  source: '0x49e2bf2a26f4559e104648364d97dfff1eb33f75'
  file: contracts/FayreSharedCollection721.sol
  line: 87
  has: if (isValidator[ecrecover(generatedHash, v[i], r[i], s[i])])
  says: multichainClaim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x49e2bf2a26f4559e104648364d97dfff1eb33f75'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x49e2bf2a26f4559e104648364d97dfff1eb33f75'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x49e2bf2a26f4559e104648364d97dfff1eb33f75'
  file: contracts/FayreSharedCollection721.sol
  line: 47
  has: function setAddressAsValidator
  says: setAddressAsValidator changes who may sign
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: multichainClaim (line 87) counts only ecrecover results in isValidator, with no 1271 selector; the owner can rotate validators via setAddressAsValidator (line 47), so this is a PQ-17 notice."
  claims: "8895f6125392e7244776ede73fc044319ad8f502479670b0ff76f93fcbfcce7a"
related: []
---

## What happens

FayreSharedCollection721 accepts a call to multichainClaim only with an ECDSA signature of an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAddressAsValidator changes who may sign.

## Evidence

- [multichainClaim](https://etherscan.io/address/0x49e2bf2a26f4559e104648364d97dfff1eb33f75#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setAddressAsValidator](https://etherscan.io/address/0x49e2bf2a26f4559e104648364d97dfff1eb33f75#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

multichainClaim (contracts/FayreSharedCollection721.sol, line 81) recovers a signer on line 87 and tests it on line 87 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setAddressAsValidator (contracts/FayreSharedCollection721.sol, line 47) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
