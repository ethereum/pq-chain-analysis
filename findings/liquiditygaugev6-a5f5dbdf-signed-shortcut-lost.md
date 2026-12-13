---
id: liquiditygaugev6-a5f5dbdf-signed-shortcut-lost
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
  address: '0xa5f5dbdfc6bafc69bb4107af97ca79519304dbd7'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xa5f5dbdfc6bafc69bb4107af97ca79519304dbd7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 49
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xa5f5dbdfc6bafc69bb4107af97ca79519304dbd7'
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
  source: '0xa5f5dbdfc6bafc69bb4107af97ca79519304dbd7'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0xa5f5dbdfc6bafc69bb4107af97ca79519304dbd7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa5f5dbdfc6bafc69bb4107af97ca79519304dbd7'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: no-1271
  bytecode: '0xa5f5dbdfc6bafc69bb4107af97ca79519304dbd7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa5f5dbdfc6bafc69bb4107af97ca79519304dbd7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xa5f5dbdfc6bafc69bb4107af97ca79519304dbd7'
  fn: totalSupply()(uint256)
  is: '0'
  says: no gauge tokens are deposited at this block
  for:
  - what
- id: withdraw
  source: '0xa5f5dbdfc6bafc69bb4107af97ca79519304dbd7'
  file: LiquidityGaugeV6.vy
  line: 453
  has: 'new_balance: uint256 = self.balanceOf[msg.sender] - _value'
  says: withdraw debits the caller's own deposit
  for:
  - whose
- id: withdraw-pay
  source: '0xa5f5dbdfc6bafc69bb4107af97ca79519304dbd7'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw pays the LP tokens to the depositor itself, without a signature
  for:
  - whose
- id: author
  source: '0xa5f5dbdfc6bafc69bb4107af97ca79519304dbd7'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
- id: title
  source: '0xa5f5dbdfc6bafc69bb4107af97ca79519304dbd7'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the verified source names the contract LiquidityGaugeV6
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a5f5dbdf, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Curve LiquidityGaugeV6: permit ECDSA-only and live (no pause; no deposits at the block); approve
    works; ERC-1271 declared but never called. PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Curve LiquidityGaugeV6: permit ECDSA-only (1271 selector absent), no pause, deposits open; approve works. Checks back each part. PQ-19 INFORMATIONAL."
  claims: "0fddf0e4db25e303aa502c39b4f940aa29829d6ee787b424ff189497d56375ab"
related: []
---

## What happens

This Curve gauge token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. Permit is live: no pause guards it, but no tokens are deposited at this block. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa5f5dbdfc6bafc69bb4107af97ca79519304dbd7#code) requires the ECDSA-recovered signer to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xa5f5dbdfc6bafc69bb4107af97ca79519304dbd7#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-579) checks _owner is non-zero and the deadline, builds the EIP-2612 digest with the holder's nonce, and requires ecrecover(digest, v, r, s) == _owner (line 573) before setting the allowance. No pause or kill flag guards it: is_killed (false at the block) only stops CRV emissions. approve (lines 514-531) sets the caller's own allowance (line 527). Only the holder can set its allowance, by permit or approve; no admin can. The ERC1271 interface is declared (line 28) and the doc comment mentions ERC-1271, but nothing calls it: neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits are refused; a delegated account still recovers. The recovery forwards all gas, so nothing fails with nobody migrating. withdraw (lines 438-462) returns LP tokens to the depositor without a signature. totalSupply is 0 at block 26,438,999 (LP token srRoyUSDC/frxUSD), so no holder has tokens to permit today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the interface is declared but neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas, and the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: a closed path: permit has no pause; deposits can resume at any time, as deposit takes no guard beyond a non-zero receiver.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
