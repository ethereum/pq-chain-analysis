---
id: liquiditygaugev6-da6c8c92-signed-shortcut-lost
format: 2
title: Curve shezETHETH gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda6c8c9272480909a97d646da849a0261f1161b5'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xda6c8c9272480909a97d646da849a0261f1161b5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve from their own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xda6c8c9272480909a97d646da849a0261f1161b5'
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
  source: '0xda6c8c9272480909a97d646da849a0261f1161b5'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - what
- id: approvecall
  call: '0xda6c8c9272480909a97d646da849a0261f1161b5'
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
- id: valid
  call: '0xda6c8c9272480909a97d646da849a0261f1161b5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x3ffc30360be1ebf17906387d10e8d58f8f066e732c69e4a08e8d2dab9775c08f'
  - '0x9551863b411adbcd44ab2cb74f36e8f470a2ca74cb54e91ea0d13dc6ef97b35b'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0xda6c8c9272480909a97d646da849a0261f1161b5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x3ffc30360be1ebf17906387d10e8d58f8f066e732c69e4a08e8d2dab9775c08f'
  - '0x3ffc30360be1ebf17906387d10e8d58f8f066e732c69e4a08e8d2dab9775c08f'
  reverts: true
  says: a junk signature is refused with no code at the owner
  for:
  - evidence-1
  - justification
  - what
- id: stub
  call: '0xda6c8c9272480909a97d646da849a0261f1161b5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x3ffc30360be1ebf17906387d10e8d58f8f066e732c69e4a08e8d2dab9775c08f'
  - '0x3ffc30360be1ebf17906387d10e8d58f8f066e732c69e4a08e8d2dab9775c08f'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xda6c8c9272480909a97d646da849a0261f1161b5'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: symbol
  call: '0xda6c8c9272480909a97d646da849a0261f1161b5'
  fn: symbol()(string)
  is: shezETHETH-gauge
  says: the gauge's token is the shezETHETH gauge deposit
  for:
  - what
- id: lp
  call: '0xda6c8c9272480909a97d646da849a0261f1161b5'
  fn: lp_token()(address)
  is: '0x35D6Db0280A927fAde251D44D506AC4010c0dC9a'
  says: the gauge's LP token is set, an initialized instance
  for:
  - notes
- id: lpheld
  call: '0x35d6db0280a927fade251d44d506ac4010c0dc9a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xda6c8c9272480909a97d646da849a0261f1161b5'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - notes
- id: killed
  call: '0xda6c8c9272480909a97d646da849a0261f1161b5'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed; deposits can resume
  for:
  - notes
- id: rewardcount
  call: '0xda6c8c9272480909a97d646da849a0261f1161b5'
  fn: reward_count()(uint256)
  is: 0
  says: the gauge tracks no reward tokens
  for:
  - notes
- id: team
  source: '0xda6c8c9272480909a97d646da849a0261f1161b5'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: deposit
  source: '0xda6c8c9272480909a97d646da849a0261f1161b5'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: gauge tokens are credited to the depositing users
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-da6c8c92, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve LiquidityGaugeV6 gauge: a depositor approves a spender by
    an owner-signed EIP-2612 permit or a direct approve call, and permit accepts only a signature ECDSA recovers
    to the owner named in the call, with no ERC-1271 branch (the differential stub check: with code answering the
    ERC-1271 magic at the owner, a junk-signature permit still reverts) and all-gas recovery (60015afa). INFORMATIONAL
    PQ-19 migration notice: nothing breaks unless a holder''s own account takes real code, approve keeps working,
    and an EIP-7702 delegation recovers permit (fix: approve directly or keep the delegation); the gauge is initialized
    and in use (its one 90-day call set the gauge manager) but holds no deposits at the block. No corrections: author
    and refuter agree on every part; the refuter noted the 7702 half rests on the study''s pinned definition of
    the change, the one premise no check re-runs.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit's only signature check is assert ecrecover(digest, _v, _r, _s) == _owner (line 573); a valid throwaway-key permit returns true, a junk signature reverts, and the same junk signature still reverts with code at the owner answering the ERC-1271 magic value (the differential stub check); approve sets the caller's allowance with no signature (line 527) and returns true from the holder; the gauge is an initialized instance (lp_token set) that is not killed but empty at block 26,438,999 (totalSupply 0, LP balance 0, reward_count 0), its symbol reading shezETHETH-gauge; Curve.Fi is named in the verified source. PQ-19 fits (a signed permit lost for an account with real code beside a direct approve), and migration-notice always rates INFORMATIONAL because nothing breaks unless a holder moves its own account to code. No other card is filed for this contract."
  claims: "1934b718a9feae6f8962bc5857c7cee66c77b8d3ebe3e45d2e60d2b48a6cc292"
related: []
---

## What happens

The shezETHETH gauge lets a holder approve a spender by ECDSA permit or by a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. No gauge token exists at the block, so the signed path is dormant.

## Evidence

- [permit](https://etherscan.io/address/0xda6c8c9272480909a97d646da849a0261f1161b5#code) requires the ECDSA signer to equal the owner and has no ERC-1271 path; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest from the cached domain separator and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575). Under EIP-8151 ecrecover returns nothing for an owner whose account holds real code, so the assert fails and permit stops for that owner; an account holding an EIP-7702 delegation still recovers. approve (lines 514-530) sets allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call. At block 26,438,999 totalSupply is 0, the gauge holds 0 of its LP token and reward_count is 0; is_killed is false, so deposits can resume and the dormant path can still see users; the study's 90-day read holds one call to the gauge. Executed on the node at that block: a permit with a valid throwaway-key signature returns true; a junk signature reverts; the same junk signature still reverts with code at the owner that answers the ERC-1271 magic value; approve from the owner returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the permit docstring (line 547) says it supports ERC-1271 wallets, but the code only compares ecrecover with _owner (line 573); the ERC1271 interface (lines 27-28) is declared and never called, and a permit with a junk signature still reverts with code at the owner that answers the ERC-1271 magic value.
- Ruled out: a fixed gas amount: the recovery is Vyper's ecrecover builtin, which forwards all but a 64th of the gas; the dossier lists no replay for this address.
- Ruled out: an unused implementation or retired copy: the gauge is initialized (its name, symbol and lp_token are set at the block) and the study's 90-day read holds one call to it.
- Ruled out: a rechecked signature (the rated pattern beside this notice): permit checks the signature in the same call that sets the allowance; no other party holds it first.
- Ruled out: another signed path beside permit: no other recovery or ERC-1271 call appears in the source; transferFrom only spends an allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
