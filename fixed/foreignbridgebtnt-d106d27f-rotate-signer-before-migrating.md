---
id: foreignbridgebtnt-d106d27f-rotate-signer-before-migrating
format: 2
title: 'ForeignBridgeBTNT: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  name: ForeignBridgeBTNT
  code: verified
  code_url: https://etherscan.io/address/0xd106d27f3c7ffbc9bb01f22517f6115e3893933a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb00e51a4c1caee5749aabd76cdcd3b07b77a2223'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use addAuthority so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  file: contracts/ForeignBridgeBTNT.sol
  line: 41
  has: require(isAuthority[recoverSigner(authorityMessage, authoritySignature)] == true, "WRONG_AUTHORITY_SIGNATURE")
  says: promiseUnlocking recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  file: contracts/ForeignBridgeBTNT.sol
  line: 48
  has: function addAuthority
  says: addAuthority changes who may sign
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 41 checks the ecrecover result against the stored isAuthority list, and there is no isValidSignature selector; the live EOA owner (0xb00e\u2026, no code) can change signers through addAuthority (line 48)."
  claims: "8f40e3f9cedb74d8f39a1fa325840158711aa0f2ac2ed0b7636477e9e15deff2"
related: []
---

## What happens

ForeignBridgeBTNT accepts a call to promiseUnlocking only with an ECDSA signature of an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addAuthority changes who may sign.

## Evidence

- [promiseUnlocking](https://etherscan.io/address/0xd106d27f3c7ffbc9bb01f22517f6115e3893933a#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addAuthority](https://etherscan.io/address/0xd106d27f3c7ffbc9bb01f22517f6115e3893933a#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

promiseUnlocking (contracts/ForeignBridgeBTNT.sol, line 36) recovers a signer on line 41 and tests it on line 41 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addAuthority (contracts/ForeignBridgeBTNT.sol, line 48) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
