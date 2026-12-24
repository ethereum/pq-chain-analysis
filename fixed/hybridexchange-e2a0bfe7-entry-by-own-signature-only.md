---
id: hybridexchange-e2a0bfe7-entry-by-own-signature-only
format: 2
title: Hydro traders with real code trade here only through a wallet that vouches
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if a trader with real code does not vouch: the relayer earns the fees, so it calls the wallet first.'
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  name: HybridExchange
  label: 'Hydro: Hybrid Exchange 1.1'
  code: verified
  code_url: https://etherscan.io/address/0xe2a0bfe759e2a4444442da5064ec549616fff101#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb15367df8a39ea06f8f81ed35d49e056ee05f3b7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call a trader's wallet to vouch before sending a match with its order; an EIP-7702 delegation still signs as before.
evidence_level: source
checks:
- id: taker-sig
  source: '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  file: HybridExchange.sol
  line: 783
  has: OrderInfo memory takerOrderInfo = getOrderInfo(takerOrderParam, orderAddressSet);
  says: matchOrders checks the taker order through getOrderInfo
  for:
  - evidence-1
  - what
- id: maker-sig
  source: '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  file: HybridExchange.sol
  line: 793
  has: OrderInfo memory makerOrderInfo = getOrderInfo(makerOrderParams[i], orderAddressSet);
  says: matchOrders checks every maker order through getOrderInfo
  for:
  - evidence-1
  - what
- id: order-sig
  source: '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  file: HybridExchange.sol
  lines:
  - 865
  - 868
  has: isValidSignature(orderInfo.orderHash, orderParam.trader, orderParam.signature),
  says: getOrderInfo reverts unless the order's signature is valid for its trader
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-methods
  source: '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  file: HybridExchange.sol
  lines:
  - 154
  - 156
  has: recovered = ecrecover(hash, v, signature.r, signature.s);
  says: the signature is recovered with ecrecover; any other method reverts
  for:
  - evidence-2
  - what
- id: sig-compare
  source: '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  file: HybridExchange.sol
  line: 159
  has: return signerAddress == recovered;
  says: the recovered address must equal the order's trader
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: relayer-gate
  source: '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  file: HybridExchange.sol
  line: 778
  has: require(canMatchOrdersFrom(orderAddressSet.relayer), INVALID_SENDER);
  says: matchOrders may be sent by the order's relayer or its delegate
  for:
  - what
- id: relayer-field
  source: '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  file: HybridExchange.sol
  line: 892
  has: order.relayer = orderAddressSet.relayer;
  says: the order's relayer comes from the one order address set that matchOrders passes to every order
  for:
  - justification
  - what
- id: relayer-hash
  source: '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  file: HybridExchange.sol
  lines:
  - 294
  - 308
  has: bytes32(order.relayer),
  says: the relayer is inside the signed order hash, so a match cannot use a relayer the traders did not sign
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
- id: no-1271-legacy
  bytecode: '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
- id: proxy
  call: '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  fn: proxyAddress()(address)
  is: '0x74622073a4821dbfd046e9aa2ccf691341a076e1'
  says: the exchange moves tokens through the asset proxy 0x74622073a4821dbfd046e9aa2ccf691341a076e1
  for:
  - what
- id: whitelisted
  call: '0x74622073a4821dbfd046e9aa2ccf691341a076e1'
  fn: whitelist(address)(bool)
  args:
  - '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  is: 'true'
  says: the asset proxy still whitelists this exchange
  for:
  - what
- id: no-match
  logs: '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  topic: '0xd3ac06c3b34b93617ba2070b8b7a925029035b3f30fecd2d0fa8e5845724f310'
  from: 26437000
  to: 26438999
  count: 0
  says: the exchange emitted no Match event in blocks 26,437,000 to 26,438,999
  for:
  - what
- id: value-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  is: '0'
  says: the exchange holds 0 ETH
  for:
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns no address for an account with real code and still recovers one with an EIP-7702 delegation
  for:
  - action
  - what
- id: fee-maker
  source: '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  file: HybridExchange.sol
  lines:
  - 1155
  - 1160
  has: results[i].maker, orderAddressSet.relayer, results[i].quoteTokenFilledAmount. add(results[i].makerFee).
  says: when the taker sells, each maker pays the relayer its share plus the maker fee, and the relayer keeps the fees
  for:
  - what
  - justification
  - action
  - notes
