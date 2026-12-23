---
id: rewardscontroller-4655ce3d-signed-shortcut-lost
format: 2
title: Signed reward claims stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed claims stop for a user who moves to real code; direct claims and named claimers stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4655ce3d625a63d30ba704087e52b4c31e38188b'
  name: RewardsController
  code: verified
  code_url: https://etherscan.io/address/0x85c3371044e49782dbe3dc23de1d77a078afb5d0#code
  proxy_of: '0x85c3371044e49782dbe3dc23de1d77a078afb5d0'
  copies: 2
  family: c81d28d37eb8ca0004bf26b419de01e5
  upgradeable: 'yes'
  admin: '0xebaeacb6102b21d7996524d8ad47b33a3115ba69'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4910
impact: liveness
action: Tell users that signed reward claims stop once their account takes real code, and to claim directly or name
  a claimer instead.
evidence_level: source
checks:
- id: permit-call
  source: '0x85c3371044e49782dbe3dc23de1d77a078afb5d0'
  file: lib/aave-umbrella/src/contracts/rewards/RewardsDistributor.sol
  line: 98
  has: _checkSignature(user, structHash, deadline, sig);
  says: claimAllRewardsPermit checks the user's signature before claiming for that user
  for:
  - what
- id: caller-typed
  source: '0x85c3371044e49782dbe3dc23de1d77a078afb5d0'
  file: lib/aave-umbrella/src/contracts/rewards/RewardsDistributor.sol
  line: 49
  has: '''ClaimAllRewards(address asset,address user,address receiver,address caller,uint256 nonce,uint256 deadline)'''
  says: the signed claim names the caller that may submit it
  for:
  - what
- id: recover
  source: '0x85c3371044e49782dbe3dc23de1d77a078afb5d0'
  file: lib/aave-umbrella/src/contracts/rewards/RewardsDistributor.sol
  line: 254
  has: address signer = ECDSA.recover(hash, sig.v, sig.r, sig.s);
  says: the permit's signer is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x85c3371044e49782dbe3dc23de1d77a078afb5d0'
  file: lib/aave-umbrella/src/contracts/rewards/RewardsDistributor.sol
  line: 256
  has: require(signer == user, InvalidSigner(signer, user));
  says: the recovered signer must be the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-all
  source: '0x85c3371044e49782dbe3dc23de1d77a078afb5d0'
  file: lib/aave-umbrella/src/contracts/rewards/RewardsDistributor.sol
  line: 74
  has: return _claimAllRewards(asset, msg.sender, receiver);
  says: claimAllRewards claims the caller's own rewards with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-selected
  source: '0x85c3371044e49782dbe3dc23de1d77a078afb5d0'
  file: lib/aave-umbrella/src/contracts/rewards/RewardsDistributor.sol
  line: 109
  has: return _claimSelectedRewards(asset, rewards, msg.sender, receiver);
  says: claimSelectedRewards claims the caller's own selected rewards with no signature
  for:
  - evidence-2
  - justification
  - what
- id: own-claimer
  source: '0x85c3371044e49782dbe3dc23de1d77a078afb5d0'
  file: lib/aave-umbrella/src/contracts/rewards/RewardsDistributor.sol
  line: 219
  has: _setClaimer(msg.sender, claimer, flag);
  says: a user names a claimer for its own rewards by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: asset-guard
  source: '0x85c3371044e49782dbe3dc23de1d77a078afb5d0'
  file: lib/aave-umbrella/src/contracts/rewards/RewardsController.sol
  line: 613
  has: require(extraParamsForIndexScaled.targetLiquidity != 0, AssetNotInitialized(asset));
  says: a claim runs only for an asset whose target liquidity is set
  for:
  - evidence-3
  - what
- id: no-init
  source: '0x85c3371044e49782dbe3dc23de1d77a078afb5d0'
  file: lib/aave-umbrella/src/contracts/rewards/RewardsController.sol
  line: 71
  has: _disableInitializers();
  says: the implementation's constructor disables its initializers
  for:
  - notes
- id: plain-ecrecover
  source: '0x85c3371044e49782dbe3dc23de1d77a078afb5d0'
  file: lib/aave-umbrella/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls ecrecover as a plain Solidity call, with no gas amount written in the code
  for:
  - notes
- id: admin-claimer
  source: '0x85c3371044e49782dbe3dc23de1d77a078afb5d0'
  file: lib/aave-umbrella/src/contracts/rewards/RewardsController.sol
  line: 108
  has: ) external override onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin's setClaimer, which names a claimer for any user, needs the default admin role
  for:
  - notes
