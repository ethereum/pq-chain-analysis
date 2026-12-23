---
id: rewardstaker-ba48bcc6-fixed-signer
format: 2
title: Gem reward claims stop if the fixed claim signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims need a fixed signer's ECDSA signature; it breaks only if that holder moves to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba48bcc66b6665495ec643ece7811db5723aaf91'
  name: RewardStaker
  label: 'deployed by SuperFarm: Deployer 1'
  code: verified
  code_url: https://etherscan.io/address/0xba48bcc66b6665495ec643ece7811db5723aaf91#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe384719e13842c91f6720d832b557ed92e9461b4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the claim signer's account free of real code, or deploy a new claim contract with a new signer before
  it moves.
evidence_level: source
checks:
- id: recover
  source: '0xba48bcc66b6665495ec643ece7811db5723aaf91'
  file: contracts/RewardStaker.sol
  line: 138
  has: return ecrecover(digest, _v, _r, _s) == signer;
  says: a claim is valid only when the ECDSA-recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xba48bcc66b6665495ec643ece7811db5723aaf91'
  file: contracts/RewardStaker.sol
  line: 56
  has: address public immutable signer;
  says: the signer is fixed at deployment and no function can replace it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xba48bcc66b6665495ec643ece7811db5723aaf91'
  file: contracts/RewardStaker.sol
  lines:
  - 177
  - 197
  has: revert InvalidSignature();
  says: claimAndStake reverts without the signature and otherwise stakes the amount for the claimant
  for:
  - what
- id: sweep
  source: '0xba48bcc66b6665495ec643ece7811db5723aaf91'
  file: contracts/RewardStaker.sol
  lines:
  - 225
  - 229
  has: external onlyOwner nonReentrant
  says: the owner can sweep ETH or tokens out of the contract
  for:
  - what
- id: signer
  call: '0xba48bcc66b6665495ec643ece7811db5723aaf91'
  fn: signer()(address)
  is: '0xaaaa350575a23fa7fda3137b0c638c60e28606a5'
  says: the claim signer at the block
  for:
  - action
  - justification
  - what
- id: signer-code
  code: '0xaaaa350575a23fa7fda3137b0c638c60e28606a5'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0xba48bcc66b6665495ec643ece7811db5723aaf91'
  fn: owner()(address)
  is: '0xe384719e13842c91f6720d832b557ed92e9461b4'
  says: the owner that can sweep or refill
  for:
  - what
- id: owner-live
  nonce: '0xe384719e13842c91f6720d832b557ed92e9461b4'
  min: 1
  says: the owner has sent transactions
  for:
  - what
- id: balance
  call: '0xe53ec727dbdeb9e2d5456c3be40cff031ab40a55'
  fn: balanceOf(address)(uint256)
  args:
  - '0xba48bcc66b6665495ec643ece7811db5723aaf91'
  is: 0
  says: the contract holds no SUPER reward tokens at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-ba48bcc6, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RewardStaker (verified): reward claims pay only when signed by a signer fixed at deployment (0xaaaa3505,
    plain, never sent), no ERC-1271 path, no fixed gas. Re-rated from MEDIUM to INFORMATIONAL PQ-17; holds 0 SUPER
    today, and anyone can refill it while the live owner can sweep. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimAndStake needs ecrecover(...) == signer (RewardStaker.sol:138), with signer immutable (line 56); no ERC-1271 or other claim path exists, and node checks pass"
  claims: "ca9c657cf32e38e2f542a5c710fe025e4530dc679e2be4c62065aa6b76815779"
related: []
---

## What happens

It pays gem rewards, staked for the claimant, only on a claim a fixed signer signed with ECDSA. The signer cannot be replaced; if its account takes real code, claims stop. An EIP-7702 delegation keeps working. At the block it holds no reward tokens; its owner can refill or sweep them.

## Evidence

- [_validClaim](https://etherscan.io/address/0xba48bcc66b6665495ec643ece7811db5723aaf91#code) accepts a claim only when the recovered address equals the immutable signer.

## Reviewer notes

### Mechanism

claimAndStake (lines 154-201) calls _validClaim, which hashes the EIP-712 claim and returns ecrecover(digest, v, r, s) == signer (line 138); a mismatch reverts InvalidSignature. signer is immutable (line 56), set once in the constructor (line 96); no function changes it. The staker then pulls the claim amount from this contract's balance. The owner can sweep ETH or tokens and set the staker allowance. At block 26,438,999 the signer 0xaaaa3505...06a5 has no code and nonce 0, and the contract holds 0 SUPER.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _validClaim has none (line 138).
- Ruled out: a setter for the signer: signer is immutable (line 56); no function writes it.
- Ruled out: a path closed for good: the contract holds no SUPER at the block, but its owner (an account with nonce 140) can refill it, so claims can resume.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the gas it needs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
