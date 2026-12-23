---
id: etherdex-8af4dfc5-signed-shortcut-lost
format: 2
title: EtherDEX makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Only signed orders stop for a maker with real code; posting the order on chain still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8af4dfc5c55ef2d3bce511e4c14d631253533540'
  name: EtherDEX
  code: verified
  code_url: https://etherscan.io/address/0x8af4dfc5c55ef2d3bce511e4c14d631253533540#code
  copies: 1
  upgradeable: 'no'
  admin: '0x97f1d54057e62e132f6cdd47569e685ca1746591'
value:
  usd: 23
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to post orders on chain with order() instead of signing them once their accounts take real code.
evidence_level: source
checks:
- id: signed-order
  source: '0x8af4dfc5c55ef2d3bce511e4c14d631253533540'
  file: EtherDEX.sol
  line: 158
  has: (orders[user][hash] || ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), v,
    r, s) == user) &&
  says: trade() takes an order posted on chain by the maker or one whose ECDSA signature recovers the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: post-order
  source: '0x8af4dfc5c55ef2d3bce511e4c14d631253533540'
  file: EtherDEX.sol
  lines:
  - 148
  - 152
  has: orders[msg.sender][hash] = true;
  says: order() records the caller's order on chain from a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposits
  source: '0x8af4dfc5c55ef2d3bce511e4c14d631253533540'
  file: EtherDEX.sol
  line: 116
  has: tokens[0][msg.sender] = SafeMath.add(tokens[0][msg.sender], msg.value);
  says: ETH the contract holds is credited to its depositors
  for:
  - whose
- id: not-deprecated
  call: '0x8af4dfc5c55ef2d3bce511e4c14d631253533540'
  fn: isContractDeprecated()(bool)
  is: false
  says: the contract is not marked deprecated at the block
  for:
  - notes
- id: no-next
  call: '0x8af4dfc5c55ef2d3bce511e4c14d631253533540'
  fn: nextContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no successor exchange is set
  for:
  - notes
- id: admin-eoa
  code: '0x97f1d54057e62e132f6cdd47569e685ca1746591'
  is: empty
  says: the admin is an account with no code
  for:
  - notes
- id: admin-nonce
  nonce: '0x97f1d54057e62e132f6cdd47569e685ca1746591'
  is: 3
  says: the admin account has a nonce of 3
  for:
  - notes
- id: gas-forward
  bytecode: '0x8af4dfc5c55ef2d3bce511e4c14d631253533540'
  has: 6000865af1
  says: precompile calls pass all remaining gas (PUSH1 0 DUP7 GAS CALL)
  for:
  - notes
- id: no-proxy
  storage: '0x8af4dfc5c55ef2d3bce511e4c14d631253533540'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8af4dfc5c55ef2d3bce511e4c14d631253533540'
  is: 13000000002240546
  says: the contract holds about 0.013 ETH
  for:
  - notes
- id: trade-guards
  source: '0x8af4dfc5c55ef2d3bce511e4c14d631253533540'
  file: EtherDEX.sol
  lines:
  - 157
  - 161
  has: block.number <= expires &&
  says: trade() checks only the order's posting or signature, its expiry and its remaining volume; no pause or deprecation
    flag
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8af4dfc5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EtherDEX: trade fills a posted order or one whose signature ecrecovers to the maker, no ERC-1271;
    order() posts it directly; not deprecated. LOW to INFORMATIONAL signed-shortcut notice (PQ-19). Refuter agrees;
    verify_card accepted. Noted, not on the card: withdraw pays ETH by a 2,300-gas transfer; a maker with code can
    still move value out through orders and withdrawToken.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade accepts a posted order or an ecrecover match to the maker (signed-order); order() posts it directly (post-order); no pause (trade-guards)"
  claims: "e662de6782746e3cc4d7205d92d616e28401753939ccffb8dee2cfa1156a9ddb"
related: []
---

## What happens

EtherDEX fills a maker's order if the maker posted it on chain or signed it with ECDSA; no pause or flag stops trading. A maker whose account takes real code can no longer sign orders, but can still post them on chain; an EIP-7702 delegation keeps signing.

## Evidence

- [trade()](https://etherscan.io/address/0x8af4dfc5c55ef2d3bce511e4c14d631253533540#code) accepts an order if it was posted on chain or if ecrecover returns the maker.
- [order()](https://etherscan.io/address/0x8af4dfc5c55ef2d3bce511e4c14d631253533540#code) lets the maker post the same order on chain by a direct call, with no signature.

## Reviewer notes

### Mechanism

trade() (lines 154-165) hashes the order with sha256(this, ...) and accepts it if orders[user][hash] is set or ecrecover of the eth_sign hash equals user, the block is not past expires and the fill fits amountGet; tradeBalances then moves balances between the maker (user) and the taker (msg.sender). order() (lines 148-152) sets orders[msg.sender][hash] from a direct call. cancelOrder (lines 185-190) uses the same either-or test for msg.sender, so a maker with real code cancels an order it posted on chain directly; an order it signed before migrating can no longer be filled, because the recovery returns nothing for it. availableVolume and testTrade are views with the same test. Nothing on trade() checks isContractDeprecated, which is false at the block; deprecate() is admin-only and blocks only deposits from other exchange versions. No ERC-1271 path, no signature library: a bare ecrecover. Deposits and withdrawals use msg.sender and need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with real code: trade(), availableVolume() and cancelOrder() call only ecrecover (lines 158, 173, 187); no signature library is used.
- Ruled out: a gas amount fixed in the code: every precompile call in the runtime code passes GAS (the bytes DUP7 GAS CALL), so the higher recovery price does not break it by itself.
- Ruled out: a signature checked later on chain (PQ-15): a signed order is checked in the same trade() call that fills it, and the maker can cancel it.
- Ruled out: a closed path: trade() has no pause or deprecation guard; isContractDeprecated is false and nextContract is zero at the block, and the admin 0x97f1...6591 is an account with no code and a nonce of 3.
- Ruled out: withdraw() pays ETH with a 2,300-gas transfer (line 123); a depositor whose new code cannot receive at 2,300 gas would have trouble exiting ETH, but that is not caused by the recovery and is not this notice.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
