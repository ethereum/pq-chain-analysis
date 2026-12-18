---
id: octrasale-24670a4b-rotate-signer-before-migrating
format: 2
title: OctraSale bids stop if its permit signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the permit signer's account takes real code; an admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  name: OctraSale
  project: echo-xyz
  code: verified
  code_url: https://etherscan.io/address/0x24670a4b11ef163dc1c66df345065b579f9ec2be#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the permit signer role to a new key and revoke the old one before moving the signer's account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  file: src/OctraSale.sol
  line: 664
  has: address recoveredSigner = PurchasePermitV2Lib.recoverSigner(permit, signature);
  says: the permit's signer is recovered from its signature
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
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
  source: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  file: lib/sales/permits/PurchasePermitV2.sol
  line: 32
  has: return ECDSA.recover(digest(permit), signature);
  says: the recovery is plain ECDSA, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: gate
  source: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  file: src/OctraSale.sol
  line: 572
  has: _validatePurchasePermit(purchasePermit, purchasePermitSignature);
  says: _processBid validates the permit before anything else
  for:
  - evidence-1
  - what
- id: bid-permit
  source: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  file: src/OctraSale.sol
  lines:
  - 505
  - 513
  has: uint256 amountDelta = _processBid(token, bid, purchasePermit, purchasePermitSignature);
  says: replaceBidWithPermit goes through _processBid
  for:
  - evidence-1
  - what
- id: bid-approval
  source: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  file: src/OctraSale.sol
  lines:
  - 551
  - 557
  has: uint256 amountDelta = _processBid(token, bid, purchasePermit, purchasePermitSignature);
  says: replaceBidWithApproval goes through _processBid
  for:
  - evidence-1
  - what
- id: grant
  source: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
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
  source: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 135
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin can revoke it from the old account
  for:
  - action
- id: roleadmin
  call: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the permit signer role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386'
  - '0'
  is: '0x9A1964E04d10ccFe1A9cE300d943F71c6E3aE24c'
  says: 0x9a1964e0 holds the permit signer role
  for:
  - action
- id: signer-count
  call: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386'
  is: '1'
  says: one account holds the permit signer role
  for:
  - notes
- id: signer-nocode
  code: '0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: admin
  call: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xffabA80E4b9851171925633655ed614FC842fB3F'
  says: 0xffaba80e holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
- id: admin-count
  call: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: one account holds DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
- id: admin-safe
  call: '0xffaba80e4b9851171925633655ed614fc842fb3f'
  fn: getThreshold()(uint256)
  is: '2'
  says: the admin is a Safe with a threshold of 2
  for:
  - action
  - evidence-2
- id: stage
  call: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  fn: stage()(uint8)
  is: '0'
  says: the sale is in PreOpen at the block
  for:
  - what
- id: committers
  call: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  fn: numCommitters()(uint256)
  is: '0'
  says: nobody has bid
  for:
  - what
- id: open
  source: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  file: src/OctraSale.sol
  line: 435
  has: function openAuction() external onlyRole(SALE_MANAGER_ROLE) onlyStage(Stage.PreOpen) {
  says: a sale manager can open the auction
  for:
  - notes
- id: close-time
  source: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  file: src/OctraSale.sol
  line: 931
  has: function setCloseAuctionAtTimestamp(uint64 timestamp) external onlyRole(SALE_MANAGER_ROLE) {
  says: a sale manager can move the close time at any stage
  for:
  - notes
- id: usdc0
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  is: '0'
  says: the sale holds no USDC
  for:
  - notes
- id: usdt0
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  is: '0'
  says: the sale holds no USDT
  for:
  - notes
- id: team
  source: '0x24670a4b11ef163dc1c66df345065b579f9ec2be'
  file: src/OctraSale.sol
  line: 116
  has: /// @custom:security-contact security@echo.xyz
  says: the verified source names echo.xyz as its security contact
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-24670a4b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OctraSale: bids need a purchase permit whose ECDSA signer holds the permit signer role (0x9a1964e0,
    no code, nonce 0), no ERC-1271; the sale is in PreOpen with no bids and its close time passed, but three sale
    managers can open it and reset the time, so the path is dormant. The 2-of-3 Safe admin can grant the role to
    a new key. Migration notice, PQ-17, INFORMATIONAL. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit path is ECDSA-only against a role the admin Safe can regrant (OctraSale.sol 664-667, getRoleAdmin 0x0); dormant state read: stage 0, close 1768694400, 3 sale managers"
  claims: "297f299525abf447c1deafcece42ef6a88079bc113790f3b5cdc3abfacfe43bc"
related: []
---

## What happens

This sale takes a bid only with a purchase permit whose ECDSA signature recovers an account holding the permit signer role. If that account takes real code, nobody can bid until an admin grants the role to a new key; an EIP-7702 delegation keeps working. The auction is not open and nobody has bid.

## Evidence

- [_validatePurchasePermit](https://etherscan.io/address/0x24670a4b11ef163dc1c66df345065b579f9ec2be#code) recovers the permit's signer with ECDSA and requires the signer role; both bid functions call it.
- [grantRole](https://etherscan.io/address/0x24670a4b11ef163dc1c66df345065b579f9ec2be#code) lets the default admin replace the signer; a Safe with a threshold of 2 holds that role.

## Reviewer notes

### Mechanism

replaceBidWithPermit (OctraSale.sol 505-513) and replaceBidWithApproval (551-557), the two bid functions, call _processBid, which first calls _validatePurchasePermit (572). That function checks the sale id, expiry and that the permit's wallet is the caller, then recovers the signer with OpenZeppelin ECDSA.recover over the EIP-191 hash of the encoded permit (PurchasePermitV2.sol 32) and reverts unless the recovered address holds PURCHASE_PERMIT_SIGNER_ROLE (OctraSale.sol 664-667). The role's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0x0), so grantRole and revokeRole (AccessControl.sol 120, 135) let an admin replace the signer. At the block one account holds the signer role (0x9a1964e0, no code, nonce 0: it signs off chain; the source says permits are issued by Sonar). DEFAULT_ADMIN_ROLE has one member, 0xffaba80e, a Safe proxy with threshold 2 of 3 owners, which is also the proceeds receiver. The stage is PreOpen (stage() 0), no committer exists, and closeAuctionAtTimestamp (2026-01-18) is past; a sale manager can open the auction (openAuction, 435) and move the close time (setCloseAuctionAtTimestamp, 931), so the signed path is dormant, not closed. Cancellation, refunds, settlement and withdrawal use no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _validatePurchasePermit compares only the ECDSA.recover result with the role (OctraSale.sol 664-667; PurchasePermitV2.sol 32).
- Ruled out: a bid without a permit: both external bid functions call _processBid, which validates the permit first (OctraSale.sol 513, 557, 572).
- Ruled out: a path closed for good: the stage is PreOpen and the close time is past, but three sale managers (the admin Safe and two accounts without code, nonces 136 and 68) can open the auction and set a new close time.
- Ruled out: a failure with nobody migrating: ECDSA.recover uses the precompile without a fixed gas amount.
- Ruled out: the ERC-20 permit inside replaceBidWithPermit: it is wrapped in try/catch and the transfer then needs an approval; a bidder who loses permit is a notice for the token, not this card.
- Ruled out: other copies: the dossier lists none, and runs.tsv.gz shows no proxy, copy or delegate running this code (a lead, not proof).
- Ruled out: funds at stake today: the address holds 0 USDC and 0 USDT, its two payment tokens; other unpriced tokens were not listed, so the card makes no claim that it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