- id: fee-taker
  source: '0xe2a0bfe759e2a4444442da5064ec549616fff101'
  file: HybridExchange.sol
  lines:
  - 1236
  - 1241
  has: results[0].taker, orderAddressSet.relayer, totalFee
  says: when the taker buys, the taker pays the relayer the total of the match's fees
  for:
  - what
  - justification
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e2a0bfe7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''1.1'' comes only from the explorer label; the title should name ''Hydro'' (from the
    verified source) without the version, e.g. ''Hydro traders whose accounts take real code can no longer trade
    here'' (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Moved to entry-by-own-signature-only (PQ-21), INFORMATIONAL: Hydro HybridExchange orders need
    the trader''s ECDSA signature, no direct way to place one. Refuter''s one objection (title named a version from
    the explorer label) was fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "734a685f766c28889fe56ce40a57ac0c7284ddf7f32a4d3aff1ed9b5589b0a40"
- who: "skylenet:T-01a29c97-7813-74f5-aa5c-f9659f511b52, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The relayer or its delegate sends matchOrders, and every order hashes the one shared relayer, so a trader cannot send or vouch on orders naming another relayer; all checks re-ran at 26,438,999."
  claims: "f235017f6bca2471fdb94dd3ae64fd39fdba8edf881b863f281c3211851d4396"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relayer the orders name, or its delegate, sends the match and the relayer takes its fees (fee-maker, fee-taker), so it calls the trader's wallet first and the wallet vouches (the owner's sender rule, 2026-12-23)."
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: matchOrders lets only the relayer or its delegate send (line 778) and its settlement pays the relayer the fees (fee-maker, fee-taker), so a refused match costs the sender and it calls the trader wallet first: covered; every check re-ran ok"
  claims: "67c3ab1766894d2c5349e1090101cdd462cb72f7d780e6380833ac81cd021317"
related: []
---

## What happens

Only the relayer or its delegate sends a match, and the relayer takes the fees; each order needs its trader's ECDSA signature. For a trader with real code it calls the trader's wallet first, which vouches; without that the match refuses it. An EIP-7702 delegation still works.

## Evidence

- [matchOrders](https://etherscan.io/address/0xe2a0bfe759e2a4444442da5064ec549616fff101#code) checks the taker order and each maker order, and rejects any whose signature does not recover to its trader.
- The [signature check](https://etherscan.io/address/0xe2a0bfe759e2a4444442da5064ec549616fff101#code) takes only ECDSA (signed message or EIP-712) and has no path for an account with real code.

## Reviewer notes

### Mechanism

matchOrders (772-813) requires the caller to be the relayer or its approved delegate (778, canMatchOrdersFrom 421-423), then calls getOrderInfo for the taker (783) and every maker (793). getOrderInfo (842-871) requires isValidSignature(orderHash, orderParam.trader, signature) (865-868). isValidSignature (137-160) recovers with ecrecover over the eth_sign prefix or the raw EIP-712 hash and returns signerAddress == recovered; any other method reverts (156). getOrderFromOrderParam (882-894) sets order.relayer from the same orderAddressSet (892) and hashOrder (294-308) hashes it, so every order in a match names the same relayer. The relayer that sends a match takes its fees (1155-1160, 1236-1241), so it calls the trader's wallet first and the wallet's vouch holds: covered (the owner's sender rule, 2026-12-23). No exemption applies when the trader calls. Tokens move through the asset proxy 0x74622073a4821dbfd046e9aa2ccf691341a076e1 (transferFrom, 1256-1305), which whitelists this exchange at the block. cancelOrder (825-832) is a direct call by the trader and needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271 / direct-path: the code holds neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b); no function fills an order without its trader's signature, even when the trader calls.
- Ruled out: own-signature-only-exit: the exchange holds no funds (0 ETH at the block); tokens stay in traders' wallets until a match, so nothing is locked behind the signature.
- Ruled out: rechecked-later: the signature is checked in the same call that fills the order; a later failure leaves the rest unfilled and no party that relied on it loses.
- Ruled out: path-closed: no pause in matchOrders; the proxy 0x74622073a4821dbfd046e9aa2ccf691341a076e1 still whitelists this exchange; the relayer gate reads msg.sender, not a signature. Dormant: no Match event in 2,000 blocks (no-match).
- Ruled out: gas / breaks-by-itself: ecrecover is called as a Solidity builtin with all gas; the scanner found no constant gas and the dossier lists no replays.
- Ruled out: signed-shortcut-lost (the row's old issue): cancelOrder is the only direct call and it is a different act; trading has no direct path, so this is an entry notice.
- Ruled out: no-vouch (the 2026-12-21 interim): the relayer that sends the match (778) loses its fees by a refused one.
- Ruled out: unused-implementation: not a proxy; the code hash at the block matches the dossier's 0x107a2573...ab60.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: moved back to findings/ under the 2026-12-21 interim, pending the owner's sender ruling (#209)
- 2026-12-23: moved to fixed/ under the owner's sender rule (#4933, #4935); unfixed dropped.
