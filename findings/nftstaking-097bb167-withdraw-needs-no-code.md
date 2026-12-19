---
id: nftstaking-097bb167-withdraw-needs-no-code
format: 2
title: Stakers whose accounts take code cannot withdraw their NFTs
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a staker's account takes code; then withdraw refuses it and its NFTs and rewards stay locked.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  name: "NftStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x097bb1679ac734e90907ff4173ba966c694428fc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x65c3d0f9438644945df5bf321c9f0fcf333302b8"
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell stakers to withdraw their NFTs and rewards before their accounts take code.
evidence_level: onchain
checks:
- id: gate
  source: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  file: "NftStaking.sol"
  line: 1453
  has: "require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, \"No Contracts Allowed!\");"
  says: "noContractsAllowed refuses a caller that has code"
  for:
  - what
  - evidence-1
  - justification
- id: iscontract
  source: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  file: "NftStaking.sol"
  line: 1232
  has: "return account.code.length > 0;"
  says: "isContract reads the account's code length"
  for:
  - what
  - evidence-1
- id: withdraw-gated
  source: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  file: "NftStaking.sol"
  line: 1607
  has: "function withdraw(uint256[] calldata tokenIds) external whenNotPaused noContractsAllowed nonReentrant() {"
  says: "withdraw carries noContractsAllowed"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: emergency-gated
  source: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  file: "NftStaking.sol"
  line: 1631
  has: "function emergencyWithdraw(uint256[] calldata tokenIds) external noContractsAllowed nonReentrant() {"
  says: "emergencyWithdraw carries noContractsAllowed"
  for:
  - what
  - evidence-1
  - justification
- id: claim-gated
  source: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  file: "NftStaking.sol"
  line: 1580
  has: "function claimRewards(uint256[] calldata tokenIds) external whenNotPaused noContractsAllowed nonReentrant(){"
  says: "claimRewards carries noContractsAllowed"
  for:
  - notes
- id: payout-reward
  source: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  file: "NftStaking.sol"
  line: 1575
  has: "require(IERC20(erc20Address).transfer(msg.sender, reward), \"Could not transfer Reward Token!\");"
  says: "updateAccount pays the caller's WETH reward"
  for:
  - what
  - evidence-1
  - notes
- id: payout-nft
  source: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  file: "NftStaking.sol"
  lines:
  - 1621
  - 1626
  has: "address(this), msg.sender, tokenIds[i]"
  says: "withdraw returns each deposited NFT to the caller"
  for:
  - what
  - evidence-1
  - notes
- id: owner-tokens
  source: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  file: "NftStaking.sol"
  lines:
  - 1652
  - 1654
  has: "require(IERC20(erc20Address).transfer(msg.sender, tokenSupply), \"Could not transfer Reward Token!\");"
  says: "withdrawTokens lets only the owner take the reward token, not pay a staker"
  for:
  - justification
  - notes
- id: paused
  call: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused"
  for:
  - notes
- id: expiration
  call: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  fn: "expiration()(uint256)"
  is: 40481594
  says: "the staking expiration block is ahead"
  for:
  - notes
- id: nft-token
  call: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  fn: "stakingDestinationAddress()(address)"
  is: "0xd06cf9e1189feab09c844c597abc3767bc12608c"
  says: "the staked NFT contract is CAWS"
  for:
  - evidence-3
  - notes
- id: reward-token
  call: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  fn: "erc20Address()(address)"
  is: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  says: "the reward token is WETH"
  for:
  - evidence-3
  - notes
- id: holder-code
  code: "0x27d6d92661d4144818007d6ebb9b2e237bf9b594"
  is: "empty"
  says: "the staker's account has no code today"
  for:
  - evidence-2
- id: holder-nonce
  nonce: "0x27d6d92661d4144818007d6ebb9b2e237bf9b594"
  is: 87
  says: "the staker's key has sent transactions"
  for:
  - notes
- id: holder-deposits
  call: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  fn: "depositsOf(address)(uint256[])"
  args:
  - "0x27d6d92661d4144818007d6ebb9b2e237bf9b594"
  is: [1079, 44, 9148, 1070]
  says: "the staker has four NFTs deposited"
  for:
  - evidence-3
  - notes
- id: holder-reward
  call: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  fn: "calculateReward(address,uint256)(uint256)"
  args:
  - "0x27d6d92661d4144818007d6ebb9b2e237bf9b594"
  - 1079
  is: 2430304877525976
  says: "token 1079 has 0.002430304877525976 WETH of rewards for the staker"
  for:
  - evidence-3
  - notes
- id: holder-time
  call: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  fn: "stakingTime(address)(uint256)"
  args:
  - "0x27d6d92661d4144818007d6ebb9b2e237bf9b594"
  is: 1730632271
  says: "the staker's lockup has expired at the block"
  for:
  - notes
