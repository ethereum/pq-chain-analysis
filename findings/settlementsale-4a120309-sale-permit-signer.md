---
id: settlementsale-4a120309-sale-permit-signer
format: 2
title: Forged Sonar permit lets any wallet bid in this sale
status: confirmed
severity: LOW
justification: A forged permit only admits a bid the attacker pays for; bids are shut in Done, and the admin can reopen them.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-17
block: 26647000
contract:
  address: "0x4a120309140c49203f884bbae4907876d95191b7"
  name: "SettlementSale"
  project: echo-xyz
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4a120309140c49203f884bbae4907876d95191b7#code
  proxy_of: "0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee"
  copies: 15
  family: 8a325b36b27179a0a9df521ec9d12e5d
  upgradeable: "no"
  admin: "0xda90384e2494d8d83118522c6fac20c486167b91"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the sale in Done or verify purchase permits with a post-quantum scheme before reopening bids.
evidence_level: source
checks:
- id: clone-code
  bytecode: "0x4a120309140c49203f884bbae4907876d95191b7"
  has: 363d3d373d3d3d363d73b8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee5af4
  says: the address is a minimal proxy that runs SettlementSale 0xb856…43ee
  for:
  - what
  - notes
- id: admin
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - 0
  is: "0xda90384e2494d8d83118522c6fac20c486167b91"
  says: 0xda90…7b91 holds DEFAULT_ADMIN_ROLE
  for:
  - admin
  - action
  - evidence-2
  - justification
- id: admin-count
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: 1
  says: one address holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: admin-code
  code: "0xda90384e2494d8d83118522c6fac20c486167b91"
  is: empty
  says: the admin has no code
  for:
  - action
  - evidence-2
  - notes
- id: admin-nonce
  nonce: "0xda90384e2494d8d83118522c6fac20c486167b91"
  is: 3
  says: the admin has sent 3 transactions
  for:
  - notes
- id: signer
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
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
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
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
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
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
- id: grant-src
  source: "0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee"
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: grantRole is open to the role's admin
  for:
  - action
  - evidence-2
  - justification
- id: grant-ok
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  data: '0x2f2ff15db0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386000000000000000000000000000000000000000000000000000000000000beef'
  from: "0xda90384e2494d8d83118522c6fac20c486167b91"
  is: 0x
  says: the admin's grantRole of the signer role to another address succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant-other
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  data: '0x2f2ff15db0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386000000000000000000000000000000000000000000000000000000000000beef'
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: a plain address cannot grant the role
  for:
  - evidence-2
- id: stage
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  fn: stage()(uint8)
  is: 4
  says: the sale is in its Done stage at the block
  for:
  - what
  - evidence-2
  - notes
- id: paused
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - notes
- id: unsafe-src
  source: "0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee"
  file: src/sales/SettlementSale.sol
  line: 1146
  has: function unsafeSetStage(Stage newStage) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the default admin can set any stage
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reopen-ok
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  data: '0xa206dcd80000000000000000000000000000000000000000000000000000000000000001'
  from: "0xda90384e2494d8d83118522c6fac20c486167b91"
  is: 0x
  says: the admin can move the sale to Commitment, reopening bids, at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reopen-other
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  data: '0xa206dcd80000000000000000000000000000000000000000000000000000000000000001'
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: another address cannot set the stage
  for:
  - evidence-2
- id: bid-fn
  source: "0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee"
  file: src/sales/SettlementSale.sol
  lines:
  - 646
  - 652
  has: uint256 amountDelta = _processBid(token, bid, purchasePermit, purchasePermitSignature);
  says: replaceBidWithApproval requires Commitment and calls _processBid with the permit and its signature
  for:
  - what
  - evidence-1
- id: bid-permit-fn
  source: "0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee"
  file: src/sales/SettlementSale.sol
  lines:
  - 599
  - 607
  has: uint256 amountDelta = _processBid(token, bid, purchasePermit, purchasePermitSignature);
  says: replaceBidWithPermit requires Commitment and calls _processBid with the permit and its signature
  for:
  - what
  - evidence-1
