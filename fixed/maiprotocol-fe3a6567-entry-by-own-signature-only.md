---
id: maiprotocol-fe3a6567-entry-by-own-signature-only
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
  address: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  name: MaiProtocol
  code: verified
  code_url: https://etherscan.io/address/0xfe3a6567a25d74b3a7f10ed49631502806ed1a17#code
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
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  lines:
  - 55
  - 63
  has: recovered = ecrecover(hash, v, signature.r, signature.s);
  says: both signature methods recover the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  lines:
  - 46
  - 69
  has: return signerAddress == recovered;
  says: a signature counts only when the recovered address equals the given signer, with no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-check
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  lines:
  - 1047
  - 1050
  has: isValidSignature(orderInfo.orderHash, orderParam.trader, orderParam.signature)
  says: getOrderInfo requires the order's signature to recover to its trader
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  line: 748
  has: OrderInfo memory takerOrderInfo = getOrderInfo(
  says: the taker order goes through getOrderInfo
  for:
  - evidence-1
  - what
- id: maker
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  line: 760
  has: OrderInfo memory makerOrderInfo = getOrderInfo(
  says: every maker order goes through getOrderInfo
  for:
  - evidence-1
  - what
- id: sender
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  line: 703
  has: require(canMatchMarketContractOrdersFrom(orderAddressSet.relayer), INVALID_SENDER);
  says: the match reverts unless its sender may act for the relayer
  for:
  - evidence-2
  - what
  - justification

- id: canmatch
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  line: 334
  has: return msg.sender == relayer || relayerDelegates[relayer][msg.sender] == true;
  says: the sender must be the relayer or a delegate that relayer approved
  for:
  - evidence-2
  - what
  - justification

- id: same-relayer
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  line: 1075
  has: order.relayer = orderAddressSet.relayer;
  says: every order in a match is hashed with the same relayer, so each trader signed that relayer
  for:
  - evidence-2
  - what
- id: match-body
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  lines:
  - 695
  - 715
  has: require(!isMakerOnly(takerOrderParam.data), MAKER_ONLY_ORDER_CANNOT_BE_TAKER);
  says: the match checks its sender, the order kind and the market, and no pause
  for:
  - what
- id: registry-zero
  call: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  fn: marketRegistryAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no market registry is set, so any market contract is accepted
  for:
  - what
- id: pull-taker
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  lines:
  - 1115
  - 1120
  has: result.taker,
  says: a sell fill pulls the position tokens from the taker's own wallet
  for:
  - justification
  - whose
- id: pull-maker
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  lines:
  - 1123
  - 1127
  has: result.maker,
  says: a sell fill pulls the collateral from the maker's own wallet
  for:
  - justification
  - whose
- id: fee-sell
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  lines:
  - 1123
  - 1134
  has: result.ctkFilledAmount.sub(takerTotalFee)
  says: in a sell fill the relayer receives the price plus the maker's fee and passes on the price less the taker's
    fee, so it keeps both fees
  for:
  - evidence-3
  - justification

- id: fee-buy
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  lines:
  - 1193
  - 1197
  has: takerTotalFee.add(makerTotalFee)
  says: in a buy fill both orders' fees go to the relayer
  for:
  - evidence-3
  - justification

- id: fee-redeem
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  lines:
  - 1282
  - 1285
  has: makerTotalFee.add(takerTotalFee)
  says: in a redeem fill both orders' fees go to the relayer
  for:
  - evidence-3
- id: fee-mint
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  lines:
  - 1347
  - 1350
  has: feeToRelayer
  says: in a mint fill the relayer receives the gas fees and what is left of the trading fees after the market's
    own fee
  for:
  - evidence-3
- id: mint-shortfall
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  lines:
  - 1304
  - 1312
  has: neededCollateralTokenFee.sub(mintFee)
  says: in a mint fill the relayer pays the part of the market's fee that the trading fees do not cover
  for:
  - notes
- id: match-tx
  tx: '0xf30253005c33edcb2ddd570211917423c60de88a1df5b9dcb6cf668fa85e37a2'
  to: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  ok: true
  says: a match sent to this contract succeeded
  for:
  - evidence-3
- id: match-event
  logs: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  topic: '0x5666e33345832897d888a15af5670674266cf01e5cd1c3deef480fc606dbf481'
  from: 11215408
  to: 11215408
  has: 0000000000000000000000005ff086d54201ec4aa20a12537dfedd192015a26a
  says: the Match event of that block names 0x5ff086d5..., the transaction's sender, as relayer
  for:
  - evidence-3
- id: fee-paid
  logs: '0x6b175474e89094c44da98b954eedeac495271d0f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000fe3a6567a25d74b3a7f10ed49631502806ed1a17'
  - '0x0000000000000000000000005ff086d54201ec4aa20a12537dfedd192015a26a'
  from: 11215408
  to: 11215408
  has: 000000000000000000000000000000000000000000000000001ff973cafa8000
  says: this contract paid that relayer 0.009 DAI in that block
  for:
  - evidence-3
  - justification

- id: pool
  call: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  fn: mintingPoolAddress()(address)
  is: '0x02676Ee53C778E63000F003F14163CA82Dc48F0b'
  says: mint and redeem fills use this minting pool
  for:
  - notes
- id: pool-open
  call: '0x02676ee53c778e63000f003f14163ca82dc48f0b'
  fn: whitelist(address)(bool)
  args:
  - '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  is: true
  says: the minting pool still whitelists this exchange
  for:
  - notes
- id: owner-eoa
  code: '0xb81f667e2d10ee569ea08502661924d45b6e65e6'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: no-1271
  bytecode: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - notes
- id: sender-before
  nonce: '0x5ff086d54201ec4aa20a12537dfedd192015a26a'
  is: 2821
  at: 11215407
  says: the relayer's transaction count before the block of the cited match
  for:
  - evidence-3
- id: sender-after
  nonce: '0x5ff086d54201ec4aa20a12537dfedd192015a26a'
  is: 2822
  at: 11215408
  says: it rose by one in that block, where its one transaction is the cited match
  for:
  - evidence-3
- id: market-settled
  call: '0x1be98588f9e1c148d60dfc5386fd80e24ed6e4c7'
  fn: isSettled()(bool)
  is: true
  says: the market of the cited match is settled at the block
  for:
  - notes
- id: set-registry
  source: '0xfe3a6567a25d74b3a7f10ed49631502806ed1a17'
  file: MaiProtocol.sol
  lines:
  - 660
  - 665
  has: onlyOwner
  says: the owner alone sets the market registry, and a registry that lists no market blocks every fill
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe3a6567, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-4: ''Fills have no pause'' is misleading: the live owner can stop every fill with setMarketRegistryAddress
    (lines 660-665, 793-802). Say instead: ''Fills are open; the owner can block them by setting a market registry.''
    and cite the setter, the gate and the owner; evidence-3 (wording, minor): ''The relayer is paid the orders''
    fees'' is not true of every mint fill, where the market''s fee is taken first and the relayer may pay a shortfall;
    keep the sentence to the cited match (the card was edited after this answer)'
- who: reader-189, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: a fourth Mai Protocol exchange: a fill needs each trader''s own ECDSA signature and only the
    relayer or its delegate sends it, so unfixed no-vouch under the lead''s interim rule (2026-12-21, 15:00 UTC
    on #209), like its three siblings. PQ-21 INFORMATIONAL, liveness. A relayer that sends the match can earn the
    orders'' fees, with a real match as the check. The refuter disagreed on ''Fills have no pause'': the reader
    now says the owner can block fills by setting a market registry, with a check, and limits the fee sentence to
    the cited match.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: a fourth Mai Protocol exchange: a fill needs each trader's own ECDSA signature and only the relayer or its delegate sends it, so unfixed no-vouch"
  claims: "32e98da7fa2d41e098428d9d4291ab40a8f9f46c163db512eb5e285e9591bd8d"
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
  claims: "d17772c646b40349257822d4067560f032b1929236c2c072fbaf9ada2adcd4a7"

related: []
---

## What happens

Mai Protocol fills an order only if its ECDSA signature recovers to its trader. The relayer sends the match and earns the trading and gas fees, so it can call the trader's wallet first. Fills are open; the owner can block them.

## Evidence

- [getOrderInfo](https://etherscan.io/address/0xfe3a6567a25d74b3a7f10ed49631502806ed1a17#code) requires each taker and maker order's signature to recover, by ecrecover, to that order's trader.
- [matchMarketContractOrders](https://etherscan.io/address/0xfe3a6567a25d74b3a7f10ed49631502806ed1a17#code) reverts unless the sender is the orders' relayer or a delegate that relayer approved.
- A relayer can earn the orders' fees: in [a 2020 match](https://etherscan.io/tx/0xf30253005c33edcb2ddd570211917423c60de88a1df5b9dcb6cf668fa85e37a2) it sent the call and received 0.009 DAI.

## Reviewer notes

### Mechanism

matchMarketContractOrders (line 703) requires the sender to be orderAddressSet.relayer or a delegate it approved (line 334). matchAndSettle runs getOrderInfo on the taker order (line 748) and each maker order (line 760); it requires isValidSignature(orderHash, trader, signature) (lines 1047-1050), which recovers with ecrecover and returns signerAddress == recovered (lines 46-69). Who earns: a successful fill pays the orders' trading and gas fees to orderAddressSet.relayer, in the collateral token (doSell 1123-1142, doBuy 1193-1197, doRedeem 1282-1285, doMint 1347-1350). So a relayer that sends the match itself earns them; a delegate that sends it is paid nothing by this contract, its relayer is. The fees come from the signed orders and can be zero. In a mint fill the market's own fee is taken first, and the relayer pays any shortfall (1304-1312), so it can lose on that fill. A revert pays nobody. In the cited match the sender 0x5ff086d54201ec4aa20a12537dfedd192015a26a was the relayer and got 0.009 DAI (maker fee 0.002, taker fee 0.007). State at the block: the signed path is open by its guards. There is no pause, no market registry is set, and the minting pool still whitelists this exchange. The owner has no code; it can set the registry and pool and approve or withdraw tokens held here, but not change the signature check. The relayer sends the call and its side earns the trading and gas fees (a fill pays the fees to the relayer (checks sender, fee-paid, fee-sell)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for traders: isValidSignature has none (lines 46-69), and the ERC-1271 selector is absent from the runtime code.
- Ruled out: a direct call that fills an order: matchMarketContractOrders is the one function that fills. cancelOrder (line 1009) takes a direct call from the trader or relayer and only cancels.
- Covered by the amended text: the sender loses or earns by the call.
- Ruled out: a fixed gas amount: both recoveries forward all available gas.
- Ruled out: a signature relied on first and checked later: it is checked in the call that fills the order.
- Ruled out: funds locked: no function records a trader's balance here.
- Ruled out: a closed path: no function pauses matching; the owner can block fills by setting a market registry that lists no market, and the cited 2020 market is settled. Whether an unexpired market or active relayer exists is not established.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