- id: nft-owner
  call: "0xd06cf9e1189feab09c844c597abc3767bc12608c"
  fn: "ownerOf(uint256)(address)"
  args:
  - 1079
  is: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  says: "the staking contract holds NFT 1079"
  for:
  - evidence-3
  - notes
- id: weth-balance
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x097bb1679ac734e90907ff4173ba966c694428fc"
  is: 2975535654281760
  says: "the contract holds 0.00297553565428176 WETH"
  for:
  - evidence-3
  - notes
- id: caller-without-code
  call: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  data: "0x983d95ce000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000437"
  from: "0x27d6d92661d4144818007d6ebb9b2e237bf9b594"
  is: "0x"
  says: "withdraw of NFT 1079 from the staker succeeds"
  for:
  - evidence-2
  - justification
- id: caller-safe-code
  call: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  data: "0x983d95ce000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000437"
  from: "0x27d6d92661d4144818007d6ebb9b2e237bf9b594"
  override:
    '0x27d6d92661d4144818007d6ebb9b2e237bf9b594':
      code: '0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032'
  reverts_with: "No Contracts Allowed!"
  says: "withdraw reverts when the staker's account carries a Safe's code"
  for:
  - evidence-2
  - justification
  - what
- id: caller-7702-code
  call: "0x097bb1679ac734e90907ff4173ba966c694428fc"
  data: "0x983d95ce000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000437"
  from: "0x27d6d92661d4144818007d6ebb9b2e237bf9b594"
  override:
    '0x27d6d92661d4144818007d6ebb9b2e237bf9b594':
      code: '0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b'
  reverts_with: "No Contracts Allowed!"
  says: "withdraw reverts when the staker's account carries an EIP-7702 designator"
  for:
  - evidence-2
  - justification
- id: safe-code
  code: "0x690f0581ececcf8389c223170778cd9d029606f2"
  is: "contract"
  says: "the Safe code used in the override is deployed contract code"
  for:
  - evidence-2
sources:
- who: "skylenet:T-01a28ee0-cb82-7706-bbcd-69123624e557, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: noContractsAllowed on withdraw, emergencyWithdraw and claimRewards; withdrawTokens pays only the owner; staker's withdraw of 1079 reverts with Safe code or a 7702 designator"
  claims: "b496189f0c4a98e93d64ccd5af681c0234ed9a5ebd7ada7ddf688426da8272a7"
related: []
---

## What happens

NftStaking holds stakers' NFTs and their WETH rewards and returns them only through withdraw or emergencyWithdraw, both guarded by noContractsAllowed, which refuses an account with code. A staker whose account takes code can no longer withdraw its NFTs or rewards.

## Evidence

- The [verified source](https://etherscan.io/address/0x097bb1679ac734e90907ff4173ba966c694428fc#code) puts noContractsAllowed on withdraw and emergencyWithdraw and reads the caller's code size.
- Called from staker [0x27d6d926](https://etherscan.io/address/0x27d6d92661d4144818007d6ebb9b2e237bf9b594#code), withdraw of token 1079 succeeds; with a Safe's code or an EIP-7702 designator it reverts "No Contracts Allowed!".
- The same staker has four NFTs deposited and [0.0024303 WETH](https://etherscan.io/address/0x097bb1679ac734e90907ff4173ba966c694428fc#code) reward on token 1079; the contract holds 0.0029755 WETH.

## Reviewer notes

### Mechanism

withdraw (line 1607) and emergencyWithdraw (line 1631) carry noContractsAllowed, which calls isContract(msg.sender) (line 1453) and reads account.code.length (line 1232), reverting with "No Contracts Allowed!" when the caller has code. withdraw calls updateAccount, which transfers the caller's WETH reward at line 1575, and then returns each deposited NFT to msg.sender at lines 1621-1626. claimRewards (line 1580) is also gated. withdrawTokens (lines 1652-1654) lets only the owner take the reward token; it does not pay a staker. The contract holds 0.00297553565428176 WETH and 39 NFTs at the block.

### Checks

- Header facts: this address alone, at block 26,660,000. The reward token is WETH; the staked NFT contract is 0xd06cf9e1189feab09c844c597abc3767bc12608c; the contract is not paused and expiration is 40,481,594.
- At block 26,660,000: staker 0x27d6d92661d4144818007d6ebb9b2e237bf9b594 has no code, has sent 87 transactions, deposited token IDs [1079,44,9148,1070] at timestamp 1730632271, and earns 2430304877525976 wei of WETH on token 1079. The contract owns NFT 1079.
- withdraw([1079]) from the staker succeeds. With the Safe proxy code from 0x690f0581ececcf8389c223170778cd9d029606f2 or the 0xef0100 designator for 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b placed on the staker, the same call reverts with "No Contracts Allowed!".
- The owner is 0x65c3d0f9438644945df5bf321c9f0fcf333302b8; withdrawTokens only sends the reward token to the owner.

### History

- 2026-12-19: filed from the scan of #3514's non-token matches holding priced tokens (#3714).
- 2026-12-19: confirmed by a second reader (#3772).
