---
id: maiprotocol-6c1e3977-entry-by-own-signature-only
format: 2
title: Mai Protocol traders whose accounts take real code can no longer trade here
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the relayer earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  name: MaiProtocol
  code: verified
  code_url: https://etherscan.io/address/0x6c1e397748669cdc68ebf7aeaa837ed8142f017f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb81f667e2d10ee569ea08502661924d45b6e65e6'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell traders that an account moved to real code can no longer sign orders here; an EIP-7702 delegation still
  works.
evidence_level: source
checks:
- id: recover
  source: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  file: MaiProtocol.sol
  line: 63
  has: recovered = ecrecover(hash, v, signature.r, signature.s);
  says: an EIP-712 order signature is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-ethsign
  source: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  file: MaiProtocol.sol
  lines:
  - 55
  - 66
  has: recovered = ecrecover(
  says: the EthSign method also uses ecrecover, and any other method reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  file: MaiProtocol.sol
  lines:
  - 46
  - 69
  has: return signerAddress == recovered;
  says: the recovered address must equal the given signer, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ordersig
  source: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  file: MaiProtocol.sol
  lines:
  - 1056
  - 1059
  has: isValidSignature(orderInfo.orderHash, orderParam.trader, orderParam.signature)
  says: getOrderInfo requires the order's signature to recover to its trader
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker
  source: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  file: MaiProtocol.sol
  line: 751
  has: OrderInfo memory takerOrderInfo = getOrderInfo(
  says: the taker order goes through getOrderInfo
  for:
  - evidence-1
  - what
- id: maker
  source: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  file: MaiProtocol.sol
  line: 768
  has: OrderInfo memory makerOrderInfo = getOrderInfo(
  says: each maker order goes through getOrderInfo
  for:
  - evidence-1
  - what
- id: no-erc1271
  bytecode: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector does not appear in the runtime code
  for:
  - what
- id: sender
  source: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  file: MaiProtocol.sol
  line: 703
  has: require(canMatchMarketContractOrdersFrom(orderAddressSet.relayer), INVALID_SENDER);
  says: matchMarketContractOrders checks its sender against the orders' relayer
  for:
  - evidence-2
  - what
  - justification

- id: relayer
  source: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  file: MaiProtocol.sol
  line: 334
  has: return msg.sender == relayer || relayerDelegates[relayer][msg.sender] == true;
  says: the sender must be the relayer or a delegate that relayer approved
  for:
  - evidence-2
  - what
  - justification

- id: sell-pull
  source: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  file: MaiProtocol.sol
  lines:
  - 1126
  - 1131
  has: result.taker,
  says: a sell fill moves position tokens from the taker's own wallet to the maker
  for:
  - justification
  - whose
- id: mint-pull
  source: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  file: MaiProtocol.sol
  lines:
  - 1326
  - 1332
  has: result.maker,
  says: a mint fill pulls the maker's collateral from its own wallet
  for:
  - justification
  - whose
- id: mint-out
  source: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  file: MaiProtocol.sol
  lines:
  - 1346
  - 1356
  has: .safeTransfer(
  says: the same mint fill sends the position tokens to the taker and the maker
  for:
  - justification
  - whose
- id: cancel
  source: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  file: MaiProtocol.sol
  line: 1019
  has: require(msg.sender == order.trader || msg.sender == order.relayer, INVALID_TRADER);
  says: the trader or the relayer cancels an order by a direct call
  for:
  - notes
- id: registry
  call: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  fn: marketRegistryAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no market registry is set at the block
  for:
  - notes
- id: pool
  call: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  fn: mintingPoolAddress()(address)
  is: '0xcc41a21ab3f272db324182e6a71f25a2f3041be3'
  says: the minting pool this exchange calls at the block
  for:
  - notes
- id: pool-code
  code: '0xcc41a21ab3f272db324182e6a71f25a2f3041be3'
  is: contract
  says: the minting pool has code
  for:
  - notes
- id: owner-code
  code: '0xb81f667e2d10ee569ea08502661924d45b6e65e6'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xb81f667e2d10ee569ea08502661924d45b6e65e6'
  is: 429
  says: the owner has sent 429 transactions
  for:
  - notes
- id: self-relay
  call: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  fn: canMatchMarketContractOrdersFrom(address)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: an arbitrary address that was never registered passes the sender check when the orders name it as relayer
  for:
  - what
- id: pool-whitelist
  call: '0xcc41a21ab3f272db324182e6a71f25a2f3041be3'
  fn: whitelist(address)(bool)
  args:
  - '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  is: true
  says: the minting pool still whitelists this exchange
  for:
  - what
- id: fee-sell
  source: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  file: MaiProtocol.sol
  lines:
  - 1134
  - 1138
  has: result.ctkFilledAmount.add(makerTotalFee)
  says: a sell fill sends the maker's fee to the relayer
  for:
  - what
  - justification

- id: fee-buy
  source: '0x6c1e397748669cdc68ebf7aeaa837ed8142f017f'
  file: MaiProtocol.sol
  lines:
  - 1206
  - 1207
  has: takerTotalFee.add(makerTotalFee)
  says: a buy fill sends both fees to the relayer
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6c1e3977, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3 and unfixed: the relayer is any address both orders name, so a trader named as relayer
    (or approved as its delegate) sends the fill itself and its code can vouch; ''only someone else can send'' is
    not true. State this exception and limit no-vouch to fills another party sends, or drop unfixed if the lead
    reads rule 1 as covering self-relay.; what happens: the card shown does not say whether the signed path is open
    at the block (lane rule 6); it is: the registry is unset and the minting pool  (the card was edited after this
    answer)'
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MaiProtocol: the relayer the orders name, or its delegate, sends the fill, which recovers each trader''s
    signature. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21 interim), as on the confirmed
    siblings 28c3f1af and c73c11be. The refuter is right that the relayer can be any address, a trader included,
    but the counterparty''s order must name the same one; the card now states that exception, and that trading has
    no pause. fixed/hydro-241e82c7 has the same sender gate and is treated as covered: for the lead.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. MaiProtocol: the relayer the orders name, or its delegate, sends the fill, which recovers each trader's signature. PQ-21 INFORMATIONAL, liveness, unfix"
  claims: "5c933be3a4cfed372832f36c954d81954c5d29ab9236263ecda03337bfbac615"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relayer sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the relayer earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "b00d4578f79b0fe05d5517e827c51b44b7112160d2e802b5683ff5ceb18685b5"

related: []
---

## What happens

Mai Protocol fills an order only if its ECDSA signature recovers to its trader. The relayer both orders name sends the fill and its side earns the trading and gas fees, so it can call the trader's wallet first. Trading has no pause.

## Evidence

- [getOrderInfo](https://etherscan.io/address/0x6c1e397748669cdc68ebf7aeaa837ed8142f017f#code) requires each taker and maker order's signature to recover, by ecrecover, to that order's trader.
- [matchMarketContractOrders](https://etherscan.io/address/0x6c1e397748669cdc68ebf7aeaa837ed8142f017f#code) reverts unless the sender is the orders' relayer or a delegate that relayer approved.

## Reviewer notes

### Mechanism

matchMarketContractOrders (line 703) requires the sender to be orderAddressSet.relayer or a delegate it approved (line 334). getMatchPlan runs getOrderInfo on the taker order (line 751) and on each maker order (line 768); getOrderInfo requires isValidSignature(orderHash, trader, signature) (lines 1056-1059). isValidSignature (lines 46-69) recovers with ecrecover over the EthSign or EIP-712 hash and returns signerAddress == recovered. A fill moves tokens by transferFrom from the traders' own wallets (doSell, line 1126), or through this contract within the same call (doMint, lines 1326-1356; doRedeem). At the block the signed path is open by the guards read here: there is no pause, marketRegistryAddress is zero, and mintingPoolAddress is a contract that mint and redeem fills call. The owner has no code (nonce 429); it can set the registry and the pool and approve or withdraw tokens this contract holds, but cannot change the signature check. The relayer sends the call and its side earns the trading and gas fees (a fill pays the fees to the relayer (checks sender, fee-sell, fee-buy)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: isValidSignature has none (lines 46-69), and the ERC-1271 selector is absent from the runtime code.
- Ruled out: a direct call that fills an order: matchMarketContractOrders is the one function that fills, and it checks each trader's signature. cancelOrder (line 1019) takes a direct call from the trader or the relayer, and only cancels.
- Covered by the amended text: the sender loses or earns by the call.
- Ruled out: a fixed gas amount: both recoveries forward all available gas (GAS before STATICCALL in the runtime code).
- Ruled out: a signature relied on first and checked later: it is checked in the call that fills the order.
- Ruled out: a closed path: no function pauses matching. Whether an unexpired market or an active relayer still exists is not established.
- Ruled out: funds locked: no function records a trader's balance here; fills pull from the traders' own wallets.
- Ruled out: copies: the dossier lists none.
- Ruled out: activity and unpriced holdings: not established; the card claims nothing about them.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
