---
id: contract-6dd2fb09-signed-shortcut-lost
format: 2
title: USDT.z holders whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9'
  code: bytecode
  code_url: https://etherscan.io/address/0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9#code
  copies: 3
  family: f63163b4088c7fa620936a276a41dc7d
  upgradeable: 'no'
  admin: '0x1d4bda635dd9e6bfd6b7fee166c256be1d2b05b8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: code
  code: '0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9'
  is: contract
  bytes: 8491
  says: the address runs 8,491 bytes of code, the dossier's code
  for:
  - evidence-1
- id: symbol
  call: '0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9'
  fn: symbol()(string)
  is: USDT.z
  says: the token's symbol is USDT.z
  for:
  - what
- id: sel-permit
  selector: '0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: sel-approve
  selector: '0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9'
  has: 604051602081039080840390855afa15801561144557
  says: the recovery is a STATICCALL to the precompile that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9'
  has: 161461089357808a6040517f4b800e46
  says: permit compares the recovered address with the holder and reverts ERC2612InvalidSigner when they differ
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  bytecode: '0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9'
  has: 5b61089e8a8a8a6109b7565b
  says: on a match permit calls the internal approve at 0x09b7
  for:
  - evidence-2
  - what
- id: approve-caller
  bytecode: '0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9'
  has: 5b5f5f6104a06109b0565b90506104ad8185856109b7565b
  says: approve takes the caller (0x09b0) and calls the same internal approve at 0x09b7
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msgsender
  bytecode: '0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9'
  has: 5b5f33905090565b
  says: 0x09b0 returns CALLER
  for:
  - evidence-2
- id: no1271
  bytecode: '0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent too
  for:
  - evidence-1
  - what
- id: notpaused
  call: '0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: lasttx
  tx: '0x7f5b20e367ddf40df56ca54b2aa30acd60f5e95b9aa6ebffc9eeaea1f480be4e'
  to: '0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9'
  ok: true
  says: the latest call in the 90-day window succeeded
  for:
  - evidence-3
- id: lastlog
  logs: '0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25819601
  to: 25819601
  count: 1
  says: that block holds one Transfer of this token
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6dd2fb09, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or relayed call with no ERC-1271 path, direct approve
    or call open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "c4d0f9afb361b3ca38f546980db355f2b9a5550ca5fa5fe3f396724e6ba6cc77"
related: []
---

## What happens

This USDT.z token lets a holder approve a spender by a direct approve call or by an ECDSA-signed permit. It is not paused, so permit is live. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9#code) is not verified; its permit recovers the signer with ECDSA, reverts unless it is the holder, and never asks the holder's account.
- [approve](https://etherscan.io/address/0x6dd2fb09b069fc0a62ff65337d44bf7c617b52d9#code) sets the caller's own allowance through the same step permit uses, with no signature.
- Its last call in the 90 days before the block, [a transfer](https://etherscan.io/tx/0x7f5b20e367ddf40df56ca54b2aa30acd60f5e95b9aa6ebffc9eeaea1f480be4e), succeeded.

## Reviewer notes

### Mechanism

Unverified bytecode (hash 0x3808cf36…338c, as in the dossier), an OpenZeppelin v5 style ERC20 with permit, pause, burn and Ownable. permit (0xd505accf, body near 0x07d0) checks the deadline (ERC2612ExpiredSignature), builds the EIP-712 digest, recovers the signer through the ECDSA library (STATICCALL to address 1 forwarding GAS, offset 0x1428-0x143d), compares it with the owner argument (offset 0x822-0x854) and reverts ERC2612InvalidSigner (0x4b800e46) when they differ; on a match it jumps to the internal approve at 0x09b7. approve (0x095ea7b3, 0x0496) calls _msgSender (0x09b0: CALLER) and then the same 0x09b7. No ERC-1271 selector is in the code. Under EIP-8151 the recovery returns nothing for a holder with real code, so permit reverts for it; an EIP-7702 delegated account still recovers. The gas is forwarded, so nothing breaks by itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor 20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL is preceded by GAS (offset 0x1435), so no rated gas finding.
- Ruled out: a lost right: approve sets the caller's own allowance with no signature (0x0496 calls 0x09b0, CALLER, then 0x09b7).
- Ruled out: a paused contract: paused() is false at the block.
- Ruled out: the two other addresses running the same code are not part of this card.

### Questions

- When was permit last used at this address? Approval logs over its whole life would show it; only the latest 90-day transfer was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
