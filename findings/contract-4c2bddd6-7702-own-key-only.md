---
id: contract-4c2bddd6-7702-own-key-only
format: 2
title: DueWallet account's own key stops counting if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the delegation avoids it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  code: decompiled
  code_url: code/0x29c15f37989858f5f1029ecbac2afadf7e0f2b67beb82b12c84a338f1dc67d82.sol
  copies: 271
  family: '0xdf3eae567ba7b9378c08e9313d44be0c1c7a51223a829c8a6ac7719be9ba4833'
value:
  usd: 18
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or move its funds out, before it takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  is: delegation
  target: '0xd00e628a486a7d48471e918623332de5b98e0103'
  says: the account holds an EIP-7702 delegation to the unverified logic 0xd00e...0103
  for:
  - action
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  is: 1
  says: 'the account has nonce 1: an EOA, not a contract'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  is: '9918322613279642'
  says: the account holds 0.0099 ETH
  for:
  - what
  - whose
- id: domain
  call: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000004c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000944756557616c6c65740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the logic's EIP-712 domain at this account is named DueWallet, version 1
  for:
  - what
- id: execcmp
  bytecode: '0xd00e628a486a7d48471e918623332de5b98e0103'
  has: 6001600160a01b0381163014808061071e575061071e82610260565b61073b576040516368b6b30760e11b
  says: execute accepts the recovered signer only if it is ADDRESS (the account) or passes the session-key check,
    else reverts 0xd16d660e (pc 0x703)
  for:
  - evidence-1
  - what
- id: sig1271
  bytecode: '0xd00e628a486a7d48471e918623332de5b98e0103'
  has: 6001600160a01b038116301480610238575061023881610260565b1561024d5750630b135d3f60e11b
  says: isValidSignature returns 0x1626ba7e only if the recovered signer is the account or passes the session-key
    check (pc 0x21e)
  for:
  - evidence-1
  - what
- id: validkey
  bytecode: '0xd00e628a486a7d48471e918623332de5b98e0103'
  has: 600160401b900460ff1680156102ac57508054426001600160401b0390911610155b
  says: a session key passes only while its active flag is set and its stored expiry is not before the block time
    (pc 0x28b)
  for:
  - evidence-1
  - what
- id: ecgas
  bytecode: '0xd00e628a486a7d48471e918623332de5b98e0103'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas (pc 0x1026)
  for:
  - evidence-1
- id: callgas
  bytecode: '0xd00e628a486a7d48471e918623332de5b98e0103'
  has: 40518083038185875af1
  says: each call of a batch is a CALL with all remaining gas (pc 0xd8a)
  for:
  - notes
- id: reg
  bytecode: '0xd00e628a486a7d48471e918623332de5b98e0103'
  has: 33301461041a57604051633dc3529560e21b
  says: the session-key setter 0xbc77c005 reverts unless the caller is the account itself (pc 0x3fb)
  for:
  - evidence-2
  - what
- id: revoke
  bytecode: '0xd00e628a486a7d48471e918623332de5b98e0103'
  has: 33301461035a57604051633dc3529560e21b
  says: revokeSessionKey reverts unless the caller is the account itself (pc 0x33b)
  for:
  - evidence-2
- id: sessblock
  bytecode: '0xd00e628a486a7d48471e918623332de5b98e0103'
  has: 63bc77c00560e01b63427a7e3560e11b
  says: a batch signed by a session key may not call the account with 0xbc77c005 (set a session key) or 0x84f4fc6a
    (revokeSessionKey) (pc 0xb7a)
  for:
  - evidence-2
  - what
- id: regplain
  call: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  data: '0xbc77c0050000000000000000000000003d49d23019f9a65bd4f207fec121d070493c9924000000000000000000000000000000000000000000000000000000006b49d200'
  from: '0x3d49d23019f9a65bd4f207fec121d070493c9924'
  reverts_with: '0xf70d4a54'
  says: setting a session key from another address reverts
  for:
  - evidence-2
  - what
