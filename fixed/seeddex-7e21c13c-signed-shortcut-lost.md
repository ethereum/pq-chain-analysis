---
id: seeddex-7e21c13c-signed-shortcut-lost
format: 2
title: SeedDex makers whose accounts take real code must post orders on chain
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves to real code; that maker can still post and cancel orders on chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e21c13cac00528f5217f8c0c06706a91afe4a48'
  name: SeedDex
  code: verified
  code_url: https://etherscan.io/address/0x7e21c13cac00528f5217f8c0c06706a91afe4a48#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaa7f848d8dfd733d23e610cb2c84d1f1d1747c95'
value:
  usd: 699
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers whose accounts move to real code to post and cancel orders on chain with order() and cancelOrder().
evidence_level: source
checks:
- id: signed-order
  source: '0x7e21c13cac00528f5217f8c0c06706a91afe4a48'
  file: SeedDex.sol
  line: 354
  has: (orders[user][hash] || ecrecover(
  says: trade accepts an order posted on chain or one whose ECDSA signature recovers the maker
  for:
  - evidence-1
  - justification
  - what
- id: order-onchain
  source: '0x7e21c13cac00528f5217f8c0c06706a91afe4a48'
  file: SeedDex.sol
  lines:
  - 324
  - 327
  has: orders[msg.sender][hash] = true;
  says: order() lets the maker post an order directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0x7e21c13cac00528f5217f8c0c06706a91afe4a48'
  file: SeedDex.sol
  lines:
  - 509
  - 512
  has: require ((orders[msg.sender][hash] || ecrecover(
  says: cancelOrder accepts an order the caller posted on chain or signed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposits
  source: '0x7e21c13cac00528f5217f8c0c06706a91afe4a48'
  file: SeedDex.sol
  lines:
  - 226
  - 227
  has: tokens[0][msg.sender] = tokens[0][msg.sender].add(msg.value);
  says: ETH sent to deposit is credited to the depositor
  for:
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7e21c13cac00528f5217f8c0c06706a91afe4a48'
  is: '387362865409297600'
  says: the exchange holds 0.387 ETH
  for:
  - what
- id: fee-account
  call: '0x7e21c13cac00528f5217f8c0c06706a91afe4a48'
  fn: feeAccount()(address)
  is: '0x9dbf9b49104f428bfa2d13985f3beec49ac2eec6'
  says: the account that receives trading fees
  for:
  - what
  - whose
- id: fee-balance
  call: '0x7e21c13cac00528f5217f8c0c06706a91afe4a48'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x9dbf9b49104f428bfa2d13985f3beec49ac2eec6'
  is: '0'
  says: the fee account holds no ETH inside the exchange
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7e21c13c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SeedDex (verified exchange): trade and cancelOrder accept an order the maker posted on chain
    with order() or one it signed with ECDSA (lines 354, 511), with no ERC-1271 path. A maker whose account takes
    real code loses only the signed way and can still post and cancel on chain: a migration notice (PQ-19), re-rated
    from the old LOW to INFORMATIONAL. The 0.387 ETH is depositors'' (the admin, manager and fee accounts hold none
    inside); migrateFunds also leaves nothing locked. No call in 90 days. The refuter agreed. Read by the reader;
    no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade/cancelOrder accept orders[user][hash] or ecrecover(user); order()/cancelOrder() let the maker post the same act on chain with no signature"
  claims: "9f94213acc66ea3774c6d42618fcb654a28dfd894d52974700edf491a0172382"
related: []
---

## What happens

SeedDex, an exchange holding 0.39 ETH of its depositors, fills a maker's order if the maker signed it with ECDSA or posted it on chain. A maker whose account takes real code can no longer sign orders or cancels; posting them on chain still works, and an EIP-7702 delegation keeps signing.

## Evidence

- [trade](https://etherscan.io/address/0x7e21c13cac00528f5217f8c0c06706a91afe4a48#code) fills an order posted with order() or one whose ECDSA signature recovers the maker.
- [cancelOrder](https://etherscan.io/address/0x7e21c13cac00528f5217f8c0c06706a91afe4a48#code) takes the same two paths, so a maker can cancel an order it posted on chain.

## Reviewer notes

### Mechanism

trade (lines 351-361) hashes the order with the contract address and accepts it when orders[user][hash] is set or ecrecover of the prefixed hash equals user; tradeBalances then moves balances held in the contract between the maker and msg.sender. order (lines 324-329) sets orders[msg.sender][hash] with no signature, so a maker can post any order directly. cancelOrder (lines 509-514) accepts the same two paths for msg.sender and sets the fill to the full amount. After EIP-8151 a maker whose account has real code recovers nothing, so its signed orders and signed cancels stop counting; the on-chain path is unchanged. Deposits and withdrawals use msg.sender and no signature. No ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: the source has no isValidSignature call.
- Ruled out: a lost act: order() posts the same order and cancelOrder accepts an on-chain order, so nothing is locked; the taker side uses msg.sender only.
- Ruled out: something breaking with nobody migrating: ecrecover is Solidity's built-in, which passes the remaining gas, and the dossier lists no replays.
- Ruled out: operator money in the balance: the fee account read at the block (0x9dbf...eec6) holds no ETH balance inside the exchange; deposit credits msg.sender.
- Ruled out: a closed path: no pause exists; successor() is set (0xd4cc...f712) but trade does not read it. Dossier leads: no call in the 90 days to the block, and the recoveries a public table holds run from January 2019 (blocks 7,027,487 to 7,088,719).
- Ruled out: withdraw pays with a 2,300-gas transfer; this is not a recovery effect, and migrateFunds moves a balance to another exchange without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
