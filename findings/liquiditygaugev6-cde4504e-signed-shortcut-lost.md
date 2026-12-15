---
id: liquiditygaugev6-cde4504e-signed-shortcut-lost
format: 2
title: Curve gauge holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed path, and only by moving its own account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad#code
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
- id: permit-fn
  selector: '0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: recover
  source: '0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature recovering to the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: approve
  source: '0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: gas-forwarded
  bytecode: '0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad'
  has: '0x60015afa'
  says: 'the call to the signature precompile pushes the address 0x01, then GAS, then STATICCALL: all remaining
    gas is forwarded'
  for:
  - what
- id: supply
  call: '0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad'
  fn: totalSupply()(uint256)
  is: '0'
  says: no gauge token is outstanding at the block
  for:
  - what
- id: killed
  call: '0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad'
  fn: is_killed()(bool)
  is: true
  says: the gauge is killed at the block
  for:
  - what
- id: lp-token
  call: '0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad'
  fn: lp_token()(address)
  is: '0xc46d3395b60982398cf5f0c821c1cc7ba44b99c2'
  says: 'the constructor ran here: it names the Savings FX AF token as its LP token'
  for:
  - notes
- id: lp-balance
  call: '0xc46d3395b60982398cf5f0c821c1cc7ba44b99c2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad'
  is: '0'
  says: the gauge holds none of its LP token
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad'
  is: '0'
  says: the gauge holds no ETH
  for:
  - notes
- id: restart
  source: '0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad'
  file: LiquidityGaugeV6.vy
  lines:
  - 752
  - 760
  has: assert msg.sender == Factory(self.factory).admin()
  says: only the factory's admin may change the killed flag, so the dormancy can be reversed
  for:
  - what
- id: factory-admin
  call: '0x6a8cbed756804b16e05e741edabd5cb544ae21bf'
  fn: admin()(address)
  is: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
  says: the factory names an admin
  for:
  - what
- id: admin-code
  code: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
  is: contract
  says: that admin is a contract with code, not an empty account
  for:
  - what
- id: author
  source: '0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad'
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
- who: r-cde4504e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — killed Curve gauge dormant at the block, the factory admin can unkill
    so the path is not closed, no ERC-1271 selector in the code, approve direct, all-gas recovery.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 16 checks re-ran clean at the block: the recovery-equals-owner source check, no ERC-1271 selector in the 10,725 bytes, approve direct, the killed-and-empty state with the factory admin named as the only unkiller, and the project claim carrying its team check."
  claims: "5bedafe520e3bbd91c1818241f4b72acbbfff6d5e05d7bd4848e9eba327d8105"
related: []
---

## What happens

This Curve gauge is killed and empty: no one holds its token, and the factory's admin can unkill it. A holder can approve a spender by a signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad#code) recovers the signer with ECDSA and requires it to equal the owner named in the call; the code never asks the owner's account.
- [approve](https://etherscan.io/address/0xcde4504e0ccaf51c7afb13891bda6c595e20c8ad#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lines 534-580) builds the EIP-2612 digest from the stored domain separator and requires ecrecover(digest, v, r, s) == _owner (line 573) before setting allowance[_owner][_spender] (line 575) and advancing the nonce. approve (lines 514-530) sets allowance[msg.sender][_spender] (line 527) with no signature. The ERC-1271 interface is declared (lines 27-28) and the doc comment mentions smart-contract wallets (line 547), but nothing calls it: neither isValidSignature selector is in the runtime code. The compiled recovery is a staticcall to the precompile at address 0x01 with all remaining gas forwarded (PUSH1 0x01, GAS, STATICCALL), so no fixed gas amount fails on activation day. Under EIP-8151 the recovery returns no address once the owner's account takes real code, so its permit reverts; an EIP-7702 delegation still recovers. At the block the gauge is killed and totalSupply is 0; set_killed (lines 752-760) can reopen it and only the factory's admin may call it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the interface is declared but never called; neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) isValidSignature selector is in the runtime code.
- Ruled out: a rated gas issue: the compiled recovery forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL), so nothing fails with nobody migrating; a full disassembly of the runtime shows this is the only call to a precompile.
- Ruled out: another signed path: the source contains a single recovery, inside permit (line 573).
- Ruled out: an unused implementation: the constructor ran here, lp_token is set to the Savings FX AF token, and the study's activity read shows one transaction called this address in the 90 days to the block.
- Ruled out: a path closed for good: set_killed can set is_killed back to false, and its only caller is the factory's admin, which the factory names and which holds code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
