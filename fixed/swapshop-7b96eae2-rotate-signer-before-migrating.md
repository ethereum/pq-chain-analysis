---
id: swapshop-7b96eae2-rotate-signer-before-migrating
format: 2
title: SwapShop's signed sheep swaps stop if its server key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the server key's account takes real code; the owner or delegator can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  name: SwapShop
  code: verified
  code_url: https://etherscan.io/address/0x7b96eae24193302a31ce1fcf414ab76ff9d10d83#code
  copies: 1
  admin: '0x28b6048d5ea7409a300891d7a166b1e07d0a891d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace serverSigner with setServerSigner before the current server key's account takes real code.
evidence_level: source
checks:
- id: validate-swap
  source: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  file: contracts/SwapShop.sol
  lines:
  - 325
  - 329
  has: address signer = messageHash.toEthSignedMessageHash().recover(signature); if (signer != serverSigner) { revert
    InvalidSignature();
  says: a swap signature is recovered with ECDSA and must equal serverSigner
  for:
  - evidence-1
  - justification
  - what
- id: validate-promo
  source: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  file: contracts/SwapShop.sol
  lines:
  - 316
  - 320
  has: address signer = messageHash.toEthSignedMessageHash().recover(promoCodeSignature); if (signer != serverSigner)
    { revert InvalidSignature();
  says: a promo-code signature is recovered with ECDSA and must equal serverSigner
  for:
  - evidence-1
  - justification
  - what
- id: basic-validates
  source: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  file: contracts/SwapShop.sol
  lines:
  - 332
  - 333
  has: _validateSwap(tokenIds, outgoingTokenIds, signature);
  says: every basic swap first checks the server signature
  for:
  - what
- id: advanced-unsigned
  source: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  file: contracts/SwapShop.sol
  lines:
  - 388
  - 390
  has: function swapSheepAdvancedEth(uint256[] calldata tokenIds, uint256[] calldata outgoingTokenIds, bool allowDowngrade,
    bool allowUpgrade) external payable nonReentrant whenNotPaused { _swapSheepAdvanced(
  says: an advanced swap takes no signature argument
  for:
  - what
- id: swap
  source: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  file: contracts/SwapShop.sol
  lines:
  - 239
  - 242
  has: wolfGameReborn.transferFrom(_msgSender(), delegator, incomingTokenId); wolfGameReborn.transferFrom(address(this),
    _msgSender(), outgoingTokenId);
  says: a swap takes the user's token and sends one from the contract
  for:
  - what
- id: reborn
  call: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  fn: wolfGameReborn()(address)
  is: '0x7f36182dee28c45de6072a34d29855bae76dbe2f'
  says: the token contract the swaps move
  for:
  - what
- id: reborn-name
  call: '0x7f36182dee28c45de6072a34d29855bae76dbe2f'
  fn: name()(string)
  is: Wolf Game
  says: that token contract is named Wolf Game
  for:
  - what
- id: signer
  call: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  fn: serverSigner()(address)
  is: '0xc58b69ef657f03debc044b83c57915b1a47145cc'
  says: one server key is stored
  for:
  - what
- id: signer-code
  code: '0xc58b69ef657f03debc044b83c57915b1a47145cc'
  is: empty
  says: the server key's account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xc58b69ef657f03debc044b83c57915b1a47145cc'
  is: 0
  says: the server key has sent no transaction
  for:
  - notes
- id: setter
  source: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  file: contracts/SwapShop.sol
  lines:
  - 166
  - 168
  has: function setServerSigner(address newServerSigner) external onlyOwnerOrDelegator { serverSigner = newServerSigner;
  says: setServerSigner replaces the stored key
  for:
  - action
  - evidence-2
  - justification
- id: owner-or-delegator
  source: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  file: contracts/SwapShop.sol
  lines:
  - 107
  - 112
  has: if (owner() != _msgSender() && delegator != _msgSender()) { revert NotAuthorized();
  says: the owner or the delegator may call it
  for:
  - evidence-2
- id: owner
  call: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  fn: owner()(address)
  is: '0x28b6048d5ea7409a300891d7a166b1e07d0a891d'
  says: the owner at the block
  for:
  - evidence-2
- id: delegator
  call: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  fn: delegator()(address)
  is: '0x0d24d79751236cbb715185aab4ea401f2287f9ca'
  says: the delegator at the block
  for:
  - evidence-2
  - evidence-3
- id: owner-code
  code: '0x28b6048d5ea7409a300891d7a166b1e07d0a891d'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: delegator-code
  code: '0x0d24d79751236cbb715185aab4ea401f2287f9ca'
  is: empty
  says: the delegator is an account without code
  for:
  - evidence-2
  - evidence-3
- id: delegator-nonce
  nonce: '0x0d24d79751236cbb715185aab4ea401f2287f9ca'
  is: 1048
  says: the delegator has sent 1,048 transactions
  for:
  - notes
- id: rotate-owner
  call: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  data: '0x98e86281000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x28b6048d5ea7409a300891d7a166b1e07d0a891d'
  is: 0x
  says: setServerSigner called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: rotate-delegator
  call: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  data: '0x98e86281000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0d24d79751236cbb715185aab4ea401f2287f9ca'
  is: 0x
  says: setServerSigner called by the delegator succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: rotate-other
  call: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  data: '0x98e86281000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0xea8e4eb5'
  says: anyone else is refused with NotAuthorized
  for:
  - notes
- id: stock
  call: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  fn: stock()(uint256[],uint256[])
  is:
  - []
  - []
  says: no sheep are in stock at the block
  for:
  - evidence-3
  - what
- id: stock-required
  source: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  file: contracts/SwapShop.sol
  lines:
  - 244
  - 247
  has: if (!_gen0SheepIds.remove(outgoingTokenId)) { revert NotDelegatedSheep();
  says: a swap reverts unless the outgoing sheep is in stock
  for:
  - what
- id: load
  source: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  file: contracts/SwapShop.sol
  line: 176
  has: function loadSheep(uint256[] calldata tokenIds) external onlyDelegator whenNotPaused
  says: the delegator loads sheep into stock
  for:
  - evidence-3
- id: paused
  call: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: prices
  call: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  fn: getPrices()(uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  is:
  - 30000000000000000
  - 30000000000000000
  - 12000000000000000000000
  - 12000000000000000000000
  - 30000000000000000
  - 30000000000000000
  - 12000000000000000000000
  - 12000000000000000000000
  - 300000000000000000
  - 70000000000000000000000
  says: basic and advanced swap prices are equal at the block
  for:
  - notes
- id: ecrecover
  source: '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover builtin, with no fixed gas
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: wool-bal
  call: '0x8355dbe8b0e275abad27eb843f3eaf3fc855e525'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  is: 0
  says: the address holds no WOOL
  for:
  - notes
- id: reborn-bal
  call: '0x7f36182dee28c45de6072a34d29855bae76dbe2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7b96eae24193302a31ce1fcf414ab76ff9d10d83'
  is: 0
  says: the address holds no Wolf Game tokens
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
- who: r-7b96eae2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): SwapShop''s basic and promo-code swaps need an ECDSA signature
    from one stored server key; the owner or the delegator (live EOA, 1,048 txs) can setServerSigner, both calls
    pass at the block. Plain advanced swaps need no signature. Stock empty, holds nothing; whose null. The refuter
    agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored signer, role, admin list or owner, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "e2ce9bbc42d8208620345d5d5494d76e339e375d569456248208f4324448e701"
related: []
---

## What happens

SwapShop swaps a user's Wolf Game sheep for one from its stock. Basic and promo-code swaps need an ECDSA signature from one stored server key; advanced swaps need none. If that key's account takes real code, basic and promo swaps fail. Its stock is empty at this block.

## Evidence

- The [verified source](https://etherscan.io/address/0x7b96eae24193302a31ce1fcf414ab76ff9d10d83#code) recovers each swap and promo signature with ECDSA and reverts unless it is serverSigner.
- [setServerSigner](https://etherscan.io/address/0x7b96eae24193302a31ce1fcf414ab76ff9d10d83#code) lets the owner or the delegator replace the key; both are accounts without code.
- [stock](https://etherscan.io/address/0x7b96eae24193302a31ce1fcf414ab76ff9d10d83#readContract) returns no sheep at this block; the delegator can load more with loadSheep.

## Reviewer notes

### Mechanism

swapSheepBasicEth/Wool call _swapSheepBasic, which first runs _validateSwap (lines 324-330): the hash of the token ids is recovered with OpenZeppelin ECDSA and must equal serverSigner. The four promo functions run _validatePromoCode (lines 309-322), the same check on the promo code. The advanced swaps (lines 371-404, non-promo) check no signature, at their own prices, which equal the basic prices at the block. setServerSigner (lines 166-168) is onlyOwnerOrDelegator; owner 0x28b6...891d and delegator 0x0d24...f9ca are accounts without code, and both can call it at the block. serverSigner is 0xc58b...45cc, an account without code that has sent no transaction. Every swap removes the outgoing sheep from the stock set or reverts (lines 245-253); stock() is empty, so swaps need the delegator to load sheep first.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a server key with code: _validateSwap and _validatePromoCode compare the recovered address only (lines 316-329).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA calls the ecrecover builtin, which forwards the gas (ECDSA.sol line 152).
- Ruled out: a path closed for good: the stock is empty, but the delegator is a live account (1,048 transactions) and loadSheep refills it; the contract is not paused.
- Ruled out: funds at stake: the address holds no ETH, no WOOL and no Wolf Game tokens at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
