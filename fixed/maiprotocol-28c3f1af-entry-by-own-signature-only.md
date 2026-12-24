---
id: maiprotocol-28c3f1af-entry-by-own-signature-only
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
  address: '0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77'
  name: MaiProtocol
  code: verified
  code_url: https://etherscan.io/address/0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77#code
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
- id: sig-ecrecover
  source: '0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77'
  file: MaiProtocol.sol
  line: 63
  has: recovered = ecrecover(hash, v, signature.r, signature.s);
  says: the EIP-712 order signature is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-compare
  source: '0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77'
  file: MaiProtocol.sol
  lines:
  - 46
  - 69
  has: return signerAddress == recovered;
  says: isValidSignature accepts only when the recovered address equals the given signer, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-check
  source: '0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77'
  file: MaiProtocol.sol
  lines:
  - 964
  - 967
  has: isValidSignature(orderInfo.orderHash, orderParam.trader, orderParam.signature)
  says: getOrderInfo requires the order's signature to recover to its trader
  for:
  - evidence-1
  - justification
  - what
- id: taker
  source: '0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77'
  file: MaiProtocol.sol
  line: 654
  has: OrderInfo memory takerOrderInfo = getOrderInfo(
  says: the taker order goes through getOrderInfo
  for:
  - evidence-1
- id: maker
  source: '0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77'
  file: MaiProtocol.sol
  line: 671
  has: OrderInfo memory makerOrderInfo = getOrderInfo(
  says: every maker order goes through getOrderInfo
  for:
  - evidence-1
- id: sender
  source: '0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77'
  file: MaiProtocol.sol
  line: 606
  has: require(canMatchMarketContractOrdersFrom(orderAddressSet.relayer), INVALID_SENDER);
  says: matchMarketContractOrders takes only the relayer's or its delegate's call
  for:
  - evidence-2
  - justification
  - what
- id: canmatch
  source: '0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77'
  file: MaiProtocol.sol
  line: 334
  has: return msg.sender == relayer || relayerDelegates[relayer][msg.sender] == true;
  says: the sender must be the relayer or a delegate that relayer approved
  for:
  - evidence-2
  - what
  - justification

- id: pull-maker
  source: '0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77'
  file: MaiProtocol.sol
  lines:
  - 1224
  - 1226
  has: result.maker,
  says: a fill pulls the trader's own tokens from its wallet through the proxy
  for:
  - whose
- id: proxy-whitelist
  call: '0x373552f6d1eaaeadf54dd3b4147275804f2fd34d'
  fn: whitelist(address)(bool)
  args:
  - '0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77'
  is: true
  says: the token proxy still whitelists this exchange at the block
  for:
  - what
- id: proxy-addr
  call: '0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77'
  fn: proxyAddress()(address)
  is: '0x373552f6d1eaaeadf54dd3b4147275804f2fd34d'
  says: this exchange pulls tokens through that proxy
  for:
  - what
- id: registry
  call: '0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77'
  fn: marketRegistryAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no market registry is set, so any market contract is accepted
  for:
  - notes
- id: fee-sell
  source: '0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77'
  file: MaiProtocol.sol
  lines:
  - 1105
  - 1112
  has: .add(result.makerFee)
  says: a sell fill sends the maker's fee to the relayer
  for:
  - what
  - justification

- id: fee-take
  source: '0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77'
  file: MaiProtocol.sol
  lines:
  - 1080
  - 1085
  has: orderAddressSet.relayer,
  says: the taker's fee difference is sent to the relayer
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
- who: r-28c3f1af, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mai Protocol exchange fills an order only when its trader''s own ECDSA signature recovers (plain
    ecrecover, lines 46-69 and 963-966; no ERC-1271 selector), and only the orders'' relayer or a delegate it approved
    sends the fill (line 606); the token proxy still whitelists it and no market registry is set. PQ-21 INFORMATIONAL
    migration notice. Reopened and corrected by the reader from covered to unfixed: no-vouch under the lead''s interim
    rule (15:00 UTC on #209): a trader that names itself relayer only fills its own trade as a party, as the reader-188
    Mai card (0xc73c11be) whose refuter agreed. No other change.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Mai Protocol exchange fills an order only when its trader's own ECDSA signature recovers (plain ecrecover, lines 46-69 and 963-966; no ERC-1271 selector), and only the orders' relayer or a delegate it approved sends the fill (line 606); the token proxy still whitelists it and no market registry is set. PQ-21 INFORMATIONAL migration notice. Reopened and corrected by the reader from covered to unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): a trader that names itself relayer only fills its own trade as a party, as the reader-188 Mai card (0xc73c11be) whose refuter agreed. No other change."
  claims: "618f04b4dbfaaf19aed6a2fb1c5a348d956a951076efac6740555d878918aedc"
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
  claims: "b05946e530331f95db6484ff60a2dc44070fc7b7d459ef0673bcb25c38ec1316"

related: []
---

## What happens

Mai Protocol fills an order only if its ECDSA signature recovers to its trader; only the order's relayer or a delegate may submit it. The relayer's side earns the trading and gas fees, so it can call the trader's wallet first. Its token proxy still serves it.

## Evidence

- [getOrderInfo](https://etherscan.io/address/0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77#code) requires each taker and maker order's signature to recover, by ecrecover alone, to that order's trader.
- [matchMarketContractOrders](https://etherscan.io/address/0x28c3f1af94d91c02282b4eda131c4cf0bad6ae77#code) reverts unless the sender is the orders' relayer or a delegate that relayer approved.

## Reviewer notes

### Mechanism

matchMarketContractOrders (line 606) requires the sender to be orderAddressSet.relayer or a delegate it approved (canMatchMarketContractOrdersFrom, line 334). getMatchPlan runs getOrderInfo on the taker order (line 654) and on every maker order (line 671); getOrderInfo requires isValidSignature(orderHash, orderParam.trader, signature) (lines 964-967). isValidSignature (lines 46-69) recovers with ecrecover over the EthSign or EIP-712 hash and returns signerAddress == recovered (line 68), with no ERC-1271 or code-size branch. Fills then pull the traders' tokens from their own wallets through the token proxy (transferFrom with selector 0x15dacbea, for example result.maker at lines 1224-1226). At the block the proxy 0x373552f6d1eaaeadf54dd3b4147275804f2fd34d whitelists this exchange, and marketRegistryAddress is zero, so validateMarketContract (lines 709-711) accepts any market contract: the signed path is open. The owner 0xb81f667e2d10ee569ea08502661924d45b6e65e6 is an account without code (nonce 429); it can only set the market registry. Only the relayer can cancel an order (line 927). The relayer sends the call and its side earns the trading and gas fees (a fill pays the fees to the relayer (checks sender, fee-sell, fee-take)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for traders with code: isValidSignature has none (lines 46-69).
- Ruled out: a direct call that places or fills an order: the public functions are matchMarketContractOrders (relayer or delegate only, line 606), cancelOrder (relayer only) and the settings; none fills without the trader's signature.
- Ruled out: a fixed gas amount for the recovery: the source calls ecrecover as a Solidity builtin, which forwards the available gas.
- Ruled out: a signature checked later on chain: each order's signature is checked in the same call that fills it.
- Ruled out: a closed path: the proxy whitelists this exchange (whitelist(address) is true) and the market registry is unset (zero), so matching is open at the block.
- Ruled out: funds locked: traders' tokens stay in their own wallets and are pulled through the proxy only during a fill; nothing a trader holds depends on this contract.
- Covered by the amended text: the sender loses or earns by the call.
- Ruled out: copies: the dossier lists none.
- Ruled out: activity: not established; the dossier has no use leads and no log scan was run.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
