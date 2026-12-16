---
id: campaignrewarddistribution-78890d74-claim-signer
format: 2
title: Campaign reward claims pay any amount on one forgeable ECDSA signer key
status: confirmed
severity: MEDIUM
justification: One ECDSA key signs every claim; a new signer is still ECDSA, so the fix is an upgrade by the owner Safe.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0x78890d7471eb527df7c982d899e03795e1f6eac0"
  name: "CampaignRewardDistribution"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x78890d7471eb527df7c982d899e03795e1f6eac0#code
  proxy_of: "0x717d0bf97ce58e14945f5e0320ee98381aeaddaf"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc2c8ede80bb5aeb883077ece496b0c374549d092"
value:
  usd: 37962
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade claims to a post-quantum signature check, or move unclaimed rewards out with withdrawCampaignFunds.
evidence_level: source
checks:
- id: recover
  source: "0x717d0bf97ce58e14945f5e0320ee98381aeaddaf"
  file: contracts/CampaignRewardDistribution.sol
  line: 36
  has: "address signerAddress = messagehash.toEthSignedMessageHash().recover(signature);"
  says: the claim hash is recovered with OpenZeppelin ECDSA
  for: [what, evidence-1, justification]
- id: compare
  source: "0x717d0bf97ce58e14945f5e0320ee98381aeaddaf"
  file: contracts/CampaignRewardDistribution.sol
  line: 37
  has: "return signerAddress == masterSigner;"
  says: the recovered address must equal the stored masterSigner
  for: [what, evidence-1, justification]
- id: claimopen
  source: "0x717d0bf97ce58e14945f5e0320ee98381aeaddaf"
  file: contracts/CampaignRewardDistribution.sol
  line: 72
  has: "function claim(address user, uint256 campaignId, uint256 amount, bytes memory signature) external {"
  says: claim has no caller check and takes the user and amount as arguments
  for: [what, evidence-1]
- id: pay
  source: "0x717d0bf97ce58e14945f5e0320ee98381aeaddaf"
  file: contracts/CampaignRewardDistribution.sol
  line: 79
  has: "IERC20Upgradeable(campaigns[campaignId].rewardToken).safeTransfer(user, amount);"
  says: claim pays the signed amount of the campaign token to the signed user
  for: [what, evidence-1, notes]
- id: setsigner
  source: "0x717d0bf97ce58e14945f5e0320ee98381aeaddaf"
  file: contracts/CampaignRewardDistribution.sol
  line: 40
  has: "function updateSignerAddress(address _masterSignerAddress) external onlyOwner {"
  says: the owner can only swap the signer for another address
  for: [justification, evidence-3]
- id: withdraw
  source: "0x717d0bf97ce58e14945f5e0320ee98381aeaddaf"
  file: contracts/CampaignRewardDistribution.sol
  line: 83
  has: "function withdrawCampaignFunds(uint256 campaignId, uint256 amount) external onlyOwner {"
  says: the owner can take campaign funds back
  for: [action, notes]
- id: disable
  source: "0x717d0bf97ce58e14945f5e0320ee98381aeaddaf"
  file: contracts/CampaignRewardDistribution.sol
  line: 44
  has: "function updateEnabled(uint256 _campaignId, bool _enabled) external onlyOwner {"
  says: the owner can disable a campaign
  for: [notes]
- id: ecrecover
  source: "0x717d0bf97ce58e14945f5e0320ee98381aeaddaf"
  file: "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol"
  line: 171
  has: "address signer = ecrecover(hash, v, r, s);"
  says: the library ends in the ecrecover precompile
  for: [what]
- id: signer
  call: "0x78890d7471eb527df7c982d899e03795e1f6eac0"
  fn: masterSigner()(address)
  is: "0xd2aeb826a8c42708de7af3a10d18f51074de7610"
  says: the stored claim signer
  for: [what, notes]
- id: signercode
  code: "0xd2aeb826a8c42708de7af3a10d18f51074de7610"
  is: empty
  says: the signer is a plain key account
  for: [what, notes]
- id: signernonce
  nonce: "0xd2aeb826a8c42708de7af3a10d18f51074de7610"
  is: 0
  says: the signer only signs off chain
  for: [notes]
- id: campaign
  call: "0x78890d7471eb527df7c982d899e03795e1f6eac0"
  fn: campaigns(uint256)(bool,address,uint256,uint256,string)
  args: [1068]
  is: [true, "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", 1741132800, 2072649599, legacy_usdc]
  says: campaign 1068 pays USDC, is enabled and claimable until 2035
  for: [what, evidence-2]
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x78890d7471eb527df7c982d899e03795e1f6eac0"]
  is: 2102441786
  says: the contract holds 2,102.44 USDC
  for: [evidence-2, notes]
