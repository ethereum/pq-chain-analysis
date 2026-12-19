---
id: seeddex-cf25ebd5-signed-shortcut-lost
format: 2
title: SEEDDEX makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: A maker that moves to real code loses only off-chain signed orders; orders posted on chain still
  trade.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf25ebd54120cf2e4137fab0a91a7f7403a5debf'
  name: SEEDDEX
  code: verified
  code_url: https://etherscan.io/address/0xcf25ebd54120cf2e4137fab0a91a7f7403a5debf#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaa7f848d8dfd733d23e610cb2c84d1f1d1747c95'
value:
  usd: 5154
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Post orders on chain with order() instead of signing them off chain before moving a maker account to real
  code.
evidence_level: source
checks:
- id: trade-sig
  source: '0xcf25ebd54120cf2e4137fab0a91a7f7403a5debf'
  file: SEEDDEX.sol
  line: 459
  has: (orders[user][hash] || ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user)
  says: trade() accepts an order posted on chain or signed with ECDSA by the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-onchain
  source: '0xcf25ebd54120cf2e4137fab0a91a7f7403a5debf'
  file: SEEDDEX.sol
  lines:
  - 429
  - 434
  has: orders[msg.sender][hash] = true;
  says: order() records the caller's order on chain with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0xcf25ebd54120cf2e4137fab0a91a7f7403a5debf'
  file: SEEDDEX.sol
  line: 333
  has: tokens[0][msg.sender] = SafeMath.add(tokens[0][msg.sender], msg.value);
  says: ETH sent to the contract is credited to the depositor's balance
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcf25ebd54120cf2e4137fab0a91a7f7403a5debf'
  is: '1180488755893633406'
  says: the contract holds 1.18 ETH at the block
  for:
  - whose
- id: no-fixed-gas
  bytecode: '0xcf25ebd54120cf2e4137fab0a91a7f7403a5debf'
  has: 610bb8
  absent: true
  says: the runtime code pushes no constant 3,000 gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cf25ebd5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). SEEDDEX''s trade() (line 459) accepts an order
    posted on chain or one whose ecrecover matches the maker, with no ERC-1271 path; order() (line 432) and cancelOrder
    (line 602) work without a signature, and ETH withdrawal forwards all gas, so nothing locks. The 1.18 ETH and
    329 LINK are users'' (the fee account owns 0.000315 ETH and 1.07 LINK). The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SEEDDEX.sol:459 accepts orders[user][hash] or ecrecover == user, and order() (lines 429-434) sets orders[msg.sender][hash] with no signature, so the direct path remains."
  claims: "df1c9c50c33327b8ca0640375052db99e4883f2fb83b8f9de7eb5c8f7d02e3d8"
related: []
---

## What happens

SEEDDEX, an exchange holding its depositors' balances, fills an order that the maker posted on chain or signed with ECDSA. A maker whose account takes real code can no longer sign orders; posting them on chain keeps working, and an EIP-7702 delegation keeps signing.

## Evidence

- [trade()](https://etherscan.io/address/0xcf25ebd54120cf2e4137fab0a91a7f7403a5debf#code), line 459: an order counts if it was posted on chain or if ecrecover(...) == user.
- [order()](https://etherscan.io/address/0xcf25ebd54120cf2e4137fab0a91a7f7403a5debf#code), line 432, records the caller's order on chain without a signature.

## Reviewer notes

### Mechanism

trade() (lines 456-466) hashes the order with keccak256(this, ...) and requires orders[user][hash] or ecrecover(eth-signed hash, v, r, s) == user, then moves balances in tradeBalances. order() (lines 429-434) sets orders[msg.sender][hash] for the caller with no signature, so a maker with real code still trades by posting orders. cancelOrder (lines 600-605) uses the same either-or check against msg.sender: a maker cancels an off-chain signed order while it is still an ECDSA key; after it takes real code that order cannot be filled anyway. withdraw (343-348) and withdrawToken (394-400) pay the caller its own balance and take no signature, so nothing is locked. No ERC-1271 path. Not upgradeable; admin 0xaa7f...7c95 is an account without code that can change the admin, fee account and successor; the manager can change fees. Neither can move deposits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the runtime code has no PUSH2 3000 (0x610bb8); every CALL takes its gas from GAS.
- Ruled out: a signature another party relies on later (rated finding): an order is checked in the same call that fills it, and the maker can cancel it by a direct call before migrating.
- Ruled out: funds locked: withdraw and withdrawToken pay the caller with no signature (lines 343-348, 394-400).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
