---
id: erc721stakingupgradeablev2-872b7762-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot unstake their GEM NFTs'
status: confirmed
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 20 accounts with a stake already have some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x872b77628616c066b9506f23dfdb93bd1ba7f95f"
  name: "ERC721StakingUpgradeableV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x872b77628616c066b9506f23dfdb93bd1ba7f95f#code
  proxy_of: '0x97a268d4db491e4189c63974193d2578c16eb55a'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf9d387428bba9cfb470dcea6bbb68e7c7771ee2e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'In the next upgrade, let an account with code leave; a delegated staker can clear its delegation first and then leave.'
evidence_level: onchain
checks:
- id: impl
  storage: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000097a268d4db491e4189c63974193d2578c16eb55a'
  says: the proxy runs the code at 0x97a268d4
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0x97a268d4db491e4189c63974193d2578c16eb55a'
  file: ERC721StakingUpgradeableV2.sol
  line: 2882
  has: if (AddressUpgradeable.isContract(msg.sender)) revert("no bots here");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x97a268d4db491e4189c63974193d2578c16eb55a'
  file: ERC721StakingUpgradeableV2.sol
  line: 2283
  has: return account.code.length > 0;
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-unstakebatch
  source: '0x97a268d4db491e4189c63974193d2578c16eb55a'
  file: ERC721StakingUpgradeableV2.sol
  lines:
  - 2999
  - 3002
  has: addressVerify
  says: unstakeBatch carries that check
  for:
  - what
  - evidence-1
- id: plain-stake
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  data: '0x2e63eb0f000000000000000000000000000000000000000000000000000000000000004c'
  is: '0x000000000000000000000000f7ca6595a5cd1011b455eb54d82a5ca64b43015a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000063e5ac9f'
  says: 0xf7ca6595 has GEM NFT 76 staked
  for:
  - notes
- id: plain
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  data: '0xe64a21f300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004c'
  from: '0xf7ca6595a5cd1011b455eb54d82a5ca64b43015a'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  data: '0xe64a21f300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004c'
  from: '0xf7ca6595a5cd1011b455eb54d82a5ca64b43015a'
  override:
    '0xf7ca6595a5cd1011b455eb54d82a5ca64b43015a':
      code: '0x00'
  reverts_with: no bots here
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: held
  call: '0x85187e4d4681b06fa62338c54a61304057115a2f'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  is: 1128
  says: the pool holds 1,128 GEM NFTs
  for:
  - what
  - notes
- id: upgrade
  source: '0x97a268d4db491e4189c63974193d2578c16eb55a'
  file: ERC721StakingUpgradeableV2.sol
  lines:
  - 3347
  - 3350
  has: onlyOwner
  says: only the owner can replace the code
  for:
  - upgradeable
  - notes
- id: owner
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'owner()(address)'
  is: '0xf9d387428bba9cfb470dcea6bbb68e7c7771ee2e'
  says: the pool's owner is 0xf9d38742
  for:
  - admin
  - notes
- id: owner-live
  nonce: '0xf9d387428bba9cfb470dcea6bbb68e7c7771ee2e'
  min: 1
  says: that owner is an account that has sent transactions
  for:
  - notes
- id: owner-plain
  code: '0xf9d387428bba9cfb470dcea6bbb68e7c7771ee2e'
  is: empty
  says: that owner has no code
  for:
  - notes
- id: rescue
  source: '0x97a268d4db491e4189c63974193d2578c16eb55a'
  file: ERC721StakingUpgradeableV2.sol
  line: 3344
  has: IERC20Upgradeable(_rewardsToken).safeTransfer(_toAddress, _amount);
  says: the owner's sendAvailableRewards moves a token by an ERC-20 transfer
  for:
  - notes
- id: no-transfer
  selector: '0x8c3693a43fee82afdd85cfc1375250836e645546'
  fn: transfer(address,uint256)
  absent: true
  says: the GEM collection's code has no such transfer, so that function cannot move a GEM NFT
  for:
  - notes
- id: their-code
  code: '0x19d69924b545feb6b50096addf540c5618663291'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  data: '0x2e63eb0f000000000000000000000000000000000000000000000000000000000000003c'
  is: '0x00000000000000000000000019d69924b545feb6b50096addf540c561866329100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000063e5eeb7'
  says: 0x19d69924 has GEM NFT 60 staked
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  data: '0xe64a21f300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000003c'
  from: '0x19d69924b545feb6b50096addf540c5618663291'
  reverts_with: no bots here
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  data: '0xe64a21f300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000003c'
  from: '0x19d69924b545feb6b50096addf540c5618663291'
  override:
    '0x19d69924b545feb6b50096addf540c5618663291':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: code-2
  code: '0x2f1308d54056c398a5ce402e4f0792537c987262'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-2
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 518
  is: '0x2f1308d54056c398a5ce402e4f0792537c987262'
  says: 'that staker has GEM NFT 518 staked'
  for:
  - notes
