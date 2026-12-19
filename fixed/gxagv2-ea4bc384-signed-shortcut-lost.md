---
id: gxagv2-ea4bc384-signed-shortcut-lost
format: 2
title: Gimbutis Silver permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA signature by the holder; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea4bc384184a5ccb02a079ea76931c57732c5de4'
  name: GXAGv2
  code: verified
  code_url: https://etherscan.io/address/0x9fc3f61f6205c6e64c01692bf4b09b15ce094033#code
  proxy_of: '0x9fc3f61f6205c6e64c01692bf4b09b15ce094033'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2b294c961d9e9dbbcc2249560bfbc07c572e2758'
value:
  usd: 900
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to set allowances with approve instead of signing permits.
evidence_level: source
checks:
- id: recover
  source: '0x9fc3f61f6205c6e64c01692bf4b09b15ce094033'
  file: src/GXAGv2.sol
  lines:
  - 551
  - 552
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x9fc3f61f6205c6e64c01692bf4b09b15ce094033'
  file: src/GXAGv2.sol
  lines:
  - 511
  - 512
  has: return super.approve(spender, amount);
  says: approve sets the allowance by a direct call
  for:
  - action
  - justification
  - what
- id: name
  call: '0xea4bc384184a5ccb02a079ea76931c57732c5de4'
  fn: name()(string)
  is: Gimbutis Silver
  says: the token is Gimbutis Silver
  for:
  - what
- id: live
  call: '0xea4bc384184a5ccb02a079ea76931c57732c5de4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'permit is initialized and not paused: it reaches its signature check'
  for:
  - what
- id: unpaused
  call: '0xea4bc384184a5ccb02a079ea76931c57732c5de4'
  fn: paused()(bool)
  is: false
  says: the token is not paused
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
- who: r-ea4bc384-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The proxy runs GXAGv2. permit (lines 539-556) builds the EIP-712 digest, recovers the signer
    with ECDSAUpgradeable.recover and requires it to equal owner, then calls _approve. approve (lines 511-513) sets
    the same allowance for the caller directly. The token is not paused at the block, and a permit call with a bad
    signature reaches the signature check, so the v2 domain is initialized and permit is live. INFORMATIONAL PQ-19
    (was LOW), as the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit accepts only an ECDSA signature from the owner, and approve keeps working (source lines re-read; permit is live and the token is not paused). This is a PQ-19 migration notice, INFORMATIONAL, with impact liveness and the approve action, as the rules say."
  claims: "b7dbc8404d18b5a582b5c3e0ff24749326c007c39ed453473072f3cd97b9a366"
related: []
---

## What happens

The Gimbutis Silver token lets a holder set an allowance by an ECDSA-signed permit, beside a direct approve. A holder whose account takes real code can no longer sign a permit; approve keeps working, and an EIP-7702 delegation still signs.

## Evidence

- [permit](https://etherscan.io/address/0x9fc3f61f6205c6e64c01692bf4b09b15ce094033#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

The proxy runs GXAGv2. permit (lines 539-556) builds the EIP-712 digest, recovers the signer with ECDSAUpgradeable.recover and requires it to equal owner, then calls _approve. approve (lines 511-513) sets the same allowance for the caller directly. The token is not paused at the block, and a permit call with a bad signature reaches the signature check, so the v2 domain is initialized and permit is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit has none (lines 539-556).
- Ruled out: a closed path: paused() is false at the block and permit reaches its signature check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
