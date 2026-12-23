---
id: acrocalypse-f472bfd5-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot unstake their Acrocalypse NFTs'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the staker can unstake, and that call refuses an account with code; 45 stakers have code. The owner can unstake.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad"
  name: "Acrocalypse"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad#code
  proxy_of: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb945a518d3b2ef8a1ad7d5d3bbe646c48075f4a8"
value:
  usd: 385
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Let a staker with code unstake, by an upgrade or by unstakeAdmin; a delegated staker can clear its delegation first.'
evidence_level: onchain
checks:
- id: impl
  storage: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b40e270c98d2f3d966a03da5f56c034303645fa0'
  says: the proxy runs the code at 0xb40e270c
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: contracts/Acrocalypse.sol
  line: 112
  has: require(!_isContract(_msgSender()), "Contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: '@openzeppelin/contracts-upgradeable/utils/AddressUpgradeable.sol'
  line: 41
  has: return account.code.length > 0;
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-claimandunstake
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: contracts/Acrocalypse.sol
  lines:
  - 245
  - 245
  has: callerIsUser
  says: claimAndUnstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: contracts/Acrocalypse.sol
  line: 316
  has: delete stakedTokens[tokenIds[i]];
  says: unstaking clears the token's stake record
  for:
  - what
  - notes
- id: plain-stake
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  data: '0xc0788555000000000000000000000000000000000000000000000000000000000000000a'
  is: '0x0000000000000000000000002f4aaebffef8f7130c31c64d3469ab83b70bac15000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000034e8b88cee2d40000000000000000000000000000000000000000000000000002017a67f73174000000000000000000000000000000000000000000000000000000000000664836a70000000000000000000000000000000000000000000000000000000066bedda70000000000000000000000000000000000000000000000000000000000000000'
  says: 0x2f4aaebf has Acrocalypse NFT 10 staked
  for:
  - notes
- id: plain
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  data: '0xaadfb4da00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a'
  from: '0x2f4aaebffef8f7130c31c64d3469ab83b70bac15'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  data: '0xaadfb4da00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a'
  from: '0x2f4aaebffef8f7130c31c64d3469ab83b70bac15'
  override:
    '0x2f4aaebffef8f7130c31c64d3469ab83b70bac15':
      code: '0x00'
  reverts_with: Contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: origin
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: contracts/Acrocalypse.sol
  line: 114
  has: require(_msgSender() == tx.origin, "Proxy contract not allowed");
  says: the same check also requires the caller to be the transaction's origin
  for:
  - notes
- id: total
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'getTotalStakedCounters()(uint256,uint256,uint256,uint256)'
  is:
  - 3257
  - 319
  - 0
  - 2938
  says: 3,257 Acrocalypse NFTs are staked, 319 in pool 1 and 2,938 in pool 3
  for:
  - what
  - notes
- id: soft
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: contracts/Acrocalypse.sol
  line: 526
  has: require(sToken.owner == address(0), "Token staked");
  says: a staked token stays with its owner and can't be transferred
  for:
  - what
  - notes
- id: admin-unstake
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: contracts/Acrocalypse.sol
  line: 253
  has: function unstakeAdmin(uint256[] calldata tokenIds) external onlyOwner {
  says: the owner can end any stake
  for:
  - justification
  - action
  - notes
- id: owner
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'owner()(address)'
  is: '0x3fa9751387901323d58547cc6079388081a495e4'
  says: the collection's owner is 0x3fa97513
  for:
  - notes
- id: owner-live
  nonce: '0x3fa9751387901323d58547cc6079388081a495e4'
  min: 1
  says: that owner is an account that has sent transactions
  for:
  - notes
- id: owner-plain
  code: '0x3fa9751387901323d58547cc6079388081a495e4'
  is: empty
  says: that owner has no code
  for:
  - notes
- id: proxyadmin-owner
  call: '0xb945a518d3b2ef8a1ad7d5d3bbe646c48075f4a8'
  fn: 'owner()(address)'
  is: '0x3fa9751387901323d58547cc6079388081a495e4'
  says: the same account owns the proxy's admin contract
  for:
  - notes
- id: proceeds
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: contracts/Acrocalypse.sol
  line: 507
  has: AddressUpgradeable.sendValue(payable(owner()), (address(this).balance * percentWithdrawl) / 100);
  says: the ETH the collection holds goes only to its owner
  for:
  - whose
  - notes
- id: their-code
  code: '0x9e456247026ac3a6f38b4885e6a593089732861d'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  data: '0xc07885550000000000000000000000000000000000000000000000000000000000000061'
  is: '0x0000000000000000000000009e456247026ac3a6f38b4885e6a593089732861d000000000000000000000000000000000000000000000000000000000000006100000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000034e8b88cee2d40000000000000000000000000000000000000000000000000002017a67f73174000000000000000000000000000000000000000000000000000000000000653dc3830000000000000000000000000000000000000000000000000000000065b46a8300000000000000000000000000000000000000000000000000000000667795c7'
  says: 0x9e456247 has Acrocalypse NFT 97 staked
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  data: '0xaadfb4da000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000061'
  from: '0x9e456247026ac3a6f38b4885e6a593089732861d'
  reverts_with: Contract not allowed
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  data: '0xaadfb4da000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000061'
  from: '0x9e456247026ac3a6f38b4885e6a593089732861d'
  override:
    '0x9e456247026ac3a6f38b4885e6a593089732861d':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: code-2
  code: '0x02cb436fbbef14788edf2bf8098946ed3fbba3db'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-2
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 8158
  is: '0x02cb436fbbef14788edf2bf8098946ed3fbba3db'
  says: 'that staker has Acrocalypse NFT 8158 staked'
  for:
  - notes
- id: code-3
  code: '0x084d0997ed171bd34d99706a7d8fd5324273ae33'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-3
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 6146
  is: '0x084d0997ed171bd34d99706a7d8fd5324273ae33'
  says: 'that staker has Acrocalypse NFT 6146 staked'
  for:
  - notes
- id: code-4
  code: '0x10c22019362894625f891405999d34dd622c8639'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-4
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 4835
  is: '0x10c22019362894625f891405999d34dd622c8639'
  says: 'that staker has Acrocalypse NFT 4835 staked'
  for:
  - notes
- id: code-5
  code: '0x16402153c2364bc4c1a9a9266877084d8b46261f'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-5
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 2242
  is: '0x16402153c2364bc4c1a9a9266877084d8b46261f'
  says: 'that staker has Acrocalypse NFT 2242 staked'
  for:
  - notes
- id: code-6
  code: '0x167ade962cb60346d2525e6a724b3c8e52e73c34'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-6
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 632
  is: '0x167ade962cb60346d2525e6a724b3c8e52e73c34'
  says: 'that staker has Acrocalypse NFT 632 staked'
  for:
  - notes
- id: code-7
  code: '0x217cc6677842ced779099618b40ead371e9c380f'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-7
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 2485
  is: '0x217cc6677842ced779099618b40ead371e9c380f'
  says: 'that staker has Acrocalypse NFT 2485 staked'
  for:
  - notes
- id: code-8
  code: '0x21de8a15ba7255adffc56daabdcc946b7bba64b6'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-8
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 3422
  is: '0x21de8a15ba7255adffc56daabdcc946b7bba64b6'
  says: 'that staker has Acrocalypse NFT 3422 staked'
  for:
  - notes
- id: code-9
  code: '0x2400044b4e3629429e6f54c8bb0d7c40a0f3bab1'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-9
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 1246
  is: '0x2400044b4e3629429e6f54c8bb0d7c40a0f3bab1'
  says: 'that staker has Acrocalypse NFT 1246 staked'
  for:
  - notes
- id: code-10
  code: '0x2f175de7361b988ece18b4cd4fa43f4bf4d0e170'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-10
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 2994
  is: '0x2f175de7361b988ece18b4cd4fa43f4bf4d0e170'
  says: 'that staker has Acrocalypse NFT 2994 staked'
  for:
  - notes
- id: code-11
  code: '0x300736a2c7eacac5524930aff74779ecb2c775ed'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-11
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 2518
  is: '0x300736a2c7eacac5524930aff74779ecb2c775ed'
  says: 'that staker has Acrocalypse NFT 2518 staked'
  for:
  - notes
- id: code-12
  code: '0x34fdbe18cbe203230a4eebb9530338ed592e27ee'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-12
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 500
  is: '0x34fdbe18cbe203230a4eebb9530338ed592e27ee'
  says: 'that staker has Acrocalypse NFT 500 staked'
  for:
  - notes
- id: code-13
  code: '0x38eb5b166f5f3e1b2c90b9463edadc77a0247afd'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-13
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 5627
  is: '0x38eb5b166f5f3e1b2c90b9463edadc77a0247afd'
  says: 'that staker has Acrocalypse NFT 5627 staked'
  for:
  - notes
- id: code-14
  code: '0x49b31c82b16bfd78644af1eab2999026f2836827'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-14
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 4666
  is: '0x49b31c82b16bfd78644af1eab2999026f2836827'
  says: 'that staker has Acrocalypse NFT 4666 staked'
  for:
  - notes
- id: code-15
  code: '0x4d42d679cc113ff293f96e1b820209c661ee32e6'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-15
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 8286
  is: '0x4d42d679cc113ff293f96e1b820209c661ee32e6'
  says: 'that staker has Acrocalypse NFT 8286 staked'
  for:
  - notes
- id: code-16
  code: '0x51867bb682047166032c990d75f49389168c73a2'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-16
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 1133
  is: '0x51867bb682047166032c990d75f49389168c73a2'
  says: 'that staker has Acrocalypse NFT 1133 staked'
  for:
  - notes
- id: code-17
  code: '0x5c498e9ee93e055549da7880efbf6af15319e118'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-17
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 3834
  is: '0x5c498e9ee93e055549da7880efbf6af15319e118'
  says: 'that staker has Acrocalypse NFT 3834 staked'
  for:
  - notes
- id: code-18
  code: '0x5d080b5d2718bd65678c9582519eb876c3042511'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-18
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 183
  is: '0x5d080b5d2718bd65678c9582519eb876c3042511'
  says: 'that staker has Acrocalypse NFT 183 staked'
  for:
  - notes
- id: code-19
  code: '0x5d2fef1a1ebcef4a2c2a3dece5ddc31002bef578'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-19
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 9641
  is: '0x5d2fef1a1ebcef4a2c2a3dece5ddc31002bef578'
  says: 'that staker has Acrocalypse NFT 9641 staked'
  for:
  - notes
- id: code-20
  code: '0x6186290b28d511bff971631c916244a9fc539cfe'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-20
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 860
  is: '0x6186290b28d511bff971631c916244a9fc539cfe'
  says: 'that staker has Acrocalypse NFT 860 staked'
  for:
  - notes
- id: code-21
  code: '0x6fb4eea73ecb50d1d7a060c957967d0a7d379a66'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-21
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 7638
  is: '0x6fb4eea73ecb50d1d7a060c957967d0a7d379a66'
  says: 'that staker has Acrocalypse NFT 7638 staked'
  for:
  - notes
- id: code-22
  code: '0x7672bd7b3212cc78966ae32e918c1e58443176bb'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-22
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 9883
  is: '0x7672bd7b3212cc78966ae32e918c1e58443176bb'
  says: 'that staker has Acrocalypse NFT 9883 staked'
  for:
  - notes
- id: code-23
  code: '0x7c4f32d702c5327ac7a1bfb404fb27ce95ed6be3'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-23
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 8177
  is: '0x7c4f32d702c5327ac7a1bfb404fb27ce95ed6be3'
  says: 'that staker has Acrocalypse NFT 8177 staked'
  for:
  - notes
- id: code-24
  code: '0x92309dbfaa1555e4d674fee75a55ee2d97f2335e'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-24
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 424
  is: '0x92309dbfaa1555e4d674fee75a55ee2d97f2335e'
  says: 'that staker has Acrocalypse NFT 424 staked'
  for:
  - notes
- id: code-25
  code: '0xa1c6b7d556bb56408bb3991d29a5e574e10dfe48'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-25
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 7447
  is: '0xa1c6b7d556bb56408bb3991d29a5e574e10dfe48'
  says: 'that staker has Acrocalypse NFT 7447 staked'
  for:
  - notes
- id: code-26
  code: '0xa1f6e10205bd31c4d8ea4f2c036cd8d7a732385f'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-26
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 1916
  is: '0xa1f6e10205bd31c4d8ea4f2c036cd8d7a732385f'
  says: 'that staker has Acrocalypse NFT 1916 staked'
  for:
  - notes
- id: code-27
  code: '0xa651ab767dfd8beec267abc3b4e7f29a3300fb6a'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-27
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 10419
  is: '0xa651ab767dfd8beec267abc3b4e7f29a3300fb6a'
  says: 'that staker has Acrocalypse NFT 10419 staked'
  for:
  - notes
- id: code-28
  code: '0xa710f6dae6f69c7ab03dc3f8693b7d968e75e46b'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-28
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 3837
  is: '0xa710f6dae6f69c7ab03dc3f8693b7d968e75e46b'
  says: 'that staker has Acrocalypse NFT 3837 staked'
  for:
  - notes
- id: code-29
  code: '0xa98e77cd70408e00015492eb19f491c6bb12ed06'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-29
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 3118
  is: '0xa98e77cd70408e00015492eb19f491c6bb12ed06'
  says: 'that staker has Acrocalypse NFT 3118 staked'
  for:
  - notes
- id: code-30
  code: '0xbc5bf5f518f009f65a913db3d67e8c90b5e443e3'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-30
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 3547
  is: '0xbc5bf5f518f009f65a913db3d67e8c90b5e443e3'
  says: 'that staker has Acrocalypse NFT 3547 staked'
  for:
  - notes
- id: code-31
  code: '0xc0ac56cf556b41da25354cc0199200bf36f79ccc'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-31
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 1044
  is: '0xc0ac56cf556b41da25354cc0199200bf36f79ccc'
  says: 'that staker has Acrocalypse NFT 1044 staked'
  for:
  - notes
- id: code-32
  code: '0xc3d464d634c13414781ba4346a1792ddfcf2bbe3'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-32
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 6708
  is: '0xc3d464d634c13414781ba4346a1792ddfcf2bbe3'
  says: 'that staker has Acrocalypse NFT 6708 staked'
  for:
  - notes
- id: code-33
  code: '0xc7f3dbfbe78d1dd179b148f81636e0815413d2f1'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-33
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 411
  is: '0xc7f3dbfbe78d1dd179b148f81636e0815413d2f1'
  says: 'that staker has Acrocalypse NFT 411 staked'
  for:
  - notes
- id: code-34
  code: '0xc8d351472379e6a991595000af793529357330dc'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-34
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 1903
  is: '0xc8d351472379e6a991595000af793529357330dc'
  says: 'that staker has Acrocalypse NFT 1903 staked'
  for:
  - notes
- id: code-35
  code: '0xcd743a8005ae61d7a7902a41f99a03c356ab2e07'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-35
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 6983
  is: '0xcd743a8005ae61d7a7902a41f99a03c356ab2e07'
  says: 'that staker has Acrocalypse NFT 6983 staked'
  for:
  - notes
- id: code-36
  code: '0xcdc7b472e4cd7d8ca1d2470ab665a9be1c2bb24b'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-36
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 2584
  is: '0xcdc7b472e4cd7d8ca1d2470ab665a9be1c2bb24b'
  says: 'that staker has Acrocalypse NFT 2584 staked'
  for:
  - notes
- id: code-37
  code: '0xd4a08cf067c83d1b2cc1d26831569b7850804be7'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-37
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 3052
  is: '0xd4a08cf067c83d1b2cc1d26831569b7850804be7'
  says: 'that staker has Acrocalypse NFT 3052 staked'
  for:
  - notes
- id: code-38
  code: '0xd6aac01503f0d12431a2c418048dfd09b57377b2'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-38
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 5207
  is: '0xd6aac01503f0d12431a2c418048dfd09b57377b2'
  says: 'that staker has Acrocalypse NFT 5207 staked'
  for:
  - notes
- id: code-39
  code: '0xdfb9131b0b8bf0addf74104695d222c9f5e663e1'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-39
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 781
  is: '0xdfb9131b0b8bf0addf74104695d222c9f5e663e1'
  says: 'that staker has Acrocalypse NFT 781 staked'
  for:
  - notes
- id: code-40
  code: '0xe4010ba7d3ff28de6854cf224dfa313b30f8b6a6'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-40
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 4000
  is: '0xe4010ba7d3ff28de6854cf224dfa313b30f8b6a6'
  says: 'that staker has Acrocalypse NFT 4000 staked'
  for:
  - notes
- id: code-41
  code: '0xe4471279812d283e9285c8c4a1fc1c42c64adaf6'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-41
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 173
  is: '0xe4471279812d283e9285c8c4a1fc1c42c64adaf6'
  says: 'that staker has Acrocalypse NFT 173 staked'
  for:
  - notes
- id: code-42
  code: '0xe820258224b08db68a38949f79342937ca4afd8c'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-42
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 1319
  is: '0xe820258224b08db68a38949f79342937ca4afd8c'
  says: 'that staker has Acrocalypse NFT 1319 staked'
  for:
  - notes
- id: code-43
  code: '0xfbc76261fd55cf91b81a97dbcc2b3f6118f2b935'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-43
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 17
  is: '0xfbc76261fd55cf91b81a97dbcc2b3f6118f2b935'
  says: 'that staker has Acrocalypse NFT 17 staked'
  for:
  - notes
- id: code-44
  code: '0xfdc2b224cc1fd65d6cdccdd896510a7d89af81c3'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-44
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 3505
  is: '0xfdc2b224cc1fd65d6cdccdd896510a7d89af81c3'
  says: 'that staker has Acrocalypse NFT 3505 staked'
  for:
  - notes
- id: code-45
  code: '0xfe6dd7d2bf641c0a7f6ddc64b6efa9dbbd6304f1'
  is: delegation
  says: 'one of the 45 stakers with code has a delegation'
  for:
  - notes
- id: stake-45
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: 'stakedTokens(uint256)(address)'
  args:
  - 9964
  is: '0xfe6dd7d2bf641c0a7f6ddc64b6efa9dbbd6304f1'
  says: 'that staker has Acrocalypse NFT 9964 staked'
  for:
  - notes
- id: head-code
  code: '0x9e456247026ac3a6f38b4885e6a593089732861d'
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
  note: "tools/verify_card.py, another model, from --prepare: callerIsUser (Acrocalypse.sol:112) gates claimAndUnstake (245); a staker with code is refused, one without passes; 45 coded stakers each read; owner's unstakeAdmin (253) remains"
  claims: "639be593dea0e7894ed35c97c0cc59a1c6a76d7970c0e549fe5a339598166773"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "2f47a7f93ca579a0f18ab4b51cc5729db59c2c9e8c9aa6ae82eee2fef4766a70"
related: []
---

## What happens

A staked Acrocalypse NFT stays in its owner's wallet but can't be transferred until it is unstaked. Only the staker can unstake, and that call refuses an account that has code. A staker whose account moves to code stays stuck until the owner ends its stake. 45 stakers already have code.

## Evidence

- [claimAndUnstake](https://etherscan.io/address/0xb40e270c98d2f3d966a03da5f56c034303645fa0#code) refuses a caller that has code. claim, which pays the staking rewards, refuses it too.
- [A staker](https://etherscan.io/address/0x9e456247026ac3a6f38b4885e6a593089732861d) with Acrocalypse NFTs staked already has code, a delegation. Its call to unstake one is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0xb40e270c. The proxy is the Acrocalypse collection itself: staking leaves a token with its owner and blocks its transfer. claimAndUnstake and claim carry callerIsUser, which reads the caller's code size (and requires the caller to be tx.origin, which a migrated account passes); only the recorded staker can end its own stake with them. The owner, 0x3fa97513 (no code, has sent transactions), can end any stake with unstakeAdmin, and the same account owns the proxy's admin contract, so it can also replace the code; nothing obliges it to. The ETH the collection holds is sale proceeds that only the owner can withdraw.

At the block, 429 accounts have 3,257 Acrocalypse NFTs staked; 45 of them have code, all of it EIP-7702 delegations, with 453 NFTs. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 45 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0x2f4aaebf, which has no code, can leave, and is refused once it has one byte of code. 0x9e456247 is refused as it is.
- Every token id from 0 to maxSupply (10,420) was read with stakedTokens at the block: 3,257 are staked, the contract's own count. Each staker's code was read at the block; each staker with code has a check.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4649: checked; every token read again: 3,257 staked by 429 accounts, 45 with code (filed as 3,221, 423 and 44); the ETH held is the owner's sale proceeds.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
