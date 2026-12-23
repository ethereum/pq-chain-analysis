---
id: drpunksnft-4beea4b4-rotate-signer-before-migrating
format: 2
title: 'DrPunksNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4beea4b46f271a2d904ccccd683ed97916fef4d2'
  name: DrPunksNFT
  code: verified
  code_url: https://etherscan.io/address/0x4beea4b46f271a2d904ccccd683ed97916fef4d2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ddf879631ca6a084f89c6e11f2977e8627fcd6f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4beea4b46f271a2d904ccccd683ed97916fef4d2'
  file: drpunks.sol
  line: 47
  has: recoverSigner(signature) == signer,
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4beea4b46f271a2d904ccccd683ed97916fef4d2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4beea4b46f271a2d904ccccd683ed97916fef4d2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4beea4b46f271a2d904ccccd683ed97916fef4d2'
  file: drpunks.sol
  line: 84
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4beea4b46f271a2d904ccccd683ed97916fef4d2'
  fn: signer()(address)
  is: '0x7610eb8def4b965ba29ca954b2f99bc6bc69e3c7'
  says: The signer it keeps in storage is 0x7610eb8def4b965ba29ca954b2f99bc6bc69e3c7 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7610eb8def4b965ba29ca954b2f99bc6bc69e3c7'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x4beea4b46f271a2d904ccccd683ed97916fef4d2'
  file: 'drpunks.sol'
  lines: [41, 43]
  has: 'require( block.timestamp >= drPunksListStartTime && block.timestamp < drPunksListEndTime,'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x4beea4b46f271a2d904ccccd683ed97916fef4d2'
  fn: 'drPunksListEndTime()(uint32)'
  is: 1682877000
  says: 'drPunksListEndTime at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x4beea4b46f271a2d904ccccd683ed97916fef4d2'
  file: 'drpunks.sol'
  lines: [96, 101]
  has: 'function setPresale( uint32 drPunksListStart, uint32 drPunksListEnd ) external onlyOwner { drPunksListStartTime = drPunksListStart; drPunksListEndTime = drPunksListEnd;'
  says: 'the owner can set a new window with setPresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x4beea4b46f271a2d904ccccd683ed97916fef4d2'
  fn: 'owner()(address)'
  is: '0x7ddf879631ca6a084f89c6e11f2977e8627fcd6f'
  says: 'the owner is an EIP-7702 delegated account'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: presaleMint compares recoverSigner to stored signer (drpunks.sol:47), no 1271 selector, owner-only setSigner (line 84), and signer 0x7610\u2026e3c7 has no code at the block."
  claims: "846ffbc8056d2369dfa42f50c7794f1673cdcee71cbc7d2001a7eabfad840ce6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (drPunksListEndTime() read; drpunks.sol:41); the owner can reopen it with setPresale (line 96); recovery against the signer, no 1271 selector."
  claims: "5255d9de03e9f650b3919ecb749bdd9a7fd92a07aed5aec8f8dc5eda90462110"
related: []
---

## What happens

DrPunksNFT's presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: the presale window ended in April 2023. The owner can set a new window; then a signer that takes real code breaks presaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [presaleMint](https://etherscan.io/address/0x4beea4b46f271a2d904ccccd683ed97916fef4d2#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPresale](https://etherscan.io/address/0x4beea4b46f271a2d904ccccd683ed97916fef4d2#code) change the signer and reopen presaleMint, which is shut at the block.
- The signer at the block is [0x7610…e3c7](https://etherscan.io/address/0x7610eb8def4b965ba29ca954b2f99bc6bc69e3c7), an account without code.

## Reviewer notes

### Mechanism

presaleMint (drpunks.sol, line 37) recovers a signer on line 47 and tests it on line 47 against the signer it keeps in storage (signer() returns 0x7610eb8def4b965ba29ca954b2f99bc6bc69e3c7). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (drpunks.sol, line 84) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: drPunksListEndTime() is 1682877000 (April 2023), so presaleMint reverts at line 41. The owner, a key-held account with an EIP-7702 delegation that has sent transactions, can set a new window with setPresale (line 96); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
