---
id: hunkyheroes-d31bd18e-rotate-signer-before-migrating
format: 2
title: 'HunkyHeroes: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd31bd18ec25abe415a4b238dc196a92c3201d13d'
  name: HunkyHeroes
  code: verified
  code_url: https://etherscan.io/address/0xd31bd18ec25abe415a4b238dc196a92c3201d13d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMsgSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd31bd18ec25abe415a4b238dc196a92c3201d13d'
  file: contracts/HunkyHeroes.sol
  line: 286
  has: address recoveredSigner = ECDSA.recover(ethHash, _sig);
  says: legitSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd31bd18ec25abe415a4b238dc196a92c3201d13d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd31bd18ec25abe415a4b238dc196a92c3201d13d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd31bd18ec25abe415a4b238dc196a92c3201d13d'
  file: contracts/HunkyHeroes.sol
  line: 287
  has: return (recoveredSigner == msgSigner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd31bd18ec25abe415a4b238dc196a92c3201d13d'
  file: contracts/HunkyHeroes.sol
  line: 198
  has: function setMsgSigner
  says: setMsgSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd31bd18ec25abe415a4b238dc196a92c3201d13d'
  fn: msgSigner()(address)
  is: '0x6395d64d6dd3577107c990777e23fea7d43fc7df'
  says: The signer it keeps in storage is 0x6395d64d6dd3577107c990777e23fea7d43fc7df at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x6395d64d6dd3577107c990777e23fea7d43fc7df'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: legitSigner (HunkyHeroes.sol:286-287) ECDSA-recovers against stored msgSigner, no 1271 selectors; setMsgSigner (198) rotates it; signer 0x6395\u2026c7df has no code at the block."
  claims: "81bcd396b878e4e86dc9559344ddabb9040a26384923598c8b2275aa080c2918"
related: []
---

## What happens

HunkyHeroes checks an ECDSA signature in legitSigner and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setMsgSigner changes the signer.

## Evidence

- [legitSigner](https://etherscan.io/address/0xd31bd18ec25abe415a4b238dc196a92c3201d13d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMsgSigner](https://etherscan.io/address/0xd31bd18ec25abe415a4b238dc196a92c3201d13d#code) changes the signer.
- The signer at the block is [0x6395…c7df](https://etherscan.io/address/0x6395d64d6dd3577107c990777e23fea7d43fc7df), an account without code.

## Reviewer notes

### Mechanism

legitSigner (contracts/HunkyHeroes.sol, line 272) recovers a signer on line 286 and tests it on line 287 against the signer it keeps in storage (msgSigner() returns 0x6395d64d6dd3577107c990777e23fea7d43fc7df). Neither isValidSignature selector is in the code, so that account is never asked. setMsgSigner (contracts/HunkyHeroes.sol, line 198) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
