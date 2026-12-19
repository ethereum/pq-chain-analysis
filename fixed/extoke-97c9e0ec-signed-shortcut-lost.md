---
id: extoke-97c9e0ec-signed-shortcut-lost
format: 2
title: ExToke makers whose accounts take real code can no longer trade by signed order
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
  address: '0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f'
  name: ExToke
  code: verified
  code_url: https://etherscan.io/address/0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf7dc4e3fc9c7cb5be76717ed7877bf461dcdb1a7'
value:
  usd: 1634
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Withdraw ETH and post orders on chain with order() before moving a maker's account to real code.
evidence_level: source
checks:
- id: trade-sig
  source: '0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f'
  file: ExToke.sol
  line: 366
  has: (orders[user][hash] || ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)),v,r,s)
    == user) &&
  says: trade() takes an order posted on chain or one whose ECDSA signer is the maker
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: order-onchain
  source: '0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f'
  file: ExToke.sol
  lines:
  - 356
  - 358
  has: orders[msg.sender][hash] = true;
  says: order() lets a maker post an order by calling directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f'
  file: ExToke.sol
  line: 324
  has: tokens[0][msg.sender] = tokens[0][msg.sender].add(msg.value);
  says: ETH deposited is credited to the depositor
  for:
  - whose
- id: withdraw
  source: '0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f'
  file: ExToke.sol
  lines:
  - 328
  - 331
  has: msg.sender.transfer(amount);
  says: withdraw() pays the caller with a 2,300-gas transfer and takes no signature
  for:
  - action
  - what
- id: no-proxy
  storage: '0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f'
  is: '905325800000000000'
  says: the contract holds about 0.9 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-97c9e0ec, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ExToke (verified, a 2018 EtherDelta-style exchange). trade() (line 366) fills an order the maker
    posted on chain or signed with ECDSA, and order()/cancelOrder() let the same maker act directly. Re-rated LOW
    -> INFORMATIONAL PQ-19, impact funds-locked: per AGENTS.md and the lead''s DMEX ruling on #874, withdraw() (line
    331) is the only ETH exit and pays by a 2,300-gas transfer; trades only swap balances inside the exchange. Holds
    0.905 ETH, almost all users'' deposits. No proxy and no ERC-1271 path. Reader correction before the refuter:
    impact funds-locked (the author had liveness). The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade-sig (ExToke.sol:366) takes on-chain order or maker ecrecover; order() (356-358) is the surviving direct path, as PQ-19 defines"
  claims: "9431da13bcac450e27c35a6577b6016d195a37482d8ae6b621160748811af9f0"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the maker sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; it can still post orders on chain, and its wallet vouches for a signed order when the taker calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the maker sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "9431da13bcac450e27c35a6577b6016d195a37482d8ae6b621160748811af9f0"
related: []
---

## What happens

ExToke, a 2018 exchange, fills an order if its maker posted it on chain or signed it with ECDSA. A maker whose account takes real code can no longer sign orders, and its ETH leaves only by a 2,300-gas transfer; an EIP-7702 delegation keeps working.

## Evidence

- [trade()](https://etherscan.io/address/0x97c9e0eccc27efef7330e89a8c9414623ba2ee0f#code) accepts an order posted on chain or one whose ECDSA signer is the maker.

## Reviewer notes

### Mechanism

trade() (lines 363-372) hashes the order with keccak256(this, ...) and accepts it if orders[user][hash] is set or ecrecover(prefixed hash, v, r, s) == user; tradeBalances then moves balances between maker and taker. order() (lines 356-360) sets orders[msg.sender][hash] with no signature, so a maker with real code can post the same order directly. cancelOrder (line 422) accepts the caller's on-chain order or the caller's own signature; a signed order of a maker with code also stops being fillable. availableVolume uses the same test as trade(). Deposits are credited to the depositor; withdraw() pays the caller with transfer (2,300 gas) and withdrawToken() calls the token's transfer; neither takes a signature. No ERC-1271. No proxy (EIP-1967 slot empty, no upgrade function); the owner can change the admin, fee account and account-levels address and lower fees only. Impact (reader): funds-locked per AGENTS.md, as on the lead's DMEX ruling (#874): withdraw() (line 331) is the only ETH exit and pays by a 2,300-gas transfer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds locked: withdraw() and withdrawToken() pay the caller with no signature, and order() is a direct path; withdraw() sends ETH with a 2,300-gas transfer, which a depositor's new code must accept (line 331).
- Ruled out: an ERC-1271 path for makers with code: trade(), availableVolume() and cancelOrder() have none.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and the source has no upgrade function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
