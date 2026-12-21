---
id: mercedesonchaintransfer-9465e023-rotate-signer-before-migrating
format: 2
title: 'MercedesOnchainTransfer: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale ended in November 2024. If the owner sets a new end date, a signer with real code breaks signed purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9465e023c15052ff6ef4ed3b08627a92d5e6b253'
  name: MercedesOnchainTransfer
  code: verified
  code_url: https://etherscan.io/address/0x9465e023c15052ff6ef4ed3b08627a92d5e6b253#code
  copies: 1
  upgradeable: 'no'
  admin: '0xda13c84aaa609d760b2fa13e1cd19fada078e635'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use approveAdmin so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x9465e023c15052ff6ef4ed3b08627a92d5e6b253'
  file: contracts/mojito/onchain/MercedesOnchainTransfer.sol
  line: 199
  has: address signer = getlistingSigner(list);
  says: buy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9465e023c15052ff6ef4ed3b08627a92d5e6b253'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9465e023c15052ff6ef4ed3b08627a92d5e6b253'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9465e023c15052ff6ef4ed3b08627a92d5e6b253'
  file: contracts/mojito/onchain/MercedesOnchainTransfer.sol
  line: 201
  has: require(isAdmin(signer), "Signature invalid or signer is not an admin");
  says: the recovered address must be an address in the signer set it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9465e023c15052ff6ef4ed3b08627a92d5e6b253'
  file: contracts/manifold/libraries-solidity/access/AdminControlUpgradeable.sol
  line: 67
  has: function approveAdmin
  says: approveAdmin changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x9465e023c15052ff6ef4ed3b08627a92d5e6b253'
  file: 'contracts/mojito/onchain/MercedesOnchainTransfer.sol'
  lines:
  - 182
  - 185
  has: 'listing.endDate == 0 || listing.endDate >= block.timestamp,'
  says: 'buy, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x9465e023c15052ff6ef4ed3b08627a92d5e6b253'
  fn: 'listing()(uint64,uint64,address,uint64,uint64,uint64,uint8,uint256,(address,address,uint16),bool,address)'
  is:
  - 1
  - 50
  - '0x8be650e7b51c7da20ecd3a57de4178c053658e0f'
  - 1731681000
  - 1732467600
  - 50
  - 5
  - 1
  - - '0x574d01400b22ebcb3a2c77e55adf2565db88db64'
    - '0x9fd1620fb2e589d1b08812b5e9cee4f0a31a5b50'
    - 100
  - true
  - '0x4289467906b88a729647403efc0ff6b1602d024f'
  says: 'At the block the listing ends at 1732467600, in November 2024, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x9465e023c15052ff6ef4ed3b08627a92d5e6b253'
  file: 'contracts/mojito/onchain/MercedesOnchainTransfer.sol'
  lines:
  - 364
  - 397
  has: 'function updateContractlisting('
  says: 'An admin can set a new end date with updateContractlisting'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x9465e023c15052ff6ef4ed3b08627a92d5e6b253'
  fn: 'owner()(address)'
  is: '0xda13c84aaa609d760b2fa13e1cd19fada078e635'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-admin
  call: '0x9465e023c15052ff6ef4ed3b08627a92d5e6b253'
  fn: 'isAdmin(address)(bool)'
  args:
  - '0xda13c84aaa609d760b2fa13e1cd19fada078e635'
  is: true
  says: 'The owner is an admin, which updateContractlisting needs'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buy line 199 ECDSA-recovers and line 201 requires isAdmin(signer); approveAdmin (onlyOwner, live EOA owner nonce 250) changes the set; no 1271 selector in code."
  claims: "ec259928c35ae877dfcfd2868b18a449037f41103435ee87597b76bdc859a690"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy requires the listing's endDate to be 0 or in the future (lines 182-185); listing() ends at 1732467600, in November 2024. updateContractlisting (line 364) is adminRequired, and the owner, an account without code, is an admin, so it can set a new end date. Every claim is backed by a check that passed on the node."
  claims: "76d0c83c51746b563d75d6542d3e4c24dca1b411aaeb52bf9682634c2ea4d8bb"
related: []
---

## What happens

MercedesOnchainTransfer checks the signer's ECDSA signature for signed purchases, but the sale ended in November 2024. The owner can set a new end date; then a signer that takes real code breaks signed purchases. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [buy](https://etherscan.io/address/0x9465e023c15052ff6ef4ed3b08627a92d5e6b253#code) recovers the signature with ECDSA and accepts only an address in the signer set it keeps; the code never asks that account.
- [approveAdmin and updateContractlisting](https://etherscan.io/address/0x9465e023c15052ff6ef4ed3b08627a92d5e6b253#code) change who may sign and set a new end date for the sale, which ended in November 2024; the owner can call both.

## Reviewer notes

### Mechanism

buy (contracts/mojito/onchain/MercedesOnchainTransfer.sol, line 174) recovers a signer on line 199 and tests it on line 201 against an address in the signer set it keeps. Neither isValidSignature selector is in the code, so that account is never asked. approveAdmin (contracts/manifold/libraries-solidity/access/AdminControlUpgradeable.sol, line 67) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: listing() ends the sale at 1732467600, in November 2024, so buy, the signed entry, reverts at lines 182-185. The owner, an account without code that has sent transactions and is an admin, can set a new end date with updateContractlisting (line 364); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
