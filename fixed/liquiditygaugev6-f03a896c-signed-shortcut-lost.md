---
id: liquiditygaugev6-f03a896c-signed-shortcut-lost
format: 2
title: Curve gauge holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf03a896c67e2600a80c81019f7200a1bfcdbb198'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xf03a896c67e2600a80c81019f7200a1bfcdbb198#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xf03a896c67e2600a80c81019f7200a1bfcdbb198'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature recovering to the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf03a896c67e2600a80c81019f7200a1bfcdbb198'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: killed-scope
  source: '0xf03a896c67e2600a80c81019f7200a1bfcdbb198'
  file: LiquidityGaugeV6.vy
  lines:
  - 237
  - 243
  has: 'gauge_is_killed: bool = self.is_killed'
  says: the kill flag is read in the emissions checkpoint, where it zeroes the rate; permit reads no flag
  for:
  - what
- id: withdraw
  source: '0xf03a896c67e2600a80c81019f7200a1bfcdbb198'
  file: LiquidityGaugeV6.vy
  line: 453
  has: 'new_balance: uint256 = self.balanceOf[msg.sender] - _value'
  says: withdraw debits the caller's own deposit
  for:
  - notes
- id: withdraw-pay
  source: '0xf03a896c67e2600a80c81019f7200a1bfcdbb198'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw pays the LP tokens to the depositor itself, without a signature
  for:
  - notes
- id: team-line
  source: '0xf03a896c67e2600a80c81019f7200a1bfcdbb198'
  file: LiquidityGaugeV6.vy
  line: 179
  has: concat("Curve.fi ", symbol, " Gauge Deposit")
  says: the constructor code names the token Curve.fi … Gauge Deposit
  for:
  - project
- id: permit-fn
  selector: '0xf03a896c67e2600a80c81019f7200a1bfcdbb198'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xf03a896c67e2600a80c81019f7200a1bfcdbb198'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: no-1271
  bytecode: '0xf03a896c67e2600a80c81019f7200a1bfcdbb198'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf03a896c67e2600a80c81019f7200a1bfcdbb198'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xf03a896c67e2600a80c81019f7200a1bfcdbb198'
  fn: totalSupply()(uint256)
  is: '0'
  says: no gauge tokens are deposited at this block
  for:
  - what
- id: team-call
  call: '0xf03a896c67e2600a80c81019f7200a1bfcdbb198'
  fn: name()(string)
  is: Curve.fi YND/ETH Gauge Deposit
  says: the token's on-chain name names Curve.fi
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f03a896c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Curve gauge holders whose accounts take
    real code lose permit. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 selector in code; approve (527) and increaseAllowance keep the act; no flag guards permit"
  claims: "3aa7a60443fa7e0fda32359058fc9d30dbe36cab6db6e7d26a766a5c262bf791"
related: []
---

## What happens

This Curve gauge token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. No pause guards permit, so it is live, but no tokens are deposited at this block. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf03a896c67e2600a80c81019f7200a1bfcdbb198#code) requires the ECDSA-recovered signer to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xf03a896c67e2600a80c81019f7200a1bfcdbb198#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lines 533-579) checks _owner is non-zero and the deadline, builds the EIP-2612 digest with the holder's nonce and requires ecrecover(digest, v, r, s) == _owner (line 573) before setting the allowance (575). No flag, window or cap guards it: is_killed only zeroes CRV emissions in the checkpoint (lines 237-243). approve (513-530) sets the caller's own allowance (527); increaseAllowance and decreaseAllowance do too. The ERC1271 interface is declared (line 28) but never called. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits are refused; a delegated account still recovers. The recovery forwards all gas. withdraw (438-462) pays LP tokens back to the depositor with no signature. totalSupply is 0 at block 26,438,999, so no holder has tokens to permit today; deposit stays open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the interface is declared but neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas, and the dossier lists no replay.
- Ruled out: a closed or dormant path: permit has no pause or kill guard; is_killed only affects emissions.
- Ruled out: a stored signer: permit compares with the holder named in the call, which nothing replaces.
- Ruled out: an unused blueprint: the runtime code here is a normal dispatcher (no 0xfe71 preamble) and the token is named on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
