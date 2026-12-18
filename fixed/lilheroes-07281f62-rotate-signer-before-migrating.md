---
id: lilheroes-07281f62-rotate-signer-before-migrating
format: 2
title: 'LilHeroes: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The private mint is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07281f62a229f1089e3911ed1427eeabea592e9b'
  name: LilHeroes
  code: verified
  code_url: https://etherscan.io/address/0x07281f62a229f1089e3911ed1427eeabea592e9b#code
  copies: 2
  family: bbb954e4b953868ed6b726e0931ed33a
  upgradeable: 'no'
  admin: '0x93a89ffef903da0401e715514d2e9367953423ac'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWalletSignature before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x07281f62a229f1089e3911ed1427eeabea592e9b'
  file: LilHeroes.sol
  line: 1555
  has: return (__walletSignature == address(ecrecover(senderHash, v, r, s)));
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x07281f62a229f1089e3911ed1427eeabea592e9b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x07281f62a229f1089e3911ed1427eeabea592e9b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x07281f62a229f1089e3911ed1427eeabea592e9b'
  file: LilHeroes.sol
  line: 1399
  has: function setWalletSignature
  says: setWalletSignature changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x07281f62a229f1089e3911ed1427eeabea592e9b'
  file: 'LilHeroes.sol'
  line: 1445
  has: 'require(privateIsActive == true, "minting not activated");'
  says: 'mintPrivate reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x07281f62a229f1089e3911ed1427eeabea592e9b'
  fn: 'privateIsActive()(bool)'
  is: false
  says: 'privateIsActive at the block: mintPrivate is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x07281f62a229f1089e3911ed1427eeabea592e9b'
  file: 'LilHeroes.sol'
  lines: [1359, 1363]
  has: 'function setIsActive(uint256 _type, bool _isActive) external onlyOwner {'
  says: 'the owner can turn it on with setIsActive'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x07281f62a229f1089e3911ed1427eeabea592e9b'
  fn: 'owner()(address)'
  is: '0x93a89ffef903da0401e715514d2e9367953423ac'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-also-1
  source: '0x07281f62a229f1089e3911ed1427eeabea592e9b'
  file: 'LilHeroes.sol'
  line: 1468
  has: 'require(whitelistIsActive == true, "minting not activated");'
  says: 'mintWhitelist, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-1-flag
  call: '0x07281f62a229f1089e3911ed1427eeabea592e9b'
  fn: 'whitelistIsActive()(bool)'
  is: false
  says: 'the switch mintWhitelist needs is off at the block'
  for: [what, notes]
- id: shut-also-2
  source: '0x07281f62a229f1089e3911ed1427eeabea592e9b'
  file: 'LilHeroes.sol'
  line: 1491
  has: 'require(raffleIsActive == true, "minting not activated");'
  says: 'mintRaffle, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-2-flag
  call: '0x07281f62a229f1089e3911ed1427eeabea592e9b'
  fn: 'raffleIsActive()(bool)'
  is: false
  says: 'the switch mintRaffle needs is off at the block'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPrivate is shut at the block (privateIsActive() read; LilHeroes.sol:1445); the owner can reopen it with setIsActive (line 1359); recovery against the signer, no 1271 selector."
  claims: "ec9898ce70cf59b82fe03dc2faef811b736dd86701e9b10e1ba0117d33c72934"
related: []
---

## What happens

LilHeroes's mintPrivate checks the stored signer's ECDSA signature, and at the block mintPrivate is shut: the private mint is off. The owner can turn it on; then a signer that takes real code breaks mintPrivate. The signer can be replaced first.

## Evidence

- [verify](https://etherscan.io/address/0x07281f62a229f1089e3911ed1427eeabea592e9b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWalletSignature](https://etherscan.io/address/0x07281f62a229f1089e3911ed1427eeabea592e9b#code) changes the signer; only the owner can call it.
- At the block the private mint is off; the owner can turn it on with [setIsActive](https://etherscan.io/address/0x07281f62a229f1089e3911ed1427eeabea592e9b#code).

## Reviewer notes

### Mechanism

verify (LilHeroes.sol, line 1547) recovers a signer on line 1555 and tests it on line 1555 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWalletSignature (LilHeroes.sol, line 1399) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: privateIsActive() is false at the block, so mintPrivate reverts (line 1445). The owner, an account without code that has sent transactions, can turn it on with setIsActive (line 1359); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
