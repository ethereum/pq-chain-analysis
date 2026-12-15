---
id: liquiditygaugev6-e27a2daa-signed-shortcut-lost
format: 2
title: Curve weETHk gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe27a2daa63b45d32353375c8cdd2b0d7d46f2987'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xe27a2daa63b45d32353375c8cdd2b0d7d46f2987#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve from their account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xe27a2daa63b45d32353375c8cdd2b0d7d46f2987'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose recovered signer equals the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xe27a2daa63b45d32353375c8cdd2b0d7d46f2987'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transferfrom
  source: '0xe27a2daa63b45d32353375c8cdd2b0d7d46f2987'
  file: LiquidityGaugeV6.vy
  line: 490
  has: '_allowance: uint256 = self.allowance[_from][msg.sender]'
  says: transferFrom consumes the allowance that permit or approve sets
  for:
  - notes
- id: deposit
  source: '0xe27a2daa63b45d32353375c8cdd2b0d7d46f2987'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: gauge tokens are credited to the depositing users
  for:
  - whose
- id: team
  source: '0xe27a2daa63b45d32353375c8cdd2b0d7d46f2987'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: symbol
  call: '0xe27a2daa63b45d32353375c8cdd2b0d7d46f2987'
  fn: symbol()(string)
  is: weETHk-gauge
  says: the gauge's token is the weETHk gauge deposit
  for:
  - what
- id: supply
  call: '0xe27a2daa63b45d32353375c8cdd2b0d7d46f2987'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: lp
  call: '0xe27a2daa63b45d32353375c8cdd2b0d7d46f2987'
  fn: lp_token()(address)
  is: '0x2fd6965730bef5c7e928342ad6e7d4819d08f8c4'
  says: the gauge deposits this pool token
  for:
  - notes
- id: lpheld
  call: '0x2fd6965730bef5c7e928342ad6e7d4819d08f8c4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe27a2daa63b45d32353375c8cdd2b0d7d46f2987'
  is: 0
  says: the gauge holds none of its pool token
  for:
  - notes
- id: notkilled
  call: '0xe27a2daa63b45d32353375c8cdd2b0d7d46f2987'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - notes
- id: erc1271
  selector: '0xe27a2daa63b45d32353375c8cdd2b0d7d46f2987'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - evidence-1
- id: allgas
  bytecode: '0xe27a2daa63b45d32353375c8cdd2b0d7d46f2987'
  has: 60015afa
  says: the recovery is a static call to the precompile with the remaining gas, not a fixed amount
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e27a2daa, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve weETHk LiquidityGaugeV6 gauge: the whole signed path is the
    assert ecrecover(...) == _owner at LiquidityGaugeV6.vy line 573; the ERC-1271 selector is absent and the recovery
    is a GAS staticcall to the precompile with no fixed gas cap, so a holder whose account takes real code loses
    permit while direct caller-keyed approve (line 527) keeps working and an EIP-7702 delegation keeps recovering;
    the address is an initialized live gauge (lp_token and symbol set, is_killed false, one direct call in the 90-day
    read) holding nothing (supply 0, 0 LP, 0 ETH), and the signature is consumed in the same call, so no PQ-15 re-rating;
    confirmed INFORMATIONAL PQ-19 migration notice. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice: every claim is backed by a check re-run at the block \u2014 the permit assert (line 573), approve (527), transferFrom (490) and deposit credit by source; the real ERC-1271 selector absent from the runtime code; all-gas recovery in bytecode; the gauge live but empty (supply 0, no LP held, not killed) with its weETHk identity read. whose is backed by the deposit check and value is 0. A migration notice is INFORMATIONAL; the refuter's PQ-15 note (signature consumed in the same call) matches the card."
  claims: "b5120aa77c70076019d6205f12a039216f322c1f85cfe2e72a7ac3caff3bfbc7"
related: []
---

## What happens

This Curve gauge for the weETHk pool lets a holder approve a spender with an ECDSA permit signature or with a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. At this block nobody holds its tokens.

## Evidence

- [permit](https://etherscan.io/address/0xe27a2daa63b45d32353375c8cdd2b0d7d46f2987#code) requires the ECDSA signer to equal the owner and has no ERC-1271 path; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest and asserts ecrecover(digest, _v, _r, _s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and the owner's nonce (line 576). Its guards are the deadline (line 559), a non-zero owner (line 558) and the per-owner nonce (line 561); no pause or kill switch touches this path. Under EIP-8151 ecrecover returns nothing for an owner whose account holds real code, so the assert fails and permit stops for that owner; an account holding an EIP-7702 delegation still recovers. approve (lines 514-530) sets allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call; increaseAllowance (line 583) and decreaseAllowance (line 601) do the same from the holder's account, and transferFrom consumes that allowance (line 490). The recovery is a static call that sends the remaining gas, not a fixed amount, so the higher recovery cost alone does not stop permit. At block 26,438,999 totalSupply is 0, the gauge holds none of its pool token, reward_count is 0 and is_killed is false; the study's 90-day read holds one call to the gauge.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the permit docstring (line 547) says it supports ERC-1271 wallets, but the code only compares ecrecover with _owner (line 573); the ERC1271 interface (lines 27-28) is declared and never called, and the ERC-1271 selector is absent from the deployed code (check erc1271).
- Ruled out: a fixed gas amount: the recovery is Vyper's ecrecover builtin; the deployed code calls the precompile with its remaining gas, not a fixed amount (check allgas), so the higher recovery cost alone does not stop permit.
- Ruled out: a break with nobody migrating: under the change an ordinary externally owned account still recovers, so permit keeps working for it; only an owner whose account holds real code fails.
- Ruled out: an unused implementation or retired copy: the gauge is initialized (its symbol and lp_token are set at the block; checks symbol and lp) and the study's 90-day read holds one call to it; no proxy points here and it is the only address running this code.
- Ruled out: a rechecked signature (the rated pattern beside this notice): permit checks the signature in the same call that sets the allowance; no other party holds it first.
- Ruled out: a closed path: is_killed is false at the block (check notkilled), and the code reads is_killed only in the reward checkpoint (lines 237-247), never on the permit path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
