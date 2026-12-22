---
id: liquiditygaugev6-1737d940-signed-shortcut-lost
format: 2
title: Curve gauge permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x1737d9401829d66f8a873ddf97941346f03d9578#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: team
  source: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
  - what
- id: permit-fn
  selector: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve function
  for:
  - evidence-2
  - what
- id: permit-def
  source: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: permit is defined in the verified gauge source
  for:
  - evidence-1
  - what
- id: nonzero-owner
  source: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  file: LiquidityGaugeV6.vy
  line: 558
  has: 'assert _owner != empty(address)  # dev: invalid owner'
  says: permit refuses the zero owner, so an empty recovery cannot match
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  file: LiquidityGaugeV6.vy
  line: 573
  has: 'assert ecrecover(digest, _v, _r, _s) == _owner  # dev: invalid signature'
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve writes the caller's own allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: approve from a fresh account returns true without a signature
  for:
  - action
  - evidence-2
  - justification
- id: permit-bad
  call: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: a permit with a bad signature reverts
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: ecdsa-gas
  bytecode: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  has: 60015afa
  says: the recovery call pushes 0x01 and GAS before STATICCALL, forwarding all gas
  for:
  - notes
- id: name
  call: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  fn: name()(string)
  is: Curve.fi cvcrvUSD Gauge Deposit
  says: the gauge share token name at the block
  for:
  - what
- id: symbol
  call: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  fn: symbol()(string)
  is: cvcrvUSD-gauge
  says: the gauge share token symbol at the block
  for:
  - what
- id: lp-token
  call: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  fn: lp_token()(address)
  is: '0xaabf04fd7d66d96f69413c9a2875d2a1b2a61787'
  says: the LP token the gauge deposits is the Curve Vault for crvUSD
  for:
  - what
- id: lp-name
  call: '0xaabf04fd7d66d96f69413c9a2875d2a1b2a61787'
  fn: name()(string)
  is: Curve Vault for crvUSD
  says: the LP token's name is Curve Vault for crvUSD
  for:
  - what
- id: supply
  call: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge has no deposited shares at the block
  for:
  - evidence-3
  - what
- id: killed
  call: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - evidence-3
  - what
- id: deposit-open
  source: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  file: LiquidityGaugeV6.vy
  lines:
  - 405
  - 407
  has: 'def deposit(_value: uint256, _addr: address = msg.sender, _claim_rewards: bool = False):'
  says: deposit is external and takes no caller restriction
  for:
  - what
- id: deposit-transfer
  source: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls LP tokens from the caller and credits the receiver
  for:
  - what
- id: version
  call: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  fn: version()(string)
  is: v6.1.0
  says: the deployed code answers the source's version constant
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: code-here
  code: '0x1737d9401829d66f8a873ddf97941346f03d9578'
  is: contract
  bytes: 10725
  says: the address holds the gauge's 10,725 bytes of runtime code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1737d940, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 INFORMATIONAL notice: Curve LiquidityGaugeV6 permit recovers the signer
    with ECDSA and requires it to equal the non-zero _owner with no ERC-1271 path; direct approve sets the same
    allowance; gauge is not killed with open deposit and zero deposits at the block; project curve from the verified
    source @author Curve.Fi. No correction to the draft.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks reproduce at block 26438999: LiquidityGaugeV6 permit recovers ECDSA against non-zero _owner with no ERC-1271 path, direct approve works, the gauge is live (not killed, deposit open) with zero supply, and the card states the dormancy of deposits; PQ-19 INFORMATIONAL notice is right."
  claims: "a28597257c79ce86b0cc155208b1dec9d1c3778c8cd7815031f5f3b1bb5796dd"
related: []
---

## What happens

This Curve gauge for the cvcrvUSD LP token lets a holder approve a spender with an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation still works. The gauge has no deposits at the block and is not killed; anyone can deposit LP tokens.

## Evidence

- [permit](https://etherscan.io/address/0x1737d9401829d66f8a873ddf97941346f03d9578#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x1737d9401829d66f8a873ddf97941346f03d9578#code) sets the caller's own allowance without a signature.
- [The gauge](https://etherscan.io/address/0x1737d9401829d66f8a873ddf97941346f03d9578#readContract) has no deposits at the block and is not killed.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-579) refuses the zero owner (line 558) and an expired deadline (line 559), builds the EIP-2612 digest over _owner, _spender, _value, the stored nonce and _deadline (lines 561-572), and asserts ecrecover(digest, _v, _r, _s) == _owner (line 573). It then sets allowance[_owner][_spender] and increments the nonce (lines 575-576). approve (lines 514-530) writes allowance[msg.sender][_spender] directly (line 527) with no signature. deposit (lines 407-433) pulls LP tokens from msg.sender and credits _addr with no signature. The ERC1271 interface (lines 27-28) is declared but never called; neither isValidSignature selector is in the deployed code (checks no-1271, no-1271-legacy). The compiled recovery pushes 0x01 and GAS before STATICCALL (60015afa), so it forwards all gas. Under EIP-8151 ecrecover returns nothing for an owner with real code, which never equals the non-zero _owner, so permit reverts; an EIP-7702 delegation still recovers. At block 26,438,999 the gauge has totalSupply 0 and is_killed false; deposit is open, so future holders can mint gauge tokens and use permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: the ERC1271 interface (lines 27-28) is declared but never called; neither isValidSignature selector is in the deployed code (checks no-1271, no-1271-legacy).
- Ruled out: another signed function: line 573 is the only ecrecover in the verified source; deposit, withdraw, transfer and approve take no signature.
- Ruled out: signature-rechecked (PQ-15): permit checks its signature in the same call that sets the allowance and bumps the nonce (lines 573-576); nothing rechecks it later.
- Ruled out: a fixed gas amount: the compiled recovery pushes 0x01 and GAS before STATICCALL (60015afa), not a constant; the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: closed for good: the gauge has no deposits at the block (totalSupply 0), but is_killed is false and deposit (lines 407-433) is open, so anyone can deposit and the permit path reopens.
- Ruled out: an unused implementation or copy: this address has its own gauge state (name, symbol, lp_token and version v6.1.0 checked here), and the row records this address alone running this code (copies 1).
- Ruled out: a proxy or upgrade path: the tool found the EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty and no upgrade selector; the address is not upgradeable.
- Ruled out: recent use: the row records no transaction to this address in the 90 days to the block, and the dossier holds no study leads for this address.
- Ruled out: a rated issue under this study: no fixed gas amount and no signature rechecked later; the ECDSA-only permit is the first study's issue, not this row's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
