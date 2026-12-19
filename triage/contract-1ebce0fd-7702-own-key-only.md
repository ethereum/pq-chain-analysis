---
id: contract-1ebce0fd-7702-own-key-only
format: 2
title: Account's own-key-only delegate logic locks its funds as real code
status: candidate
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the account takes this logic as real code.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0x1ebce0fdd30d7b985019438342ac7112bfa4f32d'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x1ebce0fdd30d7b985019438342ac7112bfa4f32d#code
  proxy_of: null
  copies: 3
  family: '0xb5647cb466a6dd552f34af730b4dbca6553db5d3eab2505f6ab1c9f486bc9cdd'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before giving this account real code.
evidence_level: bytecode
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: deleg
  code: '0x1ebce0fdd30d7b985019438342ac7112bfa4f32d'
  is: delegation
  target: '0x93a81b920a9668762e463d243c12ce73003e240a'
  says: the account's code is an EIP-7702 delegation to 0x93a8…240a
  for:
  - what
  - justification
  - action
  - evidence-3
- id: nonce
  nonce: '0x1ebce0fdd30d7b985019438342ac7112bfa4f32d'
  is: 5
  says: the account's transaction nonce is 5
  for:
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1ebce0fdd30d7b985019438342ac7112bfa4f32d'
  is: 0
  says: the account holds no ETH
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: impl
  code: '0x93a81b920a9668762e463d243c12ce73003e240a'
  is: contract
  bytes: 9220
  says: the delegate is a 9,220-byte contract
  for:
  - what
  - evidence-1
- id: rec
  bytecode: '0x93a81b920a9668762e463d243c12ce73003e240a'
  has: 6020604051602081039080840390855afa
  says: the delegate calls the ecrecover precompile in three places
  for:
  - evidence-1
- id: own1
  bytecode: '0x93a81b920a9668762e463d243c12ce73003e240a'
  has: 8073ffffffffffffffffffffffffffffffffffffffff163073ffffffffffffffffffffffffffffffffffffffff1614610b3d
  says: the first signed path compares the recovered address with ADDRESS, else reverts
  for:
  - what
  - evidence-1
  - justification
  - action
- id: own2
  bytecode: '0x93a81b920a9668762e463d243c12ce73003e240a'
  has: 8073ffffffffffffffffffffffffffffffffffffffff163073ffffffffffffffffffffffffffffffffffffffff1614610e71
  says: the second signed path compares the recovered address with ADDRESS, else reverts
  for:
  - what
  - evidence-1
  - justification
  - action
- id: own3
  bytecode: '0x93a81b920a9668762e463d243c12ce73003e240a'
  has: 8073ffffffffffffffffffffffffffffffffffffffff163073ffffffffffffffffffffffffffffffffffffffff161461116c
  says: the third signed path compares the recovered address with ADDRESS, else reverts
  for:
  - what
  - evidence-1
  - justification
  - action
- id: twin
  ref: https://github.com/ethereum/pq-chain-analysis/blob/d471e1f7b6b9ea1b943e7169553f9c4e84cbeca8/findings/0d848fa2-7702-own-key-only.md
  says: the same code was read as own-key-only logic on its earlier delegate
  for:
  - evidence-2
  - justification
---

## What happens

This account delegates through EIP-7702 to logic that accepts only the account's own key. As a delegation it keeps working. As real code the account can no longer authorise anything and, with code, it cannot send transactions, so what it holds locks.

## Evidence

- The [delegate code](https://etherscan.io/address/0x93a81b920a9668762e463d243c12ce73003e240a#code) is 9,220 bytes: three signed paths call ecrecover and compare the recovered address with ADDRESS.
- The [same code](https://github.com/ethereum/pq-chain-analysis/blob/d471e1f7b6b9ea1b943e7169553f9c4e84cbeca8/findings/0d848fa2-7702-own-key-only.md) ran at delegate 0x0d848fa2 and was read as own-key-only logic.
- The [account](https://etherscan.io/address/0x1ebce0fdd30d7b985019438342ac7112bfa4f32d) delegates to this logic, has nonce 5 and holds no ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 9,220 bytes of unverified logic. Three paths call the ecrecover precompile (sequence 6020604051602081039080840390855afa) and compare the returned address with ADDRESS (sequences ending 14610b3d, 14610e71 and 1461116c), reverting when they differ. The same code ran at delegate 0x0d848fa26762789d5754910ae26199a91fabd0b8, where the study's own-key-only classifier and finding read it as accepting only the account's own key. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account can no longer authorise anything.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0x93a81b920a9668762e463d243c12ce73003e240a; the delegate's runtime code is 9,220 bytes. The account holds no ETH and has nonce 5.
- Accounts on this delegate: 3. This account holds the most on the delegate (by USD value, then ETH); the other 2 accounts are its copies.
- The twin delegate 0x0d848fa26762789d5754910ae26199a91fabd0b8 has no card; the same code was read in the earlier finding (commit d471e1f7) and the three signed paths are checked at this delegate here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the earlier finding on the same code (its twin delegate has no card).

### Questions

- The twin delegate 0x0d848fa2 has no card: its review row (0x0d848fa2, 7702-own-key-only) was left as a question. Is this code's reading complete (no other key or caller path beside the three own-key paths)?
