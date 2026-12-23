---
id: contract-4c2bddd6-sender-gas-limits
format: 2
title: A relayed DueWallet transfer with a gas limit set before EIP-8151 reverts
status: candidate
severity: LOW
justification: A real relayed batch with a limit set before activation reverts; the logic fixes no gas, so the sender's
  limit decides.
category: breaks-at-activation
pattern: PQ-18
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
action: 'Relayer 0x174f...47b7: re-estimate batch limits after activation; resend reverted batches before their
  deadline, else get them re-signed.'
evidence_level: bytecode
checks:
- id: deleg
  code: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  is: delegation
  target: '0xd00e628a486a7d48471e918623332de5b98e0103'
  says: the account holds an EIP-7702 delegation to the unverified logic 0xd00e...0103
  for:
  - notes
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
  - whose
- id: domain
  call: '0x4c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce0'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000004c2bddd6d3bc89940e0f7a4bd3d43825d03a3ce000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000944756557616c6c65740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the logic's EIP-712 domain at this account is named DueWallet, version 1
  for:
  - what
- id: ecgas
  bytecode: '0xd00e628a486a7d48471e918623332de5b98e0103'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas (pc 0x1026)
  for:
  - evidence-2
  - justification
  - what
- id: callgas
  bytecode: '0xd00e628a486a7d48471e918623332de5b98e0103'
  has: 40518083038185875af1
  says: each call of a batch is a CALL with all remaining gas (pc 0xd8a)
  for:
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: acct86
  code: '0x86954fae9135831b56c1262b2b21bd1cb62bc5a0'
  is: delegation
  target: '0xd00e628a486a7d48471e918623332de5b98e0103'
  says: 0x8695...c5a0 is another account delegated to the same logic
  for:
  - evidence-1
  - what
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
- id: txg
  tx: '0x124ccdeb3562f6d744e071ad5593003766d07b73e499dee8baa12f752e5442c2'
  to: '0x86954fae9135831b56c1262b2b21bd1cb62bc5a0'
  ok: true
  says: relayer 0x174f...47b7 sent this batch, one USDC transfer signed by session key 0x67d7...defc, and it succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rg-today
  replay: '0x124ccdeb3562f6d744e071ad5593003766d07b73e499dee8baa12f752e5442c2'
  run: today
  ok: true
  says: it passes as sent on the fork engine
  for:
  - evidence-1
  - justification
  - what
- id: rg-8151
  replay: '0x124ccdeb3562f6d744e071ad5593003766d07b73e499dee8baa12f752e5442c2'
  run: eip8151
  ok: false
  says: it reverts under EIP-8151 alone at its sender's gas limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: skcode
  code: '0x67d70fc7bac54693d8ded8f305266c4d778adefc'
  is: empty
  says: the session key 0x67d7...defc has no code, so EIP-8151 still recovers it
  for:
  - evidence-1
  - what
- id: sknonce
  nonce: '0x67d70fc7bac54693d8ded8f305266c4d778adefc'
  is: 0
  says: the session key has nonce 0
  for:
  - notes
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
  - what
- id: relayer
  code: '0x174ff6574df40ea717b5b23f0b4a4adcee8347b7'
  is: empty
  says: the relayer is a plain account that sets its own gas limits
  for:
  - action
  - what
- id: rnonce
  nonce: '0x174ff6574df40ea717b5b23f0b4a4adcee8347b7'
  is: 25172
  says: the relayer has nonce 25,172 at the block
  for:
  - action
- id: txs2
  tx: '0x86b1d5aa4b611c35d0c72baf420723003e167195c56b3d6daac245347d496b82'
  to: '0x86954fae9135831b56c1262b2b21bd1cb62bc5a0'
  ok: true
  says: the same relayer sent this batch with limit 105,553; it used 104,555
  for:
  - action
- id: txr2
  tx: '0xbdae477da449b4091988cc67abe70196c6c1d74a7c75abe8a2c9d0426d62bb95'
  to: '0x86954fae9135831b56c1262b2b21bd1cb62bc5a0'
  ok: true
  says: the same relayer sent this batch with limit 87,172; it used 86,247
  for:
  - action
- id: rs-8151
  replay: '0x86b1d5aa4b611c35d0c72baf420723003e167195c56b3d6daac245347d496b82'
  run: eip8151
  ok: true
  says: it passes under EIP-8151 with the delegation in place
  for:
  - notes
- id: rr-8151
  replay: '0xbdae477da449b4091988cc67abe70196c6c1d74a7c75abe8a2c9d0426d62bb95'
  run: eip8151
  ok: true
  says: it passes under EIP-8151 with the delegation in place
  for:
  - notes