- id: code-3
  code: '0x2f21f94e1e57543f4663b722b6b1bed97c576bd4'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-3
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 1897
  is: '0x2f21f94e1e57543f4663b722b6b1bed97c576bd4'
  says: 'that staker has GEM NFT 1897 staked'
  for:
  - notes
- id: code-4
  code: '0x42e9dc3fe3e5ff7083c91c3e66ed2fe2236bb033'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-4
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 370
  is: '0x42e9dc3fe3e5ff7083c91c3e66ed2fe2236bb033'
  says: 'that staker has GEM NFT 370 staked'
  for:
  - notes
- id: code-5
  code: '0x43dd07175e88bb9b7678c79f6b01f4eb26f3f145'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-5
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 463
  is: '0x43dd07175e88bb9b7678c79f6b01f4eb26f3f145'
  says: 'that staker has GEM NFT 463 staked'
  for:
  - notes
- id: code-6
  code: '0x46643ae92dd69a9660ce344bfa76df2ee81132dc'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-6
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 1807
  is: '0x46643ae92dd69a9660ce344bfa76df2ee81132dc'
  says: 'that staker has GEM NFT 1807 staked'
  for:
  - notes
- id: code-7
  code: '0x4a84e7b41268cea744c0f4bb48f042ef6f12686b'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-7
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 241
  is: '0x4a84e7b41268cea744c0f4bb48f042ef6f12686b'
  says: 'that staker has GEM NFT 241 staked'
  for:
  - notes
- id: code-8
  code: '0x4fcf7652e1c1c7798c57f9062ea6b4007b14453f'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-8
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 337
  is: '0x4fcf7652e1c1c7798c57f9062ea6b4007b14453f'
  says: 'that staker has GEM NFT 337 staked'
  for:
  - notes
- id: code-9
  code: '0x6e37d79b4744dd82261cfb7b4ccf77fe513be06f'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-9
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 3
  is: '0x6e37d79b4744dd82261cfb7b4ccf77fe513be06f'
  says: 'that staker has GEM NFT 3 staked'
  for:
  - notes
- id: code-10
  code: '0x75915ed9b08e0345cdf47750040dc49605614b1d'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-10
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 498
  is: '0x75915ed9b08e0345cdf47750040dc49605614b1d'
  says: 'that staker has GEM NFT 498 staked'
  for:
  - notes
- id: code-11
  code: '0x79f3f9bc308eb79d00c068bbb1c7bb268fa6d037'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-11
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 409
  is: '0x79f3f9bc308eb79d00c068bbb1c7bb268fa6d037'
  says: 'that staker has GEM NFT 409 staked'
  for:
  - notes
- id: code-12
  code: '0x8032f2015c7c9d14c42a9bc6ed791658fb1571fb'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-12
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 155
  is: '0x8032f2015c7c9d14c42a9bc6ed791658fb1571fb'
  says: 'that staker has GEM NFT 155 staked'
  for:
  - notes
- id: code-13
  code: '0x8b2abf9618cb3899b8459de211eadf53598245ad'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-13
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 468
  is: '0x8b2abf9618cb3899b8459de211eadf53598245ad'
  says: 'that staker has GEM NFT 468 staked'
  for:
  - notes
- id: code-14
  code: '0x9b6124f1dcf8e6c9cc317b6b4d26d67cf058eec3'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-14
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 732
  is: '0x9b6124f1dcf8e6c9cc317b6b4d26d67cf058eec3'
  says: 'that staker has GEM NFT 732 staked'
  for:
  - notes
- id: code-15
  code: '0xa0437e79ef15a99b92f6f473ace121f363bfb1db'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-15
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 716
  is: '0xa0437e79ef15a99b92f6f473ace121f363bfb1db'
  says: 'that staker has GEM NFT 716 staked'
  for:
  - notes
- id: code-16
  code: '0xc6198327cc9a022f7fcb7788c0ed7df9dafa7afe'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-16
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 58
  is: '0xc6198327cc9a022f7fcb7788c0ed7df9dafa7afe'
  says: 'that staker has GEM NFT 58 staked'
  for:
  - notes
- id: code-17
  code: '0xc886db8b8cd260f5ee38ba3d8f8e9324ee27ea33'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-17
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 196
  is: '0xc886db8b8cd260f5ee38ba3d8f8e9324ee27ea33'
  says: 'that staker has GEM NFT 196 staked'
  for:
  - notes
- id: code-18
  code: '0xca7adb37f8292a4adb196f1a0ccab648ff83ef56'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-18
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 121
  is: '0xca7adb37f8292a4adb196f1a0ccab648ff83ef56'
  says: 'that staker has GEM NFT 121 staked'
  for:
  - notes
