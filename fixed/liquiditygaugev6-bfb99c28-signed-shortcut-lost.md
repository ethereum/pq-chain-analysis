---
id: liquiditygaugev6-bfb99c28-signed-shortcut-lost
format: 2
title: Curve gauge permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; that holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbfb99c28d3e3d73f1b530c1bc2496938228d6b36'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xbfb99c28d3e3d73f1b530c1bc2496938228d6b36#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve from their own account, not permit, once their account takes real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xbfb99c28d3e3d73f1b530c1bc2496938228d6b36'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when the ECDSA-recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xbfb99c28d3e3d73f1b530c1bc2496938228d6b36'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xbfb99c28d3e3d73f1b530c1bc2496938228d6b36'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code never calls ERC-1271 isValidSignature
  for:
  - evidence-1
- id: full-gas
  bytecode: '0xbfb99c28d3e3d73f1b530c1bc2496938228d6b36'
  has: 60015afa
  says: the call to the ecrecover precompile forwards all remaining gas
  for:
  - notes
- id: deposit-credit
  source: '0xbfb99c28d3e3d73f1b530c1bc2496938228d6b36'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: deposits are credited to the depositors' own balances
  for:
  - whose
- id: supply-zero
  call: '0xbfb99c28d3e3d73f1b530c1bc2496938228d6b36'
  fn: totalSupply()(uint256)
  is: '0'
  says: nobody holds gauge tokens at the block
  for:
  - what
- id: not-killed
  call: '0xbfb99c28d3e3d73f1b530c1bc2496938228d6b36'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed
  for:
  - what
- id: author
  source: '0xbfb99c28d3e3d73f1b530c1bc2496938228d6b36'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as author
  for:
  - project
- id: name-init
  call: '0xbfb99c28d3e3d73f1b530c1bc2496938228d6b36'
  fn: name()(string)
  is: Curve.fi crvInlsETH Gauge Deposit
  says: the constructor-initialized gauge name reads back
  for:
  - notes
- id: lp-zero
  call: '0x02988f3e08a06be634d985ab94706182db882666'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbfb99c28d3e3d73f1b530c1bc2496938228d6b36'
  is: '0'
  says: the gauge holds none of its pool token at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bfb99c28, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve LiquidityGaugeV6 (live but empty at block 26438999: totalSupply 0, pool-token balance 0, no
    reward tokens, not killed): permit asserts ecrecover == _owner (line 573) with no ERC-1271 fallback while approve
    (line 527) grants the same allowance unsigned, and the ecrecover call forwards all remaining gas so no fixed-gas
    issue hides beside the notice. INFORMATIONAL PQ-19 migration notice (fix: use approve directly or keep an EIP-7702
    delegation); the notice matters to future depositors only. The refuter proved the signed path open with a junk-signature
    permit reverting at the signature check, and agreed with no corrections.'
- who: "reader-102"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit asserts ecrecover == the owner named in the call (line 573) with no ERC-1271 path (interface declared, selector absent), the recovery forwards all remaining gas (60015afa), approve stands beside it, and the gauge is open but empty (totalSupply 0, no LP held, not killed) with a junk signature reverting at the signature check. INFORMATIONAL is the category rule's rating for a notice that breaks only when a holder migrates its own account to code."
  claims: "c79861f2c98baa5c6aefb2f7704245b132d18ec39a6fc80e5d7e62f11a019a3c"
related: []
---

## What happens

This Curve gauge lets a holder grant a spending allowance by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. The gauge is not killed but holds no deposits: its total supply is 0.

## Evidence

- [permit](https://etherscan.io/address/0xbfb99c28d3e3d73f1b530c1bc2496938228d6b36#code) sets the allowance only if the recovered signer equals the owner; it never asks a contract owner.
- [approve](https://etherscan.io/address/0xbfb99c28d3e3d73f1b530c1bc2496938228d6b36#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-712 digest over owner, spender, value, nonce and deadline, and asserts ecrecover(digest, v, r, s) == _owner (line 573); it then writes allowance[_owner][_spender] and bumps the nonce. approve (lines 514-530) and increaseAllowance (line 583) write allowance[msg.sender][...] with no signature, so a holder with real code keeps the same act by a direct call. The ecrecover is a STATICCALL to address 1 with all remaining gas (bytes 6001 5afa), not a fixed amount. The docstring at line 547 claims ERC-1271 support, but the ERC1271 interface (line 27) is never called and the isValidSignature selector is absent from the runtime code. At block 26,438,999 totalSupply is 0, is_killed is false, reward_count is 0 and the gauge holds none of its crvInlsETH pool token: the gauge is open for deposits but nobody holds gauge tokens, so no allowance is at stake today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: the docstring at line 547 claims it, but permit only compares ecrecover with _owner (line 573) and the runtime code has no isValidSignature selector.
- Ruled out: Fixed-gas recovery: the call to the precompile passes GAS (6001 5afa), no 3,000 constant.
- Ruled out: Unused implementation: not a proxy; the constructor initialized it (name() returns the crvInlsETH gauge name) and one transaction called it in the 90 days to the block.
- Ruled out: Path closed: is_killed is false and does not gate permit; deposits remain open even though totalSupply is 0.
- Ruled out: Breaks by itself: no replays and no window calls in the dossier; nothing here fails without a holder migrating.
- Ruled out: Rechecked-later: a permit is checked in the same call that acts on it, so no party relies on the signature before it is checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
