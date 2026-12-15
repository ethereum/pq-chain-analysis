---
id: liquiditygaugev6-ffcd93de-signed-shortcut-lost
format: 2
title: Curve gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffcd93de1c257d15173c0409028becf5c060980f'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xffcd93de1c257d15173c0409028becf5c060980f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts take real code to call approve instead of permit.
evidence_level: source
checks:
- id: ecdsa
  source: '0xffcd93de1c257d15173c0409028becf5c060980f'
  file: LiquidityGaugeV6.vy
  line: 573
  has: 'assert ecrecover(digest, _v, _r, _s) == _owner  # dev: invalid signature'
  says: permit accepts only an ECDSA signature whose recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xffcd93de1c257d15173c0409028becf5c060980f'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-2
- id: approve
  source: '0xffcd93de1c257d15173c0409028becf5c060980f'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance by a direct call from the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guards
  source: '0xffcd93de1c257d15173c0409028becf5c060980f'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: 'assert block.timestamp <= _deadline  # dev: permit expired'
  says: permit's only guards are a non-zero owner and the caller's own deadline; no stored flag gates it
  for:
  - what
- id: no1271
  bytecode: '0xffcd93de1c257d15173c0409028becf5c060980f'
  has: 1626ba7e
  absent: true
  says: the runtime code never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - justification
  - what
- id: name-src
  source: '0xffcd93de1c257d15173c0409028becf5c060980f'
  file: LiquidityGaugeV6.vy
  line: 179
  has: 'name: String[64] = concat("Curve.fi ", symbol, " Gauge Deposit")'
  says: the constructor names the gauge token after Curve.fi
  for:
  - project
  - what
- id: name-call
  call: '0xffcd93de1c257d15173c0409028becf5c060980f'
  fn: name()(string)
  is: Curve.fi FRAXfrxUSD Gauge Deposit
  says: the gauge's on-chain name names Curve.fi, and the address runs callable code
  for:
  - project
  - what
- id: code
  code: '0xffcd93de1c257d15173c0409028becf5c060980f'
  is: contract
  bytes: 10725
  says: the address holds the gauge's runtime code
  for:
  - what
- id: supply
  call: '0xffcd93de1c257d15173c0409028becf5c060980f'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ffcd93de, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Curve gauge permits stop for holders whose
    accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only ecrecover == _owner (LiquidityGaugeV6.vy:573, no 0x1626ba7e in code), approve sets the same allowance directly (527); guards 558-559 only; totalSupply 0"
  claims: "a094f7a9081fb8abc6d95c8d667ef15572dee75952ad38c6463e376881803e46"
related: []
---

## What happens

This Curve gauge lets a holder approve a spender by a permit checked with ECDSA only, or by a direct approve call. A holder whose account takes real code loses the permit and keeps approve; an EIP-7702 delegation keeps working. The permit is live, and no gauge tokens exist yet.

## Evidence

- [permit](https://etherscan.io/address/0xffcd93de1c257d15173c0409028becf5c060980f#code) requires the ECDSA signer to equal the owner and never asks the owner's code (ERC-1271).
- [approve](https://etherscan.io/address/0xffcd93de1c257d15173c0409028becf5c060980f#code) sets the same allowance by a direct call from the holder.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-579) checks a non-zero owner (558) and the caller-supplied deadline (559), builds the EIP-2612 digest with the owner's nonce, and requires ecrecover of it to equal _owner (573); it then sets allowance[_owner][_spender] (575) and bumps the nonce. No guard on this path depends on stored state: is_killed (set_killed, 752-760) only zeroes the CRV rate and is not read by permit. approve (514-530) sets the same allowance for msg.sender. The ERC1271 interface is declared (27-28) but never called, despite the docstring at 547; the selector 0x1626ba7e is absent from the runtime code. The address is a gauge set up by its own constructor (169-182: lp_token, factory, manager, name), not an implementation behind proxies: there is no initializer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the interface at lines 27-28 is never called and the runtime code lacks 0x1626ba7e (Vyper has no OpenZeppelin shifted form).
- Ruled out: a blueprint copy that nobody can call: the runtime code answers totalSupply() and name().
- Ruled out: a pause or kill switch on permit: permit reads no stored flag; is_killed only affects CRV emissions (lines 237-247, 752-760).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