- id: code-19
  code: '0xe37bd75a04a6311b86ad47e3e6ecbfd639889237'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-19
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 41
  is: '0xe37bd75a04a6311b86ad47e3e6ecbfd639889237'
  says: 'that staker has GEM NFT 41 staked'
  for:
  - notes
- id: code-20
  code: '0xec0b68626f7f4b4ac4c9cae6def857949be12a2d'
  is: delegation
  says: 'one of the 20 stakers with code has a delegation'
  for:
  - notes
- id: stake-20
  call: '0x872b77628616c066b9506f23dfdb93bd1ba7f95f'
  fn: 'stakedTokenInfo(uint256)(address)'
  args:
  - 54
  is: '0xec0b68626f7f4b4ac4c9cae6def857949be12a2d'
  says: 'that staker has GEM NFT 54 staked'
  for:
  - notes
- id: head-code
  code: '0x19d69924b545feb6b50096addf540c5618663291'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29fd6-ddf4-749b-9ec1-29aacddc4e9c, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addressVerify (2882) gates unstakeBatch; a staker with code is refused, one without passes; pool holds 1,128 GEM NFTs; 20 coded stakers each read; UUPS upgrade is the owner's alone (3347)"
  claims: "07cb8c23a828cea6ffac47466c6f99733dfe872cd09b6e29a1242c73021db374"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "b5debabf8f0a95b899949d790e5c758e139711e23850c6953717eb04d8c11389"
related: []
---

## What happens

This pool holds the GEM NFTs that users stake and releases them only when the staker itself calls. That call refuses an account that has code. A staker whose account moves to code can't leave until the contract is upgraded. 20 stakers already have code.

## Evidence

- [unstakeBatch](https://etherscan.io/address/0x97a268d4db491e4189c63974193d2578c16eb55a#code) refuses a caller that has code. claimRewards, which pays the staking rewards, refuses it too.
- [A staker](https://etherscan.io/address/0x19d69924b545feb6b50096addf540c5618663291) with GEM NFTs staked already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x97a268d4. unstakeBatch and claimRewards carry addressVerify, which reads the caller's code size; unstakeBatch returns a token only to its recorded staker. The owner, 0xf9d38742 (no code, has sent transactions), can replace the code: the proxy upgrades itself, and only its owner may. Only that would let an account with code out in place; nothing obliges it to. The owner's sendAvailableRewards moves tokens by an ERC-20 transfer, which the GEM collection, a proxy running 0x8c3693a4, does not have.

At the block, 116 accounts have 1,128 GEM NFTs staked; 20 of them have code, all of it EIP-7702 delegations, with 280 NFTs. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 20 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0xf7ca6595, which has no code, can leave, and is refused once it has one byte of code. 0x19d69924 is refused as it is.
- Every token id from 0 to 2,500 was read with stakedTokenInfo at the block: 1,128 are staked, as many as the pool holds. Each staker's code was read at the block; each staker with code has a check.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4649: checked; every token read again (1,128 staked by 116 accounts, 20 with code), and the owner that can upgrade read at the block.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 116 accounts; at 26,699,774, 20 have EIP-7702 delegations: 0x19d69924b545feb6b50096addf540c5618663291, 0x2f1308d54056c398a5ce402e4f0792537c987262, 0x2f21f94e1e57543f4663b722b6b1bed97c576bd4, 0x42e9dc3fe3e5ff7083c91c3e66ed2fe2236bb033, 0x43dd07175e88bb9b7678c79f6b01f4eb26f3f145, 0x46643ae92dd69a9660ce344bfa76df2ee81132dc, 0x4a84e7b41268cea744c0f4bb48f042ef6f12686b, 0x4fcf7652e1c1c7798c57f9062ea6b4007b14453f, 0x6e37d79b4744dd82261cfb7b4ccf77fe513be06f, 0x75915ed9b08e0345cdf47750040dc49605614b1d, 0x79f3f9bc308eb79d00c068bbb1c7bb268fa6d037, 0x8032f2015c7c9d14c42a9bc6ed791658fb1571fb, 0x8b2abf9618cb3899b8459de211eadf53598245ad, 0x9b6124f1dcf8e6c9cc317b6b4d26d67cf058eec3, 0xa0437e79ef15a99b92f6f473ace121f363bfb1db, 0xc6198327cc9a022f7fcb7788c0ed7df9dafa7afe, 0xc886db8b8cd260f5ee38ba3d8f8e9324ee27ea33, 0xca7adb37f8292a4adb196f1a0ccab648ff83ef56, 0xe37bd75a04a6311b86ad47e3e6ecbfd639889237, 0xec0b68626f7f4b4ac4c9cae6def857949be12a2d.
