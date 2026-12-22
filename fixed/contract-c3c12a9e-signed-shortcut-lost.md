---
id: contract-c3c12a9e-signed-shortcut-lost
format: 2
title: Makers whose accounts take real code must post orders on chain with order()
status: candidate
severity: INFORMATIONAL
justification: Only off-chain signed orders of makers with real code stop filling; order() and withdrawals stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3c12a9e63e466a3ba99e07f3ef1f38b8b81ae1b'
  code: bytecode
  code_url: https://etherscan.io/address/0xc3c12a9e63e466a3ba99e07f3ef1f38b8b81ae1b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x194afbf7a5000eef3e166e1771efbaf5bf9f8611'
value:
  usd: 182081
  whose: users
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Tell makers whose accounts will take real code to place orders with order() instead of signing them off
  chain.
evidence_level: bytecode
checks:
- id: or
  bytecode: '0xc3c12a9e63e466a3ba99e07f3ef1f38b8b81ae1b'
  has: 54906101000a900460ff1680610cff57
  says: trade skips the recovery when orders[maker][hash] is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0xc3c12a9e63e466a3ba99e07f3ef1f38b8b81ae1b'
  has: 8573ffffffffffffffffffffffffffffffffffffffff1660018260405180807f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: otherwise it recovers, by address 1, the eth_sign-prefixed order hash
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xc3c12a9e63e466a3ba99e07f3ef1f38b8b81ae1b'
  has: 6000866161da5a03f11515610cde57fe5b50506020604051035173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address must equal the maker argument
  for:
  - evidence-1
  - justification
  - what
- id: store
  bytecode: '0xc3c12a9e63e466a3ba99e07f3ef1f38b8b81ae1b'
  has: '60016006600033'
  says: order() sets orders[msg.sender][hash] to true
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc3c12a9e63e466a3ba99e07f3ef1f38b8b81ae1b'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc3c12a9e63e466a3ba99e07f3ef1f38b8b81ae1b'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: sel-trade
  selector: '0xc3c12a9e63e466a3ba99e07f3ef1f38b8b81ae1b'
  fn: trade(address,uint256,address,uint256,uint256,uint256,address,uint8,bytes32,bytes32,uint256)
  says: trade takes the maker, the order terms and v, r, s
  for:
  - evidence-2
  - what
- id: sel-order
  selector: '0xc3c12a9e63e466a3ba99e07f3ef1f38b8b81ae1b'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  says: order() posts an order on chain with no signature
  for:
  - action
  - justification
  - what
- id: sel-withdraw
  selector: '0xc3c12a9e63e466a3ba99e07f3ef1f38b8b81ae1b'
  fn: withdraw(uint256)
  says: withdraw takes only an amount
  for:
  - justification
  - what
  - whose
- id: sel-withdraw-token
  selector: '0xc3c12a9e63e466a3ba99e07f3ef1f38b8b81ae1b'
  fn: withdrawToken(address,uint256)
  says: withdrawToken takes only a token and an amount
  for:
  - what
- id: sel-balance
  selector: '0xc3c12a9e63e466a3ba99e07f3ef1f38b8b81ae1b'
  fn: balanceOf(address,address)
  says: balances are kept per token and per user
  for:
  - whose
- id: tx-trade
  tx: '0x54c91da067e0f99c52d90d6d2ae25936d61223cacda92e7d5d45a51d3c871c24'
  to: '0xc3c12a9e63e466a3ba99e07f3ef1f38b8b81ae1b'
  ok: true
  says: a real trade of an off-chain signed order succeeded
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc3c12a9e63e466a3ba99e07f3ef1f38b8b81ae1b'
  is: '100839491717425174653'
  says: the exchange holds 100.84 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c3c12a9e, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EtherDelta-style exchange (bytecode; candidate). trade fills an order if the maker
    stored it with order() or if ecrecover of the eth_sign hash equals the maker named in the call; order() places
    the same order (same hash and fill tracking), so PQ-19; no ERC-1271. withdraw forwards all gas minus 34,050
    (not 2,300); 100.84 ETH of users. Admin 0x194a...8611 sets fees only. Re-rated LOW -> INFORMATIONAL PQ-19, liveness.
    Refuter agreed with no objection.'
related: []
---

## What happens

This exchange fills a maker's order when the maker signed it with ECDSA or posted it on chain with order(). A maker whose account takes real code loses the signed route only; an EIP-7702 delegation keeps it, and withdrawals take no signature.

## Evidence

- [Runtime code](https://etherscan.io/address/0xc3c12a9e63e466a3ba99e07f3ef1f38b8b81ae1b#code) fills an order the maker stored with order() or whose signed hash recovers to the maker; no ERC-1271.
- [A real trade](https://etherscan.io/tx/0x54c91da067e0f99c52d90d6d2ae25936d61223cacda92e7d5d45a51d3c871c24) filled an order its maker had signed off chain.

## Reviewer notes

### Mechanism

Unverified; read from bytecode. EtherDelta-style exchange (selectors trade, order, cancelOrder, availableVolume, testTrade, deposit, withdraw, depositToken, withdrawToken, tokens, admin). trade (0x0a19b14a, body 0xa7a) computes the order hash with sha256, then accepts the order if orders[user][hash] (slot 6) is set (pc 0xbf7-0xc06 short-circuits past the recovery) or if ecrecover (address 1, gas = all but 25,050) of keccak('\x19Ethereum Signed Message:\n32', hash) with the given v, r, s equals the maker argument (pc 0xcd6-0xcfe); then it checks expiry and orderFills. order() (0x0b927666) sets orders[msg.sender][hash] = true with no signature, so a maker places the same order directly. availableVolume and cancelOrder hold the other two recoveries (pc 0x2b12, 0x14a2). withdraw and withdrawToken pay msg.sender from its own balance with no signature. admin() is 0x194afbf7; its functions (changeFeeMake, changeFeeTake, changeFeeRebate, changeFeeAccount, changeAccountLevels, changeAdmin) do not reach the order check as read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A stored-key notice: the recovered address is compared with the maker named in the trade, and that maker can place the same order by a direct call to order().
- Ruled out: An ERC-1271 route: the code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: A fixed gas amount: each precompile CALL forwards all gas but 25,050, not a constant.
- Ruled out: Locked funds: withdraw and withdrawToken pay the caller's own balance with no signature.
- Ruled out: The old LOW rating: a maker must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
