---
id: etherdelta-373c55c2-signed-shortcut-lost
format: 2
title: EtherDelta makers whose accounts take real code must post orders with order()
status: confirmed
severity: INFORMATIONAL
justification: Only off-chain signed orders of makers with real code stop filling; order() and withdrawals stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x373c55c277b866a69dc047cad488154ab9759466'
  name: EtherDelta
  code: verified
  code_url: https://etherscan.io/address/0x373c55c277b866a69dc047cad488154ab9759466#code
  copies: 2
  family: 6e0c5d249d2919b3ff774c1c9cafd172
  upgradeable: 'no'
  admin: '0x1ed014aec47fae44c9e55bac7662c0b78ae61798'
value:
  usd: 175545
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell makers whose accounts will take real code to place orders with order() instead of signing them off
  chain.
evidence_level: source
checks:
- id: trade
  source: '0x373c55c277b866a69dc047cad488154ab9759466'
  file: EtherDelta.sol
  lines:
  - 254
  - 262
  has: (orders[user][hash] || ecrecover(hash,v,r,s) == user) &&
  says: trade fills an order stored by its maker or whose signature recovers to the maker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order
  source: '0x373c55c277b866a69dc047cad488154ab9759466'
  file: EtherDelta.sol
  lines:
  - 247
  - 252
  has: orders[msg.sender][hash] = true;
  says: order stores the caller's order under the same hash with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x373c55c277b866a69dc047cad488154ab9759466'
  file: EtherDelta.sol
  lines:
  - 219
  - 225
  has: if (!msg.sender.call.value(amount)()) throw;
  says: withdraw pays the caller's own ETH balance with no signature, forwarding all gas
  for:
  - evidence-3
  - justification
  - what
- id: deposit
  source: '0x373c55c277b866a69dc047cad488154ab9759466'
  file: EtherDelta.sol
  lines:
  - 214
  - 217
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: deposits are credited to each user's own balance
  for:
  - evidence-3
  - whose
- id: order-call
  call: '0x373c55c277b866a69dc047cad488154ab9759466'
  data: '0x0b927666000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a plain address can post an order with order()
  for:
  - action
- id: withdraw-call
  call: '0x373c55c277b866a69dc047cad488154ab9759466'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'a plain address calling withdraw succeeds: no signature is asked'
  for:
  - evidence-3
  - what
- id: tx-trade
  tx: '0x53f4551632318d16c7bb98160f9ebd326febd7a2599a0c50146dd370aa5e967f'
  to: '0x373c55c277b866a69dc047cad488154ab9759466'
  ok: true
  says: a real trade succeeded at block 3,001,198
  for:
  - evidence-2
- id: not-stored
  call: '0x373c55c277b866a69dc047cad488154ab9759466'
  fn: orders(address,bytes32)(bool)
  args:
  - '0xcc035f783bcbf614137aab20dc0d41b510ed679d'
  - '0xc5da6800edccf82bb1c6340361fb06ec6a5e54f4766d00767acd71cf28dcedcf'
  is: false
  says: the maker of that trade never stored the order with order(), so the trade passed on the maker's signature
  for:
  - evidence-2
- id: filled
  call: '0x373c55c277b866a69dc047cad488154ab9759466'
  fn: orderFills(address,bytes32)(uint256)
  args:
  - '0xcc035f783bcbf614137aab20dc0d41b510ed679d'
  - '0xc5da6800edccf82bb1c6340361fb06ec6a5e54f4766d00767acd71cf28dcedcf'
  is: '190308889828111350000'
  says: the order hash is the one that trade filled, by exactly the trade's amount
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x373c55c277b866a69dc047cad488154ab9759466'
  is: '97273415388764212154'
  says: the exchange holds 97.27 ETH
  for:
  - evidence-3
  - whose
- id: fee-bal
  call: '0x373c55c277b866a69dc047cad488154ab9759466'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x1ed014aec47fae44c9e55bac7662c0b78ae61798'
  is: '425691074243926'
  says: the fee account holds only 0.000425691074243926 ETH of it
  for:
  - evidence-3
  - whose
- id: fee-acct
  call: '0x373c55c277b866a69dc047cad488154ab9759466'
  fn: feeAccount()(address)
  is: '0x1ed014aec47fae44c9e55bac7662c0b78ae61798'
  says: the fee account is the admin's address
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-373c55c2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EtherDelta: trade fills an order the maker stored with order() or signed (ecrecover of the raw
    sha256 hash == maker); order() places the same order with the same fill tracking, so PQ-19; no ERC-1271; withdraw
    forwards all gas minus 34,050. 97.27 ETH of depositors (fee account 0.000426 ETH); admin 0x1ed0...1798 sets
    fees only. Re-rated LOW -> INFORMATIONAL PQ-19, liveness. Consistent with contract-c3c12a9e. Refuter agreed
    with no objection.'
related: []
---

## What happens

This EtherDelta fills a maker's order when the maker signed it with ECDSA or posted it on chain with order(). A maker whose account takes real code loses the signed route only; an EIP-7702 delegation keeps it, and withdrawals take no signature.

## Evidence

- [trade](https://etherscan.io/address/0x373c55c277b866a69dc047cad488154ab9759466#code) fills an order the maker stored with order() or whose hash recovers to the maker by ecrecover; no ERC-1271.
- [A real trade](https://etherscan.io/tx/0x53f4551632318d16c7bb98160f9ebd326febd7a2599a0c50146dd370aa5e967f) filled an order its maker had signed off chain and never stored with order().
- The [exchange](https://etherscan.io/address/0x373c55c277b866a69dc047cad488154ab9759466#code) holds 97.27 ETH, nearly all users' deposits; withdraw pays a user's own balance with no signature.

## Reviewer notes

### Mechanism

trade (lines 254-266) hashes the order terms with sha256 and fills it when orders[user][hash] is set or when ecrecover(hash, v, r, s) equals the maker named in the call, then checks expiry and orderFills. order (247-252) sets orders[msg.sender][hash] for the same hash with no signature, so a maker places the same order by a direct call. availableVolume and testTrade (284-302) use the same test; cancelOrder (309-314) accepts the caller's stored order or its signature, so a maker with code calls order() and then cancelOrder. withdraw (219-225) and withdrawToken (235-241) pay the caller's own balance with no signature; withdraw forwards all gas. The admin functions (181-212) change only the admin, fee account, fee levels and account-levels contract; none moves user balances. A maker whose account takes real code makes ecrecover return nothing, so only its off-chain signed orders stop filling.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: trade, availableVolume and cancelOrder call only ecrecover (lines 259, 295, 312).
- Ruled out: a stored-key notice: the recovered address is compared with the maker named in the trade, and that maker can place the same order with order() (lines 247-252).
- Ruled out: locked funds: withdraw and withdrawToken pay the caller's own balance with no signature; withdraw forwards all gas (line 222), and a plain address calling withdraw(0) succeeds.
- Ruled out: a fixed gas amount: ecrecover is called by the compiler with all remaining gas; the dossier lists no replay.
- Ruled out: the operator's money: the fee account holds 0.000425691074243926 ETH of the 97.27 ETH; the rest is credited to depositors.
- Ruled out: the filed card contract-c3c12a9e-signed-shortcut-lost is another EtherDelta-style exchange (unverified, another family); this card is consistent with it. The dossier names no other copy of this code; the family's richest address is this one.
- Ruled out: the old LOW rating: a maker must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
