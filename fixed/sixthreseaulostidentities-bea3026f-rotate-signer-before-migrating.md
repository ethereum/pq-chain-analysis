---
id: sixthreseaulostidentities-bea3026f-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signed sales are off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbea3026f13a9d944f87fea6be910e23a2e0fcc58'
  name: SixthReseauLostIdentities
  code: verified
  code_url: https://etherscan.io/address/0xbea3026f13a9d944f87fea6be910e23a2e0fcc58#code
  copies: 1
  upgradeable: 'no'
  admin: '0x48b858899ab554ec433f3d8c15ef7447afbf2e5a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbea3026f13a9d944f87fea6be910e23a2e0fcc58'
  file: contracts/SixthReseauLostIdentities.sol
  line: 106
  has: return messageHash.recover(_signature) == _signer;
  says: isAllowedToMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbea3026f13a9d944f87fea6be910e23a2e0fcc58'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbea3026f13a9d944f87fea6be910e23a2e0fcc58'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbea3026f13a9d944f87fea6be910e23a2e0fcc58'
  file: contracts/SixthReseauLostIdentities.sol
  line: 297
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x00ec891371bbd69d4cc75f6a55dcd9792a6f0be6'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xbea3026f13a9d944f87fea6be910e23a2e0fcc58'
  file: 'SixthReseauLostIdentities.sol'
  line: 110
  has: 'require(isPrioritySale, "SixthReseau: Lost Identities: Priority Minting didn''t start yet!");'
  says: 'mintPriority reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xbea3026f13a9d944f87fea6be910e23a2e0fcc58'
  fn: 'isPrioritySale()(bool)'
  is: false
  says: 'isPrioritySale at the block: mintPriority is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xbea3026f13a9d944f87fea6be910e23a2e0fcc58'
  file: 'SixthReseauLostIdentities.sol'
  lines: [281, 282]
  has: 'function togglePrioritySale() external onlyOwner { isPrioritySale = !isPrioritySale;'
  says: 'the owner can turn one on with togglePrioritySale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xbea3026f13a9d944f87fea6be910e23a2e0fcc58'
  fn: 'owner()(address)'
  is: '0x48b858899ab554ec433f3d8c15ef7447afbf2e5a'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0xbea3026f13a9d944f87fea6be910e23a2e0fcc58'
  file: 'SixthReseauLostIdentities.sol'
  line: 139
  has: 'require(isWhitelistSale, "SixthReseau: Lost Identities: Whitelist Minting didn''t start yet!");'
  says: 'mintWhitelist, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-1-flag
  call: '0xbea3026f13a9d944f87fea6be910e23a2e0fcc58'
  fn: 'isWhitelistSale()(bool)'
  is: false
  says: 'the switch mintWhitelist needs is off at the block'
  for: [what, notes]
- id: shut-also-1-setter
  source: '0xbea3026f13a9d944f87fea6be910e23a2e0fcc58'
  file: 'SixthReseauLostIdentities.sol'
  lines: [285, 286]
  has: 'function toggleWhitelistSale() external onlyOwner { isWhitelistSale = !isWhitelistSale;'
  says: 'the owner can reopen mintWhitelist'
  for: [what, notes]
- id: shut-also-2
  source: '0xbea3026f13a9d944f87fea6be910e23a2e0fcc58'
  file: 'SixthReseauLostIdentities.sol'
  line: 154
  has: 'require(isReserveSale, "SixthReseau: Lost Identities: Reserve Minting didn''t start yet!");'
  says: 'mintReserve, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-2-flag
  call: '0xbea3026f13a9d944f87fea6be910e23a2e0fcc58'
  fn: 'isReserveSale()(bool)'
  is: false
  says: 'the switch mintReserve needs is off at the block'
  for: [what, notes]
- id: shut-also-2-setter
  source: '0xbea3026f13a9d944f87fea6be910e23a2e0fcc58'
  file: 'SixthReseauLostIdentities.sol'
  lines: [289, 290]
  has: 'function toggleReserveSale() external onlyOwner { isReserveSale = !isReserveSale;'
  says: 'the owner can reopen mintReserve'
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
  note: "tools/verify_card.py, another model, from --prepare: mintPriority is shut at the block (isPrioritySale() read; SixthReseauLostIdentities.sol:110); the owner can reopen it with togglePrioritySale (line 281); recovery against the signer, no 1271 selector."
  claims: "9b1c1981d5f357c6266dc2d56702ab287b0737231a8f8cba7233a587cdffb75a"
related: []
---

## What happens

SixthReseauLostIdentities's mintPriority checks the stored signer's ECDSA signature, and at the block mintPriority is shut: the priority, whitelist and reserve sales are off. The owner can turn one on; then a signer that takes real code breaks mintPriority. The signer can be replaced first.

## Evidence

- [isAllowedToMint](https://etherscan.io/address/0xbea3026f13a9d944f87fea6be910e23a2e0fcc58#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and togglePrioritySale](https://etherscan.io/address/0xbea3026f13a9d944f87fea6be910e23a2e0fcc58#code) change the signer and reopen mintPriority, which is shut at the block.
- The address recovered in its latest signature check on record is [0x00ec…0be6](https://etherscan.io/address/0x00ec891371bbd69d4cc75f6a55dcd9792a6f0be6), an account without code.

## Reviewer notes

### Mechanism

isAllowedToMint (contracts/SixthReseauLostIdentities.sol, line 96) recovers a signer on line 106 and tests it on line 106 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/SixthReseauLostIdentities.sol, line 297) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPrioritySale(), isWhitelistSale() and isReserveSale() are false, so mintPriority, mintWhitelist and mintReserve revert at lines 110, 139 and 154. The owner, an account without code that has sent transactions, can turn each on with its toggle (lines 281, 285, 289); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
