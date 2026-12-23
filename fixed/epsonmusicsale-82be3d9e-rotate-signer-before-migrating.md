---
id: epsonmusicsale-82be3d9e-rotate-signer-before-migrating
format: 2
title: 'EpsonMusicSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is off at the block and it holds no tokens. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  name: EpsonMusicSale
  code: verified
  code_url: https://etherscan.io/address/0x82be3d9ef88dbb968a266b936e93a2c675bff5fb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8fcd042d1ffe37b6102e9c0f4ee6559554abf400'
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
  source: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  file: contracts/EpsonMusicSale.sol
  line: 113
  has: address signer = messageHash.toEthSignedMessageHash().recover(signatureProof);
  says: isInWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  file: contracts/EpsonMusicSale.sol
  line: 114
  has: return signer == owner();
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  fn: owner()(address)
  is: '0x8fcd042d1ffe37b6102e9c0f4ee6559554abf400'
  says: Its owner is 0x8fcd042d1ffe37b6102e9c0f4ee6559554abf400 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8fcd042d1ffe37b6102e9c0f4ee6559554abf400'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  file: 'PublicSale.sol'
  line: 16
  has: 'require(publicSaleActive, ''PublicSale: sale not active'');'
  says: 'purchase reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  fn: 'publicSaleActive()(bool)'
  is: false
  says: 'publicSaleActive at the block: purchase is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  file: 'PublicSale.sol'
  lines: [22, 24]
  has: 'function startPublicSale() external onlyOwner { require(!publicSaleActive, ''PublicSale: already active''); publicSaleActive = true;'
  says: 'the owner can turn it on with startPublicSale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  fn: 'owner()(address)'
  is: '0x8fcd042d1ffe37b6102e9c0f4ee6559554abf400'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: phase-condition
  source: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  file: 'EpsonMusicSale.sol'
  line: 47
  has: 'require(_isPublicSalePhase || isInWhitelist(_msgSender(), signatureProof), ''MusicSale: not in the whitelist'');'
  says: 'purchase checks the signature outside the public phase'
  for: [what, justification, evidence-1, notes]
- id: phase-flag
  call: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  fn: 'isPublicSalePhase()(bool)'
  is: false
  says: 'the public phase is off at the block: the signature branch is the live one'
  for: [what, notes]
- id: supply-condition
  source: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  file: 'EpsonMusicSale.sol'
  line: 51
  has: 'require(amount <= tokenBalance(), ''MusicSale: not enough supply'');'
  says: 'purchase reverts unless the contract holds enough of the sale token'
  for: [what, justification, evidence-2, notes]
- id: supply-now
  call: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  fn: 'tokenBalance()(uint256)'
  is: 0
  says: 'the contract holds none of the sale token at the block'
  for: [what, evidence-2, notes]
- id: sale-token
  call: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  fn: 'music()(address)'
  is: '0x4a16a5bc4c7af61fa4eab088d2784f361a8c8f1d'
  says: 'the sale token lives on the music contract 0x4a16…8f1d'
  for: [what, notes]
- id: sale-token-id
  call: '0x82be3d9ef88dbb968a266b936e93a2c675bff5fb'
  fn: 'saleTokenId()(uint256)'
  is: 1
  says: 'the sale token is id 1'
  for: [what, notes]
- id: owner-holds
  call: '0x4a16a5bc4c7af61fa4eab088d2784f361a8c8f1d'
  fn: 'balanceOf(address,uint256)(uint256)'
  args:
  - '0x8fcd042d1ffe37b6102e9c0f4ee6559554abf400'
  - '1'
  is: '0'
  says: 'the owner holds none of the sale token at the block'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isInWhitelist recovers via ECDSA (line 113) and requires owner() (line 114), with no 1271 path; owner 0x8fcd\u2026f400 has no code and transferOwnership can replace it"
  claims: "98d86516afdb674fa1fcf65eab591ab6ea14664acccfd6a8e4bc313036a0d529"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase is shut at the block (publicSaleActive() read; PublicSale.sol:16); the owner can reopen it with startPublicSale (line 22); recovery against the signer, no 1271 selector."
  claims: "24dadeb205e6040edcd89493cf0ea6c15b376af7c67375625bcc5551624e6531"
- who: "parithosh:01a25aa1-836b, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase is shut at the block by the off sale and an empty token balance; startPublicSale is onlyOwner and the codeless owner (its own signer) can call it, and transferOwnership replaces the signer."
  claims: "5ec1556c70efc7aad28272027c3bddd9221c1496a0ae40497c3875ec357cba9a"
related: []
---

## What happens

EpsonMusicSale's purchase checks its owner's ECDSA signature outside the public phase, and at the block it is shut: the sale is off and the contract holds none of its sale token. Reopening takes startPublicSale and sale tokens in the contract; the owner holds none. EIP-7702 delegations still work.

## Evidence

- [isInWhitelist](https://etherscan.io/address/0x82be3d9ef88dbb968a266b936e93a2c675bff5fb#code) recovers the signature with ECDSA and accepts only its owner outside the public phase; the code never asks that account.
- [startPublicSale](https://etherscan.io/address/0x82be3d9ef88dbb968a266b936e93a2c675bff5fb#code) turns the sale on; purchase also needs the sale token in the contract (line 51), which neither the contract nor its owner holds at the block.
- The signer at the block is [0x8fcd…f400](https://etherscan.io/address/0x8fcd042d1ffe37b6102e9c0f4ee6559554abf400), an account without code.

## Reviewer notes

### Mechanism

isInWhitelist (contracts/EpsonMusicSale.sol, line 111) recovers a signer on line 113 and tests it on line 114 against its owner (owner() returns 0x8fcd042d1ffe37b6102e9c0f4ee6559554abf400). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. purchase (line 45) checks the signature only outside the public phase (line 47) and reverts when the contract holds fewer tokens than asked (line 51); tokenBalance() is 0 at the block, and the sale token (id 1 on the music contract 0x4a16a5bc4C7AF61FA4eab088d2784F361A8c8f1D) is held neither by the contract nor by its owner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicSaleActive() is false at the block, so purchase reverts (line 16), and tokenBalance() is 0, so purchase would still revert on supply (line 51). The owner, an account without code that has sent transactions, can turn it on with startPublicSale (line 22), but restocking takes sale tokens it does not hold: neither the contract nor the owner holds any at the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-09: a second reading of the #391 wording finds the contract and its owner hold no sale token: reopening needs stock as well; migration notice and rating stand.
