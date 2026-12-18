---
id: afterlife-b68c1be9-rotate-signer-before-migrating
format: 2
title: 'AfterLife: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: It is sold out. If the owner raises the supply, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb68c1be9d84756bae7659f6e21fd43aa98933a4c'
  name: AfterLife
  code: verified
  code_url: https://etherscan.io/address/0xb68c1be9d84756bae7659f6e21fd43aa98933a4c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x34527c295252c2cdf8f760e09cc37db7759f1b4c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWlSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb68c1be9d84756bae7659f6e21fd43aa98933a4c'
  file: contracts/AfterLife.sol
  line: 61
  has: return messageHash.recover(_signature) == _wlSigner;
  says: isAllowedToMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb68c1be9d84756bae7659f6e21fd43aa98933a4c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb68c1be9d84756bae7659f6e21fd43aa98933a4c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb68c1be9d84756bae7659f6e21fd43aa98933a4c'
  file: contracts/AfterLife.sol
  line: 123
  has: function setWlSigner
  says: setWlSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xb68c1be9d84756bae7659f6e21fd43aa98933a4c'
  file: 'contracts/AfterLife.sol'
  line: 54
  has: 'require(totalSupply() + _amount <= maxSupply - reservedTokens, "AfterLife: Minting would exceed max supply!");'
  says: 'whitelistMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xb68c1be9d84756bae7659f6e21fd43aa98933a4c'
  fn: 'maxSupply()(uint256)'
  is: 300
  says: 'At the block maxSupply() is 300, the number already minted, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xb68c1be9d84756bae7659f6e21fd43aa98933a4c'
  file: 'contracts/AfterLife.sol'
  lines:
  - 87
  - 88
  has: 'function setMaxSupply(uint _maxSupply) external onlyOwner {'
  says: 'The owner can raise the supply with setMaxSupply'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xb68c1be9d84756bae7659f6e21fd43aa98933a4c'
  fn: 'owner()(address)'
  is: '0x34527c295252c2cdf8f760e09cc37db7759f1b4c'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: total-supply
  call: '0xb68c1be9d84756bae7659f6e21fd43aa98933a4c'
  fn: 'totalSupply()(uint256)'
  is: 300
  says: '300 tokens are minted'
  for:
  - what
  - evidence-2
  - notes
- id: reserved
  call: '0xb68c1be9d84756bae7659f6e21fd43aa98933a4c'
  fn: 'reservedTokens()(uint256)'
  is: 0
  says: 'No tokens are reserved'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isAllowedToMint (AfterLife.sol:61) compares the ECDSA-recovered address with stored _wlSigner, no 1271 selector in code; owner-only setWlSigner (line 123) rotates it, owner is a live EOA."
  claims: "1462dbaf5406313bb167534d0456c22465dcdf6d7c501d3e7b292c52aaa1d41b"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: whitelistMint, the signed entry, reverts unless this guard holds; At the block maxSupply() is 300, the number already minted, so the guard fails; The owner can raise the supply with setMaxSupply; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "547e68ca31e15f035dd55966174a49a5c10d3eb336e3b0698f6a5519070ba8a1"
related: []
---

## What happens

AfterLife checks the signer's ECDSA signature for whitelist mints, but it is sold out. The owner can raise the supply; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isAllowedToMint](https://etherscan.io/address/0xb68c1be9d84756bae7659f6e21fd43aa98933a4c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWlSigner and setMaxSupply](https://etherscan.io/address/0xb68c1be9d84756bae7659f6e21fd43aa98933a4c#code) change the signer and raise the supply, which is sold out; only the owner can call them.

## Reviewer notes

### Mechanism

isAllowedToMint (contracts/AfterLife.sol, line 58) recovers a signer on line 61 and tests it on line 61 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWlSigner (contracts/AfterLife.sol, line 123) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() is 300, equal to maxSupply() with reservedTokens() 0, so whitelistMint, the signed entry, reverts in enoughSupply at line 54. The owner, an account without code that has sent transactions, can raise the supply with setMaxSupply (line 87); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
