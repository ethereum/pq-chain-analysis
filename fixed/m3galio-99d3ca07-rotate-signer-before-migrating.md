---
id: m3galio-99d3ca07-rotate-signer-before-migrating
format: 2
title: 'm3galio: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist mint is off. If the owner turns it on, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99d3ca078d85daf9e02875921d041cf2a4373680'
  name: m3galio
  code: verified
  code_url: https://etherscan.io/address/0x99d3ca078d85daf9e02875921d041cf2a4373680#code
  copies: 1
  upgradeable: 'no'
  admin: '0xceac147acd881802e5fa1cf9711ce4a43bc8eee1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x99d3ca078d85daf9e02875921d041cf2a4373680'
  file: contracts/Basemegal.sol
  line: 75
  has: address signer = hash.toEthSignedMessageHash().recover(signature);
  says: wlMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x99d3ca078d85daf9e02875921d041cf2a4373680'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x99d3ca078d85daf9e02875921d041cf2a4373680'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x99d3ca078d85daf9e02875921d041cf2a4373680'
  file: contracts/Basemegal.sol
  line: 76
  has: require(signer == owner(), "Invalid signature");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x99d3ca078d85daf9e02875921d041cf2a4373680'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x99d3ca078d85daf9e02875921d041cf2a4373680'
  fn: owner()(address)
  is: '0xceac147acd881802e5fa1cf9711ce4a43bc8eee1'
  says: Its owner is 0xceac147acd881802e5fa1cf9711ce4a43bc8eee1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xceac147acd881802e5fa1cf9711ce4a43bc8eee1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x99d3ca078d85daf9e02875921d041cf2a4373680'
  file: 'contracts/Basemegal.sol'
  line: 69
  has: 'require(allowWlMintOpen, "WL Minting is not active");'
  says: 'wlMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x99d3ca078d85daf9e02875921d041cf2a4373680'
  fn: 'allowWlMintOpen()(bool)'
  is: false
  says: 'At the block allowWlMintOpen() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x99d3ca078d85daf9e02875921d041cf2a4373680'
  file: 'contracts/Basemegal.sol'
  lines:
  - 85
  - 86
  has: 'function wlMintSwitch() external onlyOwner {'
  says: 'The owner can turn it on with wlMintSwitch'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x99d3ca078d85daf9e02875921d041cf2a4373680'
  fn: 'owner()(address)'
  is: '0xceac147acd881802e5fa1cf9711ce4a43bc8eee1'
  says: 'The owner is an account without code that can reopen it'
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: wlMint recovers with ECDSA and requires signer == owner() (Basemegal.sol:75-76), no 1271 selector; transferOwnership exists; the owner has no code at the block."
  claims: "cbb3fbae6b2e6ce113660b651d1966507d4a0c27799c05d3941624391bf00eb9"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: wlMint requires allowWlMintOpen (line 69), false at the block; the owner, an account without code, can flip it with wlMintSwitch (line 85). Every claim is backed by a check that passed on the node."
  claims: "1740796cfcc71a723fa5bc4b213e41cfad634ed7a45999527454d242e61b1720"
related: []
---

## What happens

m3galio checks the signer's ECDSA signature for whitelist mints, but the whitelist mint is off. The owner can turn it on; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [wlMint](https://etherscan.io/address/0x99d3ca078d85daf9e02875921d041cf2a4373680#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and wlMintSwitch](https://etherscan.io/address/0x99d3ca078d85daf9e02875921d041cf2a4373680#code) change the signer and turn the whitelist mint on, which is off; only the owner can call them.
- The signer at the block is [0xceac…eee1](https://etherscan.io/address/0xceac147acd881802e5fa1cf9711ce4a43bc8eee1), an account without code.

## Reviewer notes

### Mechanism

wlMint (contracts/Basemegal.sol, line 68) recovers a signer on line 75 and tests it on line 76 against its owner (owner() returns 0xceac147acd881802e5fa1cf9711ce4a43bc8eee1). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowWlMintOpen() is false, so wlMint, the signed entry, reverts at line 69. The owner, an account without code that has sent transactions, can turn it on with wlMintSwitch (line 85); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
