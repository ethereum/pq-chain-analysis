---
id: presale-18178d87-rotate-signer-before-migrating
format: 2
title: 'Presale: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract holds no SOTA at the block. Once it is funded, a KYC signer with real code breaks purchases.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18178d87e6a6db2e97503570f4dddc893eded7b4'
  name: Presale
  code: verified
  code_url: https://etherscan.io/address/0x18178d87e6a6db2e97503570f4dddc893eded7b4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x86b3cbb6c2dd7d1ac63943a365a84d54fbb0a2e2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use adminWhiteList so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x18178d87e6a6db2e97503570f4dddc893eded7b4'
  file: Presale.sol
  line: 1189
  has: address recoverAddress = getRecoveredAddress(signature, prefixedHash);
  says: isKYC recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x18178d87e6a6db2e97503570f4dddc893eded7b4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x18178d87e6a6db2e97503570f4dddc893eded7b4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x18178d87e6a6db2e97503570f4dddc893eded7b4'
  file: Presale.sol
  line: 1190
  has: return whiteListSigner[recoverAddress];
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x18178d87e6a6db2e97503570f4dddc893eded7b4'
  file: Presale.sol
  line: 1181
  has: function adminWhiteList
  says: adminWhiteList changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x18178d87e6a6db2e97503570f4dddc893eded7b4'
  file: 'Presale.sol'
  line: 1114
  has: 'IERC20(sota).transfer(msg.sender, sotaAmount);'
  says: 'buyWithUSDT (and buyWithETH, line 1153) pays SOTA from the contract'
  for: [what, justification, notes]
- id: shut-token
  call: '0x18178d87e6a6db2e97503570f4dddc893eded7b4'
  fn: 'sota()(address)'
  is: '0x0dde6f6e345bfd23f3f419f0dfe04e93143b44fb'
  says: 'the token it pays'
  for: [notes]
- id: shut-flag
  call: '0x0dde6f6e345bfd23f3f419f0dfe04e93143b44fb'
  fn: 'balanceOf(address)(uint256)'
  args: ['0x18178d87e6a6db2e97503570f4dddc893eded7b4']
  is: 0
  says: 'the contract holds no SOTA at the block'
  for: [what, evidence-2, notes]
- id: shut-transfer
  call: '0x0dde6f6e345bfd23f3f419f0dfe04e93143b44fb'
  fn: 'transfer(address,uint256)(bool)'
  args: ['0x0000000000000000000000000000000000000001', 1]
  from: '0x18178d87e6a6db2e97503570f4dddc893eded7b4'
  reverts: true
  says: 'a SOTA transfer from the contract reverts'
  for: [what, notes]
- id: shut-owner
  call: '0x18178d87e6a6db2e97503570f4dddc893eded7b4'
  fn: 'owner()(address)'
  is: '0x86b3cbb6c2dd7d1ac63943a365a84d54fbb0a2e2'
  says: 'the owner can call the setter'
  for: [notes]
- id: shut-owner-code
  code: '0x86b3cbb6c2dd7d1ac63943a365a84d54fbb0a2e2'
  is: empty
  says: 'the owner is an account without code'
  for: [notes]
- id: shut-owner-nonce
  nonce: '0x86b3cbb6c2dd7d1ac63943a365a84d54fbb0a2e2'
  min: 1
  says: 'the owner has sent transactions'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isKYC checks the ecrecover result against whiteListSigner (Presale.sol:1189-1190); no 1271 selector; owner EOA (nonce 20) can rotate via adminWhiteList; not paused"
  claims: "6d8dcb3a6528115c163a551b74cdcfbbf79bd4de24c11c9e4110aeb1cfaec9e5"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sota balanceOf(contract) is 0 and a SOTA transfer from it reverts, so buys revert at lines 1114/1153; funding reopens them"
  claims: "8a08bd09c77fd9f1145940675b16f289a2ca6b1d3fd3c4ea5a3dcc0788340d99"
related: []
---

## What happens

This presale's buyWithUSDT and buyWithETH check a KYC signer's ECDSA signature and are shut at the block: the contract holds no SOTA, so every purchase reverts. Once it is funded, a KYC signer with real code breaks purchases; EIP-7702 delegations still work.

## Evidence

- [isKYC](https://etherscan.io/address/0x18178d87e6a6db2e97503570f4dddc893eded7b4#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [adminWhiteList](https://etherscan.io/address/0x18178d87e6a6db2e97503570f4dddc893eded7b4#code) changes who may sign; the purchases are shut at the block because the contract holds no SOTA.

## Reviewer notes

### Mechanism

isKYC (Presale.sol, line 1186) recovers a signer on line 1189 and tests it on line 1190 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. adminWhiteList (Presale.sol, line 1181) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the contract holds no SOTA, so the transfer at line 1114 (buyWithUSDT) and line 1153 (buyWithETH) reverts for any amount above zero. Anyone, or the owner, an account without code that has sent transactions, can send it SOTA; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#589) states the shut signed path and how it reopens; migration notice and rating stand.
