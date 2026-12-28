---
id: rewardscontroller-a807235b-claim-rewards-permit
format: 2
title: Rewards controller pays out rewards on a user's ECDSA signature only
status: confirmed
severity: MEDIUM
justification: A forged user key claims that user's rewards to any receiver; MEDIUM as an upgrade fixes it. No asset set up yet.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa807235b3c54b5628b77d880cfa1c4fb8fbfd295"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa807235b3c54b5628b77d880cfa1c4fb8fbfd295#code
  proxy_of: "0x8c251fc58b248a56aa558a1dfa5970655af8a36f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x763a2369a9e88ef13b5c8737ee16608ca1cc4403"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Ask the user's account through ERC-1271 before ECDSA in the signed claims, before the first asset is configured.
evidence_level: bytecode
checks:
- id: recover
  source: "0xbbbc99f64c27a6dbced86b540f0373fd5829158b"
  file: src/contracts/rewards/RewardsDistributor.sol
  line: 254
  has: address signer = ECDSA.recover(hash, sig.v, sig.r, sig.s);
  says: the claim signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: is-user
  source: "0xbbbc99f64c27a6dbced86b540f0373fd5829158b"
  file: src/contracts/rewards/RewardsDistributor.sol
  line: 256
  has: require(signer == user, InvalidSigner(signer, user));
  says: the recovered address must be the user
  for:
  - what
  - evidence-1
- id: no-1271
  bytecode: '0x8c251fc58b248a56aa558a1dfa5970655af8a36f'
  has: 1626ba7e
  absent: true
  says: the logic never calls ERC-1271
  for:
  - evidence-1
  - what
- id: permit-claim
  source: "0xbbbc99f64c27a6dbced86b540f0373fd5829158b"
  file: src/contracts/rewards/RewardsDistributor.sol
  lines:
  - 98
  - 100
  has: _checkSignature(user, structHash, deadline, sig); return _claimAllRewards(asset, user, receiver);
  says: a signed claim pays the user's rewards to the signed receiver
  for:
  - what
  - evidence-2
- id: direct-claim
  source: "0xbbbc99f64c27a6dbced86b540f0373fd5829158b"
  file: src/contracts/rewards/RewardsDistributor.sol
  lines:
  - 70
  - 75
  has: return _claimAllRewards(asset, msg.sender, receiver);
  says: a user can also claim directly
  for:
  - notes
- id: configure
  source: "0xbbbc99f64c27a6dbced86b540f0373fd5829158b"
  file: src/contracts/rewards/RewardsController.sol
  lines:
  - 85
  - 89
  has: function configureAssetWithRewards( address asset, uint256 targetLiquidity, RewardSetupConfig[] calldata newRewardConfigs
    ) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: only the default admin adds an asset
  for:
  - evidence-3
  - justification
  - action
- id: admin
  call: '0xa807235b3c54b5628b77d880cfa1c4fb8fbfd295'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc9f6d2d030907272e1efb1a63174c5a88e32e8db'
  is: true
  says: the default admin role is held by this Safe
  for:
  - evidence-3
  - notes
- id: no-assets
  call: '0xa807235b3c54b5628b77d880cfa1c4fb8fbfd295'
  fn: getAllAssets()(address[])
  is: []
  says: no asset is configured
  for:
  - what
  - evidence-3
  - justification
- id: no-asset-events
  logs: '0xa807235b3c54b5628b77d880cfa1c4fb8fbfd295'
  topic: '0x271b4511ff4aaef63080ee912e106daf4730d4103103ece6b8945b8f63ee0249'
  from: 26536237
  count: 0
  says: no AssetInitialized event since the proxy was created
  for:
  - evidence-3
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000008c251fc58b248a56aa558a1dfa5970655af8a36f"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xfb4b37a865ae2bb31f4d714d84e2f83b20079d9e4524a99714746cb2c0403b6a"
  says: "this contract's code hashes to this"
  for: [action, evidence-1, evidence-2, evidence-3, justification, notes, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000bbbc99f64c27a6dbced86b540f0373fd5829158b"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xfb4b37a865ae2bb31f4d714d84e2f83b20079d9e4524a99714746cb2c0403b6a"
  says: "so does the code of the contract the source lines are read at: the same code"
  for: [action, evidence-1, evidence-2, evidence-3, justification, notes, what]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed claim recovers the user with ECDSA and pays any receiver, no asset is configured yet, and a proxy upgrade is the fix."
  claims: "f34d00fdc4f1cab1b886373736d92213eedc072c1464be8fbea56f3b83c8e6fe"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim and check holds; the local read (Routescan) serves the Similar-Match twin and disagrees on name and code; Etherscan's page shows a Similar Match, which settles code: bytecode."
  claims: "9b324acc3a276e7c6b132e2b06b8b939ce6bc30a97f11033c425c91c9062c2d2"
related: []
---

## What happens

This rewards controller lets a user claim rewards to any receiver with an ECDSA signature, and accepts no other scheme. A quantum attacker who recovers a user's key could take that user's rewards. No asset is configured yet, so there is nothing to claim until its admin adds one.

## Evidence

- [_checkSignature](https://etherscan.io/address/0xbbbc99f64c27a6dbced86b540f0373fd5829158b#code) recovers the signer with ECDSA and requires it to be the user; the code never asks the user's account.
- [claimAllRewardsPermit](https://etherscan.io/address/0xbbbc99f64c27a6dbced86b540f0373fd5829158b#code) sends the user's rewards to the receiver named in the signed message.
- [configureAssetWithRewards](https://etherscan.io/address/0xbbbc99f64c27a6dbced86b540f0373fd5829158b#code) is the admin's way to add an asset; [this controller](https://etherscan.io/address/0xa807235b3c54b5628b77d880cfa1c4fb8fbfd295#events) lists no asset.

## Reviewer notes

### Mechanism

claimAllRewardsPermit and claimSelectedRewardsPermit (RewardsDistributor.sol, lines 87 and 123) hash the asset, user, receiver, caller, a nonce and a deadline, and call _checkSignature (lines 245 to 257), which recovers with ECDSA.recover and requires the user. The rewards then go to the signed receiver. The direct claimAllRewards (line 70) and setClaimer stay open to a user that calls. The path is dormant: getAllAssets is empty and no AssetInitialized event was logged, so every claim pays nothing. It reopens when the default admin calls configureAssetWithRewards (RewardsController.sol, line 85); that role is held by Safe 0xc9f6d2d030907272e1efb1a63174c5a88e32e8db. The proxy's admin can upgrade the logic.

### Checks

- eth_getCode at block 26,590,000: 1,096 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x8c251fc58b248a56aa558a1dfa5970655af8a36f
- EIP-1967 admin slot at block 26,590,000: 0x763a2369a9e88ef13b5c8737ee16608ca1cc4403
- Sourcify/Blockscout for 0xa807235b3c54b5628b77d880cfa1c4fb8fbfd295: verified, name TransparentUpgradeableProxy
- Etherscan shows source for 0x8c251fc58b248a56aa558a1dfa5970655af8a36f only as a Similar Match of 0xbbbc99f64c27a6dbced86b540f0373fd5829158b, which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out under EIP-8151: a user whose account takes code keeps the direct claim; a migration notice at most.
- Ruled out: a fixed gas amount on the recovery.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment filled from verified source and the contract's event history.
- 2026-12-10: checked again and confirmed for issue #961, every check re-run at block 26,590,000.
- 2026-12-27: code facts corrected (#5760): the implementation has no verified source of its own. Nothing else changes.
