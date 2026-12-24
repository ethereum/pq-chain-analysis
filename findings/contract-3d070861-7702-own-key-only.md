---
id: contract-3d070861-7702-own-key-only
format: 2
title: Account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x3d07086162e6dfde0beedefc686bfd692ff895c0'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xd2bc5c2823856ae0fa5c79744cf09c3e9a9ff35b#code
  proxy_of: null
  copies: 16
  family: '0x2dd526c6379c4ee19461448c34a752784fc604818076f5fbcc7b30ebbcbbcc17'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x3d07086162e6dfde0beedefc686bfd692ff895c0'
  is: delegation
  target: '0xd2bc5c2823856ae0fa5c79744cf09c3e9a9ff35b'
  says: the account's code is an EIP-7702 delegation to 0xd2bc5c28
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0x3d07086162e6dfde0beedefc686bfd692ff895c0'
  is: 329
  says: the account's nonce is 329
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3d07086162e6dfde0beedefc686bfd692ff895c0'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: ec
  bytecode: '0xd2bc5c2823856ae0fa5c79744cf09c3e9a9ff35b'
  has: 40830152606082015282805260015afa15610553
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: '0xd2bc5c2823856ae0fa5c79744cf09c3e9a9ff35b'
  has: '1630810361069757'
  says: the recovered address is masked and compared with ADDRESS, and a mismatch does not pass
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
- id: pool
  call: '0x3d07086162e6dfde0beedefc686bfd692ff895c0'
  fn: 'POOL()(address)'
  is: '0xd94e5264cb3af8b9255fff5af6cb89ade2f29e04'
  says: 'the pool the sweep pays'
  for: [notes]
- id: other-receiver
  call: '0x3d07086162e6dfde0beedefc686bfd692ff895c0'
  data: '0x44302e68000000000000000000000000d94e5264cb3af8b9255fff5af6cb89ade2f29e0400000000000000000000000000000000000000000000000000000000000001000000000000000000000000003d07086162e6dfde0beedefc686bfd692ff895c00000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x4164d5b20000000000000000000000000000000000000000000000000000000000001234'
  says: 'a sweep to any receiver but the pool is refused (BadReceiver)'
  for: [notes]
- id: sig
  call: '0x3d07086162e6dfde0beedefc686bfd692ff895c0'
  data: '0x44302e68000000000000000000000000d94e5264cb3af8b9255fff5af6cb89ade2f29e0400000000000000000000000000000000000000000000000000000000000001000000000000000000000000003d07086162e6dfde0beedefc686bfd692ff895c0000000000000000000000000d94e5264cb3af8b9255fff5af6cb89ade2f29e04000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x28b751ea00000000000000000000000000000000000000000000000000000000000000000000000000000000000000003d07086162e6dfde0beedefc686bfd692ff895c0'
  says: 'a sweep to the pool with another signature is refused, naming the account as the signer it expects'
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
  claims: "bf8421919ecbab863072d5a025bf8ec8a4c7295fe5173e9db68d115ecd1b046d"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and compares the result with the account's own address. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0xd2bc5c2823856ae0fa5c79744cf09c3e9a9ff35b#code) recovers a signature with the ecrecover precompile and compares the result with the account's own address.
- The [account](https://etherscan.io/address/0x3d07086162e6dfde0beedefc686bfd692ff895c0) delegates to this code, has nonce 329 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xd2bc5c2823856ae0fa5c79744cf09c3e9a9ff35b (unverified). From the bytecode and its decompiled form: one signed sweep (0x44302e68) with its own nonce (sweepNonce): it recovers the signer and requires it to be the account itself. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 16 new accounts delegating to 0xd2bc5c2823856ae0fa5c79744cf09c3e9a9ff35b; type-4 authorizations since 2026-10-20 show 16 accounts delegating to it at the block, and this one holds the most.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Every entry point read: in the delegate's dispatcher only the sweep 0x44302e68 writes; the rest are views or token callbacks. A sweep pays only the pool 0xd94e5264 (pool, other-receiver) and with another signature is refused against the account as expected signer (sig).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 50 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): every entry point read; the sweep pays only the pool; both open questions are settled in Checks.
- 2026-12-24: copies stay 16, every account on the delegate at block 26,590,000 (#3670).
