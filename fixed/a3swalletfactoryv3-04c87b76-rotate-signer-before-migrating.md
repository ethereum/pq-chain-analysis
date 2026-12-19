---
id: a3swalletfactoryv3-04c87b76-rotate-signer-before-migrating
format: 2
title: 'A3SWalletFactoryV3: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The signature check is off. If the owner turns the limit on, a signer with real code breaks wallet mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04c87b76b73ed706d4aac567e3adccb994591b1b'
  name: A3SWalletFactoryV3
  code: verified
  code_url: https://etherscan.io/address/0xb509dbdd1d89952fc4d7821a09572c8faba1630c#code
  proxy_of: '0xb509dbdd1d89952fc4d7821a09572c8faba1630c'
  copies: 2
  family: af7eec26b76e154dd8a39ada6ef0738e
  upgradeable: 'yes'
  admin: '0xcdb01899e35466b948b3476cbd60acc3ce477e4f'
value:
  usd: 595
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSystemSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb509dbdd1d89952fc4d7821a09572c8faba1630c'
  file: contracts/v3/A3SWalletFactoryV3.sol
  line: 168
  has: ECDSA.recover(signedHash, signature) == systemSigner;
  says: isValidToMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb509dbdd1d89952fc4d7821a09572c8faba1630c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb509dbdd1d89952fc4d7821a09572c8faba1630c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb509dbdd1d89952fc4d7821a09572c8faba1630c'
  file: contracts/v3/A3SWalletFactoryV3.sol
  line: 222
  has: function updateSystemSigner
  says: updateSystemSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x04c87b76b73ed706d4aac567e3adccb994591b1b'
  fn: systemSigner()(address)
  is: '0x4aabcc2adcac52706156ed7bfeb0294a649f5684'
  says: The signer it keeps in storage is 0x4aabcc2adcac52706156ed7bfeb0294a649f5684 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x4aabcc2adcac52706156ed7bfeb0294a649f5684'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xb509dbdd1d89952fc4d7821a09572c8faba1630c'
  file: 'contracts/v3/A3SWalletFactoryV3.sol'
  line: 74
  has: 'if (isMintLimited) {'
  says: mintWallet, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x04c87b76b73ed706d4aac567e3adccb994591b1b'
  fn: 'isMintLimited()(bool)'
  is: false
  says: At the block isMintLimited() is false, so mintWallet skips the signature check
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xb509dbdd1d89952fc4d7821a09572c8faba1630c'
  file: 'contracts/v3/A3SWalletFactoryV3.sol'
  lines:
  - 227
  - 228
  has: 'function updateIsMintLimited(bool isLimited) external onlyOwner {'
  says: The owner can turn the limit on with updateIsMintLimited
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x04c87b76b73ed706d4aac567e3adccb994591b1b'
  fn: 'owner()(address)'
  is: '0xcdb01899e35466b948b3476cbd60acc3ce477e4f'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if (isMintLimited) {') that fails at the block ( fn: 'isMintLimited()(bool)'  is: false ); the owner, an account without code, can reopen it ('function updateIsMintLimited(bool isLimited) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "5a2d29d7c44ed684bb8c44283ae489301422323b7920c0a5c46364f6fc9647d8"
related: []
---

## What happens

A3SWalletFactoryV3 checks the signer's ECDSA signature for wallet mints, but the mint limit, and with it the signature check, is off. The owner can turn the limit on; then a signer that takes real code breaks wallet mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isValidToMint](https://etherscan.io/address/0xb509dbdd1d89952fc4d7821a09572c8faba1630c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSystemSigner and updateIsMintLimited](https://etherscan.io/address/0xb509dbdd1d89952fc4d7821a09572c8faba1630c#code) change the signer and turn the mint limit and its signature check on, which is off; only the owner can call them.
- The signer at the block is [0x4aab…5684](https://etherscan.io/address/0x4aabcc2adcac52706156ed7bfeb0294a649f5684), an account without code.

## Reviewer notes

### Mechanism

isValidToMint (contracts/v3/A3SWalletFactoryV3.sol, line 160) recovers a signer on line 168 and tests it on line 168 against the signer it keeps in storage (systemSigner() returns 0x4aabcc2adcac52706156ed7bfeb0294a649f5684). Neither isValidSignature selector is in the code, so that account is never asked. updateSystemSigner (contracts/v3/A3SWalletFactoryV3.sol, line 222) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isMintLimited() is false, so mintWallet, the signed entry, skips the signature check at line 74 and mints without one. The owner, an account without code that has sent transactions, can turn the limit on with updateIsMintLimited (line 227); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
