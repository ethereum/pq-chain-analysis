---
id: degencryptas-bc32871f-rotate-signer-before-migrating
format: 2
title: 'degENCRYPTAS: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The holder mint window has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc32871f31f6dd09cb5d6dff93c1300fa546b736'
  name: degENCRYPTAS
  code: verified
  code_url: https://etherscan.io/address/0xbc32871f31f6dd09cb5d6dff93c1300fa546b736#code
  copies: 1
  upgradeable: 'no'
  admin: '0x19461698453e26b98cee5b984e1a86e13c0f68be'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateConfig before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbc32871f31f6dd09cb5d6dff93c1300fa546b736'
  file: contracts/degENCRYPTAS.sol
  line: 171
  has: address signer = digest.recover(signature);
  says: holderMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbc32871f31f6dd09cb5d6dff93c1300fa546b736'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbc32871f31f6dd09cb5d6dff93c1300fa546b736'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xbc32871f31f6dd09cb5d6dff93c1300fa546b736'
  file: contracts/degENCRYPTAS.sol
  line: 173
  has: if (signer != mintSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xbc32871f31f6dd09cb5d6dff93c1300fa546b736'
  file: contracts/degENCRYPTAS.sol
  line: 121
  has: function updateConfig
  says: updateConfig changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbc32871f31f6dd09cb5d6dff93c1300fa546b736'
  fn: mintSigner()(address)
  is: '0x44c1948a80dfbbb465885e11357292f6b35b132e'
  says: The signer it keeps in storage is 0x44c1948a80dfbbb465885e11357292f6b35b132e at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x44c1948a80dfbbb465885e11357292f6b35b132e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xbc32871f31f6dd09cb5d6dff93c1300fa546b736'
  file: 'degENCRYPTAS.sol'
  lines: [177, 178]
  has: 'if (block.timestamp < mintConfig.holderMintStartTime || block.timestamp > mintConfig.publicMintStartTime) revert MintNotActive();'
  says: 'holderMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xbc32871f31f6dd09cb5d6dff93c1300fa546b736'
  fn: 'mintConfig()(uint8,uint32,uint32,uint88,uint88)'
  is: [0, 1698415200, 1698501600, 16900000000000000, 550000000000000]
  says: 'mintConfig at the block: holderMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xbc32871f31f6dd09cb5d6dff93c1300fa546b736'
  file: 'degENCRYPTAS.sol'
  lines: [121, 122]
  has: 'function updateConfig(bytes32 config, bytes calldata value) external onlyOwner {'
  says: 'the owner can set new times with updateConfig'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xbc32871f31f6dd09cb5d6dff93c1300fa546b736'
  fn: 'owner()(address)'
  is: '0x19461698453e26b98cee5b984e1a86e13c0f68be'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-unlocked
  call: '0xbc32871f31f6dd09cb5d6dff93c1300fa546b736'
  data: '0x9bb45355705f7374617274000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000713fb300'
  from: '0x19461698453e26b98cee5b984e1a86e13c0f68be'
  is: '0x'
  says: 'an update of the public mint time from the owner succeeds, so it is not locked'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: holderMint is shut at the block (mintConfig() read; degENCRYPTAS.sol:177); the owner can reopen it with updateConfig (line 121); recovery against the signer, no 1271 selector."
  claims: "b0babf7c39e1f83f5c053b31702b03ef41da5dcb9c5a7d4ef7ab28a6b1e4239e"
related: []
---

## What happens

degENCRYPTAS's holderMint checks the stored signer's ECDSA signature and is shut at the block: the holder mint window ended in October 2023. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [holderMint](https://etherscan.io/address/0xbc32871f31f6dd09cb5d6dff93c1300fa546b736#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateConfig and updateConfig](https://etherscan.io/address/0xbc32871f31f6dd09cb5d6dff93c1300fa546b736#code) change the signer and reopen holderMint, which is shut at the block.
- The signer at the block is [0x44c1…132e](https://etherscan.io/address/0x44c1948a80dfbbb465885e11357292f6b35b132e), an account without code.

## Reviewer notes

### Mechanism

holderMint (contracts/degENCRYPTAS.sol, line 164) recovers a signer on line 171 and tests it on line 173 against the signer it keeps in storage (mintSigner() returns 0x44c1948a80dfbbb465885e11357292f6b35b132e). Neither isValidSignature selector is in the code, so that account is never asked. updateConfig (contracts/degENCRYPTAS.sol, line 121) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintConfig() puts the public mint, which ends the holder window, at 1698501600 (October 2023), so holderMint reverts at line 177. The owner, an account without code that has sent transactions, can set new times with updateConfig (line 121); an eth_call from the owner setting p_start succeeds, so the key is not locked and the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
