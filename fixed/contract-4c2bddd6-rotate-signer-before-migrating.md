---
id: contract-4c2bddd6-rotate-signer-before-migrating
format: 2
title: DueWallet session keys stop counting once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a session key's account takes real code; the account's own key can set a new one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  code: decompiled
  code_url: code/0x29c15f37989858f5f1029ecbac2afadf7e0f2b67beb82b12c84a338f1dc67d82.sol
  copies: 272
  family: b4aa3552fb94a8a272fcb9f0f46ca2ac
value:
  usd: 18
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new session key from the account's own key before moving a session key's account to real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  is: delegation
  target: '0xd00e628a486a7d48471e918623332de5b98e0103'
  says: the account holds an EIP-7702 delegation to the unverified logic 0xd00e...0103
  for:
  - what
  - whose
- id: nonce
  nonce: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  is: 1
  says: 'the account has nonce 1: an EOA, not a contract'
  for:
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
  - action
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
  - justification
  - what
- id: ecgas
  bytecode: '0xd00e628a486a7d48471e918623332de5b98e0103'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas (pc 0x1026)
  for:
  - evidence-1
  - what
- id: reg
  bytecode: '0xd00e628a486a7d48471e918623332de5b98e0103'
  has: 33301461041a57604051633dc3529560e21b
  says: the session-key setter 0xbc77c005 reverts unless the caller is the account itself (pc 0x3fb)
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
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
- id: regplain
  call: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  data: '0xbc77c0050000000000000000000000003d49d23019f9a65bd4f207fec121d070493c9924000000000000000000000000000000000000000000000000000000006b49d200'
  from: '0x3d49d23019f9a65bd4f207fec121d070493c9924'
  reverts_with: '0xf70d4a54'
  says: setting a session key from another address reverts
  for:
  - evidence-2
  - what
  - whose
- id: regself
  call: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  data: '0xbc77c0050000000000000000000000003d49d23019f9a65bd4f207fec121d070493c9924000000000000000000000000000000000000000000000000000000006b49d200'
  from: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  is: 0x
  says: the account can set a session key by calling itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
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
- id: txr
  tx: '0xbdae477da449b4091988cc67abe70196c6c1d74a7c75abe8a2c9d0426d62bb95'
  to: '0x86954fae9135831b56c1262b2b21bd1cb62bc5a0'
  ok: true
  says: a relayed batch signed by 0x8695...c5a0's own key that calls the account itself with 0xbc77c005 to set a
    session key
  for:
  - evidence-3
- id: rr-8151
  replay: '0xbdae477da449b4091988cc67abe70196c6c1d74a7c75abe8a2c9d0426d62bb95'
  run: eip8151
  ok: true
  says: it passes under EIP-8151 with the delegation in place
  for:
  - evidence-3
  - what
- id: sk86
  call: '0x86954fae9135831b56c1262b2b21bd1cb62bc5a0'
  fn: getSessionKey(address)(uint64,bool)
  args:
  - '0x67d70fc7bac54693d8ded8f305266c4d778adefc'
  is:
  - '1794240481'
  - true
  says: 0x67d7...defc is a session key 0x8695...c5a0 set, with expiry 1,794,240,481 (now passed)
  for:
  - notes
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
- who: r-4c2bddd6-rot, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account on the unverified DueWallet logic 0xd00e...0103 (this card stands for its 272
    accounts; bytecode evidence, candidate). The logic also accepts batches signed by stored session keys (active
    flag and expiry), recovered by ECDSA with no ERC-1271 or code branch; only the account itself can set or revoke
    them, and session-key batches cannot. Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice, impact liveness: a
    session key whose account takes code stops counting; the account''s own key can set another. This account has
    set none (reader''s SessionKeyAdded scan since Pectra); family members such as 0x8695...c5a0 use them. Refuter
    agreed with no objection (it reported seeing parts of the author''s draft via grep and one pair of parallel
    reads).'
related: []
---

## What happens

This account's DueWallet logic, an EIP-7702 delegation, also accepts batches signed by session keys the account sets, each until it expires. A session key whose account takes real code stops counting. The account's own key still signs and can set another one; this account has set none.

## Evidence

- The [logic](https://etherscan.io/address/0xd00e628a486a7d48471e918623332de5b98e0103#code) accepts a recovered signer that is the account or an active session key whose expiry has not passed.
- Only the [account](https://etherscan.io/address/0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0) itself can set or revoke a session key; a call from another address reverts.
- A [real batch](https://etherscan.io/tx/0xbdae477da449b4091988cc67abe70196c6c1d74a7c75abe8a2c9d0426d62bb95) another account of this logic signed set a session key by calling that account.

## Reviewer notes

### Mechanism

An EOA (nonce 1) delegated by EIP-7702 to unverified logic 0xd00e...0103 (eip712Domain: DueWallet, version 1). execute 0xe69d41c0 recovers the batch signature by STATICCALL to address 1 and accepts the account itself or a session key whose active flag is set and expiry not passed (pc 0x703, 0x28b); isValidSignature applies the same test (pc 0x21e). Session keys are stored per key with an expiry; the setter 0xbc77c005(address,uint64) and revokeSessionKey need the account as caller (pc 0x3fb, 0x33b): the EOA itself, or a batch its own key signed, as in 0xbdae...bb95. A session-key batch may not call either (pc 0xb7a). The logic never asks a signer's code, so a session key whose account takes real code is refused; the account's own key, still recovered while it keeps the delegation, sets a replacement.

### Checks

- Header facts: this address alone, at block 26,438,999; 272 addresses run this code.
- Ruled out: an ERC-1271 or direct route for a session key: the only STATICCALL is the recovery; execute always needs a signature, and isValidSignature compares the recovered address only.
- Ruled out: a lock: the account's own key keeps signing batches and can set a new session key; the account's own key is this address's 7702-own-key-only notice.
- Ruled out: a lasting key: session keys carry an expiry; 0x8695...c5a0's key 0x67d7...defc expired before the block.
- Ruled out: breaks-by-itself: replay 0x124c...42c2 (another account, a session-key USDC transfer) reverts under EIP-8151 alone at its relayer's tight limit: this address's sender-gas-limits row.
- Ruled out: unused address: nonce 1 and 0.0099 ETH; the study's table lists no call in the 90 days before the block, so dormant, not empty. EIP-7702 accounts get no per-copy rows, so this card stands for the logic's 272 accounts; the richest, 0xaa224745aa63bb67b593d7661602b174e37abd21, holds 162,798.715702 USDC.
- Ruled out: the filed card 4c2bddd6-rotate-signer-before-migrating: LOW; a migration notice is INFORMATIONAL.
- Ruled out: reader: the session-key question is answered by the reader's scan of SessionKeyAdded(address,uint64) (topic 0xfe4d...04df, matching the delegate's bytecode) from Pectra (22,431,084) to 26,438,999: none, so this account has set no session key; family members such as 0x8695...c5a0 do sign with session keys, and this row stands for the 272 accounts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
