---
id: elementex-20f780a9-signed-shortcut-lost
format: 2
title: Element NFT makers lose ECDSA-signed orders once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only when a maker moves to real code; basic orders are lost, others can be pre-signed or signed
  through ERC-1271.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20f780a973856b93f63670377900c1d2a50a77c4'
  name: ElementEx
  project: element-market
  code: verified
  code_url: https://etherscan.io/address/0x20f780a973856b93f63670377900c1d2a50a77c4#code
  copies: 1
  admin: '0x5417c5215f239b8d04f9d9c04bf43034b35ad4bd'
value:
  usd: 18
  basis: held
activity: {}
impact: liveness
action: Tell makers moving to real code that ECDSA-signed orders stop filling, and to re-list by pre-signing or
  with an ERC-1271 type.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd163b423e76c996c4fd73a9dd51b08b037067769'
  file: contracts/zero-ex/src/features/nft_orders/NFTOrders.sol
  lines:
  - 440
  - 445
  has: require(maker == ecrecover(hash, signature.v, signature.r, signature.s), "INVALID_SIGNATURE");
  says: the EIP712 signature types pass only if ecrecover returns the order's maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xd163b423e76c996c4fd73a9dd51b08b037067769'
  file: contracts/zero-ex/src/features/nft_orders/NFTOrders.sol
  lines:
  - 446
  - 453
  has: LibSignature.isValidSignature1271(maker, hash, signature.v, signature.r, signature.s),
  says: the EIP712_1271 types ask the maker's own code, with no on/off switch
  for:
  - action
  - justification
  - what
