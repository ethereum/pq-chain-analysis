---
id: megasale-b9b55c38-sale-permit-signer
format: 2
title: Forged Sonar permit lets any wallet bid in the MegaETH sale
status: confirmed
severity: LOW
justification: A forged permit only admits a bid the attacker pays for; the sale is in Done, and the admin can reopen it.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-17
block: 26647000
contract:
  address: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  name: "MegaSale"
  project: megaeth
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb9b55c3870c98ed1da1dd598e32a0fa28462e938#code
  proxy_of:
  copies: 3
  family: 24c0b9042f724009221d75c2542559ca
  upgradeable: "no"
  admin: "0xe46a884cff5653f9ebfc58eee431a036f95fac0d"
value:
  usd: 1
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the sale in Done or verify purchase permits with a post-quantum scheme before reopening bids.
evidence_level: source
checks:
- id: recover
  source: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  file: src/MegaSale.sol
  line: 456
  has: address recoveredSigner = PurchasePermitWithAllocationLib.recoverSigner(permit, signature);
  says: _validatePurchasePermit recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: recover-lib
  source: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  file: lib/sales/permits/PermitAllocation.sol
  line: 44
  has: return ECDSA.recover(digest(permit), signature);
  says: recoverSigner returns ECDSA.recover over the permit digest
  for:
  - evidence-1
  - what
