---
id: contract-9d993d85-7702-own-key-only
format: 2
title: Account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x9d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x877a0788eb9956d949569b50526393f1fd9c9d03#code
  proxy_of: null
  copies: 7
  family: '0x98ada5572921588627f48fefb3729272ce32d7f3a3e8c35ea44b6f2a83024f90'
  upgradeable: null
  admin: null
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x9d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3'
  is: delegation
  target: '0x877a0788eb9956d949569b50526393f1fd9c9d03'
  says: the account's code is an EIP-7702 delegation to 0x877a0788
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0x9d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: ec
  bytecode: '0x877a0788eb9956d949569b50526393f1fd9c9d03'
  has: 60019060a0016020604051602081039080840390855afa15801561
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: '0x877a0788eb9956d949569b50526393f1fd9c9d03'
  has: 5f5f30905060418351
  says: the signature check starts by taking ADDRESS as the expected signer and requiring a 65-byte signature
  for:
  - what
  - evidence-1
  - justification
  - action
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
- id: ep-b61d27f6
  call: '0x9d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3'
  reverts_with: '0xe6fce6a50000000000000000000000009d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3'
  says: '0xb61d27f6 refuses even the account itself (CallerIsNotEntryPoint)'
  for: [notes]
- id: ep-0000189a
  call: '0x9d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3'
  data: '0x0000189a000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3'
  reverts_with: '0xe6fce6a50000000000000000000000009d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3'
  says: '0x0000189a refuses even the account itself (CallerIsNotEntryPoint)'
  for: [notes]
- id: ep-00004680
  call: '0x9d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3'
  data: '0x000046800000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3'
  reverts_with: '0xe6fce6a50000000000000000000000009d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3'
  says: '0x00004680 refuses even the account itself (CallerIsNotEntryPoint)'
  for: [notes]
- id: ep-47e1da2a
  call: '0x9d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3'
  data: '0x47e1da2a0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3'
  reverts_with: '0xe6fce6a50000000000000000000000009d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3'
  says: '0x47e1da2a refuses even the account itself (CallerIsNotEntryPoint)'
  for: [notes]
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok; the delegate's writing entry points all need the account's own signature or call, as the stranger and self probes show."
  claims: "bf9dff4b3f6155c74ac9405330913e528bba9e6cbb81a770c31e21690057d3c8"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and compares the result with the account's own address. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x877a0788eb9956d949569b50526393f1fd9c9d03#code) recovers a signature with the ecrecover precompile and compares the result with the account's own address.
- The [account](https://etherscan.io/address/0x9d993d8539deb5e1f1aea7b05ff5ef459d7c1cc3) delegates to this code, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x877a0788eb9956d949569b50526393f1fd9c9d03 (unverified). From the bytecode and its decompiled form: an ERC-4337 account for EntryPoint 0.6: execute (0xb61d27f6), the other execute entry points (0x0000189a, 0x00004680, 0x47e1da2a) and validateUserOp (0x3a871cdd) answer only the EntryPoint, and validateUserOp takes the account's own address as the signer it expects. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 2 new accounts delegating to 0x877a0788eb9956d949569b50526393f1fd9c9d03; type-4 authorizations since 2026-10-20 show 2 accounts delegating to it at the block, and this one holds the most.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Every entry point read: the four execute entry points refuse even the account itself (ep-b61d27f6, ep-0000189a, ep-00004680, ep-47e1da2a), so value moves only through the EntryPoint after validateUserOp; 0x94430fa5 and 0xd86f2b3c are views.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 56 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): every entry point read (three more execute entry points, all EntryPoint-only); the open question is settled in Checks.
- 2026-12-24: copies 2 -> 7, every account on the delegate at block 26,590,000 (#3670).
