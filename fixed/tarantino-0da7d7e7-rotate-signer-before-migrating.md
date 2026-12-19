---
id: tarantino-0da7d7e7-rotate-signer-before-migrating
format: 2
title: 'Tarantino: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No sale is live. If the owner adds a sale, a signer with real code breaks whitelisted bids.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8'
  name: Tarantino
  code: verified
  code_url: https://etherscan.io/address/0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x40c26c6cd7092904c327bd7449dd6e7c7ccf9c43'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use removeSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8'
  file: contracts/Tarantino.sol
  line: 201
  has: address _signer = ecrecover(sigHash, v, r, s);
  says: isWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8'
  file: contracts/Tarantino.sol
  line: 202
  has: return signers[_signer];
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8'
  file: contracts/Tarantino.sol
  line: 66
  has: function removeSigner
  says: removeSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8'
  file: 'contracts/Tarantino.sol'
  line: 217
  has: 'require(isSaleLive(saleIndex), "Sale is not live");'
  says: 'bid, the signed entry, reverts before the signature check unless the sale is live'
  for:
  - what
  - justification
  - notes
- id: guard-state-count
  call: '0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8'
  fn: 'sales(uint256)(uint256,uint256,uint256,uint256,uint256,address,bool)'
  args:
  - 6
  reverts: true
  says: 'There is no seventh sale: the sales are indexes 0 to 5'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-0
  call: '0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8'
  fn: 'isSaleLive(uint256)(bool)'
  args:
  - 0
  is: false
  says: 'At the block sale 0 is not live'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-1
  call: '0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8'
  fn: 'isSaleLive(uint256)(bool)'
  args:
  - 1
  is: false
  says: 'At the block sale 1 is not live'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-2
  call: '0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8'
  fn: 'isSaleLive(uint256)(bool)'
  args:
  - 2
  is: false
  says: 'At the block sale 2 is not live'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-3
  call: '0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8'
  fn: 'isSaleLive(uint256)(bool)'
  args:
  - 3
  is: false
  says: 'At the block sale 3 is not live'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-4
  call: '0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8'
  fn: 'isSaleLive(uint256)(bool)'
  args:
  - 4
  is: false
  says: 'At the block sale 4 is not live'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-5
  call: '0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8'
  fn: 'isSaleLive(uint256)(bool)'
  args:
  - 5
  is: false
  says: 'At the block sale 5 is not live'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-setter
  source: '0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8'
  file: 'contracts/Tarantino.sol'
  line: 74
  has: 'function addSale(uint256 minPrice, uint256 targetPrice, uint256 startTime) external onlyOwner {'
  says: 'The owner can add a sale with addSale'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8'
  fn: 'owner()(address)'
  is: '0x40c26c6cd7092904c327bd7449dd6e7c7ccf9c43'
  says: 'The owner, who can add a sale, is this account'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner-code
  code: '0x40c26c6cd7092904c327bd7449dd6e7c7ccf9c43'
  is: empty
  says: 'The owner is an account without code'
  for:
  - notes
- id: owner-nonce
  nonce: '0x40c26c6cd7092904c327bd7449dd6e7c7ccf9c43'
  min: 368
  says: 'The owner has sent transactions'
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isWhitelisted ecrecovers and checks the stored signers mapping (Tarantino.sol:201-202), no 1271 selector; owner-only removeSigner (line 66) changes signers and the owner is a live account."
  claims: "8b8c1916449835c980bcb6fb407c413ebba6271ef9a39bd7bf416737707bc9f2"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bid (Tarantino.sol:217) requires isSaleLive before isWhitelisted's ecrecover; sales 0-5 are not live and sale 6 reverts; addSale (line 74) is onlyOwner, owner a live EOA"
  claims: "7162701c6aa256b948939d3962bd79613ca812a09040666f207a6d72b7d44025"
related: []
---

## What happens

Tarantino checks a signer's ECDSA signature for whitelisted bids, but no sale is live. The owner can add a sale; then a signer that takes real code breaks bids. EIP-7702 delegations still work. removeSigner changes who may sign.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [removeSigner and addSale](https://etherscan.io/address/0x0da7d7e7612f19b4ad368e21fb18e241e94e7dc8#code) change who may sign and add a sale, while no sale is live; only the owner can call them.

## Reviewer notes

### Mechanism

isWhitelisted (contracts/Tarantino.sol, line 199) recovers a signer on line 201 and tests it on line 202 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. removeSigner (contracts/Tarantino.sol, line 66) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isSaleLive is false for each of the six sales (indexes 0 to 5), so bid, the signed entry, reverts at line 217 before the signature check. The owner, an account without code that has sent transactions, can add a sale with addSale (line 74); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
