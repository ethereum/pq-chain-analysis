---
id: liquiditygaugev6-c2716741-signed-shortcut-lost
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
  address: '0xc27167416c61543471a1f1da8d10eed11c3e5245'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xc27167416c61543471a1f1da8d10eed11c3e5245#code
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
- id: gname
  call: '0xc27167416c61543471a1f1da8d10eed11c3e5245'
  fn: name()(string)
  is: Curve.fi syUSDCUSDT Gauge Deposit
  says: the contract's own name names it a Curve gauge deposit token
  for:
  - what
- id: permit-fn
  selector: '0xc27167416c61543471a1f1da8d10eed11c3e5245'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the signed permit function
  for:
  - notes
- id: approve-fn
  selector: '0xc27167416c61543471a1f1da8d10eed11c3e5245'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - notes
- id: recover
  source: '0xc27167416c61543471a1f1da8d10eed11c3e5245'
  file: LiquidityGaugeV6.vy
  lines:
  - 559
  - 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature recovering to the owner named in the call, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - what
- id: approve
  source: '0xc27167416c61543471a1f1da8d10eed11c3e5245'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0xc27167416c61543471a1f1da8d10eed11c3e5245'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw pays the depositor directly, without a signature
  for:
  - notes
- id: no-1271
  bytecode: '0xc27167416c61543471a1f1da8d10eed11c3e5245'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xc27167416c61543471a1f1da8d10eed11c3e5245'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: gasfwd
  bytecode: '0xc27167416c61543471a1f1da8d10eed11c3e5245'
  has: '0x602061024060806101c060015afa'
  says: 'the only call to the signature precompile is ecrecover with all remaining gas forwarded: no constant below
    the new price'
  for:
  - justification
- id: supply
  call: '0xc27167416c61543471a1f1da8d10eed11c3e5245'
  fn: totalSupply()(uint256)
  is: '0'
  says: no gauge shares exist at the block, so nothing is deposited
  for:
  - what
- id: rewards
  call: '0xc27167416c61543471a1f1da8d10eed11c3e5245'
  fn: reward_count()(uint256)
  is: '0'
  says: no reward tokens are registered at the block
  for:
  - notes
- id: lpbal
  call: '0x97d82d3fb2992bb4aee78fe6bb2fe6e2f3eac89d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc27167416c61543471a1f1da8d10eed11c3e5245'
  is: '0'
  says: the gauge holds none of its pool's LP token at the block
  for:
  - notes
- id: alive
  call: '0xc27167416c61543471a1f1da8d10eed11c3e5245'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - what
- id: author
  source: '0xc27167416c61543471a1f1da8d10eed11c3e5245'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c2716741, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve LiquidityGaugeV6: permit asserts ecrecover(digest) == _owner (line 573) with no ERC-1271 fallback
    (the docstring claims smart-wallet support but the interface is never called; the refuter re-probed both selectors),
    approve stays direct, and the single precompile call forwards all remaining gas so no fixed-gas failure hides
    beside the notice. The gauge is empty and live at block 26438999 (totalSupply 0, no rewards, no LP held, not
    killed); the author made no wider holds-nothing claim since direct transfers cannot be ruled out without logs.
    INFORMATIONAL PQ-19 migration notice, correcting the bulk row''s LOW (fix: use approve directly or keep an EIP-7702
    delegation); project: curve rests on @author Curve.Fi. No corrections: the refuter agreed on every part.'
- who: "reader-102"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit asserts ecrecover == the owner named in the call (line 573) with no ERC-1271 fallback despite the docstring's claim (both selectors absent), approve stays direct, the single precompile call forwards all remaining gas, and the gauge is empty and live (totalSupply 0, no rewards, no LP held, not killed). INFORMATIONAL is the category rule's rating for a notice that breaks only when a holder migrates its own account to code; the bulk row's LOW is correctly corrected."
  claims: "802a6561e1139ea481b62255a3fef98bb9acc95a15661355f64450c31e2ed1fd"
related: []
---

## What happens

This Curve gauge token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The gauge is not killed at the block and holds no deposits, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0xc27167416c61543471a1f1da8d10eed11c3e5245#code) requires the ECDSA-recovered signer to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc27167416c61543471a1f1da8d10eed11c3e5245#code) sets the caller's own allowance without a signature, so the act stays open after any migration.

## Reviewer notes

### Mechanism

permit (EIP-2612) checks that the owner named in the call is non-zero and the deadline has not passed, hashes the Permit struct with the contract's cached EIP-712 domain separator, and asserts that ecrecover(digest, v, r, s) equals _owner; only then does it set allowance[_owner][_spender] and bump the owner's nonce. In the deployed bytecode this is the only call to the signature precompile: a STATICCALL to address 1 with all remaining gas forwarded, so the recovery is not capped at the old price and the caller can pay the new one. Under EIP-8151 a recovery returns nothing when the recovered account holds real code, so a holder whose account takes real code can no longer satisfy the assert and permit reverts; an EIP-7702 delegation still recovers. approve, increaseAllowance and decreaseAllowance set the caller's own allowance; transfer, transferFrom and withdraw move balances by direct calls; none of them recovers a signature. is_killed (false at the block) only zeroes the CRV emission rate; it does not gate permit. At the block no gauge shares exist, no reward tokens are registered, and the gauge holds none of its pool's LP token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount that fails every recovery on activation day: the bytecode's only call to the signature precompile is permit's ecrecover with all remaining gas forwarded (bytes 0x602061024060806101c060015afa), so nothing fails until a holder's account takes real code.
- Ruled out: An ERC-1271 path for holders with code: the ERC-1271 interface is declared but never called, the final and legacy isValidSignature selectors are absent from the runtime code, and permit compares the recovered address with _owner directly.
- Ruled out: A second signed path: permit is the only function that recovers a signature; approve, increaseAllowance, decreaseAllowance, transfer, transferFrom, deposit, withdraw and claim_rewards act on the caller or its own arguments directly.
- Ruled out: Held funds this change could lock: at the block the gauge holds no shares (totalSupply 0), none of its pool's LP token 0x97d82d3fb2992bb4aee78fe6bb2fe6e2f3eac89d (balanceOf 0), and no reward tokens are registered (reward_count 0); withdraw pays out to the caller without a signature.
- Ruled out: Not in use or an unused implementation: the address is initialized factory gauge state (its factory and manager are set in the constructor), is no proxy, and the tool's 90-day read shows one transaction called it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
