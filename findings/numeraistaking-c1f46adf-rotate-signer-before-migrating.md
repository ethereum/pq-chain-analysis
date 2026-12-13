---
id: numeraistaking-c1f46adf-rotate-signer-before-migrating
format: 2
title: Numerai staking stops new stakes if its API signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1f46adf341145369eee9fbe0d84fa1cb0c24706'
  name: NumeraiStaking
  project: numerai
  code: verified
  code_url: https://etherscan.io/address/0x8decf3f8a68d3cc6ed5ccf8076017a811b56f54e#code
  proxy_of: '0x8decf3f8a68d3cc6ed5ccf8076017a811b56f54e'
  copies: 6
  family: c04de2677852c06df586ec7696b9b94c
  upgradeable: 'yes'
  admin: '0x931aabec2b600eabb3863e14e8f6295c1522ef60'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3576
impact: liveness
action: Install a new signer with setAuthorizationSigner before moving the API signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8decf3f8a68d3cc6ed5ccf8076017a811b56f54e'
  file: src/NumeraiStaking.sol
  lines:
  - 894
  - 895
  has: recovered != authorizationSigner
  says: the recovered address must equal the stored authorizationSigner, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xc1f46adf341145369eee9fbe0d84fa1cb0c24706'
  fn: authorizationSigner()(address)
  is: '0x505E7B62432D5122f67B98070132241047dc1d6c'
  says: the stored API signer at the block
  for:
  - what
- id: apikey
  source: '0x8decf3f8a68d3cc6ed5ccf8076017a811b56f54e'
  file: src/NumeraiStaking.sol
  line: 101
  has: Address authorized to sign StakeAuthorizations (API signer key).
  says: the signer is the team's API signer key
  for:
  - action
- id: stake
  source: '0x8decf3f8a68d3cc6ed5ccf8076017a811b56f54e'
  file: src/NumeraiStaking.sol
  lines:
  - 917
  - 931
  has: _verifyStakeAuthorization(auth, signature);
  says: the shared stake path verifies the API signature before recording the stake
  for:
  - what
- id: update
  source: '0x8decf3f8a68d3cc6ed5ccf8076017a811b56f54e'
  file: src/NumeraiStaking.sol
  line: 649
  has: _verifyAuthorizationSigner(digest, signature);
  says: submission hash updates also need the API signature
  for:
  - what
- id: pull
  source: '0x8decf3f8a68d3cc6ed5ccf8076017a811b56f54e'
  file: src/NumeraiStaking.sol
  line: 625
  has: _pullNMR(msg.sender, amount);
  says: the stake is NMR pulled from the staker
  for:
  - what
  - whose
- id: claim
  source: '0x8decf3f8a68d3cc6ed5ccf8076017a811b56f54e'
  file: src/NumeraiStaking.sol
  line: 999
  has: MerkleProof.verify(proof, round.merkleRoot, leaf)
  says: claims settle by Merkle proof, without the API signature
  for:
  - what
- id: rotate
  source: '0x8decf3f8a68d3cc6ed5ccf8076017a811b56f54e'
  file: src/NumeraiStaking.sol
  lines:
  - 432
  - 435
  has: function setAuthorizationSigner(address newSigner) external onlyOwner {
  says: the owner can replace the authorization signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xc1f46adf341145369eee9fbe0d84fa1cb0c24706'
  fn: owner()(address)
  is: '0x1105aFAF3002a48A305AFD631e3cb57277ceB0EA'
  says: the owner that can call setAuthorizationSigner
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x1105afaf3002a48a305afd631e3cb57277ceb0ea'
  min: 153000
  says: the owner is an account that sends transactions
  for:
  - evidence-2
  - justification
- id: nmrbal
  call: '0x1776e1f26f98b1a5df9cd347953a26dd3cb46671'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc1f46adf341145369eee9fbe0d84fa1cb0c24706'
  is: '70889344227816298597177'
  says: the proxy holds about 70,889 NMR
  for:
  - whose
- id: team
  source: '0x8decf3f8a68d3cc6ed5ccf8076017a811b56f54e'
  file: src/NumeraiStaking.sol
  line: 17
  has: /// @title NumeraiStaking
  says: the verified source names Numerai
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c1f46adf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NumeraiStaking (verified, behind a proxy): stakes and submission updates need an ECDSA signature
    from the stored authorizationSigner; claims use a Merkle proof. The owner, a live account without code, can
    replace the signer with setAuthorizationSigner. A PQ-17 migration notice, INFORMATIONAL (was LOW). The refuter
    agreed and the study''s replay matches; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyAuthorizationSigner (NumeraiStaking.sol:893-897) is ECDSA-only against authorizationSigner, used by all stake/update paths; owner-only setAuthorizationSigner (432) rotates it"
  claims: "3e0260b7ba93852fdcffc8c35c4c8761445514785aa72057a6b18d75c16eb5e2"
related: []
---

## What happens

This staking contract takes a user's NMR stake only with an authorization signed by its stored API signer, checked with ECDSA. If that signer's account moves to real code, new stakes and submission updates fail; an EIP-7702 delegation keeps working, and claims need no signature.

## Evidence

- The [verified source](https://etherscan.io/address/0x8decf3f8a68d3cc6ed5ccf8076017a811b56f54e#code) reverts unless the recovered address equals authorizationSigner.
- The [owner](https://etherscan.io/address/0x1105afaf3002a48a305afd631e3cb57277ceb0ea), an active account, can replace the signer with setAuthorizationSigner.

## Reviewer notes

### Mechanism

stakeWithAuthorization (line 607, whenNotPaused) and claimAndStakeWithAuthorization go through _authorizeAndRecordStake, which calls _verifyStakeAuthorization; updateSubmissionHashWithAuthorization calls _verifyAuthorizationSigner directly (line 649). _verifyAuthorizationSigner (lines 893-897) uses ECDSA.tryRecoverCalldata and reverts unless the recovered address equals the stored authorizationSigner (line 102, commented as the API signer key). setAuthorizationSigner (lines 432-436, onlyOwner) replaces it with any non-zero address. At block 26,438,999 the proxy is not paused, the signer is 0x505e...1d6c (no code), the owner is the EOA 0x1105...b0ea with nonce 153,158, and the proxy holds about 70,889 NMR pulled from stakers. claim (line 664) settles by Merkle proof against an owner-posted root and needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: _verifyAuthorizationSigner has none (lines 893-897).
- Ruled out: a direct stake without the API signature: every stake path goes through _authorizeAndRecordStake, which verifies it.
- Ruled out: the family's replay 0xdd425b07... is not cited: that transaction calls 0x73960f15..., not this address, so it does not show this contract's own check failing; the scanner's sample transaction for this address also calls another contract (0xb2c72a66...).
- Ruled out: a break under EIP-8151 alone: recovery is a library call forwarding all gas, and the family's replay succeeds under the eip8151 run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
