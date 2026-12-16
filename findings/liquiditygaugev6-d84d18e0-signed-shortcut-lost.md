---
id: liquiditygaugev6-d84d18e0-signed-shortcut-lost
format: 2
title: Gauge token permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; the direct approve still works
  for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd84d18e0bdc7026b63388aada8898cbd288f2d2a'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xd84d18e0bdc7026b63388aada8898cbd288f2d2a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that once an account takes real code, permit stops and approve by direct call still works.
evidence_level: source
checks:
- id: name
  call: '0xd84d18e0bdc7026b63388aada8898cbd288f2d2a'
  fn: name()(string)
  is: Curve.fi OETHstETH Gauge Deposit
  says: 'the gauge''s own name at the block: a Curve deposit token for the OETH/stETH pool'
  for:
  - what
- id: killed
  call: '0xd84d18e0bdc7026b63388aada8898cbd288f2d2a'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed, so it is live
  for:
  - what
- id: supply
  call: '0xd84d18e0bdc7026b63388aada8898cbd288f2d2a'
  fn: totalSupply()(uint256)
  is: 0
  says: 'total supply is zero: no depositor holds shares at the block'
  for:
  - what
- id: ecrec
  source: '0xd84d18e0bdc7026b63388aada8898cbd288f2d2a'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xd84d18e0bdc7026b63388aada8898cbd288f2d2a'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit requires the deadline not to have passed
  for:
  - notes
- id: valid
  call: '0xd84d18e0bdc7026b63388aada8898cbd288f2d2a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xbc74f6af9742173b5d52e565fc4ca8129f85cb34b916871a1cf2f6c0c5853fab'
  - '0x15166da325ad0907e4f11e663f6bc9734de01ca5575c176820e18a8ebb4a770e'
  is: true
  says: a valid ECDSA signature is accepted, so the signed path works today
  for:
  - what
- id: nostub
  call: '0xd84d18e0bdc7026b63388aada8898cbd288f2d2a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  says: a junk signature is refused with no code at the owner
  for:
  - what
- id: stub
  call: '0xd84d18e0bdc7026b63388aada8898cbd288f2d2a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a junk signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0xd84d18e0bdc7026b63388aada8898cbd288f2d2a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: approve from the holder itself is accepted
  for:
  - action
  - justification
  - what
- id: gasfwd
  bytecode: '0xd84d18e0bdc7026b63388aada8898cbd288f2d2a'
  has: 60015afa
  says: the code's single call to the recovery precompile 0x01 passes all remaining gas (the GAS opcode), not a
    fixed amount
  for:
  - notes
- id: team
  source: '0xd84d18e0bdc7026b63388aada8898cbd288f2d2a'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d84d18e0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve gauge (v6.1.0): a depositor approves the gauge by an EIP-2612 permit whose only owner check
    is ecrecover-equals-owner, or by a direct approve call. INFORMATIONAL PQ-19 migration notice: a holder whose
    account takes real code loses permit only; approve stays open and nothing breaks with nobody migrating (no fixed
    gas). The docstring''s ERC-1271 claim is false in code: the executed stub check reverts a junk signature even
    with ERC-1271-answering code at the owner, and the selectors are absent. Live (not killed) but empty at the
    block (supply 0, 0 LP, no ETH), 1 call in the 90 days; whose empty at USD 0. Author and refuter agree; kept
    as authored.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit's only recovery is assert ecrecover(digest, _v, _r, _s) == _owner (line 573) behind the deadline assert (line 559); a valid ECDSA permit succeeds today, a junk signature reverts with no code at the owner, and it still reverts when the owner's code answers the ERC-1271 magic value (the differential stub check), so no 1271 branch exists; approve from the holder itself returns true; the single precompile call passes the GAS opcode (60015afa), so the recovery is not gas-capped; and the gauge is live but empty at block 26,438,999 (is_killed false, totalSupply 0), its name reading Curve.fi OETHstETH Gauge Deposit. Curve is named in the verified source. PQ-19 fits (a signed permit lost for an account with real code beside a direct approve), and migration-notice always rates INFORMATIONAL because nothing breaks unless a holder moves its own account to code. No other card is filed for this contract."
  claims: "82712bc1594d873bcd9a4cec39ef4674d1300c68f264a29d321c18ed13bc77d8"
related: []
---

## What happens

A Curve deposit-token gauge for an OETH/stETH pool, live, with no shares deposited. permit approves only when the signature recovers to the owner; there is no ERC-1271 branch. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xd84d18e0bdc7026b63388aada8898cbd288f2d2a#code) sets the allowance only when the signature recovers to the owner.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-578) asserts the deadline (line 559), derives the EIP-2612 digest from its cached domain separator and the owner's nonce, and sets the allowance only when ecrecover (line 573) returns _owner; it then bumps the nonce. The source holds this one recovery (the scan also counts one). approve (lines 514-528) sets the allowance from msg.sender directly and needs no signature. Compiled, the recovery is a staticcall to precompile 0x01 that passes the GAS opcode's value, all remaining gas (bytecode window 60015afa, found once in the code), so the recovery does not run against a fixed gas amount. Under EIP-8151 the precompile returns nothing when the recovered account holds real code (an EIP-7702 delegation still recovers), so permit stops for exactly the holders whose accounts take real code, and approve called from such an account still works. State at the pinned block: is_killed is false and total supply is 0, so the gauge is live with no depositor.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: with the owner's code replaced by code that answers the ERC-1271 magic value, a junk signature is still refused (stub); the docstring at line 547 claims this support and the code has none.
- Ruled out: a fixed gas amount on the way to the recovery: the code's one call to precompile 0x01 passes the GAS opcode's value, all remaining gas (gasfwd), so the fixed-gas pattern does not apply.
- Ruled out: a failing transaction at its sender's gas limit: the dossier lists no replay of any transaction of this code family, so no sender-gas claim is made.
- Ruled out: the address being an unused blueprint or uninitialized instance: it reads as a deployed gauge with its own pool token and factory set (name), and it was called once in the 90 days before the block (the dossier's own use read).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
