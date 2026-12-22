---
id: zenithstaking-37465c1a-signed-shortcut-lost
format: 2
title: ZenithStaking stakers lose signed stake actions if their account takes code
status: confirmed
severity: INFORMATIONAL
justification: The relayed stake, unstake and claim need the user's signature; the direct calls stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x37465c1abb1da1e946f63319d18d147a16cbb6f0"
  name: "ZenithStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x37465c1abb1da1e946f63319d18d147a16cbb6f0#code
  proxy_of: "0x8fe8e5a6d282c4b32485c7c4df180ed95e49b3b0"
  copies: 1
  family: "0x1a97e541013c9c8d9e4a16a32fe9a08c67d7c60883932b365538f428e5166e6d"
  upgradeable: "yes"
  admin: "0x17e3c2c0b684d56688102ceb67cc60d876955091"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Stake, unstake and claim with the direct calls once the user's account takes code.
evidence_level: source
checks:
- id: bysig-src
  source: "0x8fe8e5a6d282c4b32485c7c4df180ed95e49b3b0"
  file: src/ZenithStaking.sol
  lines: [134, 148]
  has: "function zenithStakeBySig(StakeIntent calldata i, bytes calldata sig) external onlyExecutor nonReentrant returns (bytes32 digest) {"
  says: the relayed stake, unstake and claim paths check the user's signature through _verify
  for: [what, evidence-1, justification]
- id: verify-src
  source: "0x8fe8e5a6d282c4b32485c7c4df180ed95e49b3b0"
  file: src/ZenithStaking.sol
  lines: [167, 173]
  has: "if (ECDSA.recover(digest, sig) != user) revert NotAuthorisedSigner();"
  says: _verify recovers the signature with ecrecover against the named user, no ERC-1271 path
  for: [what, justification]
- id: direct-src
  source: "0x8fe8e5a6d282c4b32485c7c4df180ed95e49b3b0"
  file: src/ZenithStaking.sol
  lines: [120, 130]
  has: "function zenithStake(uint256 amount) external nonReentrant {"
  says: stake, unstake and claim act for the caller directly, no signature
  for: [justification, action, evidence-2]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the BySig paths check the user's signature through _verify with ecrecover (bysig-src, verify-src); direct stake, unstake and claim stay (direct-src)"
  claims: "6bb4aa155c28628bb617c6fe937f615aa4d9a7e8509f25ef62d1f1b76dda365c"
related: []
---

## What happens

This ZenithStaking instance lets a relayer stake, unstake and claim for a user on the user's signature. A user whose account takes real code stops recovering in the BySig paths; the direct stake, unstake and claim stay.

## Evidence

- [zenithStakeBySig](https://etherscan.io/address/0x8fe8e5a6d282c4b32485c7c4df180ed95e49b3b0#code) and its siblings verify the user's signature with ecrecover.
- [stake, unstake and claim](https://etherscan.io/address/0x8fe8e5a6d282c4b32485c7c4df180ed95e49b3b0#code) act for the caller directly.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of ZenithStaking 0x8fe8e5a6d282c4b32485c7c4df180ed95e49b3b0 with an admin slot set. The relayed paths (src/ZenithStaking.sol lines 134-150, executor-only) hash the intent with the user's nonce and deadline, then _verify (lines 167-173) recovers with ecrecover against the named user; there is no ERC-1271 path. The direct zenithStake, zenithUnstake and zenithClaim (lines 120-130) act for msg.sender. A user whose account takes real code loses the signed paths and keeps the direct ones; nothing is locked.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
