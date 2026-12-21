---
id: curvetwocryptooptimized-152fe86f-signed-shortcut-lost
format: 2
title: Pool token permits stop for holders who migrate to real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed approvals, but can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x152fe86fb91631231af0403c0c378e51a74ae08a'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x152fe86fb91631231af0403c0c378e51a74ae08a#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP token holders to switch to direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0x152fe86fb91631231af0403c0c378e51a74ae08a'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1365
  - 1410
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: Permit checks the holder's signature, deadline and nonce, then sets allowance without an ERC-1271 branch
    or supply guard.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x152fe86fb91631231af0403c0c378e51a74ae08a'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1288
  - 1362
  has: self._approve(msg.sender, _spender, _value)
  says: Direct approve writes the caller's allowance through _approve without a signature.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x152fe86fb91631231af0403c0c378e51a74ae08a'
  fn: totalSupply()(uint256)
  is: 0
  says: No LP tokens are outstanding at the pinned block.
  for:
  - what
- id: approval-call
  call: '0x152fe86fb91631231af0403c0c378e51a74ae08a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: A read-only direct approval simulation succeeds at the pinned block.
  for:
  - evidence-2
- id: pool-name
  call: '0x152fe86fb91631231af0403c0c378e51a74ae08a'
  fn: name()(string)
  is: NapierV2-PT/ Usual Boosted USDC@16/10/2025
  says: This address has a pool-specific token name.
  for:
  - notes
- id: factory
  call: '0x152fe86fb91631231af0403c0c378e51a74ae08a'
  fn: factory()(address)
  is: '0x98ee851a00abee0d95d08cf4ca2bdce32aeaaf7f'
  says: This pool embeds its factory address.
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-152fe86f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The pool LP token accepts ECDSA permit beside direct approve with no supply guard. The pinned
    direct approval succeeds despite no outstanding LP tokens. INFORMATIONAL PQ-19 applies when holders migrate
    to real code. The reader accepted the author and refuter checks unchanged.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The complete permit requires holder recovery and updates the same allowance as direct approve; neither has a supply guard, and the pinned direct approval succeeds."
  claims: "f2fc5312e88f87e10e7741c329af86d2e7943aea79b14912e46d0f657b6bcb22"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The complete permit requires holder recovery and updates the same allowance as direct approve; neither has a supply guard, and the pinned direct approval succeeds."
  claims: "f2fc5312e88f87e10e7741c329af86d2e7943aea79b14912e46d0f657b6bcb22"
related: []
---

## What happens

This pool's LP token permit checks the holder's ECDSA signature. Under EIP-8151, holders who move to real code lose permits but retain direct approvals; EIP-7702 delegations keep working. No LP tokens are outstanding at the block.

## Evidence

- [Permit](https://etherscan.io/address/0x152fe86fb91631231af0403c0c378e51a74ae08a#code) requires recovery of the holder before setting an allowance.
- [Approve](https://etherscan.io/address/0x152fe86fb91631231af0403c0c378e51a74ae08a#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

permit checks its owner argument and deadline, reads that owner's nonce, hashes the domain and permit arguments, requires ecrecover to match the owner, increments the nonce and calls _approve. There is no ERC-1271 branch, pause, supply requirement or external guard in that path. _approve writes allowance and emits Approval. Direct approve uses msg.sender and the same internal function. The constructor embeds the pool name, coins and factory; this address returns its own pool name and factory. totalSupply is zero at the pinned block, but neither approval path requires outstanding supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 fallback: the complete permit body uses ecrecover without an alternate signature route.
- Ruled out: Permanent closure: permit has an argument-specific deadline, not a global closing time or supply guard.
- Ruled out: Only-exit classification: direct approve remains available and a pinned eth_call succeeds.
- Ruled out: A later recheck of an obligation: permit updates an allowance immediately; the holder can overwrite it with approve.
- Ruled out: The dossier contains no replay establishing a sender-gas regression; none is claimed.
- Ruled out: Zero LP supply is not evidence that every asset balance is zero; no such claim is made.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
