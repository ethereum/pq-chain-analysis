---
id: megasale-b9b55c38-sale-permit-signer
format: 2
title: Forged Sonar permit lets any wallet bid in the MegaETH sale
status: candidate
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
  whose:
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
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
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

_validatePurchasePermit (src/MegaSale.sol, line 440) checks the sale UUID, expiry and that permit.wallet is the caller, recovers the signer on line 456 through PurchasePermitWithAllocationLib.recoverSigner (PermitAllocation.sol line 44: ECDSA.recover, ecrecover at ECDSA.sol line 148) and tests it on line 457 against a holder of PURCHASE_PERMIT_SIGNER_ROLE. Neither isValidSignature selector is in the code. A forged permit admits a bid; replaceBidWithApproval (lines 358-367, onlyStage Auction and onlyUnpaused) pulls the USDT difference from msg.sender (line 365), so the attacker pays their own funds. Refunds, cancellation and withdrawal use no permit signature. At the block the stage and manualStage are Done (5), closeAuctionAtTimestamp is 1766628155 and auctionInactivityDuration is 1800, so the bid path is shut. DEFAULT_ADMIN_ROLE is held by 0xe46a…ac0d (no code, nonce 111), the Safe 0xCB26…b719 (4 of 6) and the Safe 0x63E2…7f2C (2 of 2); the same 0xe46a…ac0d holds SALE_MANAGER_ROLE. setManualStage (663) with setCloseAuctionAtTimestamp (675) lets them reopen the Auction stage, and grantRole (AccessControl.sol 120) lets them replace the signer. The sale holds 0.518 USDT dust; the proceeds were withdrawn.

### Checks

- Header facts: this address alone, at block 26,647,000; 3 addresses run this code. value.usd is 1 because the sale holds 0.518 USDT at the block.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and _validatePurchasePermit compares only the ECDSA.recover result with the role.
- Ruled out: a bid without a permit: replaceBidWithApproval is the external entry to _processBid and _validatePurchasePermit, and its Auction guard fails at stage 5 (Done).
- Ruled out: a path closed for good: the admin and sale manager 0xe46a…ac0d can set manualStage and a new close time, so the signed path is dormant and reopenable.
- Ruled out: funds at stake today: the sale holds 0.518 USDT, and proceeds were withdrawn (withdrawn check); refunds and withdrawals need no permit.
- Family: 3 addresses run this code; the other copies are 0x54Fc7952C081b9eE9B02F1cc9C1afeD65dAfaCBC and 0x0eccb60496173f67DfFEeA829bf18aEA727f58c5. The newer MegaSale at 0xab02bf85 has its own candidate.

### History

- 2026-12-17: filed from discover task #3241 at block 26,647,000.

### Questions

- Whose money is the 0.518 USDT the sale holds at the block? No deposit or payout ties it to a bidder or to the operator.
