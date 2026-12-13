---
id: liquiditygaugev6-26f57596-signed-shortcut-lost
format: 2
title: Curve OUSD/MUSD gauge holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA signature; a holder whose account takes real code still approves directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26f57596d7b9258c0ac747f20196e8ec6cd569b1'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x26f57596d7b9258c0ac747f20196e8ec6cd569b1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Tell gauge holders who move their accounts to real code to use approve instead of permit.
evidence_level: source
checks:
- id: ecdsa
  source: '0x26f57596d7b9258c0ac747f20196e8ec6cd569b1'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only if ECDSA recovery returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x26f57596d7b9258c0ac747f20196e8ec6cd569b1'
  file: LiquidityGaugeV6.vy
  lines:
  - 513
  - 530
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guards
  source: '0x26f57596d7b9258c0ac747f20196e8ec6cd569b1'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert block.timestamp <= _deadline
  says: permit's only guards are a non-zero owner and the deadline; no kill switch
  for:
  - what
- id: deposit
  source: '0x26f57596d7b9258c0ac747f20196e8ec6cd569b1'
  file: LiquidityGaugeV6.vy
  lines:
  - 405
  - 416
  has: assert _addr != empty(address)
  says: deposit is open to anyone; its only guard is a non-zero receiver
  for:
  - what
- id: supply
  call: '0x26f57596d7b9258c0ac747f20196e8ec6cd569b1'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge has no deposits
  for:
  - what
- id: lp
  call: '0x26f57596d7b9258c0ac747f20196e8ec6cd569b1'
  fn: lp_token()(address)
  is: '0x23b78dc3b1b0a27f3838219e97d806aae377a1b2'
  says: the gauge's LP token
  for:
  - what
- id: lp-held
  call: '0x23b78dc3b1b0a27f3838219e97d806aae377a1b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x26f57596d7b9258c0ac747f20196e8ec6cd569b1'
  is: '0'
  says: the gauge holds none of its LP token
  for:
  - notes
- id: name
  call: '0x26f57596d7b9258c0ac747f20196e8ec6cd569b1'
  fn: name()(string)
  is: Curve.fi OUSDMUSD Gauge Deposit
  says: the gauge's on-chain name
  for:
  - what
- id: no-proxy
  storage: '0x26f57596d7b9258c0ac747f20196e8ec6cd569b1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x26f57596d7b9258c0ac747f20196e8ec6cd569b1'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-26f57596, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: Curve OUSD/MUSD gauge permit is ecrecover only (ERC-1271 declared but never
    called), approve remains; holds nothing; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Curve OUSD/MUSD gauge holders whose accounts take real code lose permit: all 10 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers"
  claims: "12437859ff85888f7dd008fa660275be7f760e3ca15ef35f207ef374365e3e21"
related: []
---

## What happens

This Curve gauge for the OUSD/MUSD pool lets a holder approve a spender by a permit signed with ECDSA. A holder whose account takes real code loses permit; approve still works, and so does an EIP-7702 delegation. The gauge holds no deposits; anyone can deposit, and permit has no pause.

## Evidence

- [permit](https://etherscan.io/address/0x26f57596d7b9258c0ac747f20196e8ec6cd569b1#code) sets the allowance only if ecrecover returns the owner; no ERC-1271 call.
- [approve](https://etherscan.io/address/0x26f57596d7b9258c0ac747f20196e8ec6cd569b1#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 533-579) requires a non-zero owner and an unexpired deadline (lines 558-559), builds the EIP-2612 digest with the owner's nonce, and requires ecrecover(digest, v, r, s) == _owner (line 573); it then sets allowance[_owner][_spender] and bumps the nonce. No other guard: is_killed is not read in permit, and deposit (lines 405-433) has no kill check either, so the path is live and no setter (set_killed, set_gauge_manager, add_reward, set_reward_distributor) touches it. approve (lines 513-530) sets allowance[msg.sender][_spender] without a signature, so a holder whose account takes real code keeps the same act by a direct call. The address is no proxy and has no upgrade function, so nothing can change permit. totalSupply is 0 and the gauge holds none of its LP token, so no holder's tokens are at stake at the pinned block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the ERC1271 interface is declared (line 27) and the docstring claims support (line 547), but permit never calls isValidSignature; only ecrecover is compared (line 573).
- Ruled out: a closed path: permit checks only owner and deadline (lines 558-559); is_killed and the manager do not guard it, and deposit is open.
- Ruled out: a gas issue: the dossier lists no replays of this code and no fixed gas amount for the recovery; a gas issue, if any, belongs to a separate row.
- Ruled out: whose money: totalSupply is 0 and the gauge's LP balance is 0, so no holder's funds are at stake; whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