- id: no1271
  bytecode: '0x85c3371044e49782dbe3dc23de1d77a078afb5d0'
  has: 1626ba7e
  absent: true
  says: the implementation's code does not contain the ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: no1271-shifted
  bytecode: '0x85c3371044e49782dbe3dc23de1d77a078afb5d0'
  has: 0b135d3f
  absent: true
  says: nor the shifted form some compilers emit for it
  for:
  - evidence-1
  - justification
  - what
- id: assets
  call: '0x4655ce3d625a63d30ba704087e52b4c31e38188b'
  fn: getAllAssets()(address[])
  args: []
  is:
  - '0x6bf183243fdd1e306ad2c4450bc7dcf6f0bf8aa6'
  - '0xa484ab92fe32b143aee7019fc1502b1daa522d31'
  - '0xaafd07d53a7365d3e9fb6f3a3b09ec19676b73ce'
  - '0x4f827a63755855cdf3e8f3bcd20265c833f15033'
  says: the controller lists four configured assets at the block
  for:
  - evidence-3
  - what
- id: asset-data
  call: '0x4655ce3d625a63d30ba704087e52b4c31e38188b'
  fn: getAssetData(address)((uint256,uint256))
  args:
  - '0x6bf183243fdd1e306ad2c4450bc7dcf6f0bf8aa6'
  is:
  - 32518555000000
  - 1794962411
  says: the first asset has a non-zero target liquidity, so the claim guard passes for it
  for:
  - evidence-3
  - what
- id: rewards
  call: '0x4655ce3d625a63d30ba704087e52b4c31e38188b'
  fn: getAllRewards(address)(address[])
  args:
  - '0x6bf183243fdd1e306ad2c4450bc7dcf6f0bf8aa6'
  is:
  - '0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c'
  says: the first asset has one reward to claim
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4655ce3d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the permit is not one ''anyone can submit'': the signed struct includes msg.sender as
    caller (RewardsDistributor.sol lines 49, 95, 140), so only the caller the user named can submit it; say ''an
    ECDSA-signed permit that a caller the user names in it can submit''. (the card was edited after this answer)'
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Signed reward claims stop for users whose
    accounts take real code. The refuter disagreed on who can submit the signed permit; after its answer (kept as
    refute-before-edit.json) the card says only the caller named in it can submit, with a source check of line 49;
    the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSignature requires ECDSA signer == user (RewardsDistributor 254-256), no 1271; claimAllRewards/claimSelectedRewards/setClaimer use msg.sender; asset 1 configured with a reward"
  claims: "cbc3ac7a7e078a61d295a71d133c9783908185d4ec0479f5847fd2d2476920e1"
related: []
---

## What happens

Users claim their rewards here by a direct call, through a claimer they name, or with an ECDSA-signed permit that the caller named in it can submit. Signed claims run at the block. A user whose account takes real code loses them; direct claims and EIP-7702 delegations keep working.

## Evidence

- [_checkSignature](https://etherscan.io/address/0x85c3371044e49782dbe3dc23de1d77a078afb5d0#code) recovers the permit's signer with ECDSA and requires it to be the user; the code has no ERC-1271 path.
- [claimAllRewards and claimSelectedRewards](https://etherscan.io/address/0x85c3371044e49782dbe3dc23de1d77a078afb5d0#code) pay the caller's own rewards unsigned; setClaimer names a claimer.
- [getAllAssets](https://etherscan.io/address/0x4655ce3d625a63d30ba704087e52b4c31e38188b#readProxyContract) lists four assets; the first has its target liquidity and a reward set, so signed claims run.

## Reviewer notes

### Mechanism

claimAllRewardsPermit and claimSelectedRewardsPermit (RewardsDistributor, lines 87-101 and 123-149) hash the request with the user's next nonce and the caller, then _checkSignature (lines 245-257) requires the deadline not passed, recovers the signer with ECDSA.recover over the EIP-712 digest and requires it to equal the user named in the call. The claim then runs _claimSelectedRewards (RewardsController, lines 711-753), which requires the asset to be configured (targetLiquidity not zero, line 613) and pays accrued rewards from each reward's rewardPayer to the receiver. The same claims run without a signature by the user's own call (lines 70-75, 104-110, 151-197) or by a claimer the user names with setClaimer (lines 218-220). The guards on the signed path are the signer's deadline, the user's nonce and the configured asset.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for users with code: the implementation's source has no isValidSignature, and its bytecode has neither 0x1626ba7e nor its shifted form 0x0b135d3f.
- Ruled out: the implementation used alone: this address is the proxy users call, and the implementation's constructor disables its initializers (line 71).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a plain Solidity call that forwards the gas it needs.
- Ruled out: a stored signer: the recovered address is compared with the user named in the call, not with a stored key.
- Ruled out: a signature checked later by another party: the permit is checked and used in the same call.
- Ruled out: the admin's setClaimer (RewardsController, line 108) also names a claimer for any user; it is an admin power, not the user's own path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