- id: erc1271-call
  source: '0xd163b423e76c996c4fd73a9dd51b08b037067769'
  file: contracts/zero-ex/src/features/libs/LibSignature.sol
  lines:
  - 102
  - 115
  has: if staticcall(gas(), aa, add(ptr, 0x1c), 0xa5, ptr, 0x20) {
  says: when the maker has code, it is asked isValidSignature(bytes32,bytes) and must return 0x1626ba7e
  for:
  - action
- id: presign
  source: '0x6ad8e3b15e7380c68c9c77bfac9c0358949f675a'
  file: contracts/zero-ex/src/features/nft_orders/PreSignedOrdersFeature.sol
  lines:
  - 34
  - 43
  has: require(order.maker == msg.sender, "ONLY_MAKER");
  says: a maker pre-signs its own ERC721 sell order by a direct call, which makes the PRESIGNED type valid
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presign-route
  call: '0x20f780a973856b93f63670377900c1d2a50a77c4'
  fn: getFunctionImplementation(bytes4)(address)
  args:
  - '0x28a96208'
  is: '0x6ad8e3b15e7380c68c9c77bfac9c0358949f675a'
  says: the proxy routes preSignERC721SellOrder to the pre-sign feature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: route-buy
  call: '0x20f780a973856b93f63670377900c1d2a50a77c4'
  fn: getFunctionImplementation(bytes4)(address)
  args:
  - '0xb18d619f'
  is: '0xd163b423e76c996c4fd73a9dd51b08b037067769'
  says: the proxy routes buyERC721Ex to the ERC721 order feature
  for:
  - evidence-1
  - what
- id: route-sell
  call: '0x20f780a973856b93f63670377900c1d2a50a77c4'
  fn: getFunctionImplementation(bytes4)(address)
  args:
  - '0xa8809485'
  is: '0xd163b423e76c996c4fd73a9dd51b08b037067769'
  says: the proxy routes sellERC721 to the ERC721 order feature
  for:
  - what
- id: route-1155
  call: '0x20f780a973856b93f63670377900c1d2a50a77c4'
  fn: getFunctionImplementation(bytes4)(address)
  args:
  - '0x06d2596b'
  is: '0x600c91d662d279fc8bd51651a0d85e96d3727ed2'
  says: the proxy routes cancelERC1155Order to the ERC1155 order feature
  for:
  - notes
- id: ecdsa-1155
  source: '0x600c91d662d279fc8bd51651a0d85e96d3727ed2'
  file: contracts/zero-ex/src/features/nft_orders/NFTOrders.sol
  line: 445
  has: require(maker == ecrecover(hash, signature.v, signature.r, signature.s), "INVALID_SIGNATURE");
  says: the ERC1155 order feature runs the same ECDSA check
  for:
  - notes
- id: presign-1155-route
  call: '0x20f780a973856b93f63670377900c1d2a50a77c4'
  fn: getFunctionImplementation(bytes4)(address)
  args:
  - '0xd3206638'
  is: '0x6ad8e3b15e7380c68c9c77bfac9c0358949f675a'
  says: the proxy routes preSignERC1155SellOrder to the pre-sign feature
  for:
  - notes
- id: cancel
  source: '0xd163b423e76c996c4fd73a9dd51b08b037067769'
  file: contracts/zero-ex/src/features/nft_orders/ERC721OrdersFeature.sol
  lines:
  - 124
  - 127
  has: _setOrderStatusBit(msg.sender, orderNonce);
  says: a maker cancels its own order by a direct call
  for:
  - notes
- id: personal-off
  call: '0x20f780a973856b93f63670377900c1d2a50a77c4'
  fn: getPersonalSignState()(uint256)
  is: '0'
  says: the personal-sign and owner()-based signature types are switched off at the block
  for:
  - notes
- id: oracle
  call: '0x20f780a973856b93f63670377900c1d2a50a77c4'
  fn: getOracleSignState()(bytes32)
  is: '0x0000000000000000000000006b8ccd27a768c6470562d55ba69937b8c038a084'
  says: an oracle signer is set for orders that ask for one
  for:
  - notes
- id: project
  source: '0x20f780a973856b93f63670377900c1d2a50a77c4'
  file: contracts/zero-ex/src/ElementEx.sol
  line: 4
  has: Modifications Copyright 2022 Element.Market
  says: the verified source names Element.Market as its author
  for:
  - project
  - what
- id: basic-route
  call: '0x20f780a973856b93f63670377900c1d2a50a77c4'
  fn: getFunctionImplementation(bytes4)(address)
  args:
  - '0x285d43a0'
  is: '0x2ae128cc6f48364487d2c4a0bf5f2e36ffa16c7b'
  says: the proxy routes fillBasicERC721Order to the basic ERC721 order feature
  for:
  - evidence-2
  - what
- id: basic-ecdsa-only
  source: '0x2ae128cc6f48364487d2c4a0bf5f2e36ffa16c7b'
  file: contracts/zero-ex/src/features/nft_orders/BasicERC721OrdersFeature.sol
  line: 547
  has: require(maker == ecrecover(orderHash, uint8(parameter.data3 >> 184), parameter.r, parameter.s), "Failed to
    validate signature.");
  says: basic ERC721 orders pass only by ecrecover, with no ERC-1271 branch
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-20f780a9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: Element exchange proxy: ECDSA-typed NFT orders accept only ecrecover == maker (NFTOrders.sol
    445); basic ERC721 orders (feature 0x2ae128cc, line 547) are ECDSA-only; standard orders keep pre-sign and ERC-1271
    types. PQ-19 INFORMATIONAL. Refuter agrees; corrected after refutation: the card rests on the basic-order path
    with the refuter''s two checks; kept a candidate with an open question on whose the 0.01 ETH held is.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA order types and basic ERC721 orders require ecrecover == maker (NFTOrders.sol 445, BasicERC721OrdersFeature.sol 547); routes read at the block"
  claims: "291840d2e60c954748362e3bcc33a49951199be8277b28591191ca658e1aaa0e"
related: []
---

## What happens

Element's NFT exchange fills an ECDSA-signed order only if the recovered address is the maker; basic ERC721 orders take no other kind. A maker whose account takes real code fails that check; an EIP-7702 delegation keeps working. Other orders can still be pre-signed or signed through ERC-1271.

## Evidence

- [Order check](https://etherscan.io/address/0xd163b423e76c996c4fd73a9dd51b08b037067769#code), line 445: an ECDSA-signed order passes only if `ecrecover` returns the maker.
- [Basic orders](https://etherscan.io/address/0x2ae128cc6f48364487d2c4a0bf5f2e36ffa16c7b#code), line 547: a basic ERC721 order passes only if `ecrecover` returns the maker; it has no ERC-1271 type.
- [Pre-signing](https://etherscan.io/address/0x6ad8e3b15e7380c68c9c77bfac9c0358949f675a#code), lines 34-43: a maker approves its own order on chain, with no signature.

## Reviewer notes

### Mechanism

The address is Element's 0x-style feature proxy: its fallback delegates each selector to the feature registered for it. buyERC721Ex and sellERC721 run in feature 0xd163...7769, cancelERC1155Order and the ERC1155 order functions in 0x600c...7ed2. Order validation ends in _validateOrderSignature (NFTOrders.sol 437-490). Types EIP712 and EIP712_BULK require maker == ecrecover(hash, v, r, s) (line 445). Types EIP712_1271 and EIP712_BULK_1271 call isValidSignature(bytes32,bytes) on the maker when it has code (LibSignature 93-122), with no switch. The personal-sign 1271 and owner()-based types are switched off at the block (personalSignState 0). PRESIGNED requires preSigned[hash] == hashNonces[maker] + 1, which preSignERC721SellOrder/BuyOrder and the ERC1155 versions (feature 0x6ad8...675a) set only for msg.sender == order.maker. Cancelling (cancelERC721Order, cancelERC1155Order, incrementHashNonce) is a direct call. So a maker whose account takes real code loses only the ECDSA types, including orders it signed earlier, and keeps the on-chain and ERC-1271 ways to make orders. The ECDSA recovery forwards all gas, so nothing breaks under EIP-8151 with nobody migrating. fillBasicERC721Order runs in feature 0x2ae128cc, which requires maker == ecrecover(...) (BasicERC721OrdersFeature.sol line 547) with no ERC-1271 or pre-signed type, so such a maker cannot use basic orders at all.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated signature finding: a taker fills a signed order in the same call that checks it, and the maker can cancel its orders by a direct call at any time (ERC721OrdersFeature 124-127), so no party relies on a signature checked later.
- Ruled out: the ERC1155 order feature: it runs the same check (its NFTOrders.sol line 445) and the same pre-sign and ERC-1271 alternatives, so it adds no other issue.
- Ruled out: the oracle signer that some orders require (oracleSignState holds 0x6b8ccd27a768c6470562d55ba69937b8c038a084 at the block): a stored key the owner can replace, the subject of this address's separate rotate-signer row, not of this notice.
- Ruled out: activity: no logs from this address in blocks 26,435,000 to 26,438,999 (two 2,000-block reads); its use is not established, and the card states none.

### Questions

- Whose is the 0.01 ETH this proxy holds at the block: a user's stranded payment or Element's own? Until a check settles it, value.whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
