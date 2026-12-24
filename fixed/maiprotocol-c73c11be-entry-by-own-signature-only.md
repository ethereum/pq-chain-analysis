---
id: maiprotocol-c73c11be-entry-by-own-signature-only
format: 2
title: Mai Protocol traders whose accounts take real code can no longer trade
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the relayer earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc73c11be38291c7702e709f8d8196cd533439777'
  name: MaiProtocol
  code: verified
  code_url: https://etherscan.io/address/0xc73c11be38291c7702e709f8d8196cd533439777#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb81f667e2d10ee569ea08502661924d45b6e65e6'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell traders to keep an EOA or an EIP-7702 delegation for trading, or accept ERC-1271 orders in a new exchange.
evidence_level: source
checks:
- id: recover
  source: '0xc73c11be38291c7702e709f8d8196cd533439777'
  file: MaiProtocol.sol
  line: 63
  has: recovered = ecrecover(hash, v, signature.r, signature.s);
  says: the order signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc73c11be38291c7702e709f8d8196cd533439777'
  file: MaiProtocol.sol
  line: 68
  has: return signerAddress == recovered;
  says: the recovered address must equal the named signer; no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ordersig
  source: '0xc73c11be38291c7702e709f8d8196cd533439777'
  file: MaiProtocol.sol
  lines:
  - 1047
  - 1050
  has: isValidSignature(orderInfo.orderHash, orderParam.trader, orderParam.signature)
  says: every order must be signed by its trader
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0xc73c11be38291c7702e709f8d8196cd533439777'
  file: MaiProtocol.sol
  line: 703
  has: require(canMatchMarketContractOrdersFrom(orderAddressSet.relayer), INVALID_SENDER);
  says: the matching call checks its sender against the orders' relayer
  for:
  - evidence-2
  - what
  - justification

- id: relayer
  source: '0xc73c11be38291c7702e709f8d8196cd533439777'
  file: MaiProtocol.sol
  line: 334
  has: return msg.sender == relayer || relayerDelegates[relayer][msg.sender] == true;
  says: only the relayer or a delegate it approved can send the matching call
  for:
  - evidence-2
  - what
  - justification

- id: wallet
  source: '0xc73c11be38291c7702e709f8d8196cd533439777'
  file: MaiProtocol.sol
  lines:
  - 1114
  - 1119
  has: result.taker,
  says: settlement moves position tokens from the taker's own wallet to the maker's
  for:
  - justification
  - whose
- id: fee-sell
  source: '0xc73c11be38291c7702e709f8d8196cd533439777'
  file: MaiProtocol.sol
  lines:
  - 1123
  - 1127
  has: result.ctkFilledAmount.add(makerTotalFee)
  says: a sell fill sends the maker's fee to the relayer
  for:
  - what
  - justification

- id: fee-buy
  source: '0xc73c11be38291c7702e709f8d8196cd533439777'
  file: MaiProtocol.sol
  lines:
  - 1195
  - 1196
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
- who: r-c73c11be, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mai Protocol exchange settles an order only if its trader''s ECDSA signature recovers (no ERC-1271),
    and only the orders'' relayer or a delegate it approved sends the matching call (lines 703, 334); a trader acting
    as its own relayer is still a party and every counterparty order must name it; no market registry set, live
    owner; 0 ETH held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim rule
    (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until
    the owner rules (#3673). Refuter agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Mai Protocol exchange settles an order only if its trader's ECDSA signature recovers (no ERC-1271), and only the orders' relayer or a delegate it approved sends the matching call (lines 703, 334); a trader acting as its own relayer is still a party and every counterparty order must name it; no market registry set, live owner; 0 ETH held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Refuter agrees; no corrections."
  claims: "2db194fa4ef503772b6ad6ea8e169f217159ca3cbe30e9b3fd68cff3ccca5688"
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
  claims: "09dd61a4b93b78dd1082dd5ebe494332c8637cc7262ca77182298fa7d79bc820"

related: []
---

## What happens

Mai Protocol settles a trade only when each trader's order carries that trader's ECDSA signature. The relayer or its delegate sends the matching call and the relayer earns the trading and gas fees, so it can call the trader's wallet first. Its token proxy still serves it.

## Evidence

- [getOrderInfo](https://etherscan.io/address/0xc73c11be38291c7702e709f8d8196cd533439777#code) requires each order to be signed by its trader, recovered with ecrecover.
- [matchMarketContractOrders](https://etherscan.io/address/0xc73c11be38291c7702e709f8d8196cd533439777#code) can be sent only by the orders' relayer or a delegate it approved.

## Reviewer notes

### Mechanism

matchMarketContractOrders (line 703) requires msg.sender to be the orders' relayer or a delegate it approved (canMatchMarketContractOrdersFrom, line 334). matchAndSettle calls getOrderInfo for the taker and every maker order; getOrderInfo (lines 1047-1050) requires isValidSignature(orderHash, orderParam.trader, signature), which recovers with ecrecover (EthSign or EIP-712, lines 55-63) and compares with the trader (line 68). There is no ERC-1271 branch and no function that places an order by a direct call. Settlement moves tokens by transferFrom between the traders' own wallets (doSell, doBuy) or through the minting pool, so the exchange does not keep traders' balances. The relayer sends the call and its side earns the trading and gas fees (a fill pays the fees to the relayer (checks sender, fee-sell, fee-buy)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path: no function places or fills an order without the trader's signature; cancelOrder (line 1010) only cancels.
- Ruled out: an ERC-1271 path: isValidSignature (lines 46-69) has only ecrecover branches.
- Ruled out: locked funds: settlement pulls tokens from the traders' wallets by transferFrom (lines 1114-1119), so nothing a trader holds in its own wallet is stuck.
- Covered by the amended text: the sender loses or earns by the call.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
