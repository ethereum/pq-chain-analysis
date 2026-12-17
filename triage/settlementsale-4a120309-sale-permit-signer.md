---
id: settlementsale-4a120309-sale-permit-signer
format: 2
title: Forged Sonar permit lets any wallet bid in this sale
status: candidate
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
  project: echo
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
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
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

The clone runs SettlementSale 0xb856…43ee in its own storage. replaceBidWithPermit and replaceBidWithApproval (SettlementSale.sol 599-656) need the Commitment stage and no pause, then _processBid calls _validatePurchasePermit (747-764): it checks the sale UUID, the expiry, that permit.wallet is the caller (756), recovers the signer with ECDSA.recover over the permit's eth-signed hash (PurchasePermitV3.sol 40; ecrecover builtin, ECDSA.sol 142) and requires hasRole(PURCHASE_PERMIT_SIGNER_ROLE) (760-761). A forged signature admits a bid, and the payment token is pulled from msg.sender (654), so the attacker pays their own funds. cancelBid (775) and claimRefund (990) use no permit signature. At the block the stage is Done (4) and the sale holds no ETH, USDC or USDT; totalCommittedAmount is 1,376,965,549,000 and numEntities is 72, with withdrawnAmount 500,000,000,000. DEFAULT_ADMIN_ROLE is held by 0xda90…7b91 alone (no code, nonce 3); unsafeSetStage (1146) lets it set any stage, including Commitment (simulated at the block), so the signed bid path is dormant and reopenable. The same admin holds SALE_MANAGER_ROLE with 0x21f5…2186 and can grantRole (AccessControlUpgradeable.sol 143) a new signer.

### Checks

- Header facts: this address alone, at block 26,647,000; 15 addresses run this code. value.usd is 0 because the sale holds no ETH or priced token at the block.
- Ruled out: a bid without a permit: both bid functions call _processBid, which validates the permit first (SettlementSale.sol 607, 652, 747).
- Ruled out: ERC-1271: the code holds neither isValidSignature selector, and recover uses ECDSA.recover only (PurchasePermitV3.sol 40).
- Ruled out: funds at stake today: the sale holds 0 USDC and 0 USDT (balanceOf checks) and 0 ETH.
- Ruled out: a path closed for good: the stage is Done, but the admin can call unsafeSetStage(Commitment) at the block (call check).
- Ruled out: other exits need no signature: cancelBid (775) and claimRefund (990).
- Family: 15 addresses run this code; the other 13 clones are initialized sales at stages 1, 2 or 4 at the block (one holds 1 USDC), and 0x73967137 runs a different implementation with its own card.

### History

- 2026-12-17: filed from discover task #3241 at block 26,647,000.