- id: sender
  source: "0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee"
  file: src/sales/SettlementSale.sol
  line: 756
  has: if (permit.wallet != msg.sender) {
  says: the caller must be the wallet named in the permit
  for:
  - what
  - evidence-1
- id: recover
  source: "0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee"
  file: src/sales/permits/PurchasePermitV3.sol
  line: 40
  has: return ECDSA.recover(digest(permit), signature);
  says: the permit signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: "0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee"
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin
  for:
  - what
  - evidence-1
- id: match
  source: "0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee"
  file: src/sales/SettlementSale.sol
  lines:
  - 760
  - 761
  has: if (!hasRole(PURCHASE_PERMIT_SIGNER_ROLE, recoveredSigner)) {
  says: the recovered address must hold the purchase permit signer role
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: "0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: "0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0x4a120309140c49203f884bbae4907876d95191b7"
  is: 0
  says: the sale holds no USDC at the block
  for:
  - what
  - evidence-2
  - notes
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0x4a120309140c49203f884bbae4907876d95191b7"
  is: 0
  says: the sale holds no USDT at the block
  for:
  - what
  - evidence-2
  - notes
- id: committed
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  fn: totalCommittedAmount()(uint256)
  is: 1376965549000
  says: entities committed 1,376,965,549,000 six-decimal units in total
  for:
  - notes
- id: entities
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  fn: numEntities()(uint256)
  is: 72
  says: 72 entities have bid
  for:
  - notes
- id: withdrawn
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  fn: withdrawnAmount()(uint256)
  is: 500000000000
  says: 500,000,000,000 six-decimal units were withdrawn to the proceeds receiver
  for:
  - notes
- id: cancel
  source: "0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee"
  file: src/sales/SettlementSale.sol
  line: 775
  has: function cancelBid() external onlyStage(Stage.Cancellation) onlyUnpaused {
  says: cancellation uses no permit signature
  for:
  - notes
- id: refund
  source: "0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee"
  file: src/sales/SettlementSale.sol
  line: 990
  has: function claimRefund() external onlyStage(Stage.Done) onlyUnpaused {
  says: claiming a refund uses no permit signature
  for:
  - notes
- id: team
  source: "0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee"
  file: src/sales/SettlementSale.sol
  line: 122
  has: '@custom:security-contact security@echo.xyz'
  says: the verified source names echo.xyz as its security contact
  for:
  - project
- id: forged-ok
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  data: "0xd12cf2c5000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000002601111111111111111111111111111111100000000000000000000000000000000d5cb7e5ec8d64c7ca21f0eb86a87a65500000000000000000000000000000000000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418dd9350e77c899e968cc2a208eb64a44c83d998fe9c510bf16730729b57b91e91a4ca9b74abe06997715a631acb9befe306982b0d888f8f32b33bafc0af4b4d91c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  override:
    "0x4a120309140c49203f884bbae4907876d95191b7":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000011e00"
        "0x2201312a651ffa4c4dd4ac71d3912dcab79d867cb362a124f47db2d80d98109c": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0xcb8911fb82c2d10f6cf1d31d1e521ad3f4e3f42615f6ba67c454a9a2fdb9b6a7": "0x00000000000000000000000000000000000000000000000000000000000f4240"
        "0x216ecfb50b556d0fac906dfd75cac4d6ca7d7ca2512cfa650b623f07c9936bd7": "0x00000000000000000000000000000000000000000000000000000000000f4240"
  is: "0x"
  says: with bids open and a test key given the signer role, a 1 USDC bid under a permit that key signed goes through
  for:
  - what
  - evidence-1
  - justification
- id: forged-real
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  data: "0xd12cf2c5000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000002601111111111111111111111111111111100000000000000000000000000000000d5cb7e5ec8d64c7ca21f0eb86a87a65500000000000000000000000000000000000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418dd9350e77c899e968cc2a208eb64a44c83d998fe9c510bf16730729b57b91e91a4ca9b74abe06997715a631acb9befe306982b0d888f8f32b33bafc0af4b4d91c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  override:
    "0x4a120309140c49203f884bbae4907876d95191b7":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000011e00"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0xcb8911fb82c2d10f6cf1d31d1e521ad3f4e3f42615f6ba67c454a9a2fdb9b6a7": "0x00000000000000000000000000000000000000000000000000000000000f4240"
        "0x216ecfb50b556d0fac906dfd75cac4d6ca7d7ca2512cfa650b623f07c9936bd7": "0x00000000000000000000000000000000000000000000000000000000000f4240"
  reverts_with: "0xe74c68bb000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  says: the same bid reverts with UnauthorizedSigner while the role is held only by the real signer
  for:
  - what
  - evidence-1
- id: signer-seen-tx
  tx: "0x1bdfc02bef18c81f44ac83a10b67babb6971cbd6708d41d97638021c2659a7b9"
  to: "0x4a120309140c49203f884bbae4907876d95191b7"
  ok: true
  says: a bid on this sale, which carries a purchase permit signature, succeeded at block 26,521,466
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
  says: the same signer held the permit signer role at that bid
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
- id: refunded
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  fn: totalRefundedAmount()(uint256)
  is: 876965549000
  says: 876,965,549,000 six-decimal units were refunded
  for:
  - notes
- id: accepted
  call: "0x4a120309140c49203f884bbae4907876d95191b7"
  fn: totalAcceptedAmount()(uint256)
  is: 500000000000
  says: 500,000,000,000 six-decimal units were accepted, the amount withdrawn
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
  note: "tools/verify_card.py, another model, from --prepare: ECDSA.recover and role check (SettlementSale.sol 760-761, PurchasePermitV3.sol 40) and forged-ok/forged-real settle it; stage Done with reopen-ok shows the path dormant"
  claims: "4e43f0e573c4b93fa054ef52807858c264ffba6c2243125532ba38d2028d0599"
related: [settlementsale-4a120309-rotate-signer-before-migrating, settlementsale-4a120309-sender-gas-limits]
---

## What happens

Bids in this SettlementSale need a purchase permit signed with ECDSA by the holder of its signer role. A quantum attacker who recovers that key could sign permits that let any wallet bid past KYC and limits, paying its own USDC. The sale is in Done and holds no USDC or USDT.

## Evidence

- [_validatePurchasePermit](https://etherscan.io/address/0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee#code) recovers the permit signer with ECDSA and requires the purchase permit signer role.
- At block 26,647,000 the [sale](https://etherscan.io/address/0x4a120309140c49203f884bbae4907876d95191b7) is in Done and holds no USDC or USDT; its admin can set any stage.
- The sole [permit signer](https://etherscan.io/address/0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c) has no code, and the admin can grant the role to another key.

## Reviewer notes

### Mechanism

The clone runs SettlementSale 0xb856…43ee in its own storage. replaceBidWithPermit and replaceBidWithApproval (SettlementSale.sol 599-656) need the Commitment stage and no pause, then _processBid calls _validatePurchasePermit (747-764): it checks the sale UUID, the expiry, that permit.wallet is the caller (756), recovers the signer with ECDSA.recover over the permit's eth-signed hash (PurchasePermitV3.sol 40; ecrecover, ECDSA.sol 142) and requires PURCHASE_PERMIT_SIGNER_ROLE (760-761). The payment token is pulled from msg.sender (654), so a forged permit admits a bid the attacker pays for; refunds go to each wallet's own commitment. cancelBid (775) and claimRefund (990) use no permit. At the block the stage is Done (4): 72 entities committed 1,376,965,549,000 units, 876,965,549,000 were refunded and the accepted 500,000,000,000 were withdrawn, so the sale holds no ETH, USDC or USDT and owes nothing. DEFAULT_ADMIN_ROLE is held by 0xda90…7b91 alone (no code, nonce 3); unsafeSetStage (1146) succeeds for it with Commitment at the block, so the bid path is dormant and reopenable, and grantRole (AccessControlUpgradeable.sol 143) succeeds for it, but only puts in another ECDSA key; the clone's code cannot change. A bid on this sale at block 26,521,466 carried the signer's permit signature in calldata, so its public key is on chain.

### Checks

- Header facts: this address alone, at block 26,647,000; 15 addresses run this code. value.usd is 0, so whose stays empty.
- Forged permit, simulated at the block with state overrides (Commitment stage, a test key in the signer role, the test wallet funded with 1 USDC): a bid under a permit the test key signed returns without error; with the role as it is, the same call reverts with UnauthorizedSigner(test key).
- Ruled out: a bid without a permit: both bid functions call _processBid, which validates the permit first (607, 652, 747).
- Ruled out: ERC-1271: the code holds neither isValidSignature selector.
- Ruled out: funds at stake today: refunded plus accepted equals committed, accepted equals withdrawn, and the USDC and USDT balances are 0.
- Ruled out: a path closed for good: the admin can call unsafeSetStage(Commitment) at the block.

### History

- 2026-12-17: filed from discover task #3241 at block 26,647,000.
- 2026-12-17: confirmed for #3272 by parithosh:01a25a43-beea; project set to echo-xyz, the slug the confirmed cards of the same team use.
