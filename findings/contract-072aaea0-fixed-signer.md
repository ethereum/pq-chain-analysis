---
id: contract-072aaea0-fixed-signer
format: 2
title: Trading account locks if its fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its own account to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x072aaea048994c6124a1cc9f23e27e72adbb3ba0'
  code: decompiled
  code_url: code/0xf0110817de62e745f992f402b801e557a97ad9432f31ac6ce4a5271ecfa0458c.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: funds-locked
unfixed: no-vouch
action: Before moving key 0x208d1e45... to real code, move this account's assets and its EntryPoint deposit out
  with a signed user operation.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x072aaea048994c6124a1cc9f23e27e72adbb3ba0'
  has: 91602435611965565b6001600160a01b039081167f000000000000000000000000208d1e45657bb2e4c7f2e05aa4949253f49e438e909116036102f6575f905b80
  says: the recovered address is compared with the constant signer 0x208d1e45...
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0x072aaea048994c6124a1cc9f23e27e72adbb3ba0'
  has: 5f80516020611a7f8339815191523303
  says: functions compare the caller with the word stored at code offset 0x1a7f
  for:
  - action
  - evidence-1
  - justification
  - what
- id: epconst
  bytecode: '0x072aaea048994c6124a1cc9f23e27e72adbb3ba0'
  has: 0000000000000000000000004337084d9e255ff0702461cf8895ce9e3b5ff108
  says: that word is EntryPoint v0.8
  for:
  - what
- id: scode
  code: '0x208d1e45657bb2e4c7f2e05aa4949253f49e438e'
  is: empty
  says: the signer has no code at the block
  for:
  - justification
- id: snonce
  nonce: '0x208d1e45657bb2e4c7f2e05aa4949253f49e438e'
  is: 0
  says: the signer has sent no transaction itself
  for:
  - justification
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0x072aaea048994c6124a1cc9f23e27e72adbb3ba0'
  is: '209230383655359'
  says: the account has 0.0002 ETH deposited at EntryPoint v0.8
  for:
  - action
  - what
- id: validate-sel
  bytecode: '0x072aaea048994c6124a1cc9f23e27e72adbb3ba0'
  has: '19822f7c'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-072aaea0, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified paymaster-like hook: its fixed signer''s signature gates sponsorship; fund-moving
    functions accept only EntryPoint v0.8 and unlockCallback only the Uniswap V4 PoolManager, so the signer has
    no direct path; its 0.0002 ETH EntryPoint deposit locks if the signer takes real code. Re-rated HIGH to INFORMATIONAL,
    PQ-17. Refuter agreed with no objection.'
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery with EntryPoint as caller and the signer fixed in code; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds."
  claims: "87dbef020b1ad8c11cb2f60150e54dfbb0e9bf701df947ba4ce51c8c89aa3cd7"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block. validateUserOp (EntryPoint v0.8-only caller) recovers the signature and compares it with the constant signer in the code; every state-changing function compares the caller with the EntryPoint or the V4 PoolManager, never the signer, the runtime has no SSTORE or DELEGATECALL, so the signer cannot be replaced and its key is never recovered where the signer's code could have run first: no vouch can be set, unfixed no-vouch holds."
  claims: "a9f5b6df5a5d372138c8c153d0054a393219707fd7863e202ed33f858b169f10"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "a9f5b6df5a5d372138c8c153d0054a393219707fd7863e202ed33f858b169f10"
related: []
---

## What happens

This ERC-4337 account accepts operations only when ECDSA recovers a signer fixed in its code; fund-moving functions accept only EntryPoint v0.8. If the signer takes real code, its deposit locks; validateUserOp runs where the signer's code cannot run first, so no vouch can be set.

## Evidence

- [The account's code](https://etherscan.io/address/0x072aaea048994c6124a1cc9f23e27e72adbb3ba0#code) compares the recovered address with the constant signer and checks the EntryPoint as caller.

## Reviewer notes

### Mechanism

Unverified code read from the runtime. validateUserOp (0x19822f7c) requires the EntryPoint v0.8 (a word copied from code offset 0x1a7f) as caller, recovers the signature with the precompile forwarding all gas, and returns success only when the result equals the constant 0x208d1e45.... The other state-changing functions (0x0565bb67, 0x2869d5a8, sweep 0x62c06767, 0x6474a05c, 0xe93c116d) compare the caller with the same EntryPoint word; unlockCallback (0x91dd7346) accepts only the Uniswap V4 PoolManager. The signer is never compared with the caller. The runtime has no SSTORE and no DELEGATECALL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the signer: every CALLER comparison in the runtime is against the EntryPoint or the V4 PoolManager, never the signer.
- Ruled out: an ERC-1271 path: neither ERC-1271 selector is in the runtime.
- Ruled out: a way to replace the signer: it is a constant; the runtime has no SSTORE and no DELEGATECALL.
- Ruled out: the signer already having code: it is an empty account at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

