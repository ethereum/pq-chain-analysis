---
id: octrasale-24670a4b-sale-permit-signer
format: 2
title: Forged Sonar permit lets any wallet bid in the Octra sale
status: confirmed
severity: LOW
justification: A forged permit only admits a bid the attacker pays for; the auction is not open, and the admin can open it.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-17
block: 26647000
contract:
  address: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  name: "OctraSale"
  project: echo-xyz
  label:
  code: verified
  code_url: https://etherscan.io/address/0x24670a4b11ef163dc1c66df345065b579f9ec2be#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xffaba80e4b9851171925633655ed614fc842fb3f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the auction closed or verify purchase permits with a post-quantum scheme before opening it.
evidence_level: source
checks:
- id: recover
  source: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  file: src/OctraSale.sol
  line: 664
  has: address recoveredSigner = PurchasePermitV2Lib.recoverSigner(permit, signature);
  says: the permit's signer is recovered from its signature
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  file: src/OctraSale.sol
  lines:
  - 665
  - 667
  has: if (!hasRole(PURCHASE_PERMIT_SIGNER_ROLE, recoveredSigner)) {
  says: the bid reverts unless the recovered address holds the permit signer role
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  file: lib/sales/permits/PurchasePermitV2.sol
  line: 32
  has: return ECDSA.recover(digest(permit), signature);
  says: the recovery is plain ECDSA, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: gate
  source: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  file: src/OctraSale.sol
  line: 572
  has: _validatePurchasePermit(purchasePermit, purchasePermitSignature);
  says: _processBid validates the permit before anything else
  for:
  - evidence-1
  - what
- id: bid-permit
  source: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  file: src/OctraSale.sol
  lines:
  - 505
  - 513
  has: uint256 amountDelta = _processBid(token, bid, purchasePermit, purchasePermitSignature);
  says: replaceBidWithPermit requires Auction and calls _processBid with the permit and its signature
  for:
  - evidence-1
  - what
- id: bid-approval
  source: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  file: src/OctraSale.sol
  lines:
  - 551
  - 557
  has: uint256 amountDelta = _processBid(token, bid, purchasePermit, purchasePermitSignature);
  says: replaceBidWithApproval requires Auction and calls _processBid with the permit and its signature
  for:
  - evidence-1
  - what
- id: sender
  source: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  file: src/OctraSale.sol
  line: 660
  has: if (permit.wallet != msg.sender) {
  says: the caller must be the wallet named in the permit
  for:
  - what
  - evidence-1
- id: grant
  source: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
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
  source: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 135
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin can revoke it from the old account
  for:
  - action
- id: roleadmin
  call: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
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
  call: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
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
  call: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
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
- id: admin
  call: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - 0
  is: "0xffaba80e4b9851171925633655ed614fc842fb3f"
  says: 0xffab…b3f holds DEFAULT_ADMIN_ROLE
  for:
  - admin
  - action
  - evidence-2
  - evidence-3
  - justification
- id: admin-count
  call: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: 1
  says: one account holds DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
- id: admin-safe
  call: "0xffaba80e4b9851171925633655ed614fc842fb3f"
  fn: getThreshold()(uint256)
  is: 2
  says: the admin is a Safe with a threshold of 2
  for:
  - action
  - evidence-2
  - evidence-3
- id: manager-count
  call: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - "0x988301af8238f779281a300de031815cd01b48e9f1ae47a0f91ed6584213624a"
  is: 3
  says: three accounts hold SALE_MANAGER_ROLE
  for:
  - notes
  - evidence-2
- id: manager-a
  call: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - "0x988301af8238f779281a300de031815cd01b48e9f1ae47a0f91ed6584213624a"
  - 1
  is: "0x17156a9d8388a3b158d57b29912380336324947c"
  says: 0x17156a9d holds SALE_MANAGER_ROLE
  for:
  - action
  - notes
- id: manager-b
  call: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - "0x988301af8238f779281a300de031815cd01b48e9f1ae47a0f91ed6584213624a"
  - 2
  is: "0xf694b9bad559cf1d2b3419abf454b1f16b91db5d"
  says: 0xf694b9ba holds SALE_MANAGER_ROLE
  for:
  - action
  - notes
- id: stage
  call: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  fn: stage()(uint8)
  is: 0
  says: the sale is in PreOpen at the block
  for:
  - what
  - evidence-2
  - notes
- id: committers
  call: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  fn: numCommitters()(uint256)
  is: 0
  says: nobody has bid
  for:
  - what
  - evidence-2
- id: paused
  call: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - notes
- id: close-time
  call: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  fn: closeAuctionAtTimestamp()(uint64)
  is: 1768694400
  says: the automatic closing time is 2026-01-18, in the past
  for:
  - notes
- id: open
  source: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  file: src/OctraSale.sol
  line: 435
  has: function openAuction() external onlyRole(SALE_MANAGER_ROLE) onlyStage(Stage.PreOpen) {
  says: a sale manager can open the auction
  for:
  - action
  - notes
- id: set-close
  source: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  file: src/OctraSale.sol
  line: 931
  has: function setCloseAuctionAtTimestamp(uint64 timestamp) external onlyRole(SALE_MANAGER_ROLE) {
  says: a sale manager can move the close time at any stage
  for:
  - action
  - notes
- id: unsafe-src
  source: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  file: src/OctraSale.sol
  line: 973
  has: function unsafeSetStage(Stage newStage) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the default admin can set any stage
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reopen-ok
  call: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  data: '0xa206dcd80000000000000000000000000000000000000000000000000000000000000001'
  from: "0xffaba80e4b9851171925633655ed614fc842fb3f"
  is: 0x
  says: the admin Safe can move the sale to Auction, opening bids, at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reopen-other
  call: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  data: '0xa206dcd80000000000000000000000000000000000000000000000000000000000000001'
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: another address cannot set the stage
  for:
  - evidence-2
- id: usdc0
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  is: 0
  says: the sale holds no USDC
  for:
  - what
  - notes
- id: usdt0
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  is: 0
  says: the sale holds no USDT
  for:
  - what
  - notes
- id: team
  source: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  file: src/OctraSale.sol
  line: 116
  has: '@custom:security-contact security@echo.xyz'
  says: the verified source names echo.xyz as its security contact
  for:
  - project
- id: forged-ok
  call: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  data: "0xaffeb579000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000022011111111111111111111111111111111000000000000000000000000000000009603fac41ddd48d9b3170beb4c84db5400000000000000000000000000000000000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b536aa9ed250b70eb00db37145546590d973e82efd31e81ae3d772f81d2df9454eea2076409348fce493569e28a4fcb964a37510e15a3f8569f83658e7c4580c1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  override:
    "0x24670a4b11ef163dc1c66df345065b579f9ec2be":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x0000000000000000000000000000000000000000000000000000000000000100"
        "0xc7241ecf83f10681e49ad30df91a31cb9706ea0059f6dee51066ce72297706dc": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0xcb8911fb82c2d10f6cf1d31d1e521ad3f4e3f42615f6ba67c454a9a2fdb9b6a7": "0x00000000000000000000000000000000000000000000000000000000000f4240"
        "0xbcdac4396b5d8e690a0e67d546e9df2adb55e11b5b69f58dd1c416743439d39a": "0x00000000000000000000000000000000000000000000000000000000000f4240"
  is: "0x"
  says: with bids open and a test key given the signer role, a 1 USDC bid under a permit that key signed goes through
  for:
  - what
  - evidence-1
  - justification
- id: forged-real
  call: "0x24670a4b11ef163dc1c66df345065b579f9ec2be"
  data: "0xaffeb579000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000022011111111111111111111111111111111000000000000000000000000000000009603fac41ddd48d9b3170beb4c84db5400000000000000000000000000000000000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b536aa9ed250b70eb00db37145546590d973e82efd31e81ae3d772f81d2df9454eea2076409348fce493569e28a4fcb964a37510e15a3f8569f83658e7c4580c1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  override:
    "0x24670a4b11ef163dc1c66df345065b579f9ec2be":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x0000000000000000000000000000000000000000000000000000000000000100"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0xcb8911fb82c2d10f6cf1d31d1e521ad3f4e3f42615f6ba67c454a9a2fdb9b6a7": "0x00000000000000000000000000000000000000000000000000000000000f4240"
        "0xbcdac4396b5d8e690a0e67d546e9df2adb55e11b5b69f58dd1c416743439d39a": "0x00000000000000000000000000000000000000000000000000000000000f4240"
  reverts_with: "0xe74c68bb000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  says: the same bid reverts with UnauthorizedSigner while the role is held only by the real signer
  for:
  - what
  - evidence-1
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
  note: "tools/verify_card.py, another model, from --prepare: ECDSA.recover and role check (OctraSale.sol 664-667, PurchasePermitV2.sol 32) and forged-ok/forged-real settle it; stage PreOpen with reopen-ok shows the path dormant"
  claims: "be2259d4c04de0b28762bd35a0685f970b17880c131c4a588932f6dc1d08b382"
related: [octrasale-24670a4b-rotate-signer-before-migrating]
---

## What happens

OctraSale admits a bid only with a purchase permit whose ECDSA signature recovers to the holder of its signer role. A quantum attacker who recovers that key could sign permits that let any wallet bid past KYC and limits, paying its own USDC. The auction is not open and nobody has bid.

## Evidence

- [_validatePurchasePermit](https://etherscan.io/address/0x24670a4b11ef163dc1c66df345065b579f9ec2be#code) recovers the signer with ECDSA and requires the signer role; both bid functions call it.
- The [sale](https://etherscan.io/address/0x24670a4b11ef163dc1c66df345065b579f9ec2be) is in PreOpen with no bidder at block 26,647,000; its admin Safe can set any stage.
- The sole [permit signer](https://etherscan.io/address/0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c) has no code, and the admin Safe can grant the role to another key.

## Reviewer notes

### Mechanism

replaceBidWithPermit (OctraSale.sol 505-513) and replaceBidWithApproval (551-557), the only bid functions, need the Auction stage and no pause, then call _processBid, which first calls _validatePurchasePermit (572). It checks the sale UUID, the expiry and that permit.wallet is the caller (660), recovers the signer with ECDSA.recover over the EIP-191 hash of the encoded permit (PurchasePermitV2.sol 32) and reverts unless the recovered address holds PURCHASE_PERMIT_SIGNER_ROLE (664-667). replaceBidWithApproval pulls the payment token from msg.sender (559), so a forged permit admits a bid the attacker pays for; cancellation (677), refunds (claimRefund, 835) and withdrawal (914) use no permit. The role's admin is DEFAULT_ADMIN_ROLE, so grantRole and revokeRole (AccessControl.sol 120, 135) let an admin replace the signer, but only with another ECDSA key; the contract is not upgradeable. One account holds the signer role (0x9a1964e0, no code, nonce 0; the source says Sonar issues permits). The same key held the signer role alone on another Sonar sale whose bid at block 26,521,466 carried its signature in calldata, so its public key is on chain. DEFAULT_ADMIN_ROLE has one member, the Safe 0xffaba80e (threshold 2). The stage is PreOpen, no committer exists and closeAuctionAtTimestamp (2026-01-18) is past; three sale managers (the admin Safe, 0x17156a9d and 0xf694b9ba) can open the auction (435) and move the close time (931), and unsafeSetStage (973) succeeds for the admin Safe at the block. The bid path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,647,000; value.usd is 0: the sale holds no ETH, USDC or USDT, so whose stays empty.
- Forged permit, simulated at the block with state overrides (Auction stage, a test key in the signer role, the test wallet funded with 1 USDC): a bid under a permit the test key signed returns without error; with the role left as it is, the same call reverts with UnauthorizedSigner(test key).
- Ruled out: an ERC-1271 path for a signer with code: only the ECDSA.recover result is compared with the role (664-667).
- Ruled out: a bid without a permit: both bid functions call _processBid, which validates the permit first (513, 557, 572).
- Ruled out: a path closed for good: managers can open the auction and the admin Safe can set the stage at the block.
- Ruled out: the ERC-20 permit inside replaceBidWithPermit: it is wrapped in try/catch, and the transfer then needs an approval.

### History

- 2026-12-17: filed from discover task #3241 at block 26,647,000.
- 2026-12-17: confirmed for #3272 by parithosh:01a25a43-beea.
