---
id: polarisdex-25066b77-signed-shortcut-lost
format: 2
title: PolarisDEX makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Only signed orders stop for a maker that moves to real code; orders posted on chain still trade.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25066b77ae6174d372a9fe2b1d7886a2be150e9b'
  name: PolarisDEX
  code: verified
  code_url: https://etherscan.io/address/0x25066b77ae6174d372a9fe2b1d7886a2be150e9b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3edcb5e562b3551b3b2856b2386658e9ca4111f2'
value:
  usd: 2177
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Post orders on chain with order() instead of signing them before moving a maker account to real code.
evidence_level: source
checks:
- id: trade-sig
  source: '0x25066b77ae6174d372a9fe2b1d7886a2be150e9b'
  file: PolarisDEX.sol
  line: 252
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user)
  says: trade accepts an order posted on chain or one whose ECDSA signature recovers the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-direct
  source: '0x25066b77ae6174d372a9fe2b1d7886a2be150e9b'
  file: PolarisDEX.sol
  lines:
  - 242
  - 246
  has: orders[msg.sender][hash] = true;
  says: order lets the maker post an order on chain by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0x25066b77ae6174d372a9fe2b1d7886a2be150e9b'
  file: PolarisDEX.sol
  line: 304
  has: orders[msg.sender][hash] || ecrecover(
  says: cancelOrder accepts an order posted on chain or signed with ECDSA
  for:
  - evidence-2
- id: withdraw
  source: '0x25066b77ae6174d372a9fe2b1d7886a2be150e9b'
  file: PolarisDEX.sol
  lines:
  - 215
  - 220
  has: if (!msg.sender.call.value(amount)()) revert();
  says: withdraw pays the caller its own balance and takes no signature
  for:
  - what
- id: deposits
  source: '0x25066b77ae6174d372a9fe2b1d7886a2be150e9b'
  file: PolarisDEX.sol
  line: 211
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: deposited ETH is credited to the depositor
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x25066b77ae6174d372a9fe2b1d7886a2be150e9b'
  is: '1206604149252917420'
  says: the contract holds 1.2066 ETH
  for:
  - whose
- id: fee-account
  call: '0x25066b77ae6174d372a9fe2b1d7886a2be150e9b'
  fn: feeAccount()(address)
  is: '0xce3bfa4b7a96672e04989a4879730037f515b498'
  says: the fee account that collects trading fees
  for:
  - whose
- id: fee-balance
  call: '0x25066b77ae6174d372a9fe2b1d7886a2be150e9b'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xce3bfa4b7a96672e04989a4879730037f515b498'
  is: '50072824356477345'
  says: the fee account is credited 0.0501 ETH of what the contract holds; the rest belongs to depositors
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-25066b77, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PolarisDEX (EtherDelta-style): trade accepts an order posted on chain with order() or signed
    with ECDSA; withdraw and on-chain cancel need no signature. INFORMATIONAL PQ-19 notice, not LOW; whose mixed
    (fee account holds 0.0501 of 1.2066 ETH). Refuter agreed.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade (PolarisDEX.sol:252) accepts orders[user][hash] or an ECDSA signature; order (242-246) posts the same order directly; withdraw takes no signature"
  claims: "04399dfa6e24a6caef6a5c1bbd14222d8697a2727eff1c4e17dac1c0e7b4855d"
related: []
---

## What happens

PolarisDEX, an exchange, fills an order that its maker either posted on chain or signed with ECDSA. A maker whose account takes real code can no longer sign orders; posting orders on chain and withdrawing still work, and an EIP-7702 delegation keeps signing.

## Evidence

- [trade](https://etherscan.io/address/0x25066b77ae6174d372a9fe2b1d7886a2be150e9b#code) accepts an order if the maker posted it on chain or its ECDSA signature recovers the maker.
- [order and cancelOrder](https://etherscan.io/address/0x25066b77ae6174d372a9fe2b1d7886a2be150e9b#code) let a maker post or cancel the same order by a direct call.

## Reviewer notes

### Mechanism

trade (lines 248-259) hashes the order with sha256(this, ...) and accepts it if orders[user][hash] is true or ecrecover of the prefixed hash equals user; tradeBalances then moves balances held in the tokens mapping. order (lines 242-246) sets orders[msg.sender][hash], so a maker with real code can still post the order by a direct call. cancelOrder (line 304) accepts the same two forms, and a migrated maker can post an order with order() and then cancel it. availableVolume and testTrade are views with the same check. withdraw and withdrawToken pay the caller its own balance with no signature. At the block the contract holds 1.2066 ETH; 0.0501 ETH of the internal balances belongs to the fee account, the rest is credited to depositors.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: every CALL in the runtime code takes its gas from GAS (all available), so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: an ERC-1271 path: trade, availableVolume and cancelOrder compare ecrecover with the maker directly (lines 252, 288, 304).
- Ruled out: a later on-chain recheck of a signature another party already acted on: the signed order is checked in the same trade call that fills it.
- Ruled out: an upgrade or admin bypass: the admin (an EOA, nonce 99) can only change the admin, fee account, account-levels contract and lower fees (lines 177-208).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
