---
id: gsale-67cc3a0e-sale-permit-signer
format: 2
title: Forged Sonar permit lets any wallet bid in the GSale auction
status: confirmed
severity: LOW
justification: A forged permit only admits a bid the attacker pays for; the auction is not open, and the admins can open it.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-17
block: 26647000
contract:
  address: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  name: "GSale"
  project: echo-xyz
  label:
  code: verified
  code_url: https://etherscan.io/address/0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x17156a9d8388a3b158d57b29912380336324947c"
value:
  usd: 9
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the auction closed or verify purchase permits with a post-quantum scheme before opening it.
evidence_level: source
checks:
- id: recover
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: src/GSale.sol
  line: 646
  has: address recoveredSigner = PurchasePermitV2Lib.recoverSigner(permit, signature);
  says: the permit's signer is recovered from its signature
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: src/GSale.sol
  lines:
  - 647
  - 649
  has: if (!hasRole(PURCHASE_PERMIT_SIGNER_ROLE, recoveredSigner)) {
  says: the bid reverts unless the recovered address holds the permit signer role
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: lib/sales/permits/PurchasePermitV2.sol
  line: 32
  has: return ECDSA.recover(digest(permit), signature);
  says: the recovery is plain ECDSA, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: gate
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: src/GSale.sol
  line: 561
  has: _validatePurchasePermit(purchasePermit, purchasePermitSignature);
  says: _processBid validates the permit before anything else
  for:
  - evidence-1
  - what
- id: bid-permit
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: src/GSale.sol
  lines:
  - 494
  - 502
  has: uint256 amountDelta = _processBid(token, bid, purchasePermit, purchasePermitSignature);
  says: replaceBidWithPermit requires Auction and calls _processBid with the permit and its signature
  for:
  - evidence-1
  - what
- id: bid-approval
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: src/GSale.sol
  lines:
  - 540
  - 546
  has: uint256 amountDelta = _processBid(token, bid, purchasePermit, purchasePermitSignature);
  says: replaceBidWithApproval requires Auction and calls _processBid with the permit and its signature
  for:
  - evidence-1
  - what
- id: sender
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: src/GSale.sol
  line: 642
  has: if (permit.wallet != msg.sender) {
  says: the caller must be the wallet named in the permit
  for:
  - what
  - evidence-1
- id: grant
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin can grant it to a new account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 135
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin can revoke it from the old account
  for:
  - action
- id: roleadmin
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - "0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the permit signer role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - "0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386"
  - 0
  is: "0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c"
  says: 0x9a19…e24c holds the permit signer role
  for:
  - what
  - evidence-1
  - evidence-3
  - justification
- id: signer-count
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - "0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386"
  is: 1
  says: one account holds the permit signer role
  for:
  - notes
  - evidence-3
- id: signer-nocode
  code: "0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c"
  is: empty
  says: the signer account has no code at the block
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
- id: admin-a
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - 0
  is: "0x17156a9d8388a3b158d57b29912380336324947c"
  says: 0x17156a9d holds DEFAULT_ADMIN_ROLE
  for:
  - admin
  - action
  - evidence-2
  - evidence-3
  - justification
- id: admin-a-nocode
  code: "0x17156a9d8388a3b158d57b29912380336324947c"
  is: empty
  says: that admin account has no code
  for:
  - action
  - evidence-2
- id: admin-a-nonce
  nonce: "0x17156a9d8388a3b158d57b29912380336324947c"
  is: 136
  says: that admin has sent 136 transactions
  for:
  - notes
- id: admin-b
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - 1
  is: "0xd677dccd1e117fd9f1f247fa2b8f94420af970d0"
  says: 0xd677dccd holds DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
- id: admin-count
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: 2
  says: two accounts hold DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
- id: admin-b-safe
  call: "0xd677dccd1e117fd9f1f247fa2b8f94420af970d0"
  fn: getThreshold()(uint256)
  is: 3
  says: the second admin is a Safe with a threshold of 3
  for:
  - evidence-2
- id: manager-count
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - "0x988301af8238f779281a300de031815cd01b48e9f1ae47a0f91ed6584213624a"
  is: 2
  says: two accounts hold SALE_MANAGER_ROLE
  for:
  - notes
- id: manager-b
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - "0x988301af8238f779281a300de031815cd01b48e9f1ae47a0f91ed6584213624a"
  - 1
  is: "0xf694b9bad559cf1d2b3419abf454b1f16b91db5d"
  says: 0xf694b9ba holds SALE_MANAGER_ROLE
  for:
  - action
  - notes
- id: stage
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  fn: stage()(uint8)
  is: 0
  says: the sale is in PreOpen at the block
  for:
  - what
  - evidence-2
  - notes
- id: committers
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  fn: numCommitters()(uint256)
  is: 0
  says: nobody has bid
  for:
  - what
  - evidence-2
- id: paused
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - notes
- id: close-time
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  fn: closeAuctionAtTimestamp()(uint64)
  is: 1766242800
  says: the automatic closing time is 2025-12-20, in the past
  for:
  - notes
- id: open
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: src/GSale.sol
  line: 424
  has: function openAuction() external onlyRole(SALE_MANAGER_ROLE) onlyStage(Stage.PreOpen) {
  says: a sale manager can open the auction
  for:
  - action
  - notes
- id: set-close
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: src/GSale.sol
  line: 913
  has: function setCloseAuctionAtTimestamp(uint64 timestamp) external onlyRole(SALE_MANAGER_ROLE) {
  says: a sale manager can move the close time at any stage
  for:
  - action
  - notes
- id: unsafe-src
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: src/GSale.sol
  line: 946
  has: function unsafeSetStage(Stage newStage) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the default admin can set any stage
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reopen-ok
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  data: '0xa206dcd80000000000000000000000000000000000000000000000000000000000000001'
  from: "0x17156a9d8388a3b158d57b29912380336324947c"
  is: 0x
  says: the admin 0x17156a9d can move the sale to Auction, opening bids, at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reopen-other
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  data: '0xa206dcd80000000000000000000000000000000000000000000000000000000000000001'
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: another address cannot set the stage
  for:
  - evidence-2
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  is: 9010320
  says: the sale holds 9.01032 USDC at the block
  for:
  - what
  - evidence-2
  - notes
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  is: 0
  says: the sale holds no USDT
  for:
  - what
  - notes
- id: team
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: src/GSale.sol
  line: 115
  has: '@custom:security-contact security@echo.xyz'
  says: the verified source names echo.xyz as its security contact
  for:
  - project
- id: forged-ok
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  data: "0xaffeb579000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000002201111111111111111111111111111111100000000000000000000000000000000acc533ba60424d58a6ffa86d5222b35f00000000000000000000000000000000000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004143e1683da07b652b2f0c4081ee8a5bd875c44cb4f688323da37ef6e6d07de1f60d3faf81e9b4cc4c4393b0f116a0d2391c5913fefafbbf9cc1c9e21636b757a81b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  override:
    "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x0000000000000000000000000000000000000000000000000000000000000100"
        "0xc7241ecf83f10681e49ad30df91a31cb9706ea0059f6dee51066ce72297706dc": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0xcb8911fb82c2d10f6cf1d31d1e521ad3f4e3f42615f6ba67c454a9a2fdb9b6a7": "0x00000000000000000000000000000000000000000000000000000000000f4240"
        "0x60347cd99f9fd24c8df212cde7859837e11ec72fcecc0ba4eb38e63afe986428": "0x00000000000000000000000000000000000000000000000000000000000f4240"
  is: "0x"
  says: with bids open and a test key given the signer role, a 1 USDC bid under a permit that key signed goes through
  for:
  - what
  - evidence-1
  - justification
- id: forged-real
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  data: "0xaffeb579000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000002201111111111111111111111111111111100000000000000000000000000000000acc533ba60424d58a6ffa86d5222b35f00000000000000000000000000000000000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004143e1683da07b652b2f0c4081ee8a5bd875c44cb4f688323da37ef6e6d07de1f60d3faf81e9b4cc4c4393b0f116a0d2391c5913fefafbbf9cc1c9e21636b757a81b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  override:
    "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x0000000000000000000000000000000000000000000000000000000000000100"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0xcb8911fb82c2d10f6cf1d31d1e521ad3f4e3f42615f6ba67c454a9a2fdb9b6a7": "0x00000000000000000000000000000000000000000000000000000000000f4240"
        "0x60347cd99f9fd24c8df212cde7859837e11ec72fcecc0ba4eb38e63afe986428": "0x00000000000000000000000000000000000000000000000000000000000f4240"
  reverts_with: "0xe74c68bb000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  says: the same bid reverts with UnauthorizedSigner while the role is held only by the real signer
  for:
  - what
  - evidence-1
- id: funding
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics:
  - "0x000000000000000000000000b7ea29c6a4160782832602568642d48764cf89ac"
  - "0x00000000000000000000000067cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  from: 24013477
  to: 24013477
  count: 1
  has: "0000000000000000000000000000000000000000000000000000000000989680"
  says: wallet 0xb7ea29c6 sent the sale 10 USDC by a plain transfer at block 24,013,477
  for:
  - whose
  - notes
- id: payout
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics:
  - "0x00000000000000000000000067cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  - "0x000000000000000000000000efb6fe5f140c9fcb9cea0ccd0ed1ad80086b8eae"
  from: 24014542
  to: 24014542
  count: 1
  has: "00000000000000000000000000000000000000000000000000000000000f19f0"
  says: the sale sent 0.98968 USDC to the proceeds receiver at block 24,014,542
  for:
  - notes
- id: payout-tx
  tx: "0x24e329ccc46dca73678e3005be888e2c8debf7d3f59f08ff936b1f0f35bd4c88"
  to: "0xd677dccd1e117fd9f1f247fa2b8f94420af970d0"
  ok: true
  says: the admin Safe sent the transaction that made that payment
  for:
  - notes
- id: funder-recover-fails
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  data: "0x61b0a56e000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000897c90000000000000000000000000b7ea29c6a4160782832602568642d48764cf89ac"
  from: "0xb7ea29c6a4160782832602568642d48764cf89ac"
  reverts_with: "0xe2517d3f000000000000000000000000b7ea29c6a4160782832602568642d48764cf89ac2aa03defc4745eebbd22078c7306cda39f6d5f5aadd7c4af0b22657ce99b6bdb"
  says: the sending wallet's own recoverTokens call for the 9.01032 USDC reverts for lack of the token recoverer role
  for:
  - whose
  - notes
- id: no-1271
  bytecode: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: cancel-src
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: src/GSale.sol
  line: 659
  has: function cancelBid() external onlyStage(Stage.Cancellation) onlyUnpaused {
  says: cancelBid takes no permit argument
  for:
  - notes
- id: refund-src
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: src/GSale.sol
  line: 817
  has: function claimRefund() external onlyStage(Stage.Done) onlyUnpaused {
  says: claimRefund takes no permit argument
  for:
  - notes
- id: withdraw-src
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: src/GSale.sol
  line: 896
  has: function withdraw() external onlyRole(DEFAULT_ADMIN_ROLE) onlyStage(Stage.Done) {
  says: withdraw takes no permit argument
  for:
  - notes
- id: funder-not-admin
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  fn: hasRole(bytes32,address)(bool)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - "0xb7ea29c6a4160782832602568642d48764cf89ac"
  is: false
  says: that wallet is not an admin of the sale
  for:
  - whose
- id: funder-not-manager
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  fn: hasRole(bytes32,address)(bool)
  args:
  - "0x988301af8238f779281a300de031815cd01b48e9f1ae47a0f91ed6584213624a"
  - "0xb7ea29c6a4160782832602568642d48764cf89ac"
  is: false
  says: that wallet is not a sale manager
  for:
  - whose
- id: funder-not-recoverer
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  fn: hasRole(bytes32,address)(bool)
  args:
  - "0x2aa03defc4745eebbd22078c7306cda39f6d5f5aadd7c4af0b22657ce99b6bdb"
  - "0xb7ea29c6a4160782832602568642d48764cf89ac"
  is: false
  says: that wallet does not hold the token recoverer role
  for:
  - whose
- id: funder-not-receiver
  call: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  fn: proceedsReceiver()(address)
  is: "0xefb6fe5f140c9fcb9cea0ccd0ed1ad80086b8eae"
  says: the proceeds receiver is another account
  for:
  - whose
  - notes
- id: recover-src
  source: "0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f"
  file: src/GSale.sol
  line: 1078
  has: function recoverTokens(IERC20 token, uint256 amount, address to) external onlyRole(TOKEN_RECOVERER_ROLE) {
  says: recoverTokens is restricted to the token recoverer role
  for:
  - notes
- id: signer-seen-tx
  tx: "0x1bdfc02bef18c81f44ac83a10b67babb6971cbd6708d41d97638021c2659a7b9"
  to: "0x4a120309140c49203f884bbae4907876d95191b7"
  ok: true
  says: a bid that carries a purchase permit signature succeeded on another Sonar sale at block 26,521,466
  for:
  - notes
- id: signer-seen-role
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - "0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386"
  - 0
  at: 26521466
  is: "0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c"
  says: the same signer held that sale's permit signer role at that bid
  for:
  - notes
- id: signer-seen-count
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - "0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386"
  at: 26521466
  is: 1
  says: it was the only holder, so that bid's permit signature is this key's
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: ECDSA.recover against the signer role (GSale.sol:646-649) gates both bids; forged-ok/forged-real simulate it; PreOpen stage read and reopen-ok shows the dormant path can open"
  claims: "e440ba20bb02c92b9bcf594e22a41c1bef7e0d971dd89d0b8e8fc50b13b02fa6"
related: [gsale-67cc3a0e-rotate-signer-before-migrating]
---

## What happens

GSale admits a bid only with a purchase permit whose ECDSA signature recovers to the holder of its signer role. A quantum attacker who recovers that key could sign permits that let any wallet bid past KYC and limits, paying its own USDC. The auction is not open and nobody has bid.

## Evidence

- [_validatePurchasePermit](https://etherscan.io/address/0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f#code) recovers the signer with ECDSA and requires the signer role; both bid functions call it.
- The [sale](https://etherscan.io/address/0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f) is in PreOpen with no bidder at block 26,647,000, holds 9.01032 USDC, and its admin can set any stage.
- The sole [permit signer](https://etherscan.io/address/0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c) has no code, and the admins can grant the role to another key.

## Reviewer notes

### Mechanism

replaceBidWithPermit (GSale.sol 494-502) and replaceBidWithApproval (540-546), the two bid functions, need the Auction stage and no pause, then call _processBid, which first calls _validatePurchasePermit (561). It checks the sale id, the expiry and that permit.wallet is the caller (642), recovers the signer with ECDSA.recover over the EIP-191 hash of the encoded permit (PurchasePermitV2.sol 32) and reverts unless the recovered address holds PURCHASE_PERMIT_SIGNER_ROLE (646-649). replaceBidWithApproval pulls the payment token from msg.sender, so a forged permit admits a bid the attacker pays for; refunds (claimRefund, 817), cancellation (cancelBid, 659) and withdrawal (withdraw, 896) take no permit argument. The role's admin is DEFAULT_ADMIN_ROLE, so grantRole and revokeRole (AccessControl.sol 120, 135) let an admin replace the signer address, which is still checked with ECDSA.recover (646-649); the contract is not upgradeable. One account holds the signer role (0x9a1964e0, no code, nonce 0; the source says Sonar issues permits). The same key held the signer role alone on another Sonar sale whose bid at block 26,521,466 carried its signature in calldata, so its public key is on chain. DEFAULT_ADMIN_ROLE is held by 0x17156a9d (no code, nonce 136) and the Safe 0xd677dccd (threshold 3). The stage is PreOpen, no committer exists and closeAuctionAtTimestamp (2025-12-20) is past; sale managers 0x17156a9d and 0xf694b9ba can open the auction (424) and move the close time (913), and unsafeSetStage (946) succeeds for 0x17156a9d at the block. The bid path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,647,000; value.usd is 9 for the 9.01032 USDC it holds; it holds no USDT.
- Forged permit, simulated at the block with state overrides (Auction stage, a test key in the signer role, the test wallet funded with 1 USDC): a bid under a permit the test key signed returns without error; with the role left as it is, the same call reverts with UnauthorizedSigner(test key).
- Whose: wallet 0xb7ea29c6, which holds no role in the sale and is not the proceeds receiver, sent 10 USDC by a plain transfer at block 24,013,477, before any bid; no committer records it, and the sending wallet's own recoverTokens call reverts for lack of the token recoverer role; a token recoverer can move it (1078). The admin Safe later sent 0.98968 USDC from the sale to the proceeds receiver, leaving 9.01032.
- Ruled out: an ERC-1271 path for a signer with code: the role check takes the ECDSA.recover result (646-649), and the code holds neither isValidSignature selector.
- Ruled out: a path closed for good: managers can open the auction and the admin can set the stage at the block.
- Ruled out: the ERC-20 permit inside replaceBidWithPermit: it is in a try/catch.

### History

- 2026-12-17: filed from discover task #3241 at block 26,647,000.
- 2026-12-17: confirmed for #3272 by parithosh:01a25a43-beea.