- id: deadline
  bytecode: '0xd00e628a486a7d48471e918623332de5b98e0103'
  has: '4283604001351015'
  says: the batch's signed deadline is compared with block.timestamp
  for:
  - action
- id: skexpired
  call: '0x86954fae9135831b56c1262b2b21bd1cb62bc5a0'
  fn: isValidSessionKey(address)(bool)
  args:
  - '0x67d70fc7bac54693d8ded8f305266c4d778adefc'
  is: false
  says: the session key has expired by the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4c2bddd6-gas, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: re-estimating holds, but ''resend any that reverted'' holds only before the batch''s
    signed deadline (889 s after 0x124c''s block) and while its session key is valid. After that the relayer cannot
    resend, so the card should say: resend before the deadline, or get the batch re-signed.; whose: ''not established''
    is wrong. 0x4c2b is a nonce-1 EOA holding its own 0.0099 ETH under an EIP-7702 delegation, so whose should be
    users. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: EIP-7702 account on the unverified DueWallet logic 0xd00e...0103 (this card stands for its 272
    accounts). Relayed batches recover the signer (all gas) and run one CALL (all gas); no gas fixed in code. LOW
    PQ-18, impact liveness, candidate: the copy''s session-key batch 0x124c...42c2 (relayer 0x174f...47b7, limit
    108,960, used 107,949; cold session-key recovery +3,100) reverts under EIP-8151; own-key batches pay only +200
    (account warm) and pass; the relayer estimates each batch, so only batches estimated before activation fail.
    No more-gas run exists, so no figure. Refuter disagreed on two points, both corrected by the reader with its
    checks: the action now says to resend before the batch''s signed deadline or get it re-signed (session keys
    also expire), and whose is users (the account holds its own ETH). Resubmitted ACCEPTED.'
related: []
---

## What happens

A relayer sends batches that accounts of this DueWallet logic sign; the logic recovers each signature with all remaining gas. Under EIP-8151 a real session-key USDC transfer, sent with a limit about 1% above its use, reverts.

## Evidence

- A [relayed USDC transfer](https://etherscan.io/tx/0x124ccdeb3562f6d744e071ad5593003766d07b73e499dee8baa12f752e5442c2) for another account of this logic succeeds today and reverts under EIP-8151.
- The [logic](https://etherscan.io/address/0xd00e628a486a7d48471e918623332de5b98e0103#code) recovers and runs each call with all remaining gas; no gas amount is fixed in code.

## Reviewer notes

### Mechanism

execute 0xe69d41c0 of the unverified logic 0xd00e...0103 recovers the batch signature by STATICCALL to address 1 with all gas (pc 0x1026) and runs each call with all gas (pc 0xd8a). Tx 0x124c...42c2 (block 26,376,690), from relayer 0x174f...47b7 (no code), runs one USDC transfer for account 0x8695...c5a0, signed by its session key 0x67d7...defc (no code, nonce 0). Its limit was 108,960 and it used 107,949, 1,011 to spare. Under EIP-8151 recovering an address not yet touched costs 3,100 more, and the replay reverts. The same relayer gave 0x86b1...6b82 105,553 for 104,555 used and 0xbdae...bb95 87,172 for 86,247: its limits sat about 1% above use each time, so a batch whose limit is set before activation and that recovers an untouched session key fails; limits set after activation include the new cost.

### Checks

- Header facts: this address alone, at block 26,438,999; 272 addresses run this code.
- Ruled out: a gas amount fixed in code: the recovery and the calls forward all remaining gas.
- Ruled out: code at the signer or a bundled signed step: the session key has no code; the batch's only call is a USDC transfer, which checks no signature.
- Ruled out: a lasting stop: the relayer's limits track each transaction's use; 0x86b1...6b82 and 0xbdae...bb95, signed by the account's own key (warm, 200 more), pass under EIP-8151.
- Ruled out: this address's own transactions: the study's table lists no call to it in the 90 days before the block (nonce 1, 0.0099 ETH). EIP-7702 accounts get no per-copy rows, so this copy's replay of the same logic stands for the 272 accounts; the richest, 0xaa224745aa63bb67b593d7661602b174e37abd21, holds 162,798.715702 USDC.
- Ruled out: the notices on this address (7702-own-key-only, rotate-signer-before-migrating) are separate cards.
- Ruled out: refuter corrections (reader): batches carry a signed deadline (pc 0x63c; ~15 minutes in the cited batches) and session keys expire, so a reverted batch can be resent only before its deadline and while its key is valid, else it must be re-signed; this account holds its own 0.0099 ETH, so whose is users.

### Questions

- No eip8151_more_gas replay of 0x124ccdeb3562f6d744e071ad5593003766d07b73e499dee8baa12f752e5442c2 exists; that a higher limit passes rests on the logic forwarding all gas, and how much more it needs is unmeasured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
