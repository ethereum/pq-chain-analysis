---
id: liquiditygaugev6-e25befb2-signed-shortcut-lost
format: 2
title: Curve gauge permit stops for accounts that take real code; approve stays
status: confirmed
severity: INFORMATIONAL
justification: 'A notice: the signed allowance path dies only for an account that takes real code, and the direct
  call stays open.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe25befb211252edd4eeb57276a2f044368a2da82'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xe25befb211252edd4eeb57276a2f044368a2da82#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve from the account itself once it takes real code; its permit signatures stop working.
evidence_level: source
checks:
- id: permit-recover
  source: '0xe25befb211252edd4eeb57276a2f044368a2da82'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signature with the precompile and requires the recovered address to equal the owner
    named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0xe25befb211252edd4eeb57276a2f044368a2da82'
  file: LiquidityGaugeV6.vy
  lines:
  - 575
  - 576
  has: self.allowance[_owner][_spender] = _value
  says: a permit that passes sets the allowance of the owner it names and bumps that owner's nonce
  for:
  - what
- id: approve-direct
  source: '0xe25befb211252edd4eeb57276a2f044368a2da82'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance directly, with no signature or recovery
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-erc1271
  call: '0xe25befb211252edd4eeb57276a2f044368a2da82'
  fn: isValidSignature(bytes32,bytes)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: 'an attempt to check a signature through ERC-1271 reverts: the gauge has no such function'
  for:
  - what
- id: approve-from-code
  call: '0xe25befb211252edd4eeb57276a2f044368a2da82'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x6001600155'
  is: true
  says: a call from an account given real code still sets its allowance by approve
  for:
  - action
- id: gas-forward
  bytecode: '0xe25befb211252edd4eeb57276a2f044368a2da82'
  has: '0x60015afa'
  says: 'the recovery precompile is reached with GAS, all remaining gas, not a constant: this sequence is in the
    runtime code'
  for:
  - justification
- id: no-deposits
  call: '0xe25befb211252edd4eeb57276a2f044368a2da82'
  fn: totalSupply()(uint256)
  is: 0
  says: 'total supply is 0 at the block: no LP tokens are staked in the gauge'
  for:
  - evidence-3
  - what
- id: no-rewards
  call: '0xe25befb211252edd4eeb57276a2f044368a2da82'
  fn: reward_count()(uint256)
  is: 0
  says: no reward token is registered on the gauge at the block
  for:
  - evidence-3
  - what
- id: crv-balance
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe25befb211252edd4eeb57276a2f044368a2da82'
  is: 0
  says: the gauge's CRV token balance is 0
  for:
  - notes
- id: lp-balance
  call: '0x236be730d553e224c5cf84570a8f5fbdb1c66ef9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe25befb211252edd4eeb57276a2f044368a2da82'
  is: 0
  says: the gauge's pool-token balance is 0
  for:
  - notes
- id: not-killed
  call: '0xe25befb211252edd4eeb57276a2f044368a2da82'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - evidence-3
  - what
- id: team
  source: '0xe25befb211252edd4eeb57276a2f044368a2da82'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source's author line names Curve.Fi
  for:
  - project
- id: no-1271
  bytecode: '0xe25befb211252edd4eeb57276a2f044368a2da82'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xe25befb211252edd4eeb57276a2f044368a2da82'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e25befb2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve LiquidityGaugeV6 gauge: permit''s only signed path is the
    assert ecrecover(digest, _v, _r, _s) == _owner at LiquidityGaugeV6.vy line 573 with no ERC-1271 branch (selector
    absent, a call to it reverts), and approve works from an account with real code by state override, so a holder
    whose account takes real code loses only the signed path while an EIP-7702 delegation keeps recovering; the
    recovery forwards all gas (no fixed-gas break); at block 26438999 the gauge is live but empty (supply, rewards,
    ETH, CRV and LP all 0, is_killed false) and is not a proxy; confirmed INFORMATIONAL PQ-19 migration notice,
    project curve from the verified author line. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice: every claim is backed by a check re-run at the block \u2014 the permit assert at line 573 and the allowance/nonce writes by source, the executed real-selector ERC-1271 call reverting plus both selectors (final and legacy) absent from the runtime bytecode, approve working from an account with real code by state override, all-gas recovery in bytecode, and the gauge's empty live state (supply, rewards, CRV, LP, killed). The project name carries the verified author-line check. A migration notice is INFORMATIONAL."
  claims: "26cbbf338ce9e59860d1445e27a0083faafe8902f1f34ca374a48ba925f6edf3"
related: []
---

## What happens

A holder sets an allowance here by a permit signature or by a direct approve call. permit requires the recovered address to equal the owner named in the call, so an owner whose account takes real code loses this path. At the pinned block the live gauge had no deposits and no registered rewards.

## Evidence

- [permit](https://etherscan.io/address/0xe25befb211252edd4eeb57276a2f044368a2da82#code) recovers each signature with the precompile and requires the recovered address to equal the owner named in the call.
- [approve](https://etherscan.io/address/0xe25befb211252edd4eeb57276a2f044368a2da82#code) sets the allowance from the caller directly, with no signature to recover.
- The [gauge](https://etherscan.io/address/0xe25befb211252edd4eeb57276a2f044368a2da82) was live but empty at the pinned block: no staked supply and no reward tokens registered.

## Reviewer notes

### Mechanism

permit(_owner, _spender, _value, _deadline, v, r, s) checks the deadline, rebuilds the EIP-712 digest from the domain separator cached at deployment, reads nonces[_owner] and calls the ecrecover precompile, then requires the recovered address to equal _owner before writing allowance[_owner][_spender] and bumping that owner's nonce. approve writes allowance[msg.sender][_spender] from the caller directly, with no signature. The ERC-1271 interface is imported and the permit docstring claims smart-wallet support, but no code path asks the owner's contract: an executed call of isValidSignature(bytes32,bytes) on the gauge reverts. The runtime code reaches the precompile once, as PUSH1 0x01 GAS STATICCALL, forwarding all its remaining gas, so under EIP-8151 a valid recovery still succeeds at the new 3,200 or 6,100 price and nothing fails for accounts that do not take code; the loss is reserved for owners whose accounts hold real code, for which ecrecover returns nothing, while an EIP-7702 delegation still recovers. The gauge is a factory deployment with no upgrade path, so no code change can add an ERC-1271 branch or any other way for a migrated account to sign.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for owners with code: the interface is imported but permit only compares the recovery to _owner; an executed call of isValidSignature(bytes32,bytes) on the gauge reverts.
- Ruled out: A fixed gas amount on the recovery, which would fail for every signer under the change: the one precompile call in the runtime code forwards all its gas (the 60015afa sequence, disassembled).
- Ruled out: A gate on the direct path: approve has no deadline, nonce or caller-code check, and an executed call from an account given real code (a state override) returns true.
- Ruled out: An unused implementation: the gauge was initialized (its name is built from its pool's symbol), it has a manager, it is not killed, and its one call in the 90 days to the block set that manager.
- Ruled out: A signature another party holds and the contract checks later: permit checks and uses the signature in the same call, so this stays a notice.
- Ruled out: A sender-gas-limit failure: the family has no replay in the dossier, and the recovery forwards all gas, so no sender's gas limit is named.
- Ruled out: Held value: the tool prices the gauge at 0 and the block reads agree (total supply 0, no registered rewards, CRV and pool-token balances 0), so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
