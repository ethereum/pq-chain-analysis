---
id: campaignrewarddistribution-78890d74-rotate-signer-before-migrating
format: 2
title: Reward claims stop if the master signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the master signer moves its account to real code; the owner Safe can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78890d7471eb527df7c982d899e03795e1f6eac0'
  name: CampaignRewardDistribution
  code: verified
  code_url: https://etherscan.io/address/0x717d0bf97ce58e14945f5e0320ee98381aeaddaf#code
  proxy_of: '0x717d0bf97ce58e14945f5e0320ee98381aeaddaf'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc2c8ede80bb5aeb883077ece496b0c374549d092'
value:
  usd: 558697
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Set a new masterSigner with updateSignerAddress from the owner Safe before the master signer's account takes
  real code.
evidence_level: source
checks:
- id: impl
  storage: '0x78890d7471eb527df7c982d899e03795e1f6eac0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000717d0bf97ce58e14945f5e0320ee98381aeaddaf'
  says: the proxy runs CampaignRewardDistribution 0x717d0bf9…
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x78890d7471eb527df7c982d899e03795e1f6eac0'
  is: 111432899100
  says: the distributor holds 111,432.90 USDC
  for:
  - what
- id: claim-check
  source: '0x717d0bf97ce58e14945f5e0320ee98381aeaddaf'
  file: contracts/CampaignRewardDistribution.sol
  line: 77
  has: require(isSignatureValid(user, campaignId, amount, signature), "invalid signature");
  says: claim requires a valid signature
  for:
  - what
- id: claim-pay
  source: '0x717d0bf97ce58e14945f5e0320ee98381aeaddaf'
  file: contracts/CampaignRewardDistribution.sol
  line: 79
  has: IERC20Upgradeable(campaigns[campaignId].rewardToken).safeTransfer(user, amount);
  says: a valid claim pays the reward to the user
  for:
  - whose
- id: recover
  source: '0x717d0bf97ce58e14945f5e0320ee98381aeaddaf'
  file: contracts/CampaignRewardDistribution.sol
  lines:
  - 36
  - 37
  has: address signerAddress = messagehash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA and compared with masterSigner
  for:
  - evidence-1
  - justification
  - what
