---
id: liquiditygaugev6-f235c1b8-signed-shortcut-lost
format: 2
title: Gauge token permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; approve from the holder still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf235c1b8fd0d7f8b52a80a6e3e5906f26fb32ae7'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xf235c1b8fd0d7f8b52a80a6e3e5906f26fb32ae7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code; an EIP-7702
  delegation keeps permit.
evidence_level: source
checks:
- id: ecrec
  source: '0xf235c1b8fd0d7f8b52a80a6e3e5906f26fb32ae7'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allow-write
  source: '0xf235c1b8fd0d7f8b52a80a6e3e5906f26fb32ae7'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: owner-nonzero
  source: '0xf235c1b8fd0d7f8b52a80a6e3e5906f26fb32ae7'
  file: LiquidityGaugeV6.vy
  line: 558
  has: assert _owner != empty(address)
  says: permit refuses the zero owner
  for:
  - what
- id: deadline
  source: '0xf235c1b8fd0d7f8b52a80a6e3e5906f26fb32ae7'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit requires the signer's deadline not to have passed
  for:
  - what
- id: nonce-read
  source: '0xf235c1b8fd0d7f8b52a80a6e3e5906f26fb32ae7'
  file: LiquidityGaugeV6.vy
  line: 561
  has: 'nonce: uint256 = self.nonces[_owner]'
  says: the digest uses the owner's current nonce
  for:
  - what
- id: nonce-bump
  source: '0xf235c1b8fd0d7f8b52a80a6e3e5906f26fb32ae7'
  file: LiquidityGaugeV6.vy
  line: 576
  has: self.nonces[_owner] = unsafe_add(nonce, 1)
  says: each permit uses up its nonce
  for:
  - what
- id: approve-src
  source: '0xf235c1b8fd0d7f8b52a80a6e3e5906f26fb32ae7'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance from the holder's own call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xf235c1b8fd0d7f8b52a80a6e3e5906f26fb32ae7'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is not in the runtime code
  for:
  - justification
  - what
- id: no1271-shifted
  bytecode: '0xf235c1b8fd0d7f8b52a80a6e3e5906f26fb32ae7'
  has: 2c4d74fc
  absent: true
  says: the ERC-1271 selector shifted left one bit is not in the runtime code either
  for:
  - justification
  - what
- id: code
  code: '0xf235c1b8fd0d7f8b52a80a6e3e5906f26fb32ae7'
  is: contract
  bytes: 10725
  says: the address holds the 10,725-byte gauge runtime
  for:
  - what
- id: supply
  call: '0xf235c1b8fd0d7f8b52a80a6e3e5906f26fb32ae7'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge token exists at the block
  for:
  - what
- id: approve
  call: '0xf235c1b8fd0d7f8b52a80a6e3e5906f26fb32ae7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: approve from the holder itself is accepted
  for:
  - action
  - justification
  - what
- id: deposit
  source: '0xf235c1b8fd0d7f8b52a80a6e3e5906f26fb32ae7'
  file: LiquidityGaugeV6.vy
  line: 407
  has: 'def deposit(_value: uint256, _addr: address = msg.sender, _claim_rewards: bool = False):'
  says: deposit is open to any caller and mints gauge tokens
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f235c1b8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Gauge token permit fails for holders whose
    accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit sets allowance only if ecrecover == _owner (LiquidityGaugeV6.vy:573,575), no 1271 selector in code; approve (527) is the direct twin; no guard closes permit"
  claims: "f2ed8adc6cc44ee769fed1fd521ff5959d1141b7b377818d4227b9a987e2823e"
related: []
---

## What happens

This gauge token accepts a permit only when ECDSA recovers the holder; it has no ERC-1271 branch. A holder whose account takes real code loses permit; its own approve still works, as does an EIP-7702 delegation. The path is live, and no gauge tokens exist yet (totalSupply 0).

## Evidence

- [permit](https://etherscan.io/address/0xf235c1b8fd0d7f8b52a80a6e3e5906f26fb32ae7#code) sets an allowance only if ecrecover returns the owner; approve is the holder's direct call for the same act.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 533-579) asserts a non-zero owner (558) and an unexpired deadline (559), builds the EIP-712 digest with the owner's nonce (561), asserts ecrecover(digest) == _owner (573), then writes the allowance (575) and bumps the nonce (576). No flag, pause or phase is read on the way; is_killed (set_killed, factory admin only, 752-760) only zeroes CRV emissions in _checkpoint (237-243) and is not read by permit, approve or transferFrom's allowance step. totalSupply is 0 at the block; deposit (405-433) is open to anyone and mints gauge tokens, which would give a permit something to spend. approve (514-530) writes the same allowance from msg.sender, and increaseAllowance (583-597) adds to it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the ERC1271 interface is declared (line 28) and the permit docstring mentions ERC-1271, but permit never calls it (lines 558-579); the selector is absent from the runtime code, plain and shifted.
- Ruled out: a blueprint or unused template: the runtime code is the 10,725-byte gauge and does not start with the blueprint preamble; the constructor (lines 168-202) ran at this address and there is no initializer.
- Ruled out: a flag that closes the signed path: permit reads only the owner, deadline and nonce; is_killed only zeroes CRV emissions in _checkpoint (lines 237-243).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
