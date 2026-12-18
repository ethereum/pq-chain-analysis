---
id: liquiditygaugev6-e064b521-signed-shortcut-lost
format: 2
title: Curve gauge permit stops for depositors whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A depositor loses only the signed approval, and only by moving its account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xe064b521c282c988cce7bb74c6836b63afa602ea#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell depositors that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: executed
checks:
- id: permit-fn
  selector: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the signed permit
  for:
  - what
- id: approve-fn
  selector: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-def
  source: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the signed permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-sets
  source: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: the direct approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance-owner
  source: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: permit writes the allowance of the owner named in the call, not the caller's
  for:
  - whose
- id: transfer-from
  source: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  file: LiquidityGaugeV6.vy
  line: 494
  has: self._transfer(_from, _to, _value)
  says: an allowance lets a spender move the owner's staked gauge tokens
  for:
  - whose
- id: no-1271
  bytecode: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 signature check
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: ec-gas
  bytecode: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  has: 60015afa
  says: the recovery is a staticcall to the precompile with all remaining gas, not a fixed amount
  for:
  - notes
- id: no-fixed-gas
  bytecode: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  has: 610bb8
  absent: true
  says: no fixed 3,000-gas push exists anywhere in the code
  for:
  - notes
- id: domain-sep
  call: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x2b7adb9b27cad96efe4a131539d5acb04a381c5d43b2f7a0246269bcd9fd9ed6'
  says: the digest domain the deployed gauge serves, the input to the executed permit calls
  for:
  - notes
- id: permit-live
  call: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x6fc837a4bd067c587d13223eed824565f2403318'
  - '0x000000000000000000000000000000000000dead'
  - 1000000000000000000
  - 1795574279
  - 28
  - '0x7764f2caa60f740e60a3fad5c02dc879f52a5db6c30ff4eeec0a470bccbef7bc'
  - '0x2fc3932616d8d5f4a52b24fc7d2c71ce852c60f6162441889dbabb1fa9d19dfb'
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: 'a signed permit from a fresh key is accepted at the block: the signed path is live'
  for:
  - evidence-1
  - justification
- id: permit-coded
  call: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x6fc837a4bd067c587d13223eed824565f2403318'
  - '0x000000000000000000000000000000000000dead'
  - 1000000000000000000
  - 1795574279
  - 28
  - '0x7764f2caa60f740e60a3fad5c02dc879f52a5db6c30ff4eeec0a470bccbef7bc'
  - '0x2fc3932616d8d5f4a52b24fc7d2c71ce852c60f6162441889dbabb1fa9d19dfb'
  from: '0x0000000000000000000000000000000000000001'
  is: true
  override:
    '0x6fc837a4bd067c587d13223eed824565f2403318':
      code: '0x600160015500'
  says: 'with the owner''s account given real code, permit still succeeds at the block: no check in this code refuses
    an owner with code'
  for:
  - evidence-1
  - justification
  - what
- id: killed
  call: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - what
- id: supply
  call: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge holds no deposits at the block
  for:
  - what
- id: lp-balance
  call: '0x64c08f63de0d4af43ae09d3e26737ed2a492f02b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  is: 0
  says: the gauge holds none of its pool's LP token
  for:
  - what
- id: version
  call: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  fn: version()(string)
  is: v6.1.0
  says: the deployed gauge is v6.1.0, the version this source declares
  for:
  - notes
- id: author
  source: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as the author
  for:
  - project