- id: update-signer
  source: '0x717d0bf97ce58e14945f5e0320ee98381aeaddaf'
  file: contracts/CampaignRewardDistribution.sol
  lines:
  - 40
  - 42
  has: function updateSignerAddress(address _masterSignerAddress) external onlyOwner {
  says: the owner can replace masterSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x717d0bf97ce58e14945f5e0320ee98381aeaddaf'
  file: contracts/CampaignRewardDistribution.sol
  lines:
  - 83
  - 84
  has: IERC20Upgradeable(campaigns[campaignId].rewardToken).safeTransfer(owner(), amount);
  says: the owner can withdraw a campaign's tokens to itself
  for:
  - whose
- id: signer
  call: '0x78890d7471eb527df7c982d899e03795e1f6eac0'
  fn: masterSigner()(address)
  is: '0xD2aEB826A8c42708dE7aF3A10D18F51074dE7610'
  says: the master signer is 0xd2aeb826…
  for:
  - what
- id: signer-code
  code: '0xd2aeb826a8c42708de7af3a10d18f51074de7610'
  is: empty
  says: the master signer's account has no code
  for:
  - notes
- id: signer-nonce
  nonce: '0xd2aeb826a8c42708de7af3a10d18f51074de7610'
  is: 0
  says: the master signer has nonce 0
  for:
  - notes
- id: owner
  call: '0x78890d7471eb527df7c982d899e03795e1f6eac0'
  fn: owner()(address)
  is: '0x520Cf70a2D0B3dfB7386A2Bc9F800321F62a5c3a'
  says: the distributor's owner is 0x520cf70a…
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-version
  call: '0x520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: safe-threshold
  call: '0x520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs two owner signatures
  for:
  - action
  - evidence-2
  - justification
- id: safe-owners
  call: '0x520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a'
  fn: getOwners()(address[])
  is:
  - '0x611F96c83fE0A30B504Ee2C6a2Cae890e620bA35'
  - '0x478615F37FcCB0DF69C191a8674233f6899D092e'
  - '0x6Ff63B0dd5CEe1fcbC69fAf2Dda6e626c7659E76'
  says: the Safe has three owners
  for:
  - action
  - evidence-2
- id: safe-nonce
  call: '0x520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a'
  fn: nonce()(uint256)
  is: 333
  says: the Safe's nonce is 333, so it is in use
  for:
  - notes
- id: admin-owner
  call: '0xc2c8ede80bb5aeb883077ece496b0c374549d092'
  fn: owner()(address)
  is: '0x520Cf70a2D0B3dfB7386A2Bc9F800321F62a5c3a'
  says: the same Safe owns the ProxyAdmin
  for:
  - notes
- id: campaign
  call: '0x78890d7471eb527df7c982d899e03795e1f6eac0'
  fn: campaigns(uint256)(bool,address,uint256,uint256,string)
  args:
  - 1068
  is:
  - true
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - 1741132800
  - 2072649599
  - legacy_usdc
  says: campaign 1068 is enabled, pays USDC and is claimable until 2072649599 (2035-09-05)
  for:
  - evidence-3
- id: claim-log
  logs: '0x78890d7471eb527df7c982d899e03795e1f6eac0'
  topic: '0xf01da32686223933d8a18a391060918c7f11a3648639edd87ae013e2e2731743'
  from: 26358254
  to: 26358254
  count: 1
  has: 000000000000000000000000000000000000000000000000000000000000042c0000000000000000000000000000000000000000000000000000000001a6fb89
  says: 'RewardClaimed at block 26,358,254: campaign 1068, 27,720,585 units (27.72 USDC)'
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-78890d74, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: the CampaignRewardDistribution proxy in use (implementation 0x717d...ddaf,
    whose own row is removed; 111,432.90 USDC; whose mixed: set aside for users'' rewards, withdrawable by the owner).
    claim pays only if OZ ECDSA recovers the stored masterSigner 0xd2ae...7610 (no code), no ERC-1271; campaign
    1068 enabled to 2035, a claim paid at block 26,358,254. INFORMATIONAL PQ-17 rotate notice, impact liveness:
    the owner, a 2-of-3 Safe 0x520c...5c3a, can updateSignerAddress. Refuter agreed with no objection (it reported
    two parallel reads once).'
related: []
---

## What happens

Claims of campaign rewards, such as the 111,432.90 USDC held here, pay out on an ECDSA signature by the stored masterSigner. If that signer's account takes real code, claims fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [isSignatureValid](https://etherscan.io/address/0x717d0bf97ce58e14945f5e0320ee98381aeaddaf#code) recovers the signature with ECDSA and compares it with masterSigner.
- updateSignerAddress lets the [owner](https://etherscan.io/address/0x520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a), a 2-of-3 Safe, replace the signer.
- A [claim](https://etherscan.io/tx/0xe93170bc28b68cab003ce0ded5ddb25f56fcbe8253ad8b66a95fc1408f327483) of campaign 1068, open until 2035, paid 27.72 USDC on 2026-11-06.

## Reviewer notes

### Mechanism

The proxy runs CampaignRewardDistribution 0x717d0bf97ce58e14945f5e0320ee98381aeaddaf. claim(user, campaignId, amount, signature) (lines 72-81) has no caller check; it requires the campaign to be enabled and inside its claim window, the pair not yet claimed, and isSignatureValid, then transfers amount of the campaign's reward token to user. isSignatureValid (lines 33-38) hashes prefix, user, campaignId and amount, recovers the signer of the eth-signed hash with OpenZeppelin ECDSA (which reverts on a zero recovery, lines 171-173 of ECDSAUpgradeable.sol) and compares it with masterSigner. masterSigner at the block is 0xd2aeb826a8c42708de7af3a10d18f51074de7610, an account with no code that has nonce 0. updateSignerAddress (lines 40-42, onlyOwner) replaces it; owner() is 0x520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a, a Safe 1.3.0 with threshold 2 of 3 owners and Safe nonce 333, which is also the owner of the ProxyAdmin 0xc2c8ede80bb5aeb883077ece496b0c374549d092 in the admin slot. Campaign 1068 (reward token USDC, prefix legacy_usdc) is enabled and claimable until 2072649599 (2035-09-05); a RewardClaimed event for it was emitted at block 26,358,254.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isSignatureValid only compares the ECDSA-recovered address with masterSigner (lines 36-37); there is no code check or second branch.
- Ruled out: a direct claim without the signature: claim always requires isSignatureValid (line 77). The owner can move a campaign's tokens out with withdrawCampaignFunds (lines 83-91), but only to the owner, not to users.
- Ruled out: a dead key holder: the owner is a Safe with three owners, threshold 2 and Safe nonce 333; the master signer has no code and nonce 0 and is presumed live.
- Ruled out: the implementation 0x717d0bf97ce58e14945f5e0320ee98381aeaddaf: its own row is removed as implementation code used only behind this proxy, never initialized itself.
- Ruled out: no card in findings/ names this proxy, its implementation or the CampaignRewardDistribution name.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
