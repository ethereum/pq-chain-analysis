---
id: izananftexchange-b25a208b-signed-shortcut-lost
format: 2
title: Order signature check recovers the maker with ECDSA
status: candidate
severity: INFORMATIONAL
justification: validateOrder compares an ecrecover result with the maker; the maker can approve the order directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  name: IzanaNFTExchange
  code: verified
  code_url: https://etherscan.io/address/0xb25a208b6b67deedd2150f4d95cf35776f35b4a4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0dbd6f865e42606d67e67a0b6c42190af0d42c29'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/IzanaNFTExchange.sol
  says: the contract declaration line
  line: 9
  has: contract IzanaNFTExchange is Exchange {
  for:
  - name
- id: hdr-validate
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/ExchangeMain.sol
  says: header of validateOrder
  line: 316
  has: function validateOrder(
  for:
  - evidence-1
- id: whole-validate
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/ExchangeMain.sol
  says: the whole body of validateOrder, which holds the ecrecover comparison with the order's maker
  lines:
  - 316
  - 345
  has: if (ecrecover(hash, sig.v, sig.r, sig.s) == order.maker) {
  for:
  - notes
- id: approved-line
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/ExchangeMain.sol
  says: validateOrder returns true when the order's hash is in approvedOrders
  line: 335
  has: if (approvedOrders[hash]) {
  for:
  - what
- id: compare
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/ExchangeMain.sol
  says: validateOrder returns true when ecrecover of the signature equals the order's maker
  line: 340
  has: if (ecrecover(hash, sig.v, sig.r, sig.s) == order.maker) {
  for:
  - evidence-1
  - justification
  - what
- id: hdr-approve
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/ExchangeMain.sol
  says: header of approveOrder
  line: 352
  has: function approveOrder(
  for:
  - evidence-2
- id: approve-guard
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/ExchangeMain.sol
  says: approveOrder requires the caller to be the order's maker
  line: 358
  has: require(msg.sender == order.maker);
  for:
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/ExchangeMain.sol
  says: approveOrder sets approvedOrders for the order's hash
  line: 369
  has: approvedOrders[hash] = true;
  for:
  - evidence-2
  - justification
  - what
- id: hdr-approve-ext
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/Exchange.sol
  says: header of approveOrder_
  line: 210
  has: function approveOrder_(
  for:
  - what
- id: approve-ext-call
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/Exchange.sol
  says: approveOrder_ calls approveOrder
  line: 245
  has: return approveOrder(order, orderbookInclusionDesired);
  for:
  - what
- id: hdr-validate-ext
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/Exchange.sol
  says: header of validateOrder_
  line: 167
  has: function validateOrder_(
  for:
  - notes
- id: validate-ext-call
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/Exchange.sol
  says: validateOrder_ calls validateOrder
  line: 204
  has: return validateOrder(hashToSign(order), order, Sig(v, r, s));
  for:
  - notes
- id: hdr-atomic
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/ExchangeMain.sol
  says: header of atomicMatch
  line: 828
  has: function atomicMatch(
  for:
  - notes
- id: atomic-buy
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/ExchangeMain.sol
  says: atomicMatch checks the buy order through requireValidOrder
  line: 845
  has: matchOrder.buyHash = requireValidOrder(buy, buySig);
  for:
  - what
- id: atomic-sell
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/ExchangeMain.sol
  says: atomicMatch checks the sell order through requireValidOrder
  line: 852
  has: matchOrder.sellHash = requireValidOrder(sell, sellSig);
  for:
  - what
- id: require-valid
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/ExchangeMain.sol
  says: requireValidOrder calls validateOrder
  line: 274
  has: require(validateOrder(hash, order, sig), "INVALID_ORDER_HASH");
  for:
  - what
- id: no-1271
  bytecode: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the bytes 1626ba7e
  for:
  - notes
- id: valid-true
  call: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  fn: validateOrder_(address[7],uint256[7],uint8,uint8,uint8,uint8,bytes,bytes,bytes,uint8,bytes32,bytes32)(bool)
  args:
  - - '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
    - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
  - - 0
    - 0
    - 0
    - 0
    - 1
    - 0
    - 1
  - 0
  - 1
  - 0
  - 0
  - '0x00'
  - 0x
  - 0x
  - 28
  - '0x6b18fa40b026f5a16b841c0246fd1845fa9f4b44ddecd968a96c6ed9ee744f74'
  - '0x72a3326ea7e275066d2f0b6a83631fdd951b117774953ff5c25df686c95caff7'
  is: true
  says: validateOrder_ returns true for an order with a valid test-key signature
  for:
  - notes
- id: changed-false
  call: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  fn: validateOrder_(address[7],uint256[7],uint8,uint8,uint8,uint8,bytes,bytes,bytes,uint8,bytes32,bytes32)(bool)
  args:
  - - '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
    - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
  - - 0
    - 0
    - 0
    - 0
    - 1
    - 0
    - 2
  - 0
  - 1
  - 0
  - 0
  - '0x00'
  - 0x
  - 0x
  - 28
  - '0x6b18fa40b026f5a16b841c0246fd1845fa9f4b44ddecd968a96c6ed9ee744f74'
  - '0x72a3326ea7e275066d2f0b6a83631fdd951b117774953ff5c25df686c95caff7'
  is: false
  says: the same call with the salt changed to 2 returns false
  for:
  - notes
- id: stub-false
  call: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  fn: validateOrder_(address[7],uint256[7],uint8,uint8,uint8,uint8,bytes,bytes,bytes,uint8,bytes32,bytes32)(bool)
  args:
  - - '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
    - '0x5555555555555555555555555555555555555555'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
  - - 0
    - 0
    - 0
    - 0
    - 1
    - 0
    - 1
  - 0
  - 1
  - 0
  - 0
  - '0x00'
  - 0x
  - 0x
  - 28
  - '0x6b18fa40b026f5a16b841c0246fd1845fa9f4b44ddecd968a96c6ed9ee744f74'
  - '0x72a3326ea7e275066d2f0b6a83631fdd951b117774953ff5c25df686c95caff7'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: false
  says: with ERC-1271-answering code at the maker address, validateOrder_ returns false for that maker
  for:
  - notes
- id: not-finalized
  call: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  fn: cancelledOrFinalized(bytes32)(bool)
  args:
  - '0x316ac77e0e4a70b3a5766529d4676aca218d9858945e64a61ba1beb7acfd4da8'
  is: false
  says: cancelledOrFinalized reads false for the test order's hash
  for:
  - notes
- id: hdr-atomic-ext
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/Exchange.sol
  line: 499
  has: function atomicMatch_(
  says: header of atomicMatch_
  for:
  - what
- id: atomic-ext-public
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/Exchange.sol
  line: 511
  has: ) public payable {
  says: atomicMatch_ is declared public and payable
  for:
  - what
- id: atomic-ext-call
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/Exchange.sol
  line: 513
  has: atomicMatch(
  says: atomicMatch_ calls atomicMatch
  for:
  - what
- id: atomic-guard
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/ExchangeMain.sol
  line: 834
  has: ) internal reentrancyGuard {
  says: atomicMatch carries the reentrancyGuard modifier
  for:
  - what
- id: lock-require
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/libraries/ReentrancyGuarded.sol
  line: 13
  has: require(!reentrancyLock, "Reentrancy detected");
  says: the modifier requires reentrancyLock to be false
  for:
  - what
- id: owner
  call: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  fn: owner()(address)
  is: '0x0DBd6F865E42606d67E67A0B6C42190af0d42C29'
  says: owner() reads this address
  for:
  - notes
- id: approve-ext-public
  source: '0xb25a208b6b67deedd2150f4d95cf35776f35b4a4'
  file: contracts/exchange/Exchange.sol
  line: 221
  has: ) public {
  says: approveOrder_ is declared public
  for:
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
- who: r-0xb25a208b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: validateOrder compares an ecrecover result with the maker; the maker can
    approve the order directly. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: validateOrder returns true on approvedOrders[hash] (line 335) or ecrecover == order.maker (line 340); public atomicMatch_ reaches it via atomicMatch/requireValidOrder; public approveOrder_ reaches approveOrder with require(msg.sender == order.maker) and sets approvedOrders (lines 358, 369). Both halves of PQ-19 have checks. Candidate states what it reads and leaves guards on atomicMatch_ as an open question (rule 6)."
  claims: "8f0b3699c547a8944d7c95e612dc164490f13705b8d7b0aed4315caf81ed660e"
related: []
---

## What happens

Public atomicMatch_ calls atomicMatch (reentrancyGuard). atomicMatch validates orders: true if approvedOrders holds the hash or ecrecover gives the maker. Public approveOrder_ calls approveOrder: msg.sender must be the maker; it sets approvedOrders.

## Evidence

- [validateOrder](https://etherscan.io/address/0xb25a208b6b67deedd2150f4d95cf35776f35b4a4#code) compares the ecrecover result with order.maker.
- [approveOrder](https://etherscan.io/address/0xb25a208b6b67deedd2150f4d95cf35776f35b4a4#code) requires msg.sender to equal order.maker and sets approvedOrders.

## Reviewer notes

### Mechanism

atomic-ext-public, atomic-ext-call, atomic-guard show the public entry reaching atomicMatch; atomic-buy, atomic-sell, require-valid show it reaching validateOrder (whole-validate, compare). approve-guard and approve-act show the maker's approval path. no-1271 shows 1626ba7e absent from the runtime code; stub-false shows false for a maker address with ERC-1271-answering code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: whole-validate holds the whole function body; valid-true and changed-false show validateOrder_ returning both answers, and not-finalized reads false for the test order's hash.

### Questions

- Unread guards on atomicMatch_: order parameters, listing and expiration times against block time, cancelledOrFinalized per order, ordersCanMatch, the registry and transfer-proxy calls. Whether the signed path can run is not stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