- id: regself
  call: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  data: '0xbc77c0050000000000000000000000003d49d23019f9a65bd4f207fec121d070493c9924000000000000000000000000000000000000000000000000000000006b49d200'
  from: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  is: 0x
  says: the account can set a session key by calling itself
  for:
  - evidence-2
- id: r1271
  call: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x8ce2c349766746bd8792b449ecac91f070ae0aacd9870fa213e0990ae046bd5f3f008a143fef6b7bb708114326b7f932c5cb9d56a9452085b5de73f79c9c493f1c'
  is: '0xffffffff'
  says: an ERC-1271 query signed by another key is refused
  for:
  - evidence-1
  - what
- id: notsess
  call: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  fn: isValidSessionKey(address)(bool)
  args:
  - '0x3d49d23019f9a65bd4f207fec121d070493c9924'
  is: false
  says: that key is not a session key of this account
  for:
  - what
- id: rexec
  call: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  data: '0xe69d41c00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000006b49d2000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003d49d23019f9a65bd4f207fec121d070493c992400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418ce2c349766746bd8792b449ecac91f070ae0aacd9870fa213e0990ae046bd5f3f008a143fef6b7bb708114326b7f932c5cb9d56a9452085b5de73f79c9c493f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3d49d23019f9a65bd4f207fec121d070493c9924'
  reverts_with: '0xd16d660e'
  says: a batch whose signature recovers another address reverts
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
- id: acct86
  code: '0x86954fae9135831b56c1262b2b21bd1cb62bc5a0'
  is: delegation
  target: '0xd00e628a486a7d48471e918623332de5b98e0103'
  says: 0x8695...c5a0 is another account delegated to the same logic
  for:
  - evidence-3
- id: rich
  code: '0xaa224745aa63bb67b593d7661602b174e37abd21'
  is: delegation
  target: '0xd00e628a486a7d48471e918623332de5b98e0103'
  says: 0xaa22...bd21 is another account delegated to the same logic
  for:
  - notes
- id: richusdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaa224745aa63bb67b593d7661602b174e37abd21'
  is: '162798715702'
  says: 0xaa22...bd21 holds 162,798.715702 USDC
  for:
  - notes
- id: txs
  tx: '0x86b1d5aa4b611c35d0c72baf420723003e167195c56b3d6daac245347d496b82'
  to: '0x86954fae9135831b56c1262b2b21bd1cb62bc5a0'
  ok: true
  says: 'a relayed batch signed by 0x8695...c5a0''s own key: one USDC transfer'
  for:
  - evidence-3
- id: rs-today
  replay: '0x86b1d5aa4b611c35d0c72baf420723003e167195c56b3d6daac245347d496b82'
  run: today
  ok: true
  says: it passes as sent on the fork engine
  for:
  - evidence-3
- id: rs-8151
  replay: '0x86b1d5aa4b611c35d0c72baf420723003e167195c56b3d6daac245347d496b82'
  run: eip8151
  ok: true
  says: it passes under EIP-8151 with the delegation in place
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rs-real
  replay: '0x86b1d5aa4b611c35d0c72baf420723003e167195c56b3d6daac245347d496b82'
  run: eip8151_self_real_code
  ok: false
  says: it reverts once that account holds the logic as real code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sk-logs
  logs: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  topic: '0xfe4d7303d18d6de8ce0e54e84dba3393f72eb2a19659b96f4f4ecc57539704df'
  from: 22431084
  to: 26438999
  count: 0
  says: no SessionKeyAdded(address,uint64) from this account since Pectra
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4c2bddd6-own, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (nonce 1, its one authorization; 0.0099 ETH; dormant) delegated to the unverified
    DueWallet logic 0xd00e...0103 (name from its EIP-712 domain; bytecode evidence, candidate); this card stands
    for the logic''s 272 accounts. execute and isValidSignature accept a recovery equal to the account itself or
    an active unexpired session key; only the account''s own key can add or revoke session keys; no exit without
    a signature. Re-rated LOW -> INFORMATIONAL PQ-20 notice, impact funds-locked. A copy''s replay (0x8695, own-key
    signed) passes under EIP-8151 and reverts with the logic as real code. Reader correction: answered the session-key
    question by scanning SessionKeyAdded(address,uint64) since Pectra: none at this account; cited as a logs check,
    question removed. Refuter agreed with no objection (notes: a long-lived session key set first is another option;
    the family''s tight relayer batch is the separate gas card).'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic accepts a recovered signer only if it is the account or an active, unexpired session key. All 27 checks re-ran ok on the node at block 26,438,999."
  claims: "2bb6ab0b584d90b800f7277a34691e2226c7e47ba9ef490e6260dd9ddb883415"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 271, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "8ed1650ac64bb2f87815cfb18dfd755337ea990a360baaad8fef256d04671ac3"
