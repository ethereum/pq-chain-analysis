---
id: liquiditygaugev6-6112c228-signed-shortcut-lost
format: 2
title: Curve gauge holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The permit accepts only an ECDSA signature, and deposit is open, so a holder can appear here.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6112c228862a92817c26d1359af849602bcc39fd'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x6112c228862a92817c26d1359af849602bcc39fd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders to call approve directly before moving their accounts to real code; permit stops working for
  them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x6112c228862a92817c26d1359af849602bcc39fd'
  file: LiquidityGaugeV6.vy
  line: 573
  has: 'assert ecrecover(digest, _v, _r, _s) == _owner  # dev: invalid signature'
  says: the permit signature is recovered with ecrecover and compared with the owner
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x6112c228862a92817c26d1359af849602bcc39fd'
  file: LiquidityGaugeV6.vy
  line: 573
  has: 'assert ecrecover(digest, _v, _r, _s) == _owner  # dev: invalid signature'
  says: the recovery must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x6112c228862a92817c26d1359af849602bcc39fd'
  file: LiquidityGaugeV6.vy
  line: 514
  has: 'def approve(_spender : address, _value : uint256) -> bool:'
  says: approve grants the same allowance from the caller
  for:
  - action
  - what
- id: deposit-open
  source: '0x6112c228862a92817c26d1359af849602bcc39fd'
  file: LiquidityGaugeV6.vy
  line: 407
  has: 'def deposit(_value: uint256, _addr: address = msg.sender, _claim_rewards: bool = False):'
  says: anyone can deposit and become a holder
  for:
  - evidence-2
  - justification
  - what
- id: no-supply
  call: '0x6112c228862a92817c26d1359af849602bcc39fd'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares exist here at the block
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
- who: r-6112c228, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This Curve gauge''s permit asserts ecrecover(digest, v, r, s) == owner, and approve grants the
    same allowance from the caller; no ERC-1271 path exists. PQ-19 migration notice, severity moved from the study''s
    LOW to INFORMATIONAL. The refuter agreed: deposit is open (a simulated deposit succeeds and the LP pool''s add_liquidity
    is callable by anyone), so a holder can appear, and totalSupply is 0 at the block.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The permit asserts ecrecover(digest, v, r, s) == _owner at line 573, approve (line 514) grants the caller's allowance, deposit (line 407) is open, and no ERC-1271 selector exists."
  claims: "71c08a9983215b094853101d68a59ab7c217119f065d718f1f9e3d36b52028dd"
related: []
---

## What happens

This gauge's permit grants an allowance from an off-chain ECDSA signature, accepted only when it recovers to the owner named in the call. No shares exist here at the block, but deposit is open, so a holder can appear; a migrated holder then loses permit, while approve works.

## Evidence

- [LiquidityGaugeV6.vy](https://etherscan.io/address/0x6112c228862a92817c26d1359af849602bcc39fd#code) asserts the permit signature recovers to the owner named in the call.
- [The same file](https://etherscan.io/address/0x6112c228862a92817c26d1359af849602bcc39fd#code) lets anyone deposit, so a holder can appear at this gauge.

## Reviewer notes

### Mechanism

LiquidityGaugeV6's permit (lines 534-580) builds the EIP-712 digest and asserts ecrecover(digest, _v, _r, _s) == _owner at line 573. approve (line 514) writes allowance[msg.sender][_spender] with no signature. deposit (line 407) is open, and totalSupply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the check is ecrecover against the owner, with no signature check on that account.
- Ruled out: a direct path for the same act: approve (line 514) grants the same allowance from the caller.
- Ruled out: a closed address: deposit (line 407) is open, so a holder can appear.
- Ruled out: a live path at the block: no shares exist here, so the card states the dormancy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
