---
id: ethmall-2b44d685-signed-shortcut-lost
format: 2
title: Ethmall makers whose accounts take real code must post orders on chain
status: confirmed
severity: INFORMATIONAL
justification: Only signed orders stop for a maker with real code; orders posted on chain still fill, and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b44d68555899dbc1ab0892e7330476183dbc932'
  name: Ethmall
  code: verified
  code_url: https://etherscan.io/address/0x2b44d68555899dbc1ab0892e7330476183dbc932#code
  copies: 6
  family: d2b7c998c0fd1af1c67fd6efeac7c1ab
  upgradeable: 'no'
  admin: '0x693baf49257587efb2f0879843c862ec97a48a99'
value:
  usd: 1868
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Post orders on chain with order() instead of signing them before moving a maker's account to real code.
evidence_level: source
checks:
- id: trade-sig
  source: '0x2b44d68555899dbc1ab0892e7330476183dbc932'
  file: Ethmall.sol
  line: 256
  has: (orders[user][hash] || ecrecover(
  says: trade accepts an order posted on chain or one whose ECDSA signature recovers the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-direct
  source: '0x2b44d68555899dbc1ab0892e7330476183dbc932'
  file: Ethmall.sol
  lines:
  - 246
  - 250
  has: orders[msg.sender][hash] = true;
  says: order posts an order on chain for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0x2b44d68555899dbc1ab0892e7330476183dbc932'
  file: Ethmall.sol
  line: 308
  has: if (!(orders[msg.sender][hash] || ecrecover(
  says: cancelOrder accepts the caller's on-chain order or its ECDSA signature
  for:
  - what
- id: deposit
  source: '0x2b44d68555899dbc1ab0892e7330476183dbc932'
  file: Ethmall.sol
  line: 215
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: ETH sent in is credited to the depositor's own balance
  for:
  - whose
- id: withdraw
  source: '0x2b44d68555899dbc1ab0892e7330476183dbc932'
  file: Ethmall.sol
  lines:
  - 219
  - 224
  has: if (!msg.sender.call.value(amount)()) throw;
  says: withdraw pays the caller its own balance with all gas and takes no signature
  for:
  - justification
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2b44d68555899dbc1ab0892e7330476183dbc932'
  is: '1035120273694549144'
  says: the contract holds 1.035 ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2b44d685, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: an INFORMATIONAL migration notice, not LOW. Nothing breaks unless the
    key holder moves its own account to code.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade line 256 accepts orders[user][hash] or ecrecover == user; order() (246-250) posts without signature; cancel line 308 same; withdraw takes no signature"
  claims: "eb54ccc837734aeb537fc9dfe8ba1e40b91f11a50a9c259bc3ea42ba087e5345"
related: []
---

## What happens

Ethmall, an EtherDelta-style exchange, fills an order its maker posted on chain or signed with ECDSA, and cancels one the same way. A maker whose account takes real code can no longer sign orders; posting and cancelling on chain still work, and an EIP-7702 delegation keeps working.

## Evidence

- [trade](https://etherscan.io/address/0x2b44d68555899dbc1ab0892e7330476183dbc932#code) accepts an order if the maker posted it on chain or if its ECDSA signature recovers the maker.
- [order](https://etherscan.io/address/0x2b44d68555899dbc1ab0892e7330476183dbc932#code) lets the maker post the same order on chain with no signature.

## Reviewer notes

### Mechanism

trade (lines 252-263) hashes the order with sha256(this, ...) and accepts it when orders[user][hash] is set or ecrecover of the eth_sign hash equals user; tradeBalances then moves balances. order (lines 246-250) sets orders[msg.sender][hash] with no signature, so a maker with real code keeps the same act by a direct call. cancelOrder (lines 306-311) accepts either the on-chain order or the signature of msg.sender. availableVolume and testTrade are views with the same test. withdraw and withdrawToken (lines 219-240) take no signature and forward all gas, so deposits stay withdrawable. At the block the contract holds 1.035 ETH, credited to depositors' balances (fee account share 0.0066 ETH); feeTake is 0.3% and accountLevelsAddr is zero.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for makers with code: trade and cancelOrder have none (lines 256, 308).
- Ruled out: a rated issue (signature already relied on): a taker holding a signed order has not acted on it before the fill; the fill checks it in the same call.
- Ruled out: breaks by itself: no fixed gas amount for the recovery; ecrecover is a plain precompile call in Solidity 0.4, which forwards the available gas.
- Ruled out: a locked exit: withdraw sends with msg.sender.call.value, all gas, and needs no signature (lines 219-224).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
