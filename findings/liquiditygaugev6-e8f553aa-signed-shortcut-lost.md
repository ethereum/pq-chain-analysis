---
id: liquiditygaugev6-e8f553aa-signed-shortcut-lost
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
  address: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xe8f553aa7161b3d0bdf37cc57db367e989996544#code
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
  call: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  fn: name()(string)
  is: Curve.fi cyb-cbbtc Gauge Deposit
  says: the contract's own name names it the Curve cyb-cbbtc gauge deposit token
  for:
  - what
- id: permit-fn
  selector: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the signed permit function
  for:
  - what
- id: approve-fn
  selector: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: recover
  source: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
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
  source: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  source: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw pays the depositor directly, without a signature
  for:
  - notes
- id: no-1271
  bytecode: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: gasfwd
  bytecode: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  has: '0x602061024060806101c060015afa'
  says: 'the only call to the signature precompile is ecrecover with all remaining gas forwarded: no constant below
    the new price'
  for:
  - justification
- id: supply
  call: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  fn: totalSupply()(uint256)
  is: '0'
  says: no gauge shares exist at the block, so nothing is deposited
  for:
  - what
- id: rewards
  call: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  fn: reward_count()(uint256)
  is: '0'
  says: no reward tokens are registered at the block
  for:
  - notes
- id: lpbal
  call: '0x83f24023d15d835a213df24fd309c47dab5beb32'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  is: '0'
  says: the gauge holds none of its pool's LP token at the block
  for:
  - notes
- id: lpsym
  call: '0x83f24023d15d835a213df24fd309c47dab5beb32'
  fn: symbol()(string)
  is: cyb-cbbtc
  says: the gauge's LP token is the cyb-cbbtc pool token
  for:
  - notes
- id: lpname
  call: '0x83f24023d15d835a213df24fd309c47dab5beb32'
  fn: name()(string)
  is: YB cbBTC
  says: the gauge's LP token is named YB cbBTC
  for:
  - notes
- id: alive
  call: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  is: '0'
  says: the gauge holds no ether at the block
  for:
  - notes
- id: own-code
  code: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  is: contract
  bytes: 10725
  says: 'the address runs its own 10,725 bytes of contract code: no delegation stands in'
  for:
  - upgradeable
- id: noproxy
  storage: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: 'the EIP-1967 implementation slot is empty: no proxy points the address elsewhere'
  for:
  - upgradeable
- id: factory
  call: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  fn: factory()(address)
  is: '0x98ee851a00abeE0d95D08cF4CA2BdCE32aeaAF7F'
  says: the gauge stores the factory that constructed it
  for:
  - notes
- id: mgr
  call: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  fn: manager()(address)
  is: '0x40907540d8a6C65c637785e8f8B742ae6b0b9968'
  says: the gauge stores a gauge manager address
  for:
  - notes
- id: setmgr
  logs: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26305267
  to: 26305267
  count: 1
  has: 00000000000000000000000040907540d8a6c65c637785e8f8b742ae6b0b9968
  says: in block 26,305,267 the gauge logged its manager being set to the address manager() returns
  for:
  - notes
- id: author
  source: '0xe8f553aa7161b3d0bdf37cc57db367e989996544'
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
- who: r-e8f553aa, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve LiquidityGaugeV6 gauge: permit (LiquidityGaugeV6.vy line 573)
    asserts ecrecover(digest, _v, _r, _s) == _owner with no ERC-1271 path (both 0x1626ba7e and 0x20c13b0b absent
    from the runtime code), so a holder whose account takes real code loses permit while direct approve still works;
    the single precompile call forwards all gas, so no PQ-14; at block 26438999 the gauge is live (not killed),
    actively administered (one 90-day tx set its manager) but empty — totalSupply 0, no LP, no rewards, no ETH —
    so nothing is locked; project curve from @author Curve.Fi, upgradeable no from the empty EIP-1967 slot plus
    own-code check; the bulk row''s LOW corrected to a migration notice. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice: permit (line 573) asserts ecrecover == owner with both ERC-1271 selectors absent, the single precompile call forwards all gas so no PQ-14, approve is signature-free, and the gauge is live but empty at the block; upgradeability is backed by the own-code and noproxy checks; the bulk row's LOW is corrected to a migration notice, which is INFORMATIONAL."
  claims: "f4560942f533cc8e5efac02da8b2cd8bf322b3d0a8f94af684fd1ad6f92fefba"
related: []
---

## What happens

The Curve cyb-cbbtc gauge token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The gauge is not killed at the block and holds no deposits, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0xe8f553aa7161b3d0bdf37cc57db367e989996544#code) requires the ECDSA-recovered signer to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xe8f553aa7161b3d0bdf37cc57db367e989996544#code) sets the caller's own allowance without a signature, so the act stays open after any migration.

## Reviewer notes

### Mechanism

permit (EIP-2612) checks that the owner named in the call is non-zero and the deadline has not passed, hashes the Permit struct with the contract's cached EIP-712 domain separator, and asserts that ecrecover(digest, v, r, s) equals _owner; only then does it set allowance[_owner][_spender] and bump the owner's nonce. In the deployed bytecode this is the only call to the signature precompile: a STATICCALL to address 1 with all remaining gas forwarded, so the recovery is not capped at the old price and the caller can pay the new one. Under EIP-8151 a recovery returns nothing when the recovered account holds real code, so a holder whose account takes real code can no longer satisfy the assert and permit reverts; an EIP-7702 delegation still recovers. approve, increaseAllowance and decreaseAllowance set the caller's own allowance; transfer, transferFrom, deposit, withdraw and claim_rewards act on the caller or its arguments; none recovers a signature. is_killed (false at the block) only zeroes the CRV emission rate; it does not gate permit. At the block the gauge has no shares, no registered rewards, no LP token and no ether; its one transaction in the study's 90-day read set its gauge manager.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount that fails every recovery on activation day: the bytecode's only call to the signature precompile is permit's ecrecover with all remaining gas forwarded (bytes 0x602061024060806101c060015afa), so nothing fails until a holder's account takes real code.
- Ruled out: An ERC-1271 path for holders with code: the ERC-1271 interface is declared but never called, the final and legacy isValidSignature selectors are absent from the runtime code, and permit compares the recovered address with _owner directly.
- Ruled out: A second signed path: permit is the only function that recovers a signature; approve, increaseAllowance, decreaseAllowance, transfer, transferFrom, deposit, withdraw and claim_rewards act on the caller or its own arguments directly.
- Ruled out: Held funds this change could lock: the gauge holds no shares (totalSupply 0), none of its pool's LP token 0x83f24023d15d835a213df24fd309c47dab5beb32 (cyb-cbbtc, YB cbBTC), no registered rewards and no ether; withdraw pays out without a signature.
- Ruled out: Not in use or an unused implementation: the address is an initialized factory gauge (name and symbol set from the LP token's at construction; factory() and manager() set), no proxy; the study's 90-day read shows one transaction, at block 26,305,267, whose only event from the gauge set the manager it still names.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
