---
id: habborooms-cd00c852-rotate-signer-before-migrating
format: 2
title: HabboRooms mint signers must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and both keys can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  name: HabboRooms
  code: verified
  code_url: https://etherscan.io/address/0xcd00c852c5f92469970070e18393f943d6fc522c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe3e7f66bf53603d65223caccd483291dbcc4fd1f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 97
impact: liveness
action: Transfer ownership and grant the minter role to new plain-address keys before either account takes real
  code.
evidence_level: source
checks:
- id: verify
  source: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  file: contracts/HabboRooms.sol
  lines:
  - 281
  - 284
  has: address signer = transactionHash.toEthSignedMessageHash().recover(signature);
  says: the mint signature is recovered with ECDSA from the eth-signed hash
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  file: contracts/HabboRooms.sol
  line: 283
  has: return owner() == signer || hasRole(MINTER_ROLE, signer);
  says: the recovered address must be the owner or a key holding the minter role
  for:
  - evidence-1
  - what
- id: mintfn
  source: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  file: contracts/HabboRooms.sol
  lines:
  - 173
  - 175
  has: if (!verifySignature(signature, getTransactionHash(msg.sender, listingId))) revert InvalidSignature();
  says: a mint is refused unless the signature over the caller and the listing id verifies
  for:
  - what
- id: hash
  source: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  file: contracts/HabboRooms.sol
  line: 278
  has: return keccak256(abi.encodePacked(address(this), to, listingId));
  says: the signed hash binds this contract, the caller and the listing id
  for:
  - what
- id: window
  source: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  file: contracts/HabboRooms.sol
  lines:
  - 186
  - 187
  has: if (block.timestamp > l.endTime) revert ListingHasFinished();
  says: a listing can be minted only inside its time window
  for:
  - evidence-2
  - what
