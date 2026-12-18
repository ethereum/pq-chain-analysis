---
id: cryptex-98ca85c5-signed-shortcut-lost
format: 2
title: Cryptex makers whose accounts take real code can no longer trade by signed order
status: confirmed
severity: INFORMATIONAL
justification: Only a maker that moves its own account to real code loses the signed path; it can still post the
  same order on chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98ca85c59dee34dbc26667eac04f13e39f5f765a'
  name: Cryptex
  code: verified
  code_url: https://etherscan.io/address/0x98ca85c59dee34dbc26667eac04f13e39f5f765a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0099f456e88e0bf635f6b2733e4228a2b5749675'
value:
  usd: 1803
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to post orders on chain with order() and cancel with cancelOrder() before moving their accounts
  to real code.
evidence_level: source
checks:
- id: trade-sig
  source: '0x98ca85c59dee34dbc26667eac04f13e39f5f765a'
  file: Cryptex.sol
  line: 278
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user) &&
  says: trade() takes an order posted on chain or one whose ECDSA signer is the maker
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: order-onchain
  source: '0x98ca85c59dee34dbc26667eac04f13e39f5f765a'
  file: Cryptex.sol
  lines:
  - 263
  - 266
  has: orders[msg.sender][hash] = true;
  says: order() lets a maker post an order by calling directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0x98ca85c59dee34dbc26667eac04f13e39f5f765a'
  file: Cryptex.sol
  line: 342
  has: if (!(orders[msg.sender][hash] || ecrecover(
  says: cancelOrder() accepts an on-chain order of the caller without a signature
  for:
  - action
- id: deposit
  source: '0x98ca85c59dee34dbc26667eac04f13e39f5f765a'
  file: Cryptex.sol
  line: 232
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: ETH deposited is credited to the depositor
  for:
  - whose
- id: withdraw
  source: '0x98ca85c59dee34dbc26667eac04f13e39f5f765a'
  file: Cryptex.sol
  line: 239
  has: if (!msg.sender.call.value(amount)()) throw;
  says: withdraw() pays the caller with a full-gas call and takes no signature
  for:
  - notes
- id: no-proxy
  storage: '0x98ca85c59dee34dbc26667eac04f13e39f5f765a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x98ca85c59dee34dbc26667eac04f13e39f5f765a'
  is: '999220088999899998'
  says: the contract holds about 1 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-98ca85c5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Cryptex exchange (verified): trade() fills a maker''s order when it was posted on chain with
    order() or signed with ECDSA by the maker, and cancelOrder() takes either form too. A maker with real code keeps
    order() and cancelOrder(). Re-rated LOW -> INFORMATIONAL PQ-19, liveness: withdraw() pays with a full-gas call
    and needs no signature. No ERC-1271 path and no proxy. Holds about 1 ETH, of which 0.12 ETH is the fee pool
    and the rest user deposits, so ''users''. No team named (neither source nor chain names it). Last recovery 2017;
    dormant but never retired. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade (Cryptex.sol:278) takes an on-chain order or the maker's ECDSA signature; order() (263-266) posts the same order directly, as PQ-19 requires"
  claims: "0d6ecd023d044a3adea1e72005ecd8c6226c8f5e0e4adab17fb3beafa0d95a9d"
related: []
---

## What happens

Cryptex, a 2017 exchange, fills an order if its maker posted it on chain or signed it with ECDSA. A maker whose account takes real code can no longer sign orders; an EIP-7702 delegation keeps working.

## Evidence

- [trade()](https://etherscan.io/address/0x98ca85c59dee34dbc26667eac04f13e39f5f765a#code) accepts an order posted on chain or one whose ECDSA signer is the maker.

## Reviewer notes

### Mechanism

trade() (lines 269-286) hashes the order with sha256(this, ...) and accepts it if orders[user][hash] is set or ecrecover(sha3(prefix, hash), v, r, s) == user; tradeBalances then moves balances between maker and taker. order() (lines 263-267) sets orders[msg.sender][hash] without a signature, so a maker with real code can post the same order directly. cancelOrder (lines 340-345) accepts the on-chain order or a signature from msg.sender, and is called by the maker itself. availableVolume uses the same test as trade(). Deposits are credited to the depositor; withdraw() (lines 236-241) pays the caller with a full-gas call and needs no signature. No ERC-1271. No proxy (EIP-1967 slot empty); admin 0x0099...9675 can change the admin, trade fee and gas fee only. tradeFee() is 0.005 ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds locked: withdraw() and withdrawToken() pay the caller without a signature, and withdraw() forwards all gas (lines 236-241).
- Ruled out: an ERC-1271 path for makers with code: trade(), availableVolume() and cancelOrder() have none.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and the source has no upgrade function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