related: []
---

## What happens

This account runs unverified DueWallet logic by an EIP-7702 delegation, which keeps working. Its batches and ERC-1271 replies count only if its own key or a session key it set signs. As real code it could not send or sign, and it has set no session key: its 0.0099 ETH would lock.

## Evidence

- The [logic](https://etherscan.io/address/0xd00e628a486a7d48471e918623332de5b98e0103#code) accepts a recovered signer only if it is the account or an active, unexpired session key.
- Only the [account](https://etherscan.io/address/0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0) itself can set a session key; a session key's batch cannot set or revoke one.
- A [real batch](https://etherscan.io/tx/0x86b1d5aa4b611c35d0c72baf420723003e167195c56b3d6daac245347d496b82) of another such account passes under EIP-8151 and reverts with this logic as real code.

## Reviewer notes

### Mechanism

An EOA (nonce 1) delegated by EIP-7702 to unverified logic 0xd00e...0103; eip712Domain names it DueWallet, version 1. execute 0xe69d41c0 (executor, nonce, deadline, calls; signature) recovers the signature by STATICCALL to address 1 with all gas and accepts it only if the signer is ADDRESS or a session key whose flag is set and expiry not passed (pc 0x703, 0x28b); else it reverts 0xd16d660e. isValidSignature applies the same test (pc 0x21e). The session-key setter 0xbc77c005 and revokeSessionKey need the account as caller; a session-key batch may not call either (pc 0xb7a). With real code EIP-8151 stops recovering the account, EIP-3607 stops it sending, and no session key can be renewed.

### Checks

- Header facts: this address alone, at block 26,438,999; 271 accounts delegate to this code.
- Ruled out: a stored key that outlives the account's key: session keys expire and only the account sets them; they are this address's rotate-signer-before-migrating row.
- Ruled out: an ERC-1271 or code-aware path: the only STATICCALL is the recovery; no signer's code is asked.
- Ruled out: a signature-free exit: execute always recovers; the other entry points set, revoke or read session keys, answer ERC-1271 or token hooks.
- Ruled out: fixed-gas-recovery: the recovery and the batch calls forward all remaining gas.
- Ruled out: breaks-by-itself: replay 0x124c...42c2 (another account, a session-key USDC transfer) reverts under EIP-8151 alone at its relayer's tight limit: this address's sender-gas-limits row.
- Ruled out: unused address: nonce 1 and 0.0099 ETH; the study's table lists no call in the 90 days before the block, so dormant, not empty. EIP-7702 accounts get no per-copy rows, so this card stands for the logic's 272 accounts; the richest, 0xaa224745aa63bb67b593d7661602b174e37abd21, holds 162,798.715702 USDC.
- Ruled out: the filed card 4c2bddd6-7702-own-key-only: LOW, liveness; a migration notice is INFORMATIONAL and the funds lock.
- Ruled out: reader: the session-key question is answered by the reader's scan of SessionKeyAdded(address,uint64) (topic 0xfe4d...04df, matching the delegate's bytecode) from Pectra (22,431,084) to 26,438,999: none, so this account has set no session key; family members such as 0x8695...c5a0 do sign with session keys, and this row stands for the 272 accounts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 272 -> 271, every account on the delegate at block 26,438,999 (#3670).
