---
id: liquiditygaugev6-e7f35256-signed-shortcut-lost
format: 2
title: Curve evaETHav gauge permits stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a depositor moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7f35256d3ac4bcf743f2b81054b3f3130c52998'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xe7f35256d3ac4bcf743f2b81054b3f3130c52998#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell depositors to use approve from their own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xe7f35256d3ac4bcf743f2b81054b3f3130c52998'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose recovered signer equals the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xe7f35256d3ac4bcf743f2b81054b3f3130c52998'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-typehash
  source: '0xe7f35256d3ac4bcf743f2b81054b3f3130c52998'
  file: LiquidityGaugeV6.vy
  line: 96
  has: Permit(address owner,address spender,uint256 value,uint256 nonce,uint256 deadline)
  says: permit signs the standard EIP-2612 Permit typehash
  for:
  - what
- id: permit-sets
  source: '0xe7f35256d3ac4bcf743f2b81054b3f3130c52998'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: permit sets the named owner's allowance when the signature checks
  for:
  - what
- id: erc1271-final
  bytecode: '0xe7f35256d3ac4bcf743f2b81054b3f3130c52998'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 isValidSignature selector is absent from the gauge's code
  for:
  - evidence-1
  - what
- id: erc1271-legacy
  bytecode: '0xe7f35256d3ac4bcf743f2b81054b3f3130c52998'
  has: '0x20c13b0b'
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector is absent from the gauge's code
  for:
  - evidence-1
  - what
- id: team
  source: '0xe7f35256d3ac4bcf743f2b81054b3f3130c52998'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
  - what
- id: symbol
  call: '0xe7f35256d3ac4bcf743f2b81054b3f3130c52998'
  fn: symbol()(string)
  is: evaETHav-gauge
  says: the gauge's deposit token is named for the evaETHav pool
  for:
  - what
- id: lptoken
  call: '0xe7f35256d3ac4bcf743f2b81054b3f3130c52998'
  fn: lp_token()(address)
  is: '0xa16d24785637175241999347c658d1f8998de04c'
  says: the gauge takes the evaETHav LP token as its deposit
  for:
  - what
- id: gaugeof
  call: '0x6a8cbed756804b16e05e741edabd5cb544ae21bf'
  fn: get_gauge(address)(address)
  args:
  - '0xA16d24785637175241999347C658d1F8998de04C'
  is: '0xe7f35256d3ac4bcf743f2b81054b3f3130c52998'
  says: the pool's factory maps the evaETHav LP token to this gauge
  for:
  - evidence-2
  - what
- id: killed
  call: '0xe7f35256d3ac4bcf743f2b81054b3f3130c52998'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0xe7f35256d3ac4bcf743f2b81054b3f3130c52998'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - evidence-2
  - what
- id: lpheld
  call: '0xa16d24785637175241999347c658d1f8998de04c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe7f35256d3ac4bcf743f2b81054b3f3130c52998'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - evidence-2
  - what
- id: ethheld
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe7f35256d3ac4bcf743f2b81054b3f3130c52998'
  is: 0
  says: the gauge holds no ether
  for:
  - evidence-2
  - what
- id: deposit
  source: '0xe7f35256d3ac4bcf743f2b81054b3f3130c52998'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: gauge tokens are credited to the depositing users
  for:
  - whose
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change still recovers an account that holds an EIP-7702 delegation indicator
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e7f35256, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve evaETHav LiquidityGaugeV6 gauge: permit''s only signature
    check is the assert ecrecover(digest, _v, _r, _s) == _owner with both ERC-1271 selectors absent from the runtime
    code, so a holder whose account takes real code loses the signed path while signature-free approve keeps working
    and an EIP-7702 delegation keeps recovering; at block 26438999 the factory registers it as the evaETHav pool''s
    live but empty gauge (not killed, supply 0, LP 0, ETH 0), so nothing is locked; confirmed INFORMATIONAL PQ-19
    migration notice, project curve, whose users backed by the deposit-credit check. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice: permit's only signature check is the ecrecover == owner assert, both ERC-1271 selectors absent from the runtime code, approve signature-free, and the factory registers this address as the evaETHav pool's live but empty gauge at the block, so nothing is locked; whose is backed by the deposit-credit check at value 0."
  claims: "622c05ee90e942df211497012aa9ece25e5523c7a915e73152ad7bd65a4d6541"
related: []
---

## What happens

This Curve gauge for the evaETHav pool is live but empty; a depositor sets a spending allowance with an EIP-2612 permit or a direct approve call. Permit takes only an ECDSA signature: a depositor whose account takes real code loses it; approve still works, an EIP-7702 delegation still recovers.

## Evidence

- [permit](https://etherscan.io/address/0xe7f35256d3ac4bcf743f2b81054b3f3130c52998#code) requires an ECDSA signer equal to the owner and has no ERC-1271 path; approve sets the allowance for the caller.
- [The pool's factory](https://etherscan.io/address/0x6a8cbed756804b16e05e741edabd5cb544ae21bf#code) maps the evaETHav LP token to this gauge, and the gauge is live but empty at the block.

## Reviewer notes

### Mechanism

permit (lines 534-579) checks the deadline, builds the EIP-2612 digest from the stored domain separator and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and bumps the owner's nonce. Under EIP-8151 ecrecover returns nothing for an owner whose account holds real code, so the assert fails and permit stops for that owner; an account holding an EIP-7702 delegation still recovers. approve (lines 514-530) sets allowance[msg.sender][_spender] with no signature (line 527); increaseAllowance and decreaseAllowance are also direct. The gauge's only signature check is permit's. At block 26,438,999 is_killed is false, totalSupply is 0, the gauge holds 0 of its LP token and no ether, reward_count is 0, and the pool's factory maps the LP token to this gauge; the study's 90-day read holds one call to the gauge.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: the permit docstring (line 547) says it supports ERC-1271 wallets, but the code only compares ecrecover with _owner (line 573); the ERC-1271 interface (lines 27-28) is declared and never called, and both isValidSignature selectors are absent from the code.
- Ruled out: A fixed gas amount: the gauge's only call to the signature precompile passes its remaining gas (disassembly of the runtime code), so nothing fails with nobody migrating; the dossier lists no replay for this address.
- Ruled out: An unused implementation or retired copy: this address is not the factory's blueprint; the factory's get_gauge maps the evaETHav LP token to it, its name and symbol are set, and the study's 90-day read holds one call to it.
- Ruled out: A signature another party already holds and the contract checks later: permit checks the signature in the same call that sets the allowance, and no other function here recovers a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
