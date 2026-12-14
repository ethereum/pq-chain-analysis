---
id: liquiditygaugev6-fc31d622-signed-shortcut-lost
format: 2
title: Gauge token holders moving to real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc31d6227e8b9341bdbf781b58c87c1ccff7ff2b'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xfc31d6227e8b9341bdbf781b58c87c1ccff7ff2b#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders who move their accounts to real code to set allowances with approve; permit stops accepting
  their signatures.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfc31d6227e8b9341bdbf781b58c87c1ccff7ff2b'
  file: LiquidityGaugeV6.vy
  line: 573
  has: 'assert ecrecover(digest, _v, _r, _s) == _owner  # dev: invalid signature'
  says: permit accepts the signature only if ecrecover returns the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xfc31d6227e8b9341bdbf781b58c87c1ccff7ff2b'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
- id: approve
  source: '0xfc31d6227e8b9341bdbf781b58c87c1ccff7ff2b'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-owner
  source: '0xfc31d6227e8b9341bdbf781b58c87c1ccff7ff2b'
  file: LiquidityGaugeV6.vy
  line: 558
  has: 'assert _owner != empty(address)  # dev: invalid owner'
  says: the first guard on permit is a non-zero owner, no stored state
  for:
  - what
- id: guard-deadline
  source: '0xfc31d6227e8b9341bdbf781b58c87c1ccff7ff2b'
  file: LiquidityGaugeV6.vy
  line: 559
  has: 'assert block.timestamp <= _deadline  # dev: permit expired'
  says: the second guard is the signer's own deadline, no stored flag or window
  for:
  - what
- id: deposit-credit
  source: '0xfc31d6227e8b9341bdbf781b58c87c1ccff7ff2b'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: a deposit of pool tokens credits the depositor a gauge balance
  for:
  - notes
- id: withdraw-own
  source: '0xfc31d6227e8b9341bdbf781b58c87c1ccff7ff2b'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns the caller's own pool tokens
  for:
  - notes
- id: code
  code: '0xfc31d6227e8b9341bdbf781b58c87c1ccff7ff2b'
  is: contract
  bytes: 10725
  says: the gauge's runtime code is at the address at the block
  for:
  - what
- id: full-gas
  bytecode: '0xfc31d6227e8b9341bdbf781b58c87c1ccff7ff2b'
  has: 60015afa
  says: the call to the recovery precompile passes all remaining gas
  for:
  - notes
- id: no1271
  bytecode: '0xfc31d6227e8b9341bdbf781b58c87c1ccff7ff2b'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0xfc31d6227e8b9341bdbf781b58c87c1ccff7ff2b'
  has: 0b135d3f
  absent: true
  says: nor is its shifted form
  for:
  - evidence-1
  - what
- id: supply
  call: '0xfc31d6227e8b9341bdbf781b58c87c1ccff7ff2b'
  fn: totalSupply()(uint256)
  is: '0'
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
- who: r-fc31d622, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Gauge token holders moving to real code
    lose permit; approve still works. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit sets allowance only if ecrecover == _owner (LiquidityGaugeV6.vy:573,575), no ERC-1271 call in code or bytecode; approve (527) sets the same allowance; only guards are owner/deadline"
  claims: "23efa55a7b1760bbf8f4627dc1ba197bf169d82f231d2c7eabd2d2fc929af7c7"
related: []
---

## What happens

This liquidity gauge's token lets a holder set an allowance by an ECDSA-signed permit or by approve. No pause gates permit, so it is live, but no gauge tokens exist at the block. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0xfc31d6227e8b9341bdbf781b58c87c1ccff7ff2b#code) sets the allowance only if ecrecover returns the owner; the code never asks the owner through ERC-1271.
- [approve](https://etherscan.io/address/0xfc31d6227e8b9341bdbf781b58c87c1ccff7ff2b#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 533-579) checks that the owner is not zero (558) and the deadline has not passed (559), builds the EIP-712 digest with the owner's nonce (561), requires ecrecover(digest) == _owner (573), then sets allowance[_owner][_spender] (575) and bumps the nonce (576). No flag, pause, window or cap guards it: is_killed only zeroes the CRV rate in _checkpoint (241). So the path is live at the block for any holder; totalSupply is 0, so no gauge tokens exist yet. approve (513-530) and increaseAllowance (582-597) set the same allowance for msg.sender with no signature. The recovery forwards all gas to the precompile (GAS before STATICCALL in the runtime code), so no fixed gas amount breaks it. The address is a gauge deployed with a constructor (lines 168-202 set lp_token, factory and manager at this address); it is not a proxy and has no initializer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the ERC1271 interface is declared (lines 27-28) and a comment claims support (547), but permit never calls it, and neither 0x1626ba7e nor 0x0b135d3f is in the runtime code.
- Ruled out: a fixed gas amount: the recovery's STATICCALL takes GAS (bytes 60015afa), so it is not a fixed-gas issue.
- Ruled out: a second recovery: the source has one ecrecover (line 573).
- Ruled out: an implementation used only by proxies: the source sets its state in a constructor at this address (lines 168-202) and has no initializer; the code at the address is a normal dispatcher, not a blueprint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
