---
id: liquiditygaugev6-d745cbf7-signed-shortcut-lost
format: 2
title: Curve US gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only once a holder moves that account to real code; approve
  stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd745cbf75f83815d3bead29745953c43aa37761d'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xd745cbf75f83815d3bead29745953c43aa37761d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to call approve from their own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xd745cbf75f83815d3bead29745953c43aa37761d'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose recovered signer equals the named owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd745cbf75f83815d3bead29745953c43aa37761d'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-runs
  call: '0xd745cbf75f83815d3bead29745953c43aa37761d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: approve executes for any caller with no signature, so the direct path is open
  for:
  - action
  - what
- id: erc1271
  call: '0xd745cbf75f83815d3bead29745953c43aa37761d'
  data: '0x1626ba7e'
  reverts: true
  says: 'the gauge reverts on the ERC-1271 signature check: permit has no such path'
  for:
  - evidence-1
- id: gas
  bytecode: '0xd745cbf75f83815d3bead29745953c43aa37761d'
  has: 60015afa
  says: the ecrecover precompile call passes the GAS opcode, all remaining gas, not a fixed amount
  for:
  - notes
- id: symbol
  call: '0xd745cbf75f83815d3bead29745953c43aa37761d'
  fn: symbol()(string)
  is: US-gauge
  says: the gauge's token is the US gauge deposit
  for:
  - what
- id: supply
  call: '0xd745cbf75f83815d3bead29745953c43aa37761d'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: lpheld
  call: '0x1ed4545b222fb778d410f13b34a1c254da491331'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd745cbf75f83815d3bead29745953c43aa37761d'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - what
- id: lptoken
  call: '0xd745cbf75f83815d3bead29745953c43aa37761d'
  fn: lp_token()(address)
  is: '0x1ed4545b222fb778d410f13b34a1c254da491331'
  says: the gauge is bound to its LP token, as an initialized gauge is
  for:
  - notes
- id: factory
  call: '0xd745cbf75f83815d3bead29745953c43aa37761d'
  fn: factory()(address)
  is: '0x6a8cbed756804b16e05e741edabd5cb544ae21bf'
  says: the gauge names the factory that deployed it
  for:
  - notes
- id: deposit
  source: '0xd745cbf75f83815d3bead29745953c43aa37761d'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: gauge tokens are credited to the depositing users
  for:
  - whose
- id: team
  source: '0xd745cbf75f83815d3bead29745953c43aa37761d'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: own
  code: '0xd745cbf75f83815d3bead29745953c43aa37761d'
  is: contract
  bytes: 10725
  says: the address runs its own 10,725-byte contract, not a delegation or a proxy stub
  for:
  - upgradeable
- id: notproxy
  storage: '0xd745cbf75f83815d3bead29745953c43aa37761d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: no implementation slot is set, so nothing can upgrade this address's code
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d745cbf7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve USD gauge (v6.1.0): a depositor approves the gauge by an EIP-2612 permit whose only owner check
    is ecrecover-equals-owner at LiquidityGaugeV6.vy:573, or by a direct approve call. INFORMATIONAL PQ-19 migration
    notice: a holder whose account takes real code loses permit only; approve stays open and a 7702 delegation keeps
    working. Not fixed-gas: the executed 60015afa check shows the precompile call forwards all remaining gas, so
    nothing fails on activation day. Live but empty at the block (supply 0, no LP, no reward streams, no ETH, not
    killed), USD 0. Author and refuter agree; kept as authored.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit's only signature check is assert ecrecover(digest, _v, _r, _s) == _owner (line 573), approve writes allowance[msg.sender][_spender] with no signature (line 527) and executed from an unrelated caller, the ERC-1271 isValidSignature call reverts (no such path), and the precompile call passes the GAS opcode (60015afa in the runtime), so no fixed-gas failure hides beside the notice. The address runs its own 10,725 bytes with an empty EIP-1967 slot (not a proxy, nothing upgrades it), the gauge is bound to its LP token and factory (an initialized gauge), and at block 26,438,999 it is empty: totalSupply 0, LP balance 0. Curve is named in the source, and whose stays empty with value 0 under the deposit-credit reading. PQ-19 fits (a signed permit lost for an account with real code beside a direct approve), and migration-notice always rates INFORMATIONAL because nothing breaks unless a holder moves its own account to code. No other card is filed for this contract."
  claims: "0ff6928b7d93d9bd1f1146b436696f6c9f394d30ff1ab7193587f52e8f1a908c"
related: []
---

## What happens

This Curve gauge for the US pool lets a holder set a spender's allowance with an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. Nobody holds its tokens at the block.

## Evidence

- [permit](https://etherscan.io/address/0xd745cbf75f83815d3bead29745953c43aa37761d#code) requires the ECDSA signer to equal the owner and has no ERC-1271 path; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest and asserts ecrecover(digest, _v, _r, _s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and the owner's nonce (line 577). Under EIP-8151 the recovery returns nothing once the owner's account holds real code, so the assert fails and permit stops for that owner; an account holding an EIP-7702 delegation still recovers. approve (lines 514-530) sets allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call, and transferFrom then spends that allowance (lines 482-498). At block 26,438,999 the gauge is live but empty: totalSupply is 0, it holds none of its LP token, no reward streams are configured, and the study's 90-day read holds one call to it. The recovery is the compiler's ecrecover builtin: it passes the GAS opcode to the precompile, so the check gets all the call's remaining gas rather than a fixed amount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the docstring (line 547) claims support, but permit only compares ecrecover with _owner (line 573), and calling the ERC-1271 selector on the gauge reverts (check erc1271).
- Ruled out: a fixed gas amount on the recovery: the runtime code's one precompile call passes the GAS opcode, all remaining gas (check gas), so nothing fails for everyone on the day the change is live.
- Ruled out: an unused implementation or a retired copy: the gauge is initialized for one pool (its symbol and LP token are set at the block, checks symbol and lptoken) and names its factory (check factory).
- Ruled out: a signature another party holds and acts on before this check: permit verifies in the same call that sets the allowance; nobody holds the signature first.
- Ruled out: other code than what runs here: the deployed runtime is byte-identical to the verified source compiled with its own compiler, except the 128 bytes of deployment constants at its end, and its hash matches the tool's read.
- Ruled out: a replay of this address: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
