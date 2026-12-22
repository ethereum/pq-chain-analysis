---
id: liquiditygaugev6-d6891003-signed-shortcut-lost
format: 2
title: Curve rsTAO gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves its account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6891003c66371606d85a33f694768b0e7738291'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xd6891003c66371606d85a33f694768b0e7738291#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to call approve from the account itself instead of permit once that account takes real code;
  no contract change is needed.
evidence_level: executed
checks:
- id: ecrecover-assert
  source: '0xd6891003c66371606d85a33f694768b0e7738291'
  file: LiquidityGaugeV6.vy
  lines:
  - 534
  - 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the allowance only when the recovered signer equals the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xd6891003c66371606d85a33f694768b0e7738291'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-credit
  source: '0xd6891003c66371606d85a33f694768b0e7738291'
  file: LiquidityGaugeV6.vy
  lines:
  - 407
  - 425
  has: self.balanceOf[_addr] = new_balance
  says: gauge tokens are credited to the depositing users
  for:
  - whose
- id: permit-works
  call: '0xd6891003c66371606d85a33f694768b0e7738291'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1a642f0E3c3aF545E7AcBD38b07251B3990914F1'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 99999999999
  - 28
  - '0x76e9b57051b91e8cb4d9275a15a4445924d29a074f57af031f22e3f21deaa794'
  - '0x2a43f3e15ae5f0d559ee9bfa96ddd59ff6c27733314342b9d3e8e69cfcb7c1c5'
  is: true
  says: a correct permit signature from an account with no code succeeds (simulated on chain state at the block;
    state is not changed)
  for:
  - evidence-1
  - what
- id: permit-rejects
  call: '0xd6891003c66371606d85a33f694768b0e7738291'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1a642f0E3c3aF545E7AcBD38b07251B3990914F1'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 99999999999
  - 28
  - '0x54cae68f4f8ce7c7e7dad903207ba18bc4305899297f1c2b82e130b1165ac505'
  - '0x79555f1ff4e6a7c61fd9ed55902e0a3c4be7d5007e99945d4aebdf35091ce0f6'
  reverts: true
  says: a signature that recovers another address than the named owner is refused (this one recovers 0x5050a4f4b3f9338c3472dcc01a87c76a144b3c9c)
  for:
  - evidence-1
  - what
- id: approve-with-code
  call: '0xd6891003c66371606d85a33f694768b0e7738291'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0xc0c7acc000000000000000000000000000000001'
  override:
    '0xc0c7acc000000000000000000000000000000001':
      code: '0x600160015500'
  is: true
  says: approve returns true when the caller's account holds real code (code placed at the caller for this call)
  for:
  - evidence-2
  - what
- id: erc1271-final
  call: '0xd6891003c66371606d85a33f694768b0e7738291'
  fn: isValidSignature(bytes32,bytes)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00'
  reverts: true
  says: the contract does not answer the ERC-1271 signature check
  for:
  - notes
- id: erc1271-legacy
  call: '0xd6891003c66371606d85a33f694768b0e7738291'
  fn: isValidSignature(bytes,bytes)(bytes32)
  args:
  - '0x00'
  - '0x00'
  reverts: true
  says: the contract does not answer the legacy signature check either
  for:
  - notes
- id: erc1271-sel
  bytecode: '0xd6891003c66371606d85a33f694768b0e7738291'
  has: '0x1626ba7e'
  absent: true
  says: the ERC-1271 selector appears nowhere in the deployed code, so it cannot be called
  for:
  - notes
- id: code-at-addr
  code: '0xd6891003c66371606d85a33f694768b0e7738291'
  is: contract
  bytes: 10725
  says: the gauge's own verified code runs at this address, not a proxy or a delegation
  for:
  - notes
- id: version
  call: '0xd6891003c66371606d85a33f694768b0e7738291'
  fn: version()(string)
  is: v6.1.0
  says: the deployed code matches the read source's version constant
  for:
  - notes
- id: name-call
  call: '0xd6891003c66371606d85a33f694768b0e7738291'
  fn: name()(string)
  is: Curve.fi rsTAO Gauge Deposit
  says: the gauge is Curve's deposit gauge for the rsTAO pool
  for:
  - project
  - what
- id: supply
  call: '0xd6891003c66371606d85a33f694768b0e7738291'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: killed
  call: '0xd6891003c66371606d85a33f694768b0e7738291'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - what
- id: lpheld
  call: '0x8005516831b4dc21acdc34d5a413f189fc850948'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6891003c66371606d85a33f694768b0e7738291'
  is: 0
  says: the gauge holds none of its pool's LP token
  for:
  - notes
