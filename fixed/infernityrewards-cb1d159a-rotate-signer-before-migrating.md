---
id: infernityrewards-cb1d159a-rotate-signer-before-migrating
format: 2
title: 'InfernityRewards: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb1d159a49d12775a38b27ed6bf64481f26318cb'
  name: InfernityRewards
  code: verified
  code_url: https://etherscan.io/address/0xcb1d159a49d12775a38b27ed6bf64481f26318cb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x17f09412466069ca13f479a3ec62b65433e00dd9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcb1d159a49d12775a38b27ed6bf64481f26318cb'
  file: InfernityRewards.sol
  line: 1411
  has: require(keccak256(abi.encode(msg.sender, id, maxMints)).toEthSignedMessageHash().recover(signature) == signer,
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcb1d159a49d12775a38b27ed6bf64481f26318cb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcb1d159a49d12775a38b27ed6bf64481f26318cb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcb1d159a49d12775a38b27ed6bf64481f26318cb'
  file: InfernityRewards.sol
  line: 1446
  has: function changeSigner
  says: changeSigner changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (line 1411) compares ECDSA recover with stored signer and has no 1271 selector; owner-only changeSigner (line 1446) can rotate it, and the owner is a live account with no code."
  claims: "43938b2ce4cf85ed07a8f4df44e06de189cd8e92f68b09cf91c6e4a10d55e9c0"
related: []
---

## What happens

InfernityRewards accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeSigner changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0xcb1d159a49d12775a38b27ed6bf64481f26318cb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0xcb1d159a49d12775a38b27ed6bf64481f26318cb#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

mint (InfernityRewards.sol, line 1399) recovers a signer on line 1411 and tests it on line 1411 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (InfernityRewards.sol, line 1446) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
