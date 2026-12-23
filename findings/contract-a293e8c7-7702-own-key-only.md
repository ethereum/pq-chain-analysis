---
id: contract-a293e8c7-7702-own-key-only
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
  address: '0xa293e8c76d9f788a64fa89831d95dfc6032fff1f'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x53e3ba12677c461939ef60c94abe33d8a833da10#code
  proxy_of: null
  copies: 71
  family: '0x330d75e95ec33130bf628247ab9d253e6f6335673919b54b10500a65f06a1566'
  upgradeable: null
  admin: null
value:
  usd: 1309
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
  code: '0xa293e8c76d9f788a64fa89831d95dfc6032fff1f'
  is: delegation
  target: '0x53e3ba12677c461939ef60c94abe33d8a833da10'
  says: the account's code is an EIP-7702 delegation to 0x53e3ba12
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0xa293e8c76d9f788a64fa89831d95dfc6032fff1f'
  is: 52
  says: the account's nonce is 52
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa293e8c76d9f788a64fa89831d95dfc6032fff1f'
  is: '329587990097277358'
  says: the account holds 0.3296 ETH
  for: &id001
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa293e8c76d9f788a64fa89831d95dfc6032fff1f'
  is: '501047298'
  says: the account holds 501 USDT
  for: *id001
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa293e8c76d9f788a64fa89831d95dfc6032fff1f'
  is: '342859351'
  says: the account holds 343 USDC
  for: *id001
- id: ec
  bytecode: '0x53e3ba12677c461939ef60c94abe33d8a833da10'
  has: 40830152606082015282805260015afa15610550
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: '0x53e3ba12677c461939ef60c94abe33d8a833da10'
  has: 60015afa15610550575f516001600160a01b0316801561053e57300361053e57
  says: right after the precompile call the recovered address is compared with ADDRESS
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
- id: operator
  call: '0xa293e8c76d9f788a64fa89831d95dfc6032fff1f'
  fn: 'operator()(address)'
  is: '0xbbc4f90a0363ade0ced11b9cc339dd2a6267e6db'
  says: 'the delegate''s operator, as read through the account'
  for: [notes]
- id: not-operator
  call: '0xa293e8c76d9f788a64fa89831d95dfc6032fff1f'
  data: '0xb63d5113000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x7c214f04'
  says: 'anyone but the operator is refused (NotOperator)'
  for: [notes]
- id: operator-needs-sig
  call: '0xa293e8c76d9f788a64fa89831d95dfc6032fff1f'
  data: '0xb63d5113000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0xbbc4f90a0363ade0ced11b9cc339dd2a6267e6db'
  reverts_with: '0x8baa579f'
  says: 'the operator itself is refused without the account''s signature (InvalidSignature)'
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
- who: reader-28 (lane #830; author a-a293e8c7, refuter r-a293e8c7)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  pattern: PQ-20
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok; the delegate's writing entry points all need the account's own signature or call, as the stranger and self probes show."
  claims: "a22c47a14cae4a3b71e667cd69e69580f6288dc5f406926d59428d7c34ae2571"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 71 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "4a59965b85a6f61475863d2c28b35151c5d5cea9e47bad86f20f9f8edf3d5dc9"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and compares the result with the account's own address. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x53e3ba12677c461939ef60c94abe33d8a833da10#code) recovers a signature with the ecrecover precompile and compares the result with the account's own address.
- The [account](https://etherscan.io/address/0xa293e8c76d9f788a64fa89831d95dfc6032fff1f) delegates to this code, has nonce 52 and holds 0.3296 ETH, 501 USDT and 343 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x53e3ba12677c461939ef60c94abe33d8a833da10 (unverified). From the bytecode and its decompiled form: one signed entry point (0xb63d5113), which only the delegate's operator 0xbbc4...e6db may call and which skips used nonces (isNonceUsed, 0x5d00bb12): it recovers the signer and requires it to be the account itself; no other function moves value. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 71 new accounts delegating to 0x53e3ba12677c461939ef60c94abe33d8a833da10; type-4 authorizations since 2026-10-20 show 71 accounts delegating to it at the block, and this one holds the most.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Every entry point read: in the delegate's dispatcher only 0xb63d5113 writes (0x3644e515, 0x570ca735, 0x5d00bb12, 0x6d584de6 and 0x9537bee2 are views). A stranger's call reverts NotOperator (not-operator), and the operator's own call with another signature reverts InvalidSignature (operator-needs-sig): the operator cannot move value without the account's key.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 63 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): every entry point read; the signed entry point is 0xb63d5113, operator-only (0x5d00bb12 is isNonceUsed); the open question is settled in Checks.
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
