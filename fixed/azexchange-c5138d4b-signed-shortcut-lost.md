---
id: azexchange-c5138d4b-signed-shortcut-lost
format: 2
title: AZExchange makers whose accounts take real code lose signed orders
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
  address: '0xc5138d4bd0ec5c51b6b6bdfcb8528ad9c333af97'
  name: AZExchange
  code: verified
  code_url: https://etherscan.io/address/0xc5138d4bd0ec5c51b6b6bdfcb8528ad9c333af97#code
  copies: 2
  family: 8e91d9553be699387b76ca64021c4255
  upgradeable: 'no'
  admin: '0xdfd4b388467301eb592e41a5a2b9c3a9eb009b1f'
value:
  usd: 12479
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell makers whose accounts will take real code to place orders with order() instead of signing them off
  chain.
evidence_level: source
checks:
- id: trade
  source: '0xc5138d4bd0ec5c51b6b6bdfcb8528ad9c333af97'
  file: AZExchange.sol
  line: 256
  has: (orders[user][hash] || ecrecover(
  says: trade fills an order stored by its maker or whose signature recovers to the maker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order
  source: '0xc5138d4bd0ec5c51b6b6bdfcb8528ad9c333af97'
  file: AZExchange.sol
  line: 248
  has: orders[msg.sender][hash] = true;
  says: order stores the caller's order under the same hash with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0xc5138d4bd0ec5c51b6b6bdfcb8528ad9c333af97'
  file: AZExchange.sol
  line: 222
  has: if (!msg.sender.call.value(amount)()) throw;
  says: withdraw pays the caller's own ETH balance with no signature, forwarding all gas
  for:
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0xc5138d4bd0ec5c51b6b6bdfcb8528ad9c333af97'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc5138d4bd0ec5c51b6b6bdfcb8528ad9c333af97'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: order-call
  call: '0xc5138d4bd0ec5c51b6b6bdfcb8528ad9c333af97'
  data: '0x0b927666000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a plain address can post an order with order()
  for:
  - action
  - evidence-2
  - what
- id: withdraw-call
  call: '0xc5138d4bd0ec5c51b6b6bdfcb8528ad9c333af97'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'a plain address calling withdraw succeeds: no signature is asked'
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc5138d4bd0ec5c51b6b6bdfcb8528ad9c333af97'
  is: '6915054773249162751'
  says: the exchange holds 6.92 ETH
  for:
  - evidence-3
  - whose
- id: fee-bal
  call: '0xc5138d4bd0ec5c51b6b6bdfcb8528ad9c333af97'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xbbe725adb8085880700873e78eef52536b5fadf0'
  is: '6333333751151998'
  says: the fee account is credited only 0.0063 ETH of it
  for:
  - evidence-3
  - whose
- id: fee-acct
  call: '0xc5138d4bd0ec5c51b6b6bdfcb8528ad9c333af97'
  fn: feeAccount()(address)
  is: '0xbbe725adb8085880700873e78eef52536b5fadf0'
  says: the fee account is that address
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c5138d4b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AZExchange: trade() fills a maker order stored with order() or signed with ECDSA and compares the
    recovered address with the user argument; order() posts the same order directly, so only the signed route is
    lost for a migrated maker; no ERC-1271, no fixed gas. INFORMATIONAL PQ-19; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AZExchange.sol:256 fills by stored order or ecrecover, order() at 248 and withdraw at 222 are signature-free; no 1271; all checks ok"
  claims: "86bdc6a7b47070390b47555c9e934e8c857ec44fae153216b260bb16737329a9"
related: []
---

## What happens

This exchange fills a maker's order when the maker signed it with ECDSA or posted it on chain with order(). A maker whose account takes real code loses the signed route only; an EIP-7702 delegation keeps it, and withdrawals take no signature.

## Evidence

- [trade](https://etherscan.io/address/0xc5138d4bd0ec5c51b6b6bdfcb8528ad9c333af97#code) fills an order the maker stored with order() or whose hash recovers to the maker by ecrecover; no ERC-1271.
- [order()](https://etherscan.io/address/0xc5138d4bd0ec5c51b6b6bdfcb8528ad9c333af97#code) stores the caller's order under the same hash with no signature; a plain address can call it.
- The [exchange](https://etherscan.io/address/0xc5138d4bd0ec5c51b6b6bdfcb8528ad9c333af97#code) holds 6.92 ETH, almost all depositors'; withdraw pays a user's own balance with no signature.

## Reviewer notes

### Mechanism

trade (lines 252-263) hashes the order terms with sha256 and fills it when orders[user][hash] is set or when ecrecover of the prefixed hash equals the maker named in the call (line 256), then checks expiry and orderFills. order (246-250) sets orders[msg.sender][hash] for the same hash with no signature, so a maker places the same order by a direct call. availableVolume and testTrade (281-299) use the same test. cancelOrder (306-311) accepts the caller's stored order or its signature; a signed-only order of a maker with real code stops filling at the same moment, so it needs no cancel. withdraw (219-224) and withdrawToken (234-240) pay the caller's own balance with no signature; withdraw forwards all gas. The admin functions (182-212) change only the admin, fee account, fee levels and the account-levels address; none moves deposits.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: trade, availableVolume and cancelOrder call only ecrecover (lines 256, 292, 308), and the code holds neither isValidSignature selector.
- Ruled out: a stored-key notice: the recovered address is compared with the maker named in the call, and that maker can place the same order with order() (lines 246-250).
- Ruled out: locked funds: withdraw and withdrawToken pay the caller's own balance with no signature, and a plain address calling withdraw(0) succeeds.
- Ruled out: a fixed gas amount: ecrecover is a plain Solidity 0.4 call with all remaining gas; the dossier lists no replay and no recovery in the trace window.
- Ruled out: the operator's money: the fee account holds 0.0063 ETH of the 6.92 ETH; the rest is credited to depositors. The admin and fee account are plain accounts with no code.
- Ruled out: another copy: the dossier names a second address with this code; this card speaks of this address only.
- Ruled out: use: the dossier shows 3 calls in the 90 days to the block, the last at block 26,405,908; no check can back that, so the card does not state it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
