---
id: rainicardsfunctions-1f5c1a6b-rotate-signer-before-migrating
format: 2
title: 'RainiCardsFunctions: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Pack opening is shut: the packs contract is 0x…dEaD. If an admin sets one, a verifier with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f5c1a6b9e14bb500f1b273a86c2efd367c483c6'
  name: RainiCardsFunctions
  code: verified
  code_url: https://etherscan.io/address/0x1f5c1a6b9e14bb500f1b273a86c2efd367c483c6#code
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
  source: '0x1f5c1a6b9e14bb500f1b273a86c2efd367c483c6'
  file: contracts/tokens/RainiCardsFunctions.sol
  line: 205
  has: address signer = ECDSA.recover(_hash.toEthSignedMessageHash(), sig[i]);
  says: openPacks recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1f5c1a6b9e14bb500f1b273a86c2efd367c483c6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1f5c1a6b9e14bb500f1b273a86c2efd367c483c6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1f5c1a6b9e14bb500f1b273a86c2efd367c483c6'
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
  call: '0x1f5c1a6b9e14bb500f1b273a86c2efd367c483c6'
  fn: verifier()(address)
  is: '0x82f9d5fe6c46990f3c2536e83b2b4e1c0a91f27f'
  says: The signer it keeps in storage is 0x82f9d5fe6c46990f3c2536e83b2b4e1c0a91f27f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x82f9d5fe6c46990f3c2536e83b2b4e1c0a91f27f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x1f5c1a6b9e14bb500f1b273a86c2efd367c483c6'
  file: '/contracts/tokens/RainiCardsFunctions.sol'
  line: 199
  has: 'require (packsContact.ownerOf(_packId[i]) == address(_msgSender()), ''not the owner'');'
  says: 'openPacks asks the packs contract who owns each pack'
  for: [what, justification, notes]
- id: shut-flag
  storage: '0x1f5c1a6b9e14bb500f1b273a86c2efd367c483c6'
  slot: 11
  is: '0x000000000000000000000000000000000000000000000000000000000000dead'
  says: 'packsContact (slot 11) is 0x…dEaD at the block'
  for: [what, evidence-2, notes]
- id: shut-dead
  code: '0x000000000000000000000000000000000000dead'
  is: empty
  says: '0x…dEaD has no code, so the ownerOf call reverts'
  for: [what, notes]
- id: shut-setter
  source: '0x1f5c1a6b9e14bb500f1b273a86c2efd367c483c6'
  file: '/contracts/tokens/RainiCardsFunctions.sol'
  lines: [143, 145]
  has: 'function setPacksContract(address _packsContact) external onlyOwner { packsContact = IRainiCardPacks(_packsContact);'
  says: 'an admin can set a packs contract'
  for: [what, evidence-2, notes]
- id: shut-admin-rule
  source: '0x1f5c1a6b9e14bb500f1b273a86c2efd367c483c6'
  file: '/contracts/tokens/RainiCardsFunctions.sol'
  lines: [112, 113]
  has: 'modifier onlyOwner() { require(hasRole(DEFAULT_ADMIN_ROLE, _msgSender()));'
  says: 'onlyOwner means DEFAULT_ADMIN_ROLE'
  for: [notes]
- id: shut-admin
  call: '0x1f5c1a6b9e14bb500f1b273a86c2efd367c483c6'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x7c0d783424fe9f7e5a6e82fb5ea5544cc99ad557']
  is: true
  says: 'this account holds DEFAULT_ADMIN_ROLE'
  for: [what, evidence-2, notes]
- id: shut-admin-code
  code: '0x7c0d783424fe9f7e5a6e82fb5ea5544cc99ad557'
  is: empty
  says: 'the admin is an account without code'
  for: [notes]
- id: shut-admin-nonce
  nonce: '0x7c0d783424fe9f7e5a6e82fb5ea5544cc99ad557'
  min: 1
  says: 'the admin has sent transactions'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: openPacks line 205-206 requires ECDSA.recover == stored verifier with no 1271 path; setVerifierAddress (line 190, onlyOwner) replaces it; verifier 0x82f9\u2026f27f has no code."
  claims: "fbfbf2efc3f83b1888009a47396c16125fba2104b7ae2df6a861364d6dcbaf87"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: packsContact (slot 11) is 0xdead with no code, so ownerOf at line 199 reverts; setPacksContract needs DEFAULT_ADMIN_ROLE, held by a codeless account"
  claims: "b10694f0702da29c90865337469b86c02a9140e1ff35c6c27a5e81e872664dfe"
related: []
---

## What happens

RainiCardsFunctions's openPacks checks the verifier's ECDSA signature and is shut at the block: its packs contract is set to 0x…dEaD, so the ownership check reverts. If an admin sets a packs contract, a verifier with real code breaks pack opening; EIP-7702 delegations still work.

## Evidence

- [openPacks](https://etherscan.io/address/0x1f5c1a6b9e14bb500f1b273a86c2efd367c483c6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifierAddress and setPacksContract](https://etherscan.io/address/0x1f5c1a6b9e14bb500f1b273a86c2efd367c483c6#code) change the verifier and reopen openPacks, which is shut at the block.
- The signer at the block is [0x82f9…f27f](https://etherscan.io/address/0x82f9d5fe6c46990f3c2536e83b2b4e1c0a91f27f), an account without code.

## Reviewer notes

### Mechanism

openPacks (contracts/tokens/RainiCardsFunctions.sol, line 195) recovers a signer on line 205 and tests it on line 205 against the signer it keeps in storage (verifier() returns 0x82f9d5fe6c46990f3c2536e83b2b4e1c0a91f27f). Neither isValidSignature selector is in the code, so that account is never asked. setVerifierAddress (contracts/tokens/RainiCardsFunctions.sol, line 190) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: packsContact is 0x…dEaD, which has no code, so openPacks reverts at line 199. A DEFAULT_ADMIN_ROLE holder, 0x7c0d…d557, an account without code that has sent transactions, can set one with setPacksContract (line 143); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#589) states the shut signed path and how it reopens; migration notice and rating stand.