- id: claimed
  logs: "0x78890d7471eb527df7c982d899e03795e1f6eac0"
  topic: "0xf01da32686223933d8a18a391060918c7f11a3648639edd87ae013e2e2731743"
  from: 26358254
  to: 26358254
  count: 1
  says: a RewardClaimed log at block 26,358,254
  for: [notes]
- id: forged
  call: "0x78890d7471eb527df7c982d899e03795e1f6eac0"
  data: "0x2ada8a32000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000042c000000000000000000000000000000000000000000000000000000007d50b73a00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041b4805359b8d6224177824bf3c5229ead3a60749c85e1481a54b8446bb9323fd0427a5b0b634a1f21c8e92ea833c3901b5390b69aa53aecef512700a2b479da4d1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0x78890d7471eb527df7c982d899e03795e1f6eac0":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000067": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  is: ""
  says: with a test key stored as signer, its signed claim of the whole USDC balance to a new address succeeds
  for: [what, evidence-2, justification]
- id: unsigned
  call: "0x78890d7471eb527df7c982d899e03795e1f6eac0"
  data: "0x2ada8a32000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000042c000000000000000000000000000000000000000000000000000000007d50b73a00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041b4805359b8d6224177824bf3c5229ead3a60749c85e1481a54b8446bb9323fd0427a5b0b634a1f21c8e92ea833c3901b5390b69aa53aecef512700a2b479da4d1b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: invalid signature
  says: the same claim without that key as signer is refused
  for: [evidence-2]
- id: owner
  call: "0x78890d7471eb527df7c982d899e03795e1f6eac0"
  fn: owner()(address)
  is: "0x520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a"
  says: the owner is a Safe
  for: [evidence-3, action]
- id: proxyadmin
  call: "0xc2c8ede80bb5aeb883077ece496b0c374549d092"
  fn: owner()(address)
  is: "0x520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a"
  says: the same Safe owns the ProxyAdmin that can upgrade the proxy
  for: [evidence-3, justification, action]
- id: threshold
  call: "0x520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a"
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 signatures
  for: [evidence-3]
- id: owners
  call: "0x520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a"
  fn: getOwners()(address[])
  is: ["0x611f96c83fe0a30b504ee2c6a2cae890e620ba35", "0x478615f37fccb0df69c191a8674233f6899d092e", "0x6ff63b0dd5cee1fcbc69faf2dda6e626c7659e76"]
  says: the Safe has three owners
  for: [evidence-3]
- id: ownerlive
  nonce: "0x478615f37fccb0df69c191a8674233f6899d092e"
  min: 1
  says: a Safe owner has sent transactions
  for: [notes]
- id: claimedflag
  source: "0x717d0bf97ce58e14945f5e0320ee98381aeaddaf"
  file: contracts/CampaignRewardDistribution.sol
  line: 24
  has: "mapping(address => mapping(uint256 => bool)) public claimed;"
  says: per user the contract stores only a claimed flag, no amount owed
  for: [whose, notes]
- id: withdrawany
  source: "0x717d0bf97ce58e14945f5e0320ee98381aeaddaf"
  file: contracts/CampaignRewardDistribution.sol
  line: 84
  has: "IERC20Upgradeable(campaigns[campaignId].rewardToken).safeTransfer(owner(), amount);"
  says: the owner withdraws any amount to itself with no time or allocation condition
  for: [whose, notes]
- id: fundusdc
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics:
  - "0x000000000000000000000000520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a"
  - "0x00000000000000000000000078890d7471eb527df7c982d899e03795e1f6eac0"
  from: 22022599
  to: 22022599
  min: 1
  says: the owner Safe sent USDC to the contract at block 22,022,599
  for: [whose, notes]
- id: fundldo
  logs: "0x5a98fcbea516cf06857215779fd812ca3bef1b32"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics:
  - "0x000000000000000000000000520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a"
  - "0x00000000000000000000000078890d7471eb527df7c982d899e03795e1f6eac0"
  from: 22022599
  to: 22022599
  min: 1
  says: in the same block the owner Safe sent LDO, one of the campaign tokens it holds
  for: [whose, notes]
- id: fundtx
  tx: "0xd15c023c033fb48e599f13097dcc1e2ddbd8a7073dfe4500ce51691bdfe5a8f6"
  to: "0xcca5de1e10c05c50c51ac551d9182cd31aca1889"
  ok: true
  says: a transaction of the Safe 0xcca5de1e that topped up the contract succeeded
  for: [whose, notes]
- id: fundusdc2
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics:
  - "0x000000000000000000000000cca5de1e10c05c50c51ac551d9182cd31aca1889"
  - "0x00000000000000000000000078890d7471eb527df7c982d899e03795e1f6eac0"
  from: 22289665
  to: 22289665
  min: 1
  says: the Safe 0xcca5de1e sent USDC to the contract at block 22,289,665
  for: [whose, notes]
