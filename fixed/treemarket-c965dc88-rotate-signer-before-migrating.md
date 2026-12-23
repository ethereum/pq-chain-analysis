---
id: treemarket-c965dc88-rotate-signer-before-migrating
format: 2
title: 'TreeMarket: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Every listing is gone. If the owner lists an auction item, a signer with real code breaks signed bids.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc965dc884edc15fbc562332167e235d6e3f0eda6'
  name: TreeMarket
  code: verified
  code_url: https://etherscan.io/address/0xc965dc884edc15fbc562332167e235d6e3f0eda6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x98f6ab4799cd3626a088147d1b2a940080f0a1b7'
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
  source: '0xc965dc884edc15fbc562332167e235d6e3f0eda6'
  file: contracts/TreeMarket/TreeMarket.sol
  line: 190
  has: address receivedAddress = ECDSA.recover(message, _signature);
  says: validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc965dc884edc15fbc562332167e235d6e3f0eda6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc965dc884edc15fbc562332167e235d6e3f0eda6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc965dc884edc15fbc562332167e235d6e3f0eda6'
  file: contracts/TreeMarket/TreeMarket.sol
  line: 191
  has: return receivedAddress == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc965dc884edc15fbc562332167e235d6e3f0eda6'
  file: contracts/TreeMarket/TreeMarket.sol
  line: 194
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc965dc884edc15fbc562332167e235d6e3f0eda6'
  fn: signer()(address)
  is: '0xbc6ce7afb386640201f5c4f5e4f0b153f5750b13'
  says: The signer it keeps in storage is 0xbc6ce7afb386640201f5c4f5e4f0b153f5750b13 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbc6ce7afb386640201f5c4f5e4f0b153f5750b13'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xc965dc884edc15fbc562332167e235d6e3f0eda6'
  file: 'contracts/TreeMarket/TreeMarket.sol'
  lines:
  - 139
  - 140
  has: 'NFT not listed.'
  says: 'claimBid, the signed entry, reverts unless the project has a listing'
  for:
  - what
  - justification
  - notes
- id: listed-events
  logs: '0xc965dc884edc15fbc562332167e235d6e3f0eda6'
  from: 14710715
  topic: '0x1751dff53db03a2c427f34bd92e3ccab9b639b8cd46bfc3cd422b343ca7edc04'
  count: 5
  says: 'The market emitted 5 ItemAdded events from its deployment to the block'
  for:
  - what
  - evidence-2
  - notes
- id: add-emits
  source: '0xc965dc884edc15fbc562332167e235d6e3f0eda6'
  file: 'contracts/TreeMarket/TreeMarket.sol'
  line: 78
  has: 'emit ItemAdded('
  says: 'Every listing emits ItemAdded'
  for:
  - what
  - evidence-2
  - notes
- id: bought-events
  logs: '0xc965dc884edc15fbc562332167e235d6e3f0eda6'
  from: 14710715
  topic: '0xfd57b87c761abb78f0f45f14c3d6a5269d770ee2269d587bb429b5c9934506f9'
  count: 5
  says: 'It emitted 5 ItemBought events'
  for:
  - what
  - evidence-2
  - notes
- id: removed-events
  logs: '0xc965dc884edc15fbc562332167e235d6e3f0eda6'
  from: 14710715
  topic: '0xf8dd3f7e9d818d65073644f77e3c44ecc846675228b1402861416cbec603944f'
  count: 0
  says: 'It emitted 0 ItemRemoved events'
  for:
  - what
  - evidence-2
  - notes
- id: buy-deletes
  source: '0xc965dc884edc15fbc562332167e235d6e3f0eda6'
  file: 'contracts/TreeMarket/TreeMarket.sol'
  line: 161
  has: 'delete listDetails[_projectId];'
  says: 'A purchase deletes the listing'
  for:
  - what
  - evidence-2
  - notes
- id: buy-emits
  source: '0xc965dc884edc15fbc562332167e235d6e3f0eda6'
  file: 'contracts/TreeMarket/TreeMarket.sol'
  line: 160
  has: 'emit ItemBought('
  says: 'A purchase emits ItemBought'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xc965dc884edc15fbc562332167e235d6e3f0eda6'
  file: 'contracts/TreeMarket/TreeMarket.sol'
  line: 67
  has: 'function addItems(ListItem[] calldata _items) external onlyOwner {'
  says: 'The owner can list items with addItems'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xc965dc884edc15fbc562332167e235d6e3f0eda6'
  fn: 'owner()(address)'
  is: '0x98f6ab4799cd3626a088147d1b2a940080f0a1b7'
  says: 'The owner is 0x98f6…a1b7'
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x98f6ab4799cd3626a088147d1b2a940080f0a1b7'
  is: 'empty'
  says: 'The owner has no code'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateSignature compares ECDSA.recover (line 190) with stored signer (191), no 1271 selector; onlyOwner setSigner (194) rotates it; signer 0xbc6c\u20260b13 has no code; owner EOA is live."
  claims: "a13778bc5262182dc035b12225f0ee1df53b944b08363d31622a467871166503"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds on the node: claimBid reverts unless a listing exists (TreeMarket.sol:139-140); from deployment to the block the market emitted five ItemAdded, five ItemBought and no ItemRemoved events, and a purchase deletes its listing, so none is left. The owner, an account without code, can list items with addItems, so the signed path is shut, not closed for good; the migration notice and its rating stand."
  claims: "eb32f1f941e481f136cbe6a094c9dcc82b6d7dac3c586726a3499defcc0860c2"
related: []
---

## What happens

TreeMarket checks the signer's ECDSA signature for auction bids, but no item is listed: five items were listed and all five were bought. The owner can list one; then a signer that takes real code breaks bids. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [validateSignature](https://etherscan.io/address/0xc965dc884edc15fbc562332167e235d6e3f0eda6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and addItems](https://etherscan.io/address/0xc965dc884edc15fbc562332167e235d6e3f0eda6#code) change the signer and list items; nothing is listed now; only the owner can call them.
- The signer at the block is [0xbc6c…0b13](https://etherscan.io/address/0xbc6ce7afb386640201f5c4f5e4f0b153f5750b13), an account without code.

## Reviewer notes

### Mechanism

validateSignature (contracts/TreeMarket/TreeMarket.sol, line 174) recovers a signer on line 190 and tests it on line 191 against the signer it keeps in storage (signer() returns 0xbc6ce7afb386640201f5c4f5e4f0b153f5750b13). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/TreeMarket/TreeMarket.sol, line 194) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claimBid, the signed entry, needs a listing (lines 139-140), and five items were listed and all five were bought (ItemAdded 5, ItemBought 5, ItemRemoved 0 from block 14,710,715), so none is left. The owner, an account without code that has sent transactions, can list items with addItems (line 67); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #590 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