- id: rewards-zero
  call: '0xd6891003c66371606d85a33f694768b0e7738291'
  fn: reward_count()(uint256)
  is: 0
  says: no reward token is configured on the gauge
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd6891003c66371606d85a33f694768b0e7738291'
  is: 0
  says: the gauge holds no ETH
  for:
  - notes
- id: team
  source: '0xd6891003c66371606d85a33f694768b0e7738291'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change: ecrecover returns the address only when the recovered account''s code is empty or an EIP-7702
    delegation'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d6891003, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve rsTAO gauge (v6.1.0): a depositor approves the gauge by an EIP-2612 permit whose only owner
    check is ecrecover-equals-owner, or by a direct approve call. INFORMATIONAL PQ-19 migration notice: a holder
    whose account takes real code loses permit only; approve stays open and an EIP-7702 delegation keeps recovering.
    The permit docstring claims ERC-1271 support but both selectors are absent from the 10,725 deployed bytes and
    a call to them reverts; the refuter found the one working permit''s owner is a real 7702 delegation, which supports
    the notice. Live but empty at the block (supply 0, no LP, no ETH, no rewards). Author and refuter agree; kept
    as authored.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit asserts ecrecover(digest) == _owner (source lines 534-573), a correct permit signature from a codeless account succeeds and a wrong-owner signature reverts, approve sets the caller's allowance with no signature and returns true even with real code placed at the caller, and neither ERC-1271 signature check answers (both isValidSignature calls revert; the 0x1626ba7e selector is absent from the 10,725 bytes). The gauge is live but empty at block 26,438,999 (totalSupply 0, LP balance 0, reward_count 0, 0 ETH, is_killed false), the address runs the verified v6.1.0 code itself (not a proxy or delegation), and Curve is named in the source. PQ-19 fits (a signed permit lost for an account with real code beside a direct approve), and migration-notice always rates INFORMATIONAL because nothing breaks unless a holder moves its own account to code. No other card is filed for this contract."
  claims: "f15d5bc92ecbd02011983cd877763ecdd183eb49fc1c11f15f30e9f08e6f7d81"
related: []
---

## What happens

This Curve rsTAO gauge lets a holder approve a spender with an ECDSA permit signature or a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. The gauge is live but empty: no one holds its tokens at the block.

## Evidence

- [permit](https://etherscan.io/address/0xd6891003c66371606d85a33f694768b0e7738291#code) accepts a spender approval only when ecrecover returns the named owner; another signer's signature reverts.
- [approve](https://etherscan.io/address/0xd6891003c66371606d85a33f694768b0e7738291#code) sets the caller's allowance with no signature and runs from an account that holds real code.

## Reviewer notes

### Mechanism

permit (lines 534-582) builds the EIP-2612 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and bumps the owner's nonce. The recovery is the only signature check: an ERC-1271 interface is declared (line 27) and never called, and calls to both ERC-1271 signature checks revert with no data at the block. Under the change, ecrecover returns the address only when the recovered account's code is empty or an EIP-7702 delegation, so once the owner's account takes real code the assert fails and permit reverts for that holder; a delegated account keeps permit. approve (lines 514-531) sets allowance[msg.sender][_spender] (line 527) with no signature, so the same act stays open by a direct call: the executed call with real code placed at the caller returned true, and a correct permit signature from a codeless account returned true. At block 26,438,999 totalSupply is 0, the gauge holds none of its LP token and no ETH, no reward token is configured, and is_killed is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path beside the recovery: the comment on permit (line 547) says it supports ERC-1271 wallets, but the interface is never called; calls to both ERC-1271 signature checks revert with no data, and their selector appears nowhere in the deployed code.
- Ruled out: A stored or replaceable signer: permit takes the owner as an argument and stores no key, so no rotation applies; the recovered address is compared only with that argument (line 573).
- Ruled out: An unused implementation: the factory built this gauge with its own state at the block (name, symbol, lp_token, manager and factory read at the block), and the dossier's 90-day read counts one transaction calling it.
- Ruled out: A rated issue beside the notice: the study's scan of this code reports no fixed gas amount for the recovery and no replay of a real transaction is listed, so nothing here is shown to fail on activation day; the one 90-day transaction is not cited because the dossier records no hash for it.
- Ruled out: A second signed path: the verified source shows one recovery (permit's, line 573) and the study's scan counts one call to the precompile in this code; no other function takes a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
