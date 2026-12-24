---
id: hybridexchange-2cb4b49c-entry-by-own-signature-only
format: 2
title: HybridExchange traders with real code trade only through a wallet that vouches
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if a trader with real code does not vouch: the relayer earns the fees, so it calls the wallet first.'
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  name: HybridExchange
  label: 'Hydro: Old Exchange Contract'
  code: verified
  code_url: https://etherscan.io/address/0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e#code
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
- id: relayer-gate
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  line: 781
  has: require(canMatchOrdersFrom(orderAddressSet.relayer), INVALID_SENDER);
  says: matchOrders runs only for the relayer named in the orders or its delegate
  for:
  - what
- id: relayer-who
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  line: 461
  has: return msg.sender == relayer || relayerDelegates[relayer][msg.sender] == true;
  says: the caller must be the relayer named in the orders or a delegate it approved
  for:
  - notes
- id: relayer-field
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  line: 902
  has: order.relayer = orderAddressSet.relayer;
  says: the order's relayer comes from the one order address set that matchOrders passes to every order
  for:
  - justification
  - what
- id: relayer-hash
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  lines:
  - 276
  - 290
  has: bytes32(order.relayer),
  says: the relayer is inside the signed order hash, so a match cannot use a relayer the traders did not sign
  for:
  - justification
  - what
- id: taker-sig
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  line: 785
  has: OrderInfo memory takerOrderInfo = getOrderInfo(takerOrderParam, orderAddressSet);
  says: matchOrders checks the taker order through getOrderInfo
  for:
  - evidence-1
  - what
- id: maker-sig
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  line: 795
  has: OrderInfo memory makerOrderInfo = getOrderInfo(makerOrderParams[i], orderAddressSet);
  says: matchOrders checks every maker order through getOrderInfo
  for:
  - evidence-1
  - what
- id: order-sig
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  lines:
  - 875
  - 878
  has: require( isValidSignature(orderInfo.orderHash, orderParam.trader, orderParam.signature), INVALID_ORDER_SIGNATURE
    );
  says: getOrderInfo reverts unless the order's signature is valid for its trader
  for:
  - evidence-1
  - justification
  - what
