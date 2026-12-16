---
id: exchange-130dccf2-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code can no longer sell here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a seller's account takes real code; no direct call sells for it, and its token stays
  in its wallet.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x130dccf29517a861e59f528ed4d122015446eac8'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x130dccf29517a861e59f528ed4d122015446eac8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9bde068f158d5eeb61f18413b783b08ffbba8e48'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell sellers to finish or cancel open orders before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: match-fn
  source: '0x130dccf29517a861e59f528ed4d122015446eac8'
  file: contracts/exchange/ExchangeCore.sol
  line: 52
  has: function matchOrders(
  says: matchOrders is the exchange's fill function
  for:
  - what
- id: buyer-gate
  source: '0x130dccf29517a861e59f528ed4d122015446eac8'
  file: contracts/exchange/ExchangeCore.sol
  line: 59
  has: require(_msgSender() == buy.maker, "not the buyer");
  says: matchOrders requires the caller to be the buy order's maker, the buyer
  for:
  - evidence-1
  - justification
  - what
- id: validate-sell
  source: '0x130dccf29517a861e59f528ed4d122015446eac8'
  file: contracts/exchange/ExchangeCore.sol
  line: 65
  has: validateOrder(digest, sell);
  says: matchOrders validates only the sell order
  for:
  - evidence-1
  - what
- id: recover
  source: '0x130dccf29517a861e59f528ed4d122015446eac8'
  file: contracts/exchange/OrderValidator.sol
  lines:
  - 18
  - 20
  has: signer = ECDSA.recover(digest, order.signature);
  says: a 65-byte signature is recovered with ECDSA over the EIP-712 order digest
  for:
  - action
  - evidence-1
  - justification
  - what
- id: maker-eq
  source: '0x130dccf29517a861e59f528ed4d122015446eac8'
  file: contracts/exchange/OrderValidator.sol
  line: 23
  has: require(signer == order.maker, "order signature verification error");
  says: the recovered signer must equal the order's maker, the seller named in it
  for:
  - evidence-1
  - what
- id: sig65
  source: '0x130dccf29517a861e59f528ed4d122015446eac8'
  file: contracts/exchange/OrderValidator.sol
  line: 18
  has: if (order.signature.length == 65) {
  says: only a 65-byte signature is recovered; no other length is accepted
  for:
  - notes
- id: direct-branch
  source: '0x130dccf29517a861e59f528ed4d122015446eac8'
  file: contracts/exchange/OrderValidator.sol
  line: 12
  has: if (_msgSender() == order.maker) {
  says: the order's maker skips the signature when it is the caller
  for:
  - justification
- id: ecdsa-lib
  source: '0x130dccf29517a861e59f528ed4d122015446eac8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 171
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin ECDSA calls the ecrecover precompile and treats an empty result as invalid
  for:
  - justification
  - what
- id: no-1271
  selector: '0x130dccf29517a861e59f528ed4d122015446eac8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x130dccf29517a861e59f528ed4d122015446eac8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: nft-move
  source: '0x130dccf29517a861e59f528ed4d122015446eac8'
  file: contracts/exchange/TransferManager.sol
  lines:
  - 64
  - 69
  has: IERC1155LazyMint(token).transferFromOrMint(
  says: the token moves from sell.maker to buy.maker when the order is filled
  for:
  - evidence-2
  - justification
  - what
- id: pay-seller
  source: '0x130dccf29517a861e59f528ed4d122015446eac8'
  file: contracts/exchange/TransferManager.sol
  line: 53
  has: transfer(sell.paymentToken, buy.maker, sell.maker, receivement);
  says: the buyer pays the seller the price less royalty and fee in the same call
  for:
  - what
- id: cancel-direct
  source: '0x130dccf29517a861e59f528ed4d122015446eac8'
  file: contracts/exchange/ExchangeCore.sol
  line: 33
  has: require(_msgSender() == order.maker, "not a maker");
  says: cancelOrder takes the maker's direct call and needs no signature
  for:
  - action
  - evidence-2
  - what
- id: probe-seller-not-buyer
  call: '0x130dccf29517a861e59f528ed4d122015446eac8'
  data: '0xb6d41076000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: not the buyer
  says: a seller calling matchOrders with another buyer's buy order is refused not the buyer
  for:
  - justification
- id: probe-buyer-no-sig
  call: '0x130dccf29517a861e59f528ed4d122015446eac8'
  data: '0xb6d41076000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: order signature verification error
  says: a buyer filling a sell order with no signature is refused order signature verification error
  for:
  - what
- id: probe-self-match
  call: '0x130dccf29517a861e59f528ed4d122015446eac8'
  data: '0xb6d41076000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002e0000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x000000000000000000000000000000000000dead':
      code: '0x60006000f3'
  is: 0x
  says: the maker's early return only passes when the caller is also the buy order's maker, a self-match
  for:
  - notes
- id: gas
  bytecode: '0x130dccf29517a861e59f528ed4d122015446eac8'
  has: 6020604051602081039080840390855afa
  says: the recovery calls the precompile with GAS, all remaining gas, not a fixed amount
  for:
  - notes
- id: impl-slot
  storage: '0x130dccf29517a861e59f528ed4d122015446eac8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x130dccf29517a861e59f528ed4d122015446eac8'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0x130dccf29517a861e59f528ed4d122015446eac8'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
- id: owner
  call: '0x130dccf29517a861e59f528ed4d122015446eac8'
  fn: owner()(address)
  is: '0x9bde068f158d5eeb61f18413b783b08ffbba8e48'
  says: the owner at the block is 0x9bde068f158d5eeb61f18413b783b08ffbba8e48
  for:
  - notes
- id: owner-code
  code: '0x9bde068f158d5eeb61f18413b783b08ffbba8e48'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x9bde068f158d5eeb61f18413b783b08ffbba8e48'
  is: 13
  says: the owner has sent 13 transactions, so the owner key is live
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x130dccf29517a861e59f528ed4d122015446eac8'
  is: 0
  says: the exchange holds no ETH at the block
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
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
- who: r-130dccf2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to entry-by-own-signature-only (PQ-21), INFORMATIONAL: Exchange matchOrders fills a sell order
    only with the seller''s ECDSA signature (no ERC-1271 path, no direct call that sells for the seller); cancelOrder
    stays a direct maker call; the token moves straight from seller to buyer. Refuter agreed; no corrections.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: matchOrders requires the caller to be buy.maker, validates only the sell order with ECDSA (no ERC-1271 path), cancelOrder is a direct maker call, and the token moves straight from seller to buyer. All 24 re-runnable checks pass; the EIP-8151 ref is a written record."
  claims: "6a183a40db9c70cad7f2ae5ad6fa669283674bb94988f5accaab40c6a94b6515"
related: []
---

## What happens

A buyer calls matchOrders to fill a seller's order. The order needs an ECDSA signature recovering to the seller; no ERC-1271 path exists. A seller whose account takes real code can no longer sell here; an EIP-7702 delegation still works. Nothing is locked; the seller can cancel an order directly.

## Evidence

- [matchOrders](https://etherscan.io/address/0x130dccf29517a861e59f528ed4d122015446eac8#code) requires the caller to be the buyer named in the buy order and accepts the sell order only with an ECDSA signature recovering to its seller; no ERC-1271 path exists.
- [cancelOrder](https://etherscan.io/address/0x130dccf29517a861e59f528ed4d122015446eac8#code) cancels an order on the seller's own direct call, and the token moves straight from the seller to the buyer in matchOrders.

## Reviewer notes

### Mechanism

matchOrders (ExchangeCore.sol 52-82) requires the caller to be buy.maker (line 59) and validates only the sell order (line 65). OrderValidator.validate (OrderValidator.sol 9-24) returns early when the caller is the order's maker (line 12); otherwise it recovers the EIP-712 digest with ECDSA.recover for a 65-byte signature (lines 18-20) and requires the signer to equal order.maker (line 23). doTransfers pays buy.maker to sell.maker (TransferManager.sol 53) and moves the token from sell.maker to buy.maker via transferFromOrMint (lines 64-69). A buyer calling with no signature reverts 'order signature verification error' (probe-buyer-no-sig); the seller calling with another buyer's order reverts 'not the buyer' (probe-seller-not-buyer). The line-12 early return is reachable only when sell.maker is also buy.maker, a self-match, which succeeds with a stub token (probe-self-match). Neither isValidSignature selector is in the code. cancelOrder (ExchangeCore.sol 31-45) lets the maker cancel directly (line 33).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for sellers with code: neither isValidSignature selector is in the runtime code; validate has only the ECDSA branch (OrderValidator.sol 18-23).
- Ruled out: a direct call that sells for the seller: matchOrders requires the caller to be buy.maker (ExchangeCore.sol line 59); the early return (OrderValidator.sol line 12) works only in a self-match, and a seller calling with another buyer's order reverts 'not the buyer' (probe-seller-not-buyer).
- Ruled out: a stored or fixed signer key: the recovered address is compared with order.maker, the seller named in the order, not a key the contract keeps.
- Ruled out: a signature another party relied on earlier: it is checked in the same matchOrders call that moves the token and payment.
- Ruled out: a fixed gas amount: the recovery calls the precompile with GAS (bytecode 6020604051602081039080840390855afa), not a constant; the dossier lists no replays.
- Ruled out: a closed path: no pause function exists, the owner 0x9bde068f158d5eeb61f18413b783b08ffbba8e48 is an account without code with nonce 13, no upgrade function exists and the EIP-1967 slot is empty.
- Ruled out: copies: the scan's runs table lists no other address running this code, so this address is the one in use.
- Ruled out: an unused implementation: the address is not a proxy or clone and runs its own verified source; it holds no ETH at the block, and its row records 0 transactions in 90 days while the owner key is live.
- Ruled out: the scaffold's empty upgradeable fact: its scan read 0xf4 in the runtime metadata; the code has no real DELEGATECALL and no upgrade selector, so upgradeable is stated as no.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