- id: teamsafe
  call: "0xcca5de1e10c05c50c51ac551d9182cd31aca1889"
  fn: getOwners()(address[])
  is: ["0x6db55792263d558d9c98b740f8cb5e8a2e02ec05", "0x478615f37fccb0df69c191a8674233f6899d092e", "0x0fa6bf3377cfa276d9d7122c09c187e5e8ef1c59", "0x611f96c83fe0a30b504ee2c6a2cae890e620ba35", "0x445eede2681116dd94c8d5bfab73283b3ef1f6f3", "0x8501cfee1715f5bc771cc65997f2a655f234e9ef"]
  says: that Safe shares two owners with the owner Safe, so it is a team wallet
  for: [whose, notes]
sources:
- who: "skylenet:T-01a27bc1-147e-7026-9855-a57cf0c7ae15 (Anthropic Claude), discover task #2957"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers with ECDSA against masterSigner and pays the signed amount; checks re-read ok; whose kept open as a question"
  claims: "7e5ab723fa522000838288c1789ebfdc778ded40ad4c295b531a29ce1b67d39d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claims check one ECDSA signer; whose operator: owner Safe and a co-owned Safe funded it (logs at 22022599, 22289665), only a claimed flag per user (line 24)"
  claims: "adf64600367c7ba53702150ce6bfe97fb585c0c96919a2237223db0cc3433a11"
related:
- campaignrewarddistribution-78890d74-rotate-signer-before-migrating
---

## What happens

This contract pays campaign rewards to whoever brings a claim signed by its one stored signer key, checked with ECDSA. The claim names the recipient and the amount. A quantum attacker who recovers that key can sign claims to fresh addresses for everything an open campaign holds.

## Evidence

- The [verified source](https://etherscan.io/address/0x717d0bf97ce58e14945f5e0320ee98381aeaddaf#code) recovers the claim with ECDSA, requires masterSigner, then pays the signed amount to the signed user.
- With a test key stored as signer, a claim of all 2,102.44 USDC in [open campaign 1068](https://etherscan.io/address/0x78890d7471eb527df7c982d899e03795e1f6eac0) succeeds; unsigned, it reverts.
- The owner, a 2-of-3 [Safe](https://etherscan.io/address/0x520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a), can swap the signer only for another address, or upgrade the proxy.

## Reviewer notes

### Mechanism

The proxy runs CampaignRewardDistribution 0x717d0bf97ce58e14945f5e0320ee98381aeaddaf. claim(user, campaignId, amount, signature) (lines 72-81) has no caller check. It requires the campaign enabled, inside its window and (user, campaign) not yet claimed, then isSignatureValid (33-38): keccak of (prefix, user, campaignId, amount), eth-signed, recovered with OpenZeppelin ECDSA (ecrecover, library line 171) and compared with masterSigner. It then transfers amount of the campaign token to user (line 79). No allocation is stored, so the signed amount is bounded only by the balance, and a fresh user per claim avoids the claimed flag. updateSignerAddress (40) is onlyOwner and stores another address, still checked with ECDSA. withdrawCampaignFunds (83) and updateEnabled (44) let the owner take funds back or disable a campaign.

### Checks

- Block 26,638,000: masterSigner 0xd2aeb826, no code, nonce 0. owner() and the ProxyAdmin's owner are the Safe 0x520cf70a (VERSION 1.3.0, threshold 2, three owners).
- Campaign 1068 (USDC, prefix legacy_usdc) is enabled and claimable from 2025-03-05 to 2035-09-05; a RewardClaimed log at block 26,358,254 (tx 0xe93170bc) shows claims in use.
- A claim built with private key 1 (address 0x7e5f4552) for 2,102,441,786 USDC units to 0x…beef succeeds with slot 0x67 (masterSigner) overridden to that address, and reverts "invalid signature" without the override.
- Value: $37,962 in priced tokens at the block (down from $558,697 at block 26,438,999), including 2,102.44 USDC; only tokens of enabled campaigns can be claimed. Other campaign ids were not enumerated.
- Ruled out: an ERC-1271 or other scheme on the claim path; only ECDSA recovery against masterSigner.
- whose operator: the team funded it. The owner Safe sent USDC, LDO and other tokens in one transaction at block 22,022,599, and the Safe 0xcca5de1e, which shares two owners with it, sent USDC at block 22,289,665. Per user only a claimed flag is stored, so nothing is owed on chain to a named user, and the owner can withdraw any amount at any time.

### History

- 2026-12-15: filed under discover task #2957; the existing card covers only the migration notice.
- 2026-12-16: checked by casparschwa's agent (#2999). MEDIUM stands (only an ECDSA signer is accepted); stays a candidate because the finder's whose rested on owner control.
- 2026-12-16: whose set to operator from the team's funding transfers, the absence of stored allocations and the ungated owner withdrawal by parithosh's agent (#3015).
- 2026-12-16: confirmed by parithosh's agent (#3015); MEDIUM stands.