- id: sig-ethsign
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  line: 201
  has: recovered = ecrecover(
  says: the eth_sign method recovers the signer with ecrecover
  for:
  - evidence-2
  - what
- id: sig-eip712
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  line: 208
  has: recovered = ecrecover(hash, v, signature.r, signature.s);
  says: the EIP-712 method recovers the signer with ecrecover
  for:
  - action
  - evidence-2
  - what
- id: sig-other
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  line: 210
  has: revert("INVALID_SIGN_METHOD");
  says: any other signature method reverts
  for:
  - evidence-2
- id: sig-compare
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  line: 213
  has: return signerAddress == recovered;
  says: the recovered address must equal the order's trader
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: settle-taker
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  lines:
  - 1212
  - 1217
  has: transferFrom( orderAddressSet.baseToken, results[i].taker, results[i].maker, results[i].baseTokenFilledAmount
    );
  says: a match moves tokens from one trader's account to another's
  for:
  - notes
- id: proxy-store
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  line: 765
  has: proxyAddress = _proxyAddress;
  says: the asset proxy is set in the constructor
  for:
  - notes
- id: proxy-use
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  line: 1325
  has: address proxy = proxyAddress;
  says: settlement transfers go through the stored asset proxy
  for:
  - notes
- id: cancel-direct
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  line: 838
  has: require(order.trader == msg.sender, INVALID_TRADER);
  says: a trader cancels its own order by a direct call, with no signature
  for:
  - notes
- id: proxy-gate
  source: '0x74622073a4821dbfd046e9aa2ccf691341a076e1'
  file: Proxy.sol
  lines:
  - 185
  - 187
  has: function transferFrom(address token, address from, address to, uint256 value) external onlyAddressInWhitelist
  says: the asset proxy's transferFrom accepts only whitelisted callers
  for:
  - evidence-3
  - what
- id: proxy-wl-req
  source: '0x74622073a4821dbfd046e9aa2ccf691341a076e1'
  file: Proxy.sol
  line: 124
  has: require(whitelist[msg.sender], "SENDER_NOT_IN_WHITELIST_ERROR");
  says: a caller not in the whitelist is refused
  for:
  - evidence-3
- id: proxy-add
  source: '0x74622073a4821dbfd046e9aa2ccf691341a076e1'
  file: Proxy.sol
  line: 130
  has: function addAddress(address adr) external onlyOwner {
  says: the proxy's owner adds callers to the whitelist
  for:
  - evidence-3
- id: proxy-remove
  source: '0x74622073a4821dbfd046e9aa2ccf691341a076e1'
  file: Proxy.sol
  line: 138
  has: function removeAddress(address adr) external onlyOwner {
  says: the proxy's owner removes callers from the whitelist
  for:
  - evidence-3
- id: proxy-addr
  call: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  fn: proxyAddress()(address)
  args: []
  is: '0x74622073a4821dbfd046e9aa2ccf691341a076e1'
  says: this exchange settles through the asset proxy 0x7462…76e1
  for:
  - what
- id: proxy-wl
  call: '0x74622073a4821dbfd046e9aa2ccf691341a076e1'
  fn: whitelist(address)(bool)
  args:
  - '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  is: true
  says: the asset proxy still accepts transfers from this exchange at the block
  for:
  - evidence-3
  - what
- id: proxy-owner
  call: '0x74622073a4821dbfd046e9aa2ccf691341a076e1'
  fn: owner()(address)
  args: []
  is: '0xb15367df8a39ea06f8f81ed35d49e056ee05f3b7'
  says: the proxy's owner, which can add or remove this exchange from the whitelist, is 0xb153…f3b7
  for:
  - evidence-3
- id: proxy-owner-code
  code: '0xb15367df8a39ea06f8f81ed35d49e056ee05f3b7'
  is: contract
  says: the proxy's owner is a contract (8,554 bytes), not an empty or zero address
  for:
  - evidence-3
- id: fee-maker
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  lines:
  - 1219
  - 1224
  has: results[i].maker, orderAddressSet.relayer, results[i].quoteTokenFilledAmount. add(results[i].makerFee).
  says: when the taker sells, each maker pays the relayer its share plus the maker fee, and the relayer keeps the fees
  for:
  - what
  - justification
  - action
  - notes
- id: fee-taker
  source: '0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e'
  file: HybridExchange.sol
  lines:
  - 1300
  - 1305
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
- who: r-2cb4b49c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost (LOW) to entry-by-own-signature-only, INFORMATIONAL PQ-21 (confirmed):
    HybridExchange traders whose accounts take real code can no longer trade. A trader has no direct way to trade,
    as on the later Hydro exchange''s card. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getOrderInfo (HybridExchange.sol:875-878) requires isValidSignature, ECDSA only (191-214), for taker and makers; proxy whitelist true at the block, so the path is live"
  claims: "e0a8030fe0e2466b8ae0010dcb4f4b15edad3128ad88fe56e31086811086d488"
- who: "skylenet:T-01a29c97-7813-74f5-aa5c-f9659f511b52, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The relayer or its delegate sends matchOrders, and every order hashes the one shared relayer, so a trader cannot send or vouch on orders naming another relayer; all checks re-ran at 26,438,999."
  claims: "1d74942134d2b332c95fd69edb1736ccbb23fbb471c3fc75af02dd770159a1ce"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relayer the orders name, or its delegate, sends the match and the relayer takes its fees (fee-maker, fee-taker), so it calls the trader's wallet first and the wallet vouches (the owner's sender rule, 2026-12-23)."
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: matchOrders lets only the relayer or its delegate send (lines 781, 461); each settlement pays the relayer the fees (1219-1224, 1300-1305), so a refused match costs the sender and it calls the trader wallet first: covered; every check re-ran ok"
  claims: "d74c7146628283747bc85fd1c69cda4b265fd7646ec04fa5ad74a6416dc9db43"
related: []
---

## What happens

Only the relayer or its delegate sends a match, and the relayer takes the fees; each order needs its trader's ECDSA signature. For a trader with real code it calls the trader's wallet first, which vouches; without that the match refuses it. An EIP-7702 delegation still works.

## Evidence

- [matchOrders](https://etherscan.io/address/0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e#code) checks the taker order and each maker order, and reverts unless each signature recovers to its trader.
- The [signature check](https://etherscan.io/address/0x2cb4b49c0d6e9db2164d94ce48853bf77c4d883e#code) takes only ECDSA (signed message or EIP-712) and has no path for an account with real code.
- The [asset proxy](https://etherscan.io/address/0x74622073a4821dbfd046e9aa2ccf691341a076e1#readContract) still lists this exchange in its whitelist, which its owner can change.

## Reviewer notes

### Mechanism

matchOrders (lines 776-825) requires the caller to be the relayer named in the orders or its delegate (781, 461). It calls getOrderInfo for the taker order (785) and for each maker order (795) with the same orderAddressSet. getOrderFromOrderParam (892-904) sets order.relayer from that set (902) and hashOrder (276-290) hashes it, so every order in a match names the same relayer. The relayer that sends a match takes its fees (1219-1224, 1300-1305), so it calls the trader's wallet first and the wallet's vouch holds: covered (the owner's sender rule, 2026-12-23). getOrderInfo (854-881) rejects filled, expired and cancelled orders and then requires isValidSignature(orderHash, trader, signature) (875-878). isValidSignature (191-214) recovers with ecrecover over the eth_sign prefix (201) or the raw EIP-712 hash (208), reverts on any other method (210) and returns trader == recovered (213). Settlement moves tokens between traders and the relayer through the asset proxy stored in proxyAddress (765, 1325), whose transferFrom accepts only whitelisted callers (Proxy.sol 124, 185-187); its owner adds or removes callers (130, 138). cancelOrder (837-844) needs no signature: the trader calls it directly. At the block the proxy whitelists this exchange and its owner is the contract 0xb153…f3b7, so the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A direct twin of the signed act: none. No function places, approves or fills an order without its trader's signature; the taker's signature is checked even when the taker is the relayer (785).
- Ruled out: ERC-1271 for traders with code: isValidSignature has only two ECDSA methods and reverts on others (191-214).
- Ruled out: Own funds locked: this exchange holds no balances of its own; traders' tokens stay in their accounts behind an allowance to the proxy and move only in a match.
- Ruled out: Signature rechecked later: the signature is checked in the same call that settles; a failed match leaves the order unfilled and nobody who relied on it loses.
- Ruled out: Fixed gas: the recovery uses the Solidity ecrecover builtin, which forwards all gas; the proxy calls forward all gas (1358-1359).
- Ruled out: Global pause or trading switch: matchOrders has none; the exchange owner can only change the fee discount table (643-645). The one switch outside is the proxy whitelist.
- Ruled out: no-vouch (the 2026-12-21 interim): the relayer that sends the match (781) loses its fees by a refused one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: moved back to findings/ under the 2026-12-21 interim, pending the owner's sender ruling (#209)
- 2026-12-23: moved to fixed/ under the owner's sender rule (#4933, #4935); unfixed dropped.
