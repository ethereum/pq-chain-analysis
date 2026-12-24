---
id: contract-17e5658f-7702-own-key-only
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
  address: '0x17e5658fe4b761814c3dc34f0b2c33d893ab9298'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x000000000f10ac3b84799437332e3167319e9f13#code
  proxy_of: null
  copies: 8
  family: '0xe30810dcae34a534cdfc614fd14457cba2b2063956f5859eb7c13692f75554a0'
  upgradeable: null
  admin: null
value:
  usd: 4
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
  code: '0x17e5658fe4b761814c3dc34f0b2c33d893ab9298'
  is: delegation
  target: '0x000000000f10ac3b84799437332e3167319e9f13'
  says: the account's code is an EIP-7702 delegation to 0x00000000
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0x17e5658fe4b761814c3dc34f0b2c33d893ab9298'
  is: 11
  says: the account's nonce is 11
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x17e5658fe4b761814c3dc34f0b2c33d893ab9298'
  is: '3051012819678240'
  says: the account holds 0.0031 ETH
  for:
  - evidence-2
- id: ec
  bytecode: '0x000000000f10ac3b84799437332e3167319e9f13'
  has: 40830152606082015282805260015afa15610a85
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: '0x000000000f10ac3b84799437332e3167319e9f13'
  has: 60a01b03939030908516036105aa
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
- id: self-only
  call: '0x17e5658fe4b761814c3dc34f0b2c33d893ab9298'
  data: '0x4dbd58fa00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x48f5c3ed'
  says: 'a stranger''s call to 0x4dbd58fa reverts InvalidCaller'
  for: [notes]
- id: signed-stranger
  call: '0x17e5658fe4b761814c3dc34f0b2c33d893ab9298'
  data: '0x0868fb690000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xe3fb657c'
  says: 'a stranger''s signed call with a signature that is not the account''s reverts InvalidUserSignature'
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
  claims: "c91c9683a722baeef66b7a77a82f7803ad667480220bda6d453268d4faf8d888"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and compares the result with the account's own address. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x000000000f10ac3b84799437332e3167319e9f13#code) recovers a signature with the ecrecover precompile and compares the result with the account's own address.
- The [account](https://etherscan.io/address/0x17e5658fe4b761814c3dc34f0b2c33d893ab9298) delegates to this code, has nonce 11 and holds 0.0031 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x000000000f10ac3b84799437332e3167319e9f13 (unverified). From the bytecode and its decompiled form: the signed entry point (0x0868fb69) takes a deadline and a nonce, recovers the signer of an EIP-712 message and requires it to be the account itself; 0x4dbd58fa runs only when the account calls itself; 0xf93cf590 only reads (static calls). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 3 new accounts delegating to 0x000000000f10ac3b84799437332e3167319e9f13; type-4 authorizations since 2026-10-20 show 4 accounts delegating to it at the block, and this one holds the most.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Every entry point read: in the delegate's dispatcher only 0x0868fb69 and 0x4dbd58fa write; a stranger's call to 0x4dbd58fa reverts InvalidCaller (self-only) and to 0x0868fb69 with another signature InvalidUserSignature (signed-stranger). 0x04622c2e, 0x1dd5654f, 0x9e4e7318, 0xce03fdab, 0xf698da25 and 0xf93cf590 are views.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 31 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): every entry point read; the open question is settled in Checks.
- 2026-12-24: copies 3 -> 8, every account on the delegate at block 26,590,000 (#3670).