- id: ecrecover
  source: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: match
  source: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  file: src/MegaSale.sol
  line: 457
  has: if (!hasRole(PURCHASE_PERMIT_SIGNER_ROLE, recoveredSigner)) {
  says: the recovered address must be a holder of the purchase permit signer role
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: bid-stage
  source: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  file: src/MegaSale.sol
  lines:
  - 358
  - 365
  has: ') external onlyStage(Stage.Auction) onlyUnpaused {'
  says: the signed bid requires the Auction stage and no pause
  for:
  - what
  - evidence-1
  - notes
- id: stage
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: stage()(uint8)
  is: 5
  says: the sale is in Done at the block
  for:
  - what
  - evidence-2
  - notes
- id: manual
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: manualStage()(uint8)
  is: 5
  says: the manual stage is Done
  for:
  - notes
- id: paused
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - notes
- id: deadline
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: closeAuctionAtTimestamp()(uint64)
  is: 1766628155
  says: the automatic closing deadline has passed
  for:
  - notes
- id: inactivity
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: auctionInactivityDuration()(uint64)
  is: 1800
  says: automatic closing after 1,800 seconds of inactivity is enabled
  for:
  - notes
- id: stage-setters
  source: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  file: src/MegaSale.sol
  lines:
  - 663
  - 676
  has: function setManualStage(Stage s) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin sets the stage and sale managers can move the closing time and inactivity window
  for:
  - what
  - evidence-2
  - action
  - justification
- id: stage-logic
  source: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  file: src/MegaSale.sol
  lines:
  - 290
  - 306
  has: block.timestamp >= lastBidTimestamp + auctionInactivityDuration
  says: stage() returns Closed while the deadline or inactivity window has passed
  for:
  - notes
- id: admin
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - 0
  is: "0xe46a884cff5653f9ebfc58eee431a036f95fac0d"
  says: 0xe46a…ac0d holds DEFAULT_ADMIN_ROLE
  for:
  - admin
  - action
  - evidence-2
  - justification
- id: admin-count
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: 3
  says: three addresses hold DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: admin-code
  code: "0xe46a884cff5653f9ebfc58eee431a036f95fac0d"
  is: empty
  says: the admin has no code
  for:
  - action
  - evidence-2
  - notes
- id: admin-nonce
  nonce: "0xe46a884cff5653f9ebfc58eee431a036f95fac0d"
  is: 111
  says: the admin has sent 111 transactions
  for:
  - notes
- id: admin-safe-a
  call: "0xcb264def50d166d4ae7cf60188ec0038819fb719"
  fn: getThreshold()(uint256)
  is: 4
  says: the second admin is a Safe with a threshold of 4
  for:
  - notes
- id: admin-safe-b
  call: "0x63e2e062abaeaea5bbf285e2c1683a945f3f7f2c"
  fn: getThreshold()(uint256)
  is: 2
  says: the third admin is a Safe with a threshold of 2
  for:
  - notes
- id: manager
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - "0x988301af8238f779281a300de031815cd01b48e9f1ae47a0f91ed6584213624a"
  - 0
  is: "0xe46a884cff5653f9ebfc58eee431a036f95fac0d"
  says: the same admin holds SALE_MANAGER_ROLE
  for:
  - action
  - evidence-2
  - notes
- id: signer
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - "0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386"
  - 0
  is: "0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c"
  says: 0x9a19…e24c holds the purchase permit signer role
  for:
  - what
  - evidence-1
  - evidence-3
  - justification
- id: signer-count
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - "0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386"
  is: 1
  says: one address holds the purchase permit signer role
  for:
  - notes
  - evidence-3
- id: signer-code
  code: "0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c"
  is: empty
  says: the signer has no code at the block
  for:
  - what
  - evidence-3
  - notes
- id: signer-nonce
  nonce: "0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c"
  is: 0
  says: the signer has sent no transaction
  for:
  - notes
- id: role-admin
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - "0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the signer role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant-source
  source: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  lines:
  - 120
  - 122
  has: _grantRole(role, account);
  says: a role's admin can grant it to a replacement signer
  for:
  - action
  - evidence-2
  - justification
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  is: 518000
  says: the sale holds 0.518 USDT at the block
  for:
  - what
  - evidence-2
  - notes
- id: withdrawn
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: withdrawn()(bool)
  is: true
  says: the proceeds were already withdrawn
  for:
  - notes
- id: team
  source: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  file: src/MegaSale.sol
  line: 15
  has: Public sale contract for the token offering by MegaETH
  says: the verified source names MegaETH as the token offering's issuer
  for:
  - project
- id: contact
  source: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  file: src/MegaSale.sol
  line: 72
  has: '@custom:security-contact security@echo.xyz'
  says: the verified source names echo.xyz as its security contact
  for:
  - notes
- id: forged-ok
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  data: "0xe1ab96b3000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510001111111111111111111111111111111100000000000000000000000000000000c3e73992d3d34c838709d5864221da4600000000000000000000000000000000000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000004168e1619e685251498c8750ef324a73365f76d770f47a56a20a3dbfc42f26955b6306877b1339ed99f6edec117051a1cc94831bbe2bc1788886affe6a843e07561b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  override:
    "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000000000000000000000000000000000000000000100"
        "0xc7241ecf83f10681e49ad30df91a31cb9706ea0059f6dee51066ce72297706dc": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0xdac17f958d2ee523a2206206994597c13d831ec7":
      stateDiff:
        "0xbc40fbf4394cd00f78fae9763b0c2c71b21ea442c42fdadc5b720537240ebac1": "0x00000000000000000000000000000000000000000000000000000000000f4240"
        "0x20847b5ccdfe2392d1aee3341d4984183e791a135aebd43d0150bd9379745e24": "0x00000000000000000000000000000000000000000000000000000000000f4240"
  is: "0x"
  says: with bids open and a test key given the signer role, a 1 USDT bid under a permit that key signed goes through
  for:
  - what
  - evidence-1
  - justification
- id: forged-real
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  data: "0xe1ab96b3000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510001111111111111111111111111111111100000000000000000000000000000000c3e73992d3d34c838709d5864221da4600000000000000000000000000000000000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000004168e1619e685251498c8750ef324a73365f76d770f47a56a20a3dbfc42f26955b6306877b1339ed99f6edec117051a1cc94831bbe2bc1788886affe6a843e07561b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  override:
    "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000000000000000000000000000000000000000000100"
    "0xdac17f958d2ee523a2206206994597c13d831ec7":
      stateDiff:
        "0xbc40fbf4394cd00f78fae9763b0c2c71b21ea442c42fdadc5b720537240ebac1": "0x00000000000000000000000000000000000000000000000000000000000f4240"
        "0x20847b5ccdfe2392d1aee3341d4984183e791a135aebd43d0150bd9379745e24": "0x00000000000000000000000000000000000000000000000000000000000f4240"
  reverts_with: "0xe74c68bb000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  says: the same bid reverts with UnauthorizedSigner while the role is held only by the real signer
  for:
  - what
  - evidence-1
- id: admin-b
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - 1
  is: "0xcb264def50d166d4ae7cf60188ec0038819fb719"
  says: the Safe 0xcb264def holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: admin-c
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - 2
  is: "0x63e2e062abaeaea5bbf285e2c1683a945f3f7f2c"
  says: the Safe 0x63e2e062 holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: reopen-ok
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  data: "0xb5d315480000000000000000000000000000000000000000000000000000000000000001"
  from: "0xe46a884cff5653f9ebfc58eee431a036f95fac0d"
  is: "0x"
  says: the admin 0xe46a884c can set the manual stage back to Auction at the block
  for:
  - action
  - evidence-2
  - justification
- id: reopen-other
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  data: "0xb5d315480000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: another address cannot set the stage
  for:
  - evidence-2
- id: active
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: totalActiveBidAmount()(uint64)
  is: 100000
  says: bids total 0.1 USDT
  for:
  - whose
  - notes
- id: allocated
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: totalAllocatedUSDT()(uint64)
  is: 50000
  says: 0.05 USDT of it was accepted
  for:
  - whose
  - notes
- id: refunded
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: totalRefundedAmount()(uint64)
  is: 0
  says: nothing has been refunded
  for:
  - whose
  - notes
- id: entities
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: numEntities()(uint256)
  is: 1
  says: one entity has bid
  for:
  - whose
  - notes
- id: refund-open
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: processRefunds(bytes16[],bool)()
  args:
  - ["0x4c320bc2a8c250b0839596729015f896"]
  - false
  from: "0x55c260cf57304263de24b6e376c15404d51fcaca"
  is: []
  says: the bidder can still take its unaccepted 0.05 USDT back at the block, with no permit
  for:
  - whose
  - notes
- id: bid-in
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics:
  - "0x00000000000000000000000055c260cf57304263de24b6e376c15404d51fcaca"
  - "0x000000000000000000000000b9b55c3870c98ed1da1dd598e32a0fa28462e938"
  from: 23872825
  to: 23872825
  count: 1
  has: "00000000000000000000000000000000000000000000000000000000000186a0"
  says: the bidder 0x55c260cf paid in 0.1 USDT at block 23,872,825
  for:
  - whose
  - notes
- id: bid-tx
  tx: "0xe1cd3c1e33ba26a9b7a58695d4ca940106dfdb26af3d7f4b2b41c688b1581ebc"
  to: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  ok: true
  says: that bid, which carries a purchase permit signature, succeeded
  for:
  - notes
- id: bid-signer
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - "0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386"
  - 0
  at: 23872825
  is: "0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c"
  says: the same signer held the role at that bid
  for:
  - notes
- id: bid-signer-count
  call: "0xb9b55c3870c98ed1da1dd598e32a0fa28462e938"
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - "0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386"
  at: 23872825
  is: 1
  says: it was the only holder, so the bid's permit signature is this key's
  for:
  - notes
- id: withdraw-out
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics:
  - "0x000000000000000000000000b9b55c3870c98ed1da1dd598e32a0fa28462e938"
  - "0x00000000000000000000000063e2e062abaeaea5bbf285e2c1683a945f3f7f2c"
  from: 23874803
  to: 23874803
  count: 1
  has: "000000000000000000000000000000000000000000000000000000000000c350"
  says: the accepted 0.05 USDT went to the proceeds Safe at block 23,874,803
  for:
  - whose
  - notes
- id: safe-in
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics:
  - "0x00000000000000000000000063e2e062abaeaea5bbf285e2c1683a945f3f7f2c"
  - "0x000000000000000000000000b9b55c3870c98ed1da1dd598e32a0fa28462e938"
  from: 23875151
  to: 23875151
  count: 1
  has: "0000000000000000000000000000000000000000000000000000000000002710"
  says: the proceeds Safe sent 0.01 USDT back in at block 23,875,151
  for:
  - whose
  - notes
- id: admin-out
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics:
  - "0x000000000000000000000000b9b55c3870c98ed1da1dd598e32a0fa28462e938"
  - "0x000000000000000000000000e46a884cff5653f9ebfc58eee431a036f95fac0d"
  from: 23875205
  to: 23875205
  count: 3
  says: three transfers went from the sale to the admin at block 23,875,205
  for:
  - whose
  - notes
- id: admin-in
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics:
  - "0x000000000000000000000000e46a884cff5653f9ebfc58eee431a036f95fac0d"
  - "0x000000000000000000000000b9b55c3870c98ed1da1dd598e32a0fa28462e938"
  from: 23888603
  to: 23888603
  count: 1
  has: "000000000000000000000000000000000000000000000000000000000007a120"
  says: the admin 0xe46a884c sent the sale 0.5 USDT at block 23,888,603
  for:
  - whose
  - notes
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovery via ECDSA.recover and role check (MegaSale.sol 456-457) settle it; forged-ok/forged-real simulate the forged bid; stage Done read and reopen-ok shows the path is dormant"
  claims: "913ce8b5f595a94fc99468e039c0fac6fee01da3e76ee1d0da30894382010309"
related: [megasale-b9b55c38-rotate-signer-before-migrating]
---

## What happens

MegaSale admits a bid only with a purchase permit whose ECDSA signature recovers to the holder of its signer role. A quantum attacker who recovers that key could sign permits that let any wallet bid past KYC and allocation limits, paying its own USDT. The sale is in Done and holds 0.518 USDT.

## Evidence

- [_validatePurchasePermit](https://etherscan.io/address/0xb9b55c3870c98ed1da1dd598e32a0fa28462e938#code) recovers the permit signer with ECDSA and requires the purchase permit signer role.
- At block 26,647,000 the [sale](https://etherscan.io/address/0xb9b55c3870c98ed1da1dd598e32a0fa28462e938) is in Done and holds 0.518 USDT; its admin can reopen the auction.
- The sole [permit signer](https://etherscan.io/address/0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c) has no code, and the admin can grant the role to another key.

## Reviewer notes

### Mechanism

_validatePurchasePermit (MegaSale.sol 440) checks the sale UUID, expiry and that permit.wallet is the caller, recovers the signer on line 456 (PermitAllocation.sol 44: ECDSA.recover; ecrecover at ECDSA.sol 148) and requires PURCHASE_PERMIT_SIGNER_ROLE on line 457; neither isValidSignature selector is in the code. replaceBidWithApproval (358-367, Auction stage, unpaused) pulls the USDT from msg.sender (365), so a forged permit admits a bid the attacker pays for. Refunds (processRefunds), cancellation and withdrawal use no permit. The stage and manualStage are Done (5). DEFAULT_ADMIN_ROLE is held by 0xe46a884c (no code, nonce 111, also a sale manager), the Safe 0xcb264def (threshold 4) and the Safe 0x63e2e062 (threshold 2). setManualStage (663) succeeds for 0xe46a884c at the block, and with setCloseAuctionAtTimestamp and setAuctionInactivityWindow (669-676) it reopens bids; grantRole (AccessControl.sol 120) replaces the signer, only with another ECDSA key; the contract is not upgradeable. The signer's bid at block 23,872,825 carried its permit signature in calldata, so its public key is on chain.

### Checks

- Header facts: this address alone, at block 26,647,000; 3 addresses run this code. value.usd is 1 for 0.518 USDT; no ETH.
- Forged permit, simulated at the block with state overrides (Auction stage, a test key in the signer role, the test wallet funded with 1 USDT): a bid under a permit the test key signed returns without error; with the role as it is, the same call reverts with UnauthorizedSigner(test key).
- Whose, mixed: one entity bid 0.1 USDT, 0.05 was accepted and withdrawn to the proceeds Safe, nothing was refunded, and the bidder can still reclaim its 0.05 USDT (processRefunds succeeds for it at the block). The other 0.468 USDT is the operator's: 0.01 from the proceeds Safe and 0.5 from the admin, less 0.042 the admin took out.
- Ruled out: a bid without a permit: replaceBidWithApproval is the only bid entry and validates the permit first.
- Ruled out: a path closed for good: the admin can set the stage at the block.
- Family: 3 addresses run this code. The newer MegaSale at 0xab02bf85 has its own card.

### History

- 2026-12-17: filed from discover task #3241 at block 26,647,000.
- 2026-12-17: confirmed for #3272 by parithosh:01a25a43-beea.
