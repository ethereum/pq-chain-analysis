---
id: liquiditygaugev6-cc021439-signed-shortcut-lost
format: 2
title: Curve gauge permit stops for depositors whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A depositor loses only the signed approval, and only by moving its own account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc0214391c24a948308f27e0d5ab4e832082d09a'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xcc0214391c24a948308f27e0d5ab4e832082d09a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell depositors that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xcc0214391c24a948308f27e0d5ab4e832082d09a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the gauge has the signed permit function
  for:
  - what
- id: approve-fn
  selector: '0xcc0214391c24a948308f27e0d5ab4e832082d09a'
  fn: approve(address,uint256)
  says: the gauge has a direct approve
  for:
  - action
  - what
- id: permit-body
  source: '0xcc0214391c24a948308f27e0d5ab4e832082d09a'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the signed permit is defined here
  for:
  - what
- id: recover
  source: '0xcc0214391c24a948308f27e0d5ab4e832082d09a'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-sets
  source: '0xcc0214391c24a948308f27e0d5ab4e832082d09a'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: the direct approve takes only a spender and a value, and sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xcc0214391c24a948308f27e0d5ab4e832082d09a'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 signature check
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcc0214391c24a948308f27e0d5ab4e832082d09a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xcc0214391c24a948308f27e0d5ab4e832082d09a'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge holds no deposits at the block
  for:
  - what
- id: lp-balance
  call: '0xb89af59ffd0c2bf653f45b60441b875027696733'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc0214391c24a948308f27e0d5ab4e832082d09a'
  is: 0
  says: the gauge holds none of its pool's LP token
  for:
  - what
- id: kill-flag
  call: '0xcc0214391c24a948308f27e0d5ab4e832082d09a'
  fn: is_killed()(bool)
  is: true
  says: the gauge's killed flag is set at the block
  for:
  - what
- id: kill-rate
  source: '0xcc0214391c24a948308f27e0d5ab4e832082d09a'
  file: LiquidityGaugeV6.vy
  lines:
  - 241
  - 243
  has: rate = 0
  says: a killed gauge accrues no CRV
  for:
  - what
- id: kill-setter
  source: '0xcc0214391c24a948308f27e0d5ab4e832082d09a'
  file: LiquidityGaugeV6.vy
  line: 758
  has: assert msg.sender == Factory(self.factory).admin()
  says: only the pool factory's admin can change the killed flag
  for:
  - notes
- id: factory-admin
  call: '0xea6876dde9e3467564acbee1ed5bac88783205e0'
  fn: admin()(address)
  is: '0xeda020b067872717901916a3b8c724c21f6080d1'
  says: the pool factory's admin at the block
  for:
  - notes
- id: ec-gas
  bytecode: '0xcc0214391c24a948308f27e0d5ab4e832082d09a'
  has: 60015afa
  says: the recovery is a staticcall to the precompile at 0x01 with all remaining gas, not a fixed amount
  for:
  - notes
- id: no-fixed-gas
  bytecode: '0xcc0214391c24a948308f27e0d5ab4e832082d09a'
  has: 610bb8
  absent: true
  says: no fixed 3,000-gas push exists anywhere in the code
  for:
  - notes
- id: team
  source: '0xcc0214391c24a948308f27e0d5ab4e832082d09a'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as the author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cc021439, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — dormant gauge (supply 0, killed by the factory admin who can clear
    it, so the path is not closed for good), no ERC-1271 in the 10,725 bytes, approve direct.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 16 checks re-ran clean at the block: the recovery-equals-owner source check, the absent ERC-1271 selectors, approve direct, the killed-and-empty state with the factory admin named as the only unkiller, and the project claim carrying its team check."
  claims: "7452b1690ce31637d23e23f5c9fdd9953fdfd4f2741864b19b26af7f8d0da5bd"
related: []
---

## What happens

This Curve gauge takes approvals with a signed permit or a direct approve call. A depositor whose account takes real code loses the permit path; an EIP-7702 delegation keeps working. Nothing is locked: the direct call stays open. The gauge holds no deposits and pays no CRV rewards at the block.

## Evidence

- [permit](https://etherscan.io/address/0xcc0214391c24a948308f27e0d5ab4e832082d09a#code) recovers the signer with ECDSA and requires the recovered address to equal the owner; it never asks the owner's account.
- [approve](https://etherscan.io/address/0xcc0214391c24a948308f27e0d5ab4e832082d09a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) requires the owner to be set and the deadline not to have passed, then recovers the signer with the precompile and requires the recovered address to equal the owner named in the call (line 573) before it sets that owner's allowance and bumps the owner's nonce. The recovery is a staticcall to the precompile at 0x01 with all remaining gas, not a fixed amount. Under EIP-8151 the precompile returns no address when the recovered account holds real code, so permit reverts for such an owner; an owner with an EIP-7702 delegation still recovers. approve (lines 514-530) sets the caller's own allowance with no signature, and increaseAllowance and decreaseAllowance are direct calls too. The ERC-1271 interface is declared (line 28) but never called; the docstring's promise of smart-contract-wallet support is only a comment. State at the block: the gauge is killed and holds no deposits (supply 0, LP token balance 0); a killed gauge accrues no CRV (lines 241-243). set_killed, which only the pool factory's admin can call (line 758; the factory's admin is 0xeDA020b067872717901916a3B8C724C21f6080d1 at the block), can clear the flag.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector is in the code (no-1271, no-1271-legacy), and the source of permit never calls the interface it declares (line 28); the docstring's claim of smart-contract-wallet support is only a comment.
- Ruled out: a fixed recovery gas (a different root issue): the recovery is a staticcall to the precompile at 0x01 with all remaining gas (ec-gas), and no fixed 3,000-gas push exists anywhere in the code (no-fixed-gas); nothing here fails at activation with nobody migrating.
- Ruled out: a signature another party already holds and checks later (a rated finding instead of a notice): permit checks the signature in the same call that sets the allowance; it is never stored or re-checked.
- Ruled out: another signed path: the only signature recovery in the source is permit's; deposit, withdraw, transfer and the administrative functions take no signature.
- Ruled out: an uninitialized or unused address: this is the gauge itself, initialized with its pool's LP token, manager and killed flag set, and it was called once in the 90 days to the block; it is not implementation code behind proxies, and no other address runs this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