- id: addlisting
  source: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  file: contracts/HabboRooms.sol
  lines:
  - 117
  - 127
  has: external onlyOwner returns (Listing memory l, uint listingId) {
  says: only the owner can add a listing
  for:
  - what
- id: addtime
  source: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  file: contracts/HabboRooms.sol
  line: 130
  has: if (block.timestamp >= endTime) revert EndTimeIsInThePast();
  says: a new listing's end time must still be in the future
  for:
  - what
- id: creategroup
  source: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  file: contracts/HabboRooms.sol
  line: 101
  has: ) external onlyOwner returns (ListingGroup memory lg) {
  says: only the owner can create a listing group
  for:
  - what
- id: ownermint
  source: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  file: contracts/HabboRooms.sol
  line: 205
  has: function ownerMint(uint quantity, address to, string calldata roomKey) external onlyOwner {
  says: the owner can also mint directly, without any signature
  for:
  - notes
- id: price
  source: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  file: contracts/HabboRooms.sol
  line: 191
  has: if (msg.value < currentPrice) revert InvalidEthAmount();
  says: the buyer pays the listing price in ETH
  for:
  - what
- id: withdraw
  source: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  file: contracts/HabboRooms.sol
  lines:
  - 209
  - 213
  has: '(bool success,) = payable(msg.sender).call{value: balance}("");'
  says: the owner withdraws the sale's ETH from the contract
  for:
  - notes
- id: transfer
  source: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 69
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand its role to a new address
  for:
  - action
  - justification
  - what
- id: grant
  source: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role admin can grant the minter role to a new key
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revoke
  source: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 159
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role admin can revoke the minter role
  for:
  - what
- id: ecgas
  source: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the precompile called with all remaining gas
  for:
  - what
- id: no1271
  selector: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 check to ask a signer with real code
  for:
  - evidence-1
- id: owner
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: owner()(address)
  is: '0xE3e7F66bF53603D65223CaCcd483291Dbcc4Fd1F'
  says: the owner key at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0xe3e7f66bf53603d65223caccd483291dbcc4fd1f'
  is: empty
  says: the owner is a plain address, not a contract
  for:
  - action
  - evidence-3
  - what
- id: ownernonce
  nonce: '0xe3e7f66bf53603d65223caccd483291dbcc4fd1f'
  min: 1
  says: the owner account has sent transactions, so its key is live
  for:
  - action
  - evidence-3
  - what
- id: minterrole
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1d1c83bc7130ac927ebea2c73bbe723ab2e3dfc0'
  is: true
  says: 0x1d1c83bc7130ac927ebea2c73bbe723ab2e3dfc0 holds the minter role at the block
  for:
  - evidence-3
- id: mintercode
  code: '0x1d1c83bc7130ac927ebea2c73bbe723ab2e3dfc0'
  is: empty
  says: the minter is a plain address, not a contract
  for:
  - evidence-3
- id: adminrole
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe7e325dcb6d36d42861faffc7b39a567c6d8d69b'
  is: true
  says: 0xe7e325dcb6d36d42861faffc7b39a567c6d8d69b holds the role that administers the minter role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: roleadmin
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin is the default admin role
  for:
  - evidence-3
  - what
- id: admincode
  code: '0xe7e325dcb6d36d42861faffc7b39a567c6d8d69b'
  is: empty
  says: the admin is a plain address, not a contract
  for:
  - action
  - evidence-3
- id: adminnonce
  nonce: '0xe7e325dcb6d36d42861faffc7b39a567c6d8d69b'
  min: 1
  says: the admin account has sent transactions, so its key is live
  for:
  - action
  - evidence-3
- id: listlen
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listingsLength()(uint256)
  is: '20'
  says: the contract has 20 listings
  for:
  - notes
- id: l0
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 0
  is:
  - genesis_regular_room_1
  - internal
  - '1670610642'
  - '1670956242'
  - '1000000000'
  - '1000000000'
  - '1'
  - '300'
  - '5'
  - true
  says: listing 0 is valid and its window ended on 2022-12-13
  for:
  - what
- id: l1
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 1
  is:
  - genesis_junior_suite_1
  - internal
  - '1671013800'
  - '1671015600'
  - '1000000000'
  - '1000000000'
  - '1'
  - '1'
  - '1'
  - true
  says: listing 1 is valid and its window ended on 2022-12-14
  for:
  - what
- id: l2
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 2
  is:
  - genesis_junior_suite_1
  - internal
  - '1671015600'
  - '1671017400'
  - '1000000000'
  - '1000000000'
  - '1'
  - '1'
  - '1'
  - true
  says: listing 2 is valid and its window ended on 2022-12-14
  for:
  - what
- id: l3
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 3
  is:
  - genesis_studio_room_1
  - internal
  - '1671017400'
  - '1671019200'
  - '1000000000'
  - '1000000000'
  - '1'
  - '1'
  - '1'
  - true
  says: listing 3 is valid and its window ended on 2022-12-14
  for:
  - what
- id: l4
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 4
  is:
  - genesis_studio_room_1
  - internal
  - '1671019200'
  - '1671021000'
  - '1000000000'
  - '1000000000'
  - '1'
  - '1'
  - '1'
  - true
  says: listing 4 is valid and its window ended on 2022-12-14
  for:
  - what
- id: l5
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 5
  is:
  - genesis_presidential_suite_1
  - genesis
  - '1671037200'
  - '1671039000'
  - '1250000000000000000'
  - '1250000000000000000'
  - '1'
  - '1'
  - '1'
  - true
  says: listing 5 is valid and its window ended on 2022-12-14
  for:
  - what
- id: l6
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 6
  is:
  - genesis_presidential_suite_1
  - genesis
  - '1671039000'
  - '1671040800'
  - '1250000000000000000'
  - '1250000000000000000'
  - '1'
  - '1'
  - '1'
  - true
  says: listing 6 is valid and its window ended on 2022-12-14
  for:
  - what
- id: l7
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 7
  is:
  - genesis_executive_suite_1
  - genesis
  - '1671040800'
  - '1671042600'
  - '500000000000000000'
  - '500000000000000000'
  - '1'
  - '1'
  - '1'
  - true
  says: listing 7 is valid and its window ended on 2022-12-14
  for:
  - what
- id: l8
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 8
  is:
  - genesis_executive_suite_1
  - genesis
  - '1671042600'
  - '1671044400'
  - '500000000000000000'
  - '500000000000000000'
  - '1'
  - '1'
  - '1'
  - true
  says: listing 8 is valid and its window ended on 2022-12-14
  for:
  - what
- id: l9
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 9
  is:
  - genesis_junior_suite_1
  - genesis
  - '1671044400'
  - '1671046200'
  - '350000000000000000'
  - '350000000000000000'
  - '1'
  - '1'
  - '1'
  - true
  says: listing 9 is valid and its window ended on 2022-12-14
  for:
  - what
- id: l10
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 10
  is:
  - genesis_junior_suite_1
  - genesis
  - '1671046200'
  - '1671048000'
  - '350000000000000000'
  - '350000000000000000'
  - '1'
  - '1'
  - '1'
  - true
  says: listing 10 is valid and its window ended on 2022-12-14
  for:
  - what
- id: l11
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 11
  is:
  - genesis_studio_room_1
  - genesis
  - '1671048000'
  - '1671049800'
  - '200000000000000000'
  - '200000000000000000'
  - '1'
  - '1'
  - '1'
  - true
  says: listing 11 is valid and its window ended on 2022-12-14
  for:
  - what
- id: l12
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 12
  is:
  - genesis_studio_room_1
  - genesis
  - '1671049800'
  - '1671051600'
  - '200000000000000000'
  - '200000000000000000'
  - '1'
  - '1'
  - '1'
  - true
  says: listing 12 is valid and its window ended on 2022-12-14
  for:
  - what
- id: l13
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 13
  is:
  - genesis_regular_room_1
  - genesis
  - '1671051600'
  - '1671053400'
  - '100000000000000000'
  - '100000000000000000'
  - '1'
  - '1'
  - '1'
  - true
  says: listing 13 is valid and its window ended on 2022-12-14
  for:
  - what
- id: l14
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 14
  is:
  - genesis_regular_room_1
  - genesis
  - '1671053400'
  - '1671055200'
  - '100000000000000000'
  - '100000000000000000'
  - '1'
  - '1'
  - '1'
  - true
  says: listing 14 is valid and its window ended on 2022-12-14
  for:
  - what
- id: l15
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 15
  is:
  - genesis_presidential_suite_1
  - genesis
  - '1671055200'
  - '1702591200'
  - '1250000000000000000'
  - '1250000000000000000'
  - '1'
  - '1000'
  - '1'
  - true
  says: listing 15 is valid and its window ended on 2023-12-14
  for:
  - what
- id: l16
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 16
  is:
  - genesis_executive_suite_1
  - genesis
  - '1671055200'
  - '1702591200'
  - '500000000000000000'
  - '500000000000000000'
  - '1'
  - '1000'
  - '2'
  - true
  says: listing 16 is valid and its window ended on 2023-12-14
  for:
  - what
- id: l17
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 17
  is:
  - genesis_junior_suite_1
  - genesis
  - '1671055200'
  - '1702591200'
  - '350000000000000000'
  - '350000000000000000'
  - '1'
  - '1000'
  - '2'
  - true
  says: listing 17 is valid and its window ended on 2023-12-14
  for:
  - what
- id: l18
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 18
  is:
  - genesis_studio_room_1
  - genesis
  - '1671055200'
  - '1702591200'
  - '200000000000000000'
  - '200000000000000000'
  - '1'
  - '1000'
  - '5'
  - true
  says: listing 18 is valid and its window ended on 2023-12-14
  for:
  - what
- id: l19
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listings(uint256)(string,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 19
  is:
  - genesis_regular_room_1
  - genesis
  - '1671055200'
  - '1702591200'
  - '100000000000000000'
  - '100000000000000000'
  - '1'
  - '1000'
  - '5'
  - true
  says: listing 19 is valid and its window ended on 2023-12-14
  for:
  - what
- id: group
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: listingGroups(string)(uint256,uint256,uint256,bool)
  args:
  - internal
  is:
  - '300'
  - '17'
  - '300'
  - true
  says: the internal listing group is still valid and has room left
  for:
  - notes
- id: supply
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  fn: totalSupply()(uint256)
  is: '1300'
  says: 1,300 rooms have been minted
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcd00c852c5f92469970070e18393f943d6fc522c'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: minttx
  tx: '0xb2a1430a0e19efcf87f02648b3b54e35c49ffafbae491187161ff274d443e2b2'
  to: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  ok: true
  says: a real mint of listing 0 succeeded in 2022
  for:
  - evidence-2
- id: replay
  call: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  data: '0x08dc9f420000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041694493d5d947eba106dbcd394f922a9d88f93972bd68f4ca612e226282b08ba44fed2086b89bfb9ff965496f0276e69a90b98f12d7e7c7fd7aeb892bff2db91f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe7e325dcb6d36d42861faffc7b39a567c6d8d69b'
  reverts_with: '0xeab4f2e9'
  says: the same mint at the block reverts with ListingHasFinished, so the signature still verifies and the window
    is what stops it
  for:
  - evidence-2
- id: deploycode
  code: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  at: 16148886
  is: empty
  says: the contract did not exist one block before the log, so the grant is its constructor's
  for:
  - evidence-3
- id: deploylog
  logs: '0xcd00c852c5f92469970070e18393f943d6fc522c'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 16148887
  to: 16148887
  count: 1
  has: 000000000000000000000000e7e325dcb6d36d42861faffc7b39a567c6d8d69b
  says: in the creation block the constructor granted the default admin role to 0xe7e325dcb6d36d42861faffc7b39a567c6d8d69b
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code, while an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cd00c852, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HabboRooms'' mint vouchers must recover to the owner or a holder of MINTER_ROLE, both stored
    and replaceable (transferOwnership, grantRole/revokeRole, called successfully by the live owner and role admin
    at the block), so a signer rotates before its account takes real code. Re-rated LOW to INFORMATIONAL (migration
    notice, PQ-17). Dormant, not closed: all 20 listings ended by 2023-12-14 but addListing from the owner returns
    a new listing and the internal group has 283 mints left. The owner''s unsigned ownerMint is not the paid mint;
    the card scopes the notice to vouchers. Refuter agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature compares the recovery with owner() and hasRole(MINTER_ROLE), both replaceable (transferOwnership, grantRole) by live accounts; listings ended but addListing from the owner works; no 1271"
  claims: "83c1dd57b4e9f8fcc61fd866870ffea6304c397498d18e3dcbe3d41bc957d741"
related: []
---

## What happens

HabboRooms mints room NFTs for ETH on a signature from the owner or a minter key. Both keys are stored and replaceable. A signer whose account takes real code is refused; an EIP-7702 delegation keeps working. All sales ended by 2023-12-14; the path is dormant and the owner can add another.

## Evidence

- [verifySignature](https://etherscan.io/address/0xcd00c852c5f92469970070e18393f943d6fc522c#code) recovers the signer and accepts only the owner or a key holding the minter role; it never asks the signer's account.
- [This 2022 mint](https://etherscan.io/tx/0xb2a1430a0e19efcf87f02648b3b54e35c49ffafbae491187161ff274d443e2b2) was accepted; the same call at the block reverts with ListingHasFinished.
- [The owner](https://etherscan.io/address/0xe3e7f66bf53603d65223caccd483291dbcc4fd1f#code) is a plain address; the minter 0x1d1c83bc7130ac927ebea2c73bbe723ab2e3dfc0 and the admin 0xe7e325dcb6d36d42861faffc7b39a567c6d8d69b that can grant the role are plain addresses too.

## Reviewer notes

### Mechanism

mint (HabboRooms.sol, lines 173-203) is a buyer's only way to get a room: line 175 checks verifySignature over keccak256(abi.encodePacked(address(this), msg.sender, listingId)) (line 278) before anything else. verifySignature (lines 281-284) recovers the signer with ECDSA.recover on the eth-signed hash and returns true only for owner() or a holder of MINTER_ROLE. At the block the owner is 0xE3e7F66bF53603D65223CaCcd483291Dbcc4Fd1F (plain address, nonce 394), 0x1d1c83bc7130ac927ebea2c73bbe723ab2e3dfc0 holds MINTER_ROLE (plain address, nonce 0), and the role's admin is DEFAULT_ADMIN_ROLE, held by 0xe7e325dcb6d36d42861faffc7b39a567c6d8d69b (plain address, nonce 262). transferOwnership (Ownable.sol line 69) and grantRole/revokeRole (AccessControl.sol lines 144, 159) replace both. After the signature, mint checks the listing, its group and the window (lines 176-187); all 20 listings ended by 2023-12-14, and the same call at the block reverts ListingHasFinished at line 187. addListing (lines 117-130) and createListingGroup (line 101) are onlyOwner, so the owner can open another sale.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 fallback: verifySignature compares the recovered address and never calls it, and the isValidSignature selector is absent from the runtime code.
- Ruled out: A break at activation with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 152), and the dossier lists no replay for this code.
- Ruled out: A signature another party already acted on: the mint signature is checked in the same transaction that uses it.
- Ruled out: A direct path for buyers: a buyer cannot mint without the signature; the owner can mint with ownerMint (line 205, onlyOwner), which is the owner's own act, not the buyers' signed path.
- Ruled out: Closed for good: all listings ended, but addListing and createListingGroup are onlyOwner and the owner is a plain address with nonce 394, so a live key can open a sale again; the card calls it dormant.
- Ruled out: An unused copy: 1,300 rooms are minted and the tool counts 97 transactions calling it in the 90 days to the block, so the row is about this address.
- Ruled out: Funds held: the contract's ETH balance is 0 and sale proceeds are withdrawn by the owner (lines 209-213), so the notice is about the sale's liveness.
- Ruled out: The old row rated it LOW; a key holder that must move its own account to real code is a migration notice, INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
