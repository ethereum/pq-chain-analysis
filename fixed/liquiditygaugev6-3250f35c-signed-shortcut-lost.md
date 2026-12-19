---
id: liquiditygaugev6-3250f35c-signed-shortcut-lost
format: 2
title: Curve gauge permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only ECDSA; a holder that moves to real code loses it but can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3250f35c54611620f9fb05bf811e76cfe51c837b'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x3250f35c54611620f9fb05bf811e76cfe51c837b#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit accepts only ECDSA signatures.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x3250f35c54611620f9fb05bf811e76cfe51c837b'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only if its ECDSA-recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3250f35c54611620f9fb05bf811e76cfe51c837b'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x3250f35c54611620f9fb05bf811e76cfe51c837b'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: deposits are credited to the depositor's own gauge balance
  for:
  - what
  - whose
- id: withdraw
  source: '0x3250f35c54611620f9fb05bf811e76cfe51c837b'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns LP tokens to the holder that calls it
  for:
  - whose
- id: lp
  call: '0x3250f35c54611620f9fb05bf811e76cfe51c837b'
  fn: lp_token()(address)
  is: '0xe1c7e7732ace7aa9d10a5a71eb3cccdb70535f14'
  says: the gauge's LP token is the crvUSD-0 pool token at 0xe1c7e7732ace7aa9d10a5a71eb3cccdb70535f14
  for:
  - what
- id: supply
  call: '0x3250f35c54611620f9fb05bf811e76cfe51c837b'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge token's total supply is 0
  for:
  - evidence-2
  - what
- id: killed
  call: '0x3250f35c54611620f9fb05bf811e76cfe51c837b'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3250f35c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or delegateBySig with no ERC-1271 path, direct
    approve or delegate open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "c09c1bcfbc49e9034362af90f97cd65b204193308d237198fa14562898344ca8"
related: []
---

## What happens

This Curve gauge holds users' crvUSD-0 LP deposits; holders approve its gauge token by signed permit or by calling approve. Permit checks only ECDSA, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working. Permit is open but idle: nobody holds the gauge token.

## Evidence

- [permit](https://etherscan.io/address/0x3250f35c54611620f9fb05bf811e76cfe51c837b#code) requires the ECDSA-recovered address to equal the owner, with no ERC-1271 call; approve needs no signature.
- [totalSupply](https://etherscan.io/address/0x3250f35c54611620f9fb05bf811e76cfe51c837b#readContract) of the gauge token is zero.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-579) builds the EIP-2612 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets the allowance. The ERC1271 interface is declared (line 27) but never called, despite the docstring. approve (line 527) sets the same allowance from msg.sender with no signature. Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts for it; approve, transfer and withdraw stay open. deposit credits balanceOf of the depositor (line 425) and withdraw returns LP tokens to the caller (line 459).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the ERC1271 interface is declared at line 27 but no call to it exists in the source; permit has only ecrecover (line 573).
- Ruled out: a closed path: is_killed is false and permit has no pause guard, only a deadline; it is idle because totalSupply is 0 and the gauge holds no LP tokens or ETH at the block.
- Ruled out: a fixed gas amount: ecrecover is the Vyper builtin, which forwards enough gas; no replay is listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