- id: kill-setter
  source: '0xe064b521c282c988cce7bb74c6836b63afa602ea'
  file: LiquidityGaugeV6.vy
  line: 758
  has: assert msg.sender == Factory(self.factory).admin()
  says: only the pool factory's admin can change the killed flag
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e064b521, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve LiquidityGaugeV6 (v6.1.0, verified): permit recovers with
    ECDSA and requires the signer to equal the named owner, so a depositor whose account takes real code loses permit
    while direct approve and an EIP-7702 delegation keep working; a fresh-key permit succeeded at the block and
    the same call with real code at the owner by state override still succeeds today (the refusal comes from the
    precompile, not this code); no ERC-1271 selector despite the docstring''s claim and no fixed-gas recovery; the
    gauge is live but holds nothing at block 26438999 (supply 0, LP 0) and is not a proxy; confirmed INFORMATIONAL
    PQ-19 migration notice. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice: every claim is backed by a check re-run at the block \u2014 source lines for permit's assert (573) and approve (514-527), both ERC-1271 selectors absent from bytecode (final and legacy), an executed permit from a fresh key and the same permit with real code at the owner by state override (so nothing in this code refuses a coded owner), gas forwarding both ways (all-remaining-gas present, no fixed 3,000 push), state zeros, and the kill setter read. whose is empty and the gauge holds nothing, which the checks show. A migration notice is INFORMATIONAL."
  claims: "c281aad460aebb7676f4aff868eefcdc04cbffa91742962c0578781e37330696"
related: []
---

## What happens

This Curve gauge takes approvals with a signed permit or a direct approve call. A depositor whose account takes real code loses the permit path; an EIP-7702 delegation keeps working. Nothing is locked: the direct call stays open. The gauge holds no deposits at the block.

## Evidence

- [permit](https://etherscan.io/address/0xe064b521c282c988cce7bb74c6836b63afa602ea#code) recovers the signer and requires the recovered address to equal the owner; it never asks the owner's account.
- [approve](https://etherscan.io/address/0xe064b521c282c988cce7bb74c6836b63afa602ea#code) sets the caller's own allowance without a signature, so the act stays open by a direct call.

## Reviewer notes

### Mechanism

permit (lines 534-579) requires the owner to be set and the deadline not to have passed, builds the EIP-712 digest from the gauge's DOMAIN_SEPARATOR and the owner's nonce, then recovers with the precompile and requires the recovered address to equal the owner named in the call (line 573) before it sets that owner's allowance (575) and bumps the nonce. The recovery is a staticcall to the precompile at 0x01 with all remaining gas (ec-gas). approve (lines 514-530) sets the caller's own allowance with no signature, and increaseAllowance and decreaseAllowance are direct calls too. The ERC-1271 interface is declared (line 28) but never called; the docstring's promise of smart-contract-wallet support is only a comment. Executed at the block: a permit from a fresh key succeeds (permit-live), and the same call with the owner's account given 6 bytes of real code by a state override still succeeds (permit-coded), so nothing in this code refuses an owner with code; under the change the precompile itself returns nothing for such an account, the assert at line 573 fails and permit reverts (an EIP-7702 delegation still recovers). State at the block: is_killed is false and totalSupply is 0, so the gauge is live with no depositors; set_killed, callable only by the pool factory's admin (line 758), is the only switch on that state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector is in the code (no-1271, no-1271-legacy), and the source of permit never calls the interface it declares (line 28); the docstring's claim of smart-contract-wallet support is only a comment.
- Ruled out: a fixed recovery gas (the other root issue): the recovery is a staticcall to the precompile at 0x01 with all remaining gas (ec-gas), and no fixed 3,000-gas push exists anywhere in the code (no-fixed-gas); nothing here fails at activation for a normal call.
- Ruled out: a signature another party holds and the code checks later (a rated issue instead of a notice): permit checks the signature in the same call that sets the allowance; it is never stored or re-checked.
- Ruled out: another signed path: the only signature recovery in the source is permit's (line 573); deposit, withdraw, transfer, set_killed and the reward functions take no signature.
- Ruled out: a dead or closed path: the gauge is live (is_killed false), takes a fresh permit at the block (permit-live), and was called once in the 90 days to the block; it is not implementation code behind a proxy, and the tool reads one address running this code.
- Ruled out: a replay of a real permit failing under the change: the study's record holds none for this family; the executed evidence here is the two simulated calls at the block (permit-live, permit-coded).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
