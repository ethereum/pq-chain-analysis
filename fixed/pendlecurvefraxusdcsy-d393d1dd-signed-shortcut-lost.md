---
id: pendlecurvefraxusdcsy-d393d1dd-signed-shortcut-lost
format: 2
title: Pendle SY holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder that moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd393d1ddd6b8811a86d925f5e14014282581bc04'
  name: PendleCurveFraxUsdcSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xd393d1ddd6b8811a86d925f5e14014282581bc04#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 68
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops working for them.
evidence_level: source
checks:
- id: permit-recover
  source: '0xd393d1ddd6b8811a86d925f5e14014282581bc04'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the Permit message with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xd393d1ddd6b8811a86d925f5e14014282581bc04'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 54
  - 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner, and only then is the allowance set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0xd393d1ddd6b8811a86d925f5e14014282581bc04'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 159
  has: if (signer == address(0)) {
  says: an empty recovery is treated as an invalid signature, so permit reverts
  for:
  - what
- id: approve
  source: '0xd393d1ddd6b8811a86d925f5e14014282581bc04'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 145
  - 147
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rewards-out
  source: '0xd393d1ddd6b8811a86d925f5e14014282581bc04'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBaseWithRewards.sol
  line: 36
  has: rewardAmounts = _doTransferOutRewards(user, user);
  says: the reward tokens the contract holds are paid out to its holders
  for:
  - whose
- id: not-paused
  call: '0xd393d1ddd6b8811a86d925f5e14014282581bc04'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0xd393d1ddd6b8811a86d925f5e14014282581bc04'
  fn: totalSupply()(uint256)
  is: '1208515164764523366374'
  says: holders hold SY tokens at the block
  for:
  - notes
- id: team
  source: '0xd393d1ddd6b8811a86d925f5e14014282581bc04'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/Convex/PendleCurveFraxUsdcSY.sol
  line: 8
  has: contract PendleCurveFraxUsdcSY is PendleConvexLPSY {
  says: the verified source names Pendle as the code's team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d393d1dd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY token (PendleCurveFraxUsdcSY): permit recovers the signer with ECDSA and compares it
    with the owner, no ERC-1271; approve stays direct. A holder whose account takes real code loses only permit.
    A migration notice: INFORMATIONAL PQ-19 (was LOW). Holds 329 CRV of holders'' rewards (users). Project pendle
    from the verified source''s contract name. No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (PendleERC20Permit.sol:53-56) needs ECDSA.recover == owner, no ERC-1271 path; approve (PendleERC20.sol:145-147) stays open as a direct call, as PQ-19 describes"
  claims: "cf65eededba09ec06b0d97e011f213bd6efe1b1b937ae7bd5493eb92ebd615e7"
related: []
---

## What happens

This Pendle SY token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code no longer passes the permit check; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xd393d1ddd6b8811a86d925f5e14014282581bc04#code) recovers the signer with ECDSA and requires it to equal the owner; it never asks the owner's account.
- [approve](https://etherscan.io/address/0xd393d1ddd6b8811a86d925f5e14014282581bc04#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit, lines 36-57) checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover and requires it to equal owner, then calls _approve(owner, spender, value). ECDSA.recover reverts when ecrecover returns zero (lines 157-159 and 23-27), which is what EIP-8151 returns for an account with real code, so permit reverts for such an owner. There is no ERC-1271 path. approve (PendleERC20, lines 145-149) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. _approve does not go through the pause hook, and the token is not paused at the block. The address is not a proxy, has a live supply and seven calls in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none, and the verified source has no isValidSignature (lines 36-57).
- Ruled out: a gas amount fixed in the code: ECDSA.recover calls the precompile through Solidity's ecrecover, which forwards the gas left; the scanner found no fixed gas constant.
- Ruled out: a dormant or closed path: paused() is false and totalSupply is above zero at the block.
- Ruled out: a signature another party holds and acts on later: the permit is checked and used in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
