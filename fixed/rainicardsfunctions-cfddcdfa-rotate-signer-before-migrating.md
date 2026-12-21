---
id: rainicardsfunctions-cfddcdfa-rotate-signer-before-migrating
format: 2
title: 'RainiCardsFunctions: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcfddcdfa89deb80d925c9040e6896ec9f3493d1f'
  name: RainiCardsFunctions
  code: verified
  code_url: https://etherscan.io/address/0xcfddcdfa89deb80d925c9040e6896ec9f3493d1f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifierAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcfddcdfa89deb80d925c9040e6896ec9f3493d1f'
  file: contracts/tokens/RainiCardsFunctions.sol
  line: 205
  has: address signer = ECDSA.recover(_hash.toEthSignedMessageHash(), sig[i]);
  says: openPacks recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcfddcdfa89deb80d925c9040e6896ec9f3493d1f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcfddcdfa89deb80d925c9040e6896ec9f3493d1f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcfddcdfa89deb80d925c9040e6896ec9f3493d1f'
  file: contracts/tokens/RainiCardsFunctions.sol
  line: 190
  has: function setVerifierAddress
  says: setVerifierAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcfddcdfa89deb80d925c9040e6896ec9f3493d1f'
  fn: verifier()(address)
  is: '0xc252ba85fc46bae8392ae605bf1935a19e34f455'
  says: The signer it keeps in storage is 0xc252ba85fc46bae8392ae605bf1935a19e34f455 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc252ba85fc46bae8392ae605bf1935a19e34f455'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: openPacks checks ECDSA.recover against stored verifier (lines 205-206), no 1271 selector, owner setter setVerifierAddress (line 190), verifier 0xc252\u2026f455 has no code"
  claims: "1878dd838968b4c721f0cbd0112d3fda1a88218e0aeb7d22b6dea39c5181dd62"
related: []
---

## What happens

RainiCardsFunctions accepts a call to openPacks only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setVerifierAddress changes the signer.

## Evidence

- [openPacks](https://etherscan.io/address/0xcfddcdfa89deb80d925c9040e6896ec9f3493d1f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifierAddress](https://etherscan.io/address/0xcfddcdfa89deb80d925c9040e6896ec9f3493d1f#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc252…f455](https://etherscan.io/address/0xc252ba85fc46bae8392ae605bf1935a19e34f455), an account without code.

## Reviewer notes

### Mechanism

openPacks (contracts/tokens/RainiCardsFunctions.sol, line 195) recovers a signer on line 205 and tests it on line 205 against the signer it keeps in storage (verifier() returns 0xc252ba85fc46bae8392ae605bf1935a19e34f455). Neither isValidSignature selector is in the code, so that account is never asked. setVerifierAddress (contracts/tokens/RainiCardsFunctions.sol, line 190) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
