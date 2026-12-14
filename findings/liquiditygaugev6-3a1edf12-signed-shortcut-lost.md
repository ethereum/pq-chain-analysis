---
id: liquiditygaugev6-3a1edf12-signed-shortcut-lost
format: 2
title: yscvxCRVLP-gauge holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a1edf12445b3329485c486467fa0789dd3c01bc'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x3a1edf12445b3329485c486467fa0789dd3c01bc#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x3a1edf12445b3329485c486467fa0789dd3c01bc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3a1edf12445b3329485c486467fa0789dd3c01bc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x3a1edf12445b3329485c486467fa0789dd3c01bc'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - justification
- id: permit-body
  source: '0x3a1edf12445b3329485c486467fa0789dd3c01bc'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert block.timestamp <= _deadline
  says: permit checks only the owner and the deadline before the signature, with no pause
  for:
  - what
- id: recover
  source: '0x3a1edf12445b3329485c486467fa0789dd3c01bc'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x3a1edf12445b3329485c486467fa0789dd3c01bc'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 529
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-in
  source: '0x3a1edf12445b3329485c486467fa0789dd3c01bc'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit takes the depositor's LP tokens into the gauge
  for:
  - whose
- id: withdraw-out
  source: '0x3a1edf12445b3329485c486467fa0789dd3c01bc'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns the LP tokens to the depositor
  for:
  - whose
- id: supply
  call: '0x3a1edf12445b3329485c486467fa0789dd3c01bc'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge token's supply is 0
  for:
  - what
- id: lp-held
  call: '0x3e6751c4be3850ba5b4231339b3f3d3db6d2fd74'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a1edf12445b3329485c486467fa0789dd3c01bc'
  is: '0'
  says: the gauge holds 0 of its LP token
  for:
  - what
- id: symbol
  call: '0x3a1edf12445b3329485c486467fa0789dd3c01bc'
  fn: symbol()(string)
  is: yscvxCRVLP-gauge
  says: the gauge token's symbol is yscvxCRVLP-gauge
  for:
  - what
- id: manager-set
  logs: '0x3a1edf12445b3329485c486467fa0789dd3c01bc'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26301500
  to: 26303000
  count: 1
  says: one SetGaugeManager event in blocks 26,301,500 to 26,303,000
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a1edf12, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve gauge permit is ECDSA-only (ERC-1271 declared but never called),
    direct approve open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "5516386f23aab165945eb8ee549a56c8b9a1921c6eea40ddd19d4f68a77e2313"
related: []
---

## What happens

This Curve gauge token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Permit has no pause, so the path is live, but the gauge holds no deposits.

## Evidence

- [permit](https://etherscan.io/address/0x3a1edf12445b3329485c486467fa0789dd3c01bc#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3a1edf12445b3329485c486467fa0789dd3c01bc#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) checks the deadline, builds the EIP-2612 digest and requires ecrecover to equal the owner (line 573) before setting the allowance and bumping the nonce. The source declares an ERC1271 interface and a comment claims ERC-1271 support, but permit never calls it, and neither isValidSignature selector is in the runtime code (code hash matches the dossier). approve (line 514) sets the caller's own allowance. Under EIP-8151 a holder whose account has real code recovers nothing, so its permits fail; a delegated account still recovers. permit reads no kill flag; is_killed (false at the block) only zeroes the CRV rate in _checkpoint (lines 237-247). The gauge takes users' LP tokens on deposit (line 430) and returns them on withdraw (line 459); at the block totalSupply is 0 and the gauge holds none of its LP token. Its last call in the 90 days was a Safe transaction setting the gauge manager (block 26,302,213), not a permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the ERC1271 interface is declared but unused; selectors 0x1626ba7e and 0x20c13b0b are absent from the runtime code.
- Ruled out: an unused implementation: the address is a factory gauge with its own state (lp_token, symbol yscvxCRVLP-gauge, manager set on chain in block 26,302,213), not code behind proxies.
- Ruled out: a path closed for good: permit has no guard besides the deadline and owner checks; deposits stay open and is_killed is false.
- Ruled out: a rated issue: nobody relies later on a permit signature held by another party; a spender acts at once on the allowance, and the recovery forwards all gas (no fixed gas amount in the source).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
