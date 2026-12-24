---
id: contract-1957aa63-7702-own-key-only
format: 2
title: Sponsored batch account's funds lock if it takes its logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes its logic as real code; keeping the EIP-7702 delegation keeps it
  working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1957aa63ff6122dcd74f3a3152ba589f70075ac4'
  code: bytecode
  code_url: https://etherscan.io/address/0x1957aa63ff6122dcd74f3a3152ba589f70075ac4#code
  copies: 2
  family: '0x1cc791e92cb17204626b662f1f0149364b0163f8d8ae8d55ae005ddd09294a8a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Keep the EIP-7702 delegation, or move the funds out, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x1957aa63ff6122dcd74f3a3152ba589f70075ac4'
  is: delegation
  target: '0x526d381fa842fdd333df144e7386359e4cfaff49'
  says: the account's code is an EIP-7702 delegation to the batch-call logic
  for:
  - justification
  - what
  - whose
- id: sel
  bytecode: '0x526d381fa842fdd333df144e7386359e4cfaff49'
  has: 63cfb95574
  says: the logic dispatches the signed batch selector 0xcfb95574
  for:
  - what
- id: self
  bytecode: '0x526d381fa842fdd333df144e7386359e4cfaff49'
  has: '16301461'
  says: the recovered address is compared with ADDRESS, the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-str
  bytecode: '0x526d381fa842fdd333df144e7386359e4cfaff49'
  has: 496e76616c6964207369676e6174757265
  says: the failed comparison reverts with 'Invalid signature'
  for:
  - evidence-1
- id: caller
  bytecode: '0x526d381fa842fdd333df144e7386359e4cfaff49'
  has: '33301461'
  says: 'the unsigned batch compares CALLER with ADDRESS: only the account itself may call it'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth-str
  bytecode: '0x526d381fa842fdd333df144e7386359e4cfaff49'
  has: 496e76616c696420617574686f72697479
  says: a call from anyone else reverts with 'Invalid authority'
  for:
  - evidence-1
- id: no1271
  bytecode: '0x526d381fa842fdd333df144e7386359e4cfaff49'
  has: 1626ba7e
  absent: true
  says: the logic has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: allgas
  bytecode: '0x526d381fa842fdd333df144e7386359e4cfaff49'
  has: 5afa
  says: the recovery's static call forwards all remaining gas
  for:
  - notes
- id: nonce
  nonce: '0x1957aa63ff6122dcd74f3a3152ba589f70075ac4'
  is: 1
  says: 'the account has sent a transaction: an EOA''s own account'
  for:
  - whose
- id: bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1957aa63ff6122dcd74f3a3152ba589f70075ac4'
  is: '302976'
  says: the account holds 0.302976 USDT
  for:
  - action
  - evidence-2
  - what
- id: tx
  tx: '0x6c376021000f87a37f05f6ef40d1b82eba251a69e255a1e57beb6190dfaaa791'
  to: '0x1957aa63ff6122dcd74f3a3152ba589f70075ac4'
  ok: true
  says: a relayer's call of the signed batch on the account succeeded
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1957aa63, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x1957aa63 is an account delegated by EIP-7702 to unverified batch logic
    0x526d381f that runs a batch only when the recovered signer is the account itself (0xcfb95574) or the caller
    is the account (0x1b915822), with no ERC-1271, stored key or fixed gas: if the account takes this logic as real
    code both paths stop and its 0.302976 USDT locks, so PQ-20, INFORMATIONAL, funds-locked; the delegation keeps
    working. Bytecode evidence only, so it stays a candidate. The refuter agreed with no objections. No corrections
    by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 7702 delegation to 0x526d381f whose batches need signer==ADDRESS or CALLER==ADDRESS (bytecode checks); tx 0x6c37 is a relayed 0xcfb95574 batch moving the account's USDT"
  claims: "84a75bd284599ac774ac84a09d36064e73a72aebd0a5ce91c79c1d4423dda946"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: signed batch recovers to ADDRESS, unsigned batch needs caller == account, no 1271, relayer use logged, USDT balance matches; no duplicate."
  claims: "bd26f0f638eee725993d92654daf82de9929f4a5a7e87792a29ffd1666746bc9"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (11 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "ca0525a778958ba224243a27023435635b1e15f9f347a2bb2aeb5bb4f8afa3ae"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "9158f294d30e70ecfe5de673c0e095011e1bd0645ea183da5b191828a949335f"
related: []
---

## What happens

This account runs batch-call logic through an EIP-7702 delegation, and relayers submit batches it signs. A batch runs only on the account's own signature or on a call from the account itself. If the account takes this logic as real code, both stop working and its tokens lock.

## Evidence

- [The logic's code](https://etherscan.io/address/0x526d381fa842fdd333df144e7386359e4cfaff49#code) runs a batch only when the recovered signer, or the caller, is the account itself.
- [A relayed batch](https://etherscan.io/tx/0x6c376021000f87a37f05f6ef40d1b82eba251a69e255a1e57beb6190dfaaa791) signed by the account moves its USDT; the account still holds about 0.30 USDT.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to unverified logic at 0x526d381f (2,564 bytes, read from its disassembly). The dispatcher has three selectors: 0xcfb95574 (a batch with a signature), 0x1b915822 (a batch without one) and nonce(). 0xcfb95574 hashes the stored nonce with the calls, recovers the signer through the ecrecover precompile with all remaining gas, and reverts with 'Invalid signature' unless the recovered address equals ADDRESS (the account itself); it then makes each call. 0x1b915822 reverts with 'Invalid authority' unless CALLER equals ADDRESS. There is no stored key, no owner, no DELEGATECALL and no ERC-1271 path. Under EIP-8151 a recovery of an account with real code returns nothing, and an account with real code cannot send a transaction (EIP-3607), so with this logic as real code neither path can start. A delegation keeps recovering, so nothing breaks while the account stays delegated.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: an ERC-1271 or second-key path: the code has no isValidSignature selector, no stored signer and compares only with ADDRESS and CALLER.
- Ruled out: a fixed gas amount for the recovery: the code's only STATICCALL forwards GAS, all remaining gas.
- Ruled out: breaking by itself: the relayed batches in the 90 days before the block recover the account itself, a delegated EOA, which EIP-8151 still recovers; the family has no replays to cite.
- Ruled out: a self-call through an EIP-8141 frame transaction: sending one needs the account's code to approve it in a verification frame, and this logic has no such code (its only selectors are the two batches and nonce()).
- Ruled out: copies: two other addresses delegate to the same logic; this card is this account's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
