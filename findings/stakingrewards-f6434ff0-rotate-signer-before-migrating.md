---
id: stakingrewards-f6434ff0-rotate-signer-before-migrating
format: 2
title: Staking rewards stop if the claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf6434ff0a9ee14af2da417dcec97d2cdb9d73f77'
  name: StakingRewards
  code: verified
  code_url: https://etherscan.io/address/0xf6434ff0a9ee14af2da417dcec97d2cdb9d73f77#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf5d82a93fa7c61a40c8f15c9b4c25e1c8861a8b3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateAuthorizedSigner before moving the signer key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf6434ff0a9ee14af2da417dcec97d2cdb9d73f77'
  file: src/DelayStakingRewards.sol
  line: 81
  has: address signer = ethSignedMessageHash.recover(signature);
  says: the claim's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xf6434ff0a9ee14af2da417dcec97d2cdb9d73f77'
  file: src/DelayStakingRewards.sol
  line: 83
  has: if (signer != authorizedSigner) revert InvalidSignature();
  says: the claim reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: once
  source: '0xf6434ff0a9ee14af2da417dcec97d2cdb9d73f77'
  file: src/DelayStakingRewards.sol
  line: 67
  has: if (hasClaimedReward[msg.sender]) revert RewardAlreadyClaimed();
  says: each address claims once
  for:
  - what
- id: pay
  source: '0xf6434ff0a9ee14af2da417dcec97d2cdb9d73f77'
  file: src/DelayStakingRewards.sol
  line: 89
  has: rewardToken.safeTransfer(msg.sender, amount);
  says: a valid claim pays the reward token to the user who sends it
  for:
  - what
- id: rotate
  source: '0xf6434ff0a9ee14af2da417dcec97d2cdb9d73f77'
  file: src/DelayStakingRewards.sol
  lines:
  - 107
  - 112
  has: authorizedSigner = newSigner;
  says: updateAuthorizedSigner, owner only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0xf6434ff0a9ee14af2da417dcec97d2cdb9d73f77'
  file: src/DelayStakingRewards.sol
  lines:
  - 128
  - 132
  has: function withdrawRewards(uint256 amount) external onlyOwner {
  says: the owner can withdraw any amount of the reward token to itself
  for:
  - evidence-2
- id: ecrecover
  source: '0xf6434ff0a9ee14af2da417dcec97d2cdb9d73f77'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses Solidity's ecrecover, with no fixed gas amount
  for:
  - notes
- id: signer
  call: '0xf6434ff0a9ee14af2da417dcec97d2cdb9d73f77'
  fn: authorizedSigner()(address)
  is: '0xc3b861c59f60b20236346b041ab85d12d824848b'
  says: the stored signer at the block
  for:
  - evidence-1
- id: signer-code
  code: '0xc3b861c59f60b20236346b041ab85d12d824848b'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: owner
  call: '0xf6434ff0a9ee14af2da417dcec97d2cdb9d73f77'
  fn: owner()(address)
  is: '0xf5d82a93fa7c61a40c8f15c9b4c25e1c8861a8b3'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xf5d82a93fa7c61a40c8f15c9b4c25e1c8861a8b3'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xf5d82a93fa7c61a40c8f15c9b4c25e1c8861a8b3'
  is: 120
  says: the owner has sent 120 transactions
  for:
  - action
- id: paused
  call: '0xf6434ff0a9ee14af2da417dcec97d2cdb9d73f77'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - notes
- id: token
  call: '0xf6434ff0a9ee14af2da417dcec97d2cdb9d73f77'
  fn: rewardToken()(address)
  is: '0x40d4e93b888d5ee9ec61a29a018b199070ffc280'
  says: the reward token
  for:
  - what
- id: symbol
  call: '0x40d4e93b888d5ee9ec61a29a018b199070ffc280'
  fn: symbol()(string)
  is: DELAY
  says: the reward token's symbol is DELAY
  for:
  - what
- id: held
  call: '0x40d4e93b888d5ee9ec61a29a018b199070ffc280'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf6434ff0a9ee14af2da417dcec97d2cdb9d73f77'
  is: '74399399495656769668700000000'
  says: the contract holds 74,399,399,495.66 DELAY (18 decimals)
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf6434ff0a9ee14af2da417dcec97d2cdb9d73f77'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f6434ff0, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the DELAY pool is the operator''s (owner deposits it and can withdraw any amount to itself
    at any time), not users'' funds; the card should say operator, or leave whose empty since value is $0. (the
    card was edited after this answer)'
- who: reader-149, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StakingRewards (unverified on Etherscan, source from Sourcify or Blockscout): reward claims pay only
    when the signature recovers to the stored authorizedSigner, which the owner replaces with updateAuthorizedSigner;
    signer and owner are accounts without code, claims not paused: PQ-17, INFORMATIONAL, liveness. It holds 74.4
    billion DELAY (unpriced) that the owner deposits and can withdraw. Refuter objected only to whose = users; resolved
    by the reader: whose left empty (value $0 priced, and the rewards are the operator''s deposit).'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimRewards accepts only ECDSA.recover == authorizedSigner (DelayStakingRewards.sol:81-83); onlyOwner updateAuthorizedSigner (107-112) rotates it; node reads match, not paused"
  claims: "8bd6c256c7f8d4dc529cfd5098695f6b68153a74cea7ec7874de4caa689c380e"
related: []
---

## What happens

This contract pays each user one reward in DELAY tokens when the claim carries an ECDSA signature from one stored signer key. If that key's account moves to real code, every claim fails until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [claimRewards](https://etherscan.io/address/0xf6434ff0a9ee14af2da417dcec97d2cdb9d73f77#code) recovers the signature with ECDSA and reverts unless it matches authorizedSigner.
- The [owner](https://etherscan.io/address/0xf5d82a93fa7c61a40c8f15c9b4c25e1c8861a8b3), an account without code, can replace the key and withdraw the 74.4 billion DELAY the contract holds.

## Reviewer notes

### Mechanism

claimRewards (lines 59-92) rejects a zero amount, an expired claim and a sender that already claimed, hashes (sender, amount, expiry, this contract, chain id) as an Ethereum signed message, recovers the signer with OpenZeppelin ECDSA.recover and reverts with InvalidSignature unless it equals the stored authorizedSigner (line 83). It then marks the sender as claimed and transfers the reward token (DELAY) to it. updateAuthorizedSigner (lines 107-112, onlyOwner) replaces the signer with any non-zero address. The owner can also withdraw any amount of the reward token (withdrawRewards, lines 128-132) and pause or unpause claims. At block 26,438,999 the signer 0xc3b8...848b has no code and nonce 0, the owner 0xf5d8...a8b3 has no code and nonce 120, the contract is not paused and holds 74,399,399,495.66 DELAY and no ETH. The source comment calls the signer a server that signs claims computed off chain.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claimRewards and verifyClaimSignature use only ECDSA.recover (lines 81, 181).
- Ruled out: a fixed gas amount to the precompile: ECDSA.recover uses Solidity's ecrecover (ECDSA.sol line 148), which forwards all gas.
- Ruled out: a key that is unset or already a contract: authorizedSigner is 0xc3b861c59f60b20236346b041ab85d12d824848b, an account without code.
- Ruled out: a closed path: paused() is false at the block, and the owner, an account without code that has sent 120 transactions, can pause, unpause and rotate.
- Ruled out: a claim without the signature: no other function pays a user; the owner's withdrawRewards sends tokens only to the owner (line 130).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
