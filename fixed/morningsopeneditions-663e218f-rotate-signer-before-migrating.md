---
id: morningsopeneditions-663e218f-rotate-signer-before-migrating
format: 2
title: 'MorningsOpenEditions: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Signed collecting is shut: signed edition 3 ended in 2023. The owner can reopen or add one; a coded signer breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x663e218f49edffdb838131f1f2fda255f593206d'
  name: MorningsOpenEditions
  code: verified
  code_url: https://etherscan.io/address/0x663e218f49edffdb838131f1f2fda255f593206d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Before a signer's account moves to real code, use setSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x663e218f49edffdb838131f1f2fda255f593206d'
  file: packages/contracts/src/ERC1155Base.sol
  line: 199
  has: address addr = ECDSA.recover(digest, data.signature);
  says: _verifyMintSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x663e218f49edffdb838131f1f2fda255f593206d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x663e218f49edffdb838131f1f2fda255f593206d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x663e218f49edffdb838131f1f2fda255f593206d'
  file: packages/contracts/src/ERC1155Base.sol
  line: 200
  has: return approvedSigners[addr] && addr != address(0);
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x663e218f49edffdb838131f1f2fda255f593206d'
  file: packages/contracts/src/ERC1155Base.sol
  line: 214
  has: function setSigner
  says: setSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sig-condition
  source: '0x663e218f49edffdb838131f1f2fda255f593206d'
  file: packages/contracts/src/MorningsOpenEditions.sol
  lines:
  - 188
  - 190
  has: if ( tokenData.requiresSig && !_verifyMintSignature(id, amount_guttys, amount_founts, to, signature)
  says: the signature is checked only for editions that require one
  for:
  - what
  - evidence-1
  - notes
- id: window-condition
  source: '0x663e218f49edffdb838131f1f2fda255f593206d'
  file: packages/contracts/src/MorningsOpenEditions.sol
  line: 225
  has: if (tokenData.endTime > 0 && block.timestamp > tokenData.endTime) revert OpenEditionEnded();
  says: collecting reverts after the edition's end time
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: edition-3-sig
  call: '0x663e218f49edffdb838131f1f2fda255f593206d'
  fn: tokenRequiresOffChainSignatureToMint(uint256)(bool)
  args:
  - 3
  is: true
  says: edition 3 requires a signature
  for:
  - what
  - notes
- id: edition-3-end
  call: '0x663e218f49edffdb838131f1f2fda255f593206d'
  fn: tokenEndTime(uint256)(uint256)
  args:
  - 3
  is: 1690909200
  says: edition 3 ended at 1690909200, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: edition-4-unset
  call: '0x663e218f49edffdb838131f1f2fda255f593206d'
  fn: tokenStartTime(uint256)(uint256)
  args:
  - 4
  is: 0
  says: edition 4 is not set (start 0)
  for:
  - what
  - notes
- id: window-setter
  source: '0x663e218f49edffdb838131f1f2fda255f593206d'
  file: packages/contracts/src/MorningsOpenEditions.sol
  lines:
  - 340
  - 344
  has: function setTokenSaleTimes( uint256 id, uint32 startTime, uint32 endTime ) external onlyOwnerOrAdmin {
  says: the owner or an admin can move an edition's sale times
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: add-edition
  source: '0x663e218f49edffdb838131f1f2fda255f593206d'
  file: packages/contracts/src/MorningsOpenEditions.sol
  line: 292
  has: function addTokenForSale(
  says: an edition can be added
  for:
  - evidence-2
  - notes
- id: owner
  call: '0x663e218f49edffdb838131f1f2fda255f593206d'
  fn: owner()(address)
  is: '0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d'
  min: 1
  says: the owner's account has sent transactions, so it can set new sale times
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Every claim settled: ECDSA.recover vs approvedSigners (ERC1155Base.sol:199-200), setSigner rotates the key, edition 3 ended 1690909200, owner live can reopen; PQ-17 fits, no duplicate filed."
  claims: "971c9b1751d4228d34e8b7bbae55ff27384a3b97a2208f8948e039cb0a61c02d"
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Every claim settled: ECDSA.recover checked against approvedSigners (ERC1155Base.sol:199-200), setSigner rotates the key, edition 3 signed and ended 1690909200, live owner can reopen; PQ-17 fits"
  claims: "35013aec6c7add85535a65be96a604124cb5c8d55e66cc05e489cedb8fba96c8"
related: []
---

## What happens

MorningsOpenEditions checks an approved signer's ECDSA signature to collect editions that require one, but edition 3, which requires one, ended in 2023. The owner or an admin can set new sale times or add an edition; then a signer with real code breaks collecting. EIP-7702 delegations still work.

## Evidence

- [collectEdition](https://etherscan.io/address/0x663e218f49edffdb838131f1f2fda255f593206d#code) checks the signature only for editions that require one, and reverts after the edition's end time.
- [setTokenSaleTimes and addTokenForSale](https://etherscan.io/address/0x663e218f49edffdb838131f1f2fda255f593206d#code) reopen or add an edition; the owner and admins can call them.
- Signed edition 3 ended at 1690909200; the owner is [0x3b1b…0d4d](https://etherscan.io/address/0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d), an account without code.

## Reviewer notes

### Mechanism

_verifyMintSignature (packages/contracts/src/ERC1155Base.sol, line 168) recovers a signer on line 199 and tests it on line 200 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (packages/contracts/src/ERC1155Base.sol, line 214) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: collectEdition verifies the signature only when the edition requires one (lines 188-190), and _collectEdition reverts after the edition's endTime (line 225). Edition 3 requires a signature and ended at 1690909200; edition 4 is unset. The owner, an account without code that has sent transactions, or an admin can move the times with setTokenSaleTimes (line 340) or add an edition with addTokenForSale (line 292); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#508) states the ended signed edition and the owner's way to reopen it; migration notice and rating stand.
