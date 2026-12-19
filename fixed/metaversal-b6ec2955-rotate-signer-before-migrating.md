---
id: metaversal-b6ec2955-rotate-signer-before-migrating
format: 2
title: 'Metaversal: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Minting is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6ec295567dd07a25f0f3f806141dcb886300366'
  name: Metaversal
  code: verified
  code_url: https://etherscan.io/address/0xb6ec295567dd07a25f0f3f806141dcb886300366#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6897c2ad5512e273efb57ec6deb96d49cd83ee97'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeVerifyAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb6ec295567dd07a25f0f3f806141dcb886300366'
  file: contracts/Metaversal.sol
  line: 195
  has: require(MetaversalVerification == checkValidData(message, sig), "Invalid data");
  says: mint_metaversal recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb6ec295567dd07a25f0f3f806141dcb886300366'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb6ec295567dd07a25f0f3f806141dcb886300366'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb6ec295567dd07a25f0f3f806141dcb886300366'
  file: contracts/Metaversal.sol
  line: 168
  has: function changeVerifyAddress
  says: changeVerifyAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xb6ec295567dd07a25f0f3f806141dcb886300366'
  file: 'Metaversal.sol'
  line: 200
  has: 'require(mintActive, "Tokens are not mintable");'
  says: 'mint_metaversal reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xb6ec295567dd07a25f0f3f806141dcb886300366'
  fn: 'mintActive()(bool)'
  is: false
  says: 'mintActive at the block: mint_metaversal is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xb6ec295567dd07a25f0f3f806141dcb886300366'
  file: 'Metaversal.sol'
  lines: [172, 173]
  has: 'function changeSaleState() public onlyOwner{ mintActive = !mintActive;'
  says: 'the owner can turn it on with changeSaleState'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xb6ec295567dd07a25f0f3f806141dcb886300366'
  fn: 'owner()(address)'
  is: '0x6897c2ad5512e273efb57ec6deb96d49cd83ee97'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 195 checks ecrecover against the stored signer (slot 0xe holds 0xe07c\u20269e25), with no ERC-1271 path. The live EOA owner can replace it with changeVerifyAddress (line 168)."
  claims: "800b10ee86d73a4e279e133326f00fcb1212ab6fa08e5ffac37496127e33d6d5"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint_metaversal is shut at the block (mintActive() read; Metaversal.sol:200); the owner can reopen it with changeSaleState (line 172); recovery against the signer, no 1271 selector."
  claims: "46b0891dab161613cdbb3ee1c69e668f74fd1c07eb7f4bba539c6f9e695163a5"
related: []
---

## What happens

Metaversal's mint_metaversal checks the stored signer's ECDSA signature, and at the block mint_metaversal is shut: minting is off. The owner can turn it on; then a signer that takes real code breaks mint_metaversal. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint_metaversal](https://etherscan.io/address/0xb6ec295567dd07a25f0f3f806141dcb886300366#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeVerifyAddress](https://etherscan.io/address/0xb6ec295567dd07a25f0f3f806141dcb886300366#code) changes the signer; only the owner can call it.
- At the block minting is off; the owner can turn it on with [changeSaleState](https://etherscan.io/address/0xb6ec295567dd07a25f0f3f806141dcb886300366#code).

## Reviewer notes

### Mechanism

mint_metaversal (contracts/Metaversal.sol, line 186) recovers a signer on line 195 and tests it on line 195 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeVerifyAddress (contracts/Metaversal.sol, line 168) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintActive() is false, so mint_metaversal reverts at line 200. The owner, an account without code that has sent transactions, can turn it on with changeSaleState (line 172); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
