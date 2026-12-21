---
id: settlementsale-4a120309-rotate-signer-before-migrating
format: 2
title: 'SettlementSale clone: replace the permit signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the permit signer moves to real code; the admin can grant the role to another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a120309140c49203f884bbae4907876d95191b7'
  name: SettlementSale
  code: verified
  code_url: https://etherscan.io/address/0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee#code
  proxy_of: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  copies: 1
  upgradeable: 'no'
value:
  usd: 286435
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before the signer's account moves to real code, have the admin 0xda90…7b91 grant the purchase permit signer
  role to another key.
evidence_level: source
checks:
- id: clone-code
  bytecode: '0x4a120309140c49203f884bbae4907876d95191b7'
  has: 363d3d373d3d3d363d73b8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee5af4
  says: this address is a minimal proxy that runs the SettlementSale code of 0xb856…43ee
  for:
  - evidence-1
  - what
- id: bid-fn
  source: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  file: src/sales/SettlementSale.sol
  lines:
  - 651
  - 652
  has: uint256 amountDelta = _processBid(token, bid, purchasePermit, purchasePermitSignature);
  says: a bid goes through _processBid with the purchase permit and its signature
  for:
  - what
- id: sender
  source: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  file: src/sales/SettlementSale.sol
  line: 756
  has: if (permit.wallet != msg.sender) {
  says: the caller must be the wallet named in the permit
  for:
  - what
- id: recover
  source: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  file: src/sales/permits/PurchasePermitV3.sol
  line: 40
  has: return ECDSA.recover(digest(permit), signature);
  says: the permit signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin
  for:
  - what
- id: zero-check
  source: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 143
  has: if (signer == address(0)) {
  says: a recovery that returns no address is an error
  for:
  - what
- id: zero-revert
  source: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 167
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover then reverts
  for:
  - what
- id: match
  source: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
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
  bytecode: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer-count
  call: '0x4a120309140c49203f884bbae4907876d95191b7'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386'
  is: 1
  says: one address holds the purchase permit signer role
  for:
  - what
- id: signer
  call: '0x4a120309140c49203f884bbae4907876d95191b7'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386'
  - 0
  is: '0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c'
  says: the purchase permit signer is 0x9a19…e24c
  for:
  - justification
  - what
- id: signer-code
  code: '0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c'
  is: empty
  says: the signer has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c'
  is: 0
  says: the signer has nonce 0
  for:
  - notes
- id: admin-count
  call: '0x4a120309140c49203f884bbae4907876d95191b7'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one address holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: admin
  call: '0x4a120309140c49203f884bbae4907876d95191b7'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xda90384e2494d8d83118522c6fac20c486167b91'
  says: the admin is 0xda90…7b91
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0xda90384e2494d8d83118522c6fac20c486167b91'
  is: empty
  says: the admin has no code
  for:
  - action
  - evidence-2
- id: admin-nonce
  nonce: '0xda90384e2494d8d83118522c6fac20c486167b91'
  is: 0
  says: the admin has nonce 0
  for:
  - notes
- id: role-admin
  call: '0x4a120309140c49203f884bbae4907876d95191b7'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
- id: grant-src
  source: '0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: grantRole is open to the role's admin
  for:
  - action
  - evidence-2
  - justification
- id: grant-ok
  call: '0x4a120309140c49203f884bbae4907876d95191b7'
  data: '0x2f2ff15db0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xda90384e2494d8d83118522c6fac20c486167b91'
  is: 0x
  says: the admin's grantRole of the signer role to another address succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant-other
  call: '0x4a120309140c49203f884bbae4907876d95191b7'
  data: '0x2f2ff15db0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a plain address cannot grant the role
  for:
  - evidence-2
- id: stage
  call: '0x4a120309140c49203f884bbae4907876d95191b7'
  fn: stage()(uint8)
  is: 1
  says: the sale is in its Commitment stage
  for:
  - evidence-3
- id: paused
  call: '0x4a120309140c49203f884bbae4907876d95191b7'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4a120309140c49203f884bbae4907876d95191b7'
  is: 285501000000
  says: the sale holds 285,501 USDC
  for:
  - evidence-3
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4a120309140c49203f884bbae4907876d95191b7'
  is: 1007000000
  says: the sale holds 1,007 USDT
  for:
  - evidence-3
  - whose
- id: committed
  call: '0x4a120309140c49203f884bbae4907876d95191b7'
  fn: totalCommittedAmount()(uint256)
  is: 286508000000
  says: the bidders' commitments total 286,508 in six-decimal units, the sum of both balances
  for:
  - evidence-3
  - whose
- id: entities
  call: '0x4a120309140c49203f884bbae4907876d95191b7'
  fn: numEntities()(uint256)
  is: 10
  says: 10 entities have bid
  for:
  - evidence-3
  - whose
- id: last-bid
  tx: '0xb42cf0b9c49813b34888378e3a636d4f35cac3a3493accf0f61fc081c57d1e96'
  to: '0x4a120309140c49203f884bbae4907876d95191b7'
  ok: true
  says: a bid sent to this clone in block 26,434,206 succeeded
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: under EIP-8151 ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4a120309-rot, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: SettlementSale clone in use (Commitment stage, not paused; a bid succeeded
    at 26,434,206). Bids need a purchase permit recovered by ECDSA to the sole PURCHASE_PERMIT_SIGNER_ROLE holder
    0x9a19...e24c (no code), after a caller check (permit.wallet == msg.sender): PQ-17, INFORMATIONAL, liveness.
    The admin 0xda90...7b91 (no code) can grantRole a new signer (simulated). Holds 285,501 USDC and 1,007 USDT
    = totalCommittedAmount of 10 entities (users''); exits need no permit. Consistent with the filed GensynSale
    and MegaSale cards with the same signer. Refuter agreed with no objection.'
related: []
---

## What happens

This sale takes a bid only with a purchase permit signed with ECDSA by a holder of its signer role; the bidder must be the permit's wallet. If signer 0x9a19…e24c moves to real code, new bids revert until the admin grants the role to another key; an EIP-7702 delegation still works.

## Evidence

- [_validatePurchasePermit](https://etherscan.io/address/0xb8563f7bee7fbf68f8b09c97ee4a13dc6c6943ee#code), run by this clone, recovers the permit signer with ECDSA and requires its signer role; it never asks that account.
- The admin [0xda90…7b91](https://etherscan.io/address/0xda90384e2494d8d83118522c6fac20c486167b91), an account without code, can call grantRole for the signer role.
- The sale is in its Commitment stage, unpaused, and [holds](https://etherscan.io/address/0x4a120309140c49203f884bbae4907876d95191b7) 285,501 USDC and 1,007 USDT committed by 10 bidding entities.

## Reviewer notes

### Mechanism

The clone runs SettlementSale 0xb856…43ee in its own storage. replaceBidWithPermit and replaceBidWithApproval (SettlementSale.sol 599-656) need the Commitment stage and no pause, then _processBid calls _validatePurchasePermit (747-764): it checks the sale UUID, the expiry, that permit.wallet is the caller (756), then recovers the signer with ECDSA.recover over the permit's eth-signed hash (PurchasePermitV3.sol 40; ecrecover builtin, ECDSA.sol 142) and requires hasRole(PURCHASE_PERMIT_SIGNER_ROLE) (760-761). Under EIP-8151 a signer with real code recovers to nothing, ECDSA.recover reverts (143, 167), and every bid reverts. The role's admin is DEFAULT_ADMIN_ROLE, held by 0xda90…7b91 alone (no code, nonce 0, presumed live); grantRole and revokeRole (AccessControlUpgradeable.sol 143, 158) succeed from it at the block. The signer 0x9a19…e24c has no code and nonce 0; it signs permits off chain. Committed money leaves without the signer: cancelBid in the Cancellation stage, processRefunds by a refunder (the admin or 0x21f5…2186) and withdraw by the admin to the proceeds receiver in the Done stage; SALE_MANAGER_ROLE holders (the admin and 0x21f5…2186) move the stage.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither isValidSignature selector is in the implementation's code and _validatePurchasePermit has no such branch (lines 747-764).
- Ruled out: a direct path for the signer: the signer cannot bid for a user; the code requires the permit's wallet to be the caller (line 756) before it checks the signature, so the signature gates someone else's act.
- Ruled out: a closed path: the sale is in its Commitment stage, unpaused, and took its latest bid in block 26,434,206; the bid windows in the permits are set off chain by the signer.
- Ruled out: locked funds: cancelBid, processRefunds and withdraw move the committed USDC and USDT without the permit signer; the admin can also set the stage with unsafeSetStage.
- Ruled out: the separate rated row sender-gas-limits for this clone: the study's replays of two bids (0x36d8…f6e5, 0xc886…7bb1) fail under EIP-8151 alone; that is not folded here.
- Ruled out: the replay of 0x36d8…f6e5 with code at the signer reverts at 47,870 gas, earlier than the 117,016 of the EIP-8151 run, but because that transaction also fails under EIP-8151 alone the card cites it as no evidence.
- Ruled out: other filed cards with the same signer 0x9a19…e24c (gensynsale-73612914, megasale-b9b55c38) describe the same check and the same remedy; no conflict.
- Ruled out: the implementation 0xb856…43ee is removed in this review; this clone is the richest address of its code family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
