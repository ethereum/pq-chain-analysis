---
id: contract-8aa842b5-7702-own-key-only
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
  address: '0x8aa842b52401bb255dee9f514498ffcc19e1fdcd'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xcc1b2113c8775c545660a8ac0bebe425da12f938#code
  proxy_of: null
  copies: 18
  family: '0xe7b0340bef9e13577377a92c0d1cc9f30bda4d2f5c874709f94f4d88677eb4af'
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
  code: '0x8aa842b52401bb255dee9f514498ffcc19e1fdcd'
  is: delegation
  target: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  says: the account's code is an EIP-7702 delegation to 0xcc1b2113
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0x8aa842b52401bb255dee9f514498ffcc19e1fdcd'
  is: 586
  says: the account's nonce is 586
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8aa842b52401bb255dee9f514498ffcc19e1fdcd'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: ec
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: 40830152606082015282805260015afa156109ff
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: '1630810361047e57'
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
- id: self-receiver
  call: '0x8aa842b52401bb255dee9f514498ffcc19e1fdcd'
  data: '0x95a9d7010000000000000000000000007cc324f1fd4c0d5eecbcdc66ca12cc07e80540c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000008aa842b52401bb255dee9f514498ffcc19e1fdcd000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x4164d5b20000000000000000000000008aa842b52401bb255dee9f514498ffcc19e1fdcd'
  says: 'a sweep may not pay the account itself (BadReceiver)'
  for: [notes]
- id: sig
  call: '0x8aa842b52401bb255dee9f514498ffcc19e1fdcd'
  data: '0x95a9d7010000000000000000000000007cc324f1fd4c0d5eecbcdc66ca12cc07e80540c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x28b751ea00000000000000000000000000000000000000000000000000000000000000000000000000000000000000008aa842b52401bb255dee9f514498ffcc19e1fdcd'
  says: 'a sweep with another signature is refused, naming the account as the signer it expects'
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
  claims: "183220d718345223c526b28154c4f0d6eb4e76baa65d05701b2601baca837565"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and compares the result with the account's own address. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0xcc1b2113c8775c545660a8ac0bebe425da12f938#code) recovers a signature with the ecrecover precompile and compares the result with the account's own address.
- The [account](https://etherscan.io/address/0x8aa842b52401bb255dee9f514498ffcc19e1fdcd) delegates to this code, has nonce 586 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xcc1b2113c8775c545660a8ac0bebe425da12f938 (unverified). From the bytecode and its decompiled form: one signed sweep (0x95a9d701) with its own nonce (sweepNonce), limited to allowed targets (isAllowedTarget): it recovers the signer and requires it to be the account itself. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 16 new accounts delegating to 0xcc1b2113c8775c545660a8ac0bebe425da12f938; type-4 authorizations since 2026-10-20 show 18 accounts delegating to it at the block, and this one holds the most.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Every entry point read: in the delegate's dispatcher only the sweep 0x95a9d701 writes; the rest are views or token callbacks. A sweep pays the receiver named in it, never the account itself (self-receiver), and with another signature is refused against the account as expected signer (sig). The cmp bytes now point at that comparison after ecrecover, not at the receiver check.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 53 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): every entry point read; cmp now cites the signer comparison; both open questions are settled in Checks.
- 2026-12-24: copies 16 -> 18, every account on the delegate at block 26,590,000 (#3670).
