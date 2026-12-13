---
id: gsale-67cc3a0e-rotate-signer-before-migrating
format: 2
title: GSale bids stop if its permit signer's account takes real code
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
  address: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
  name: GSale
  project: echo-xyz
  code: verified
  code_url: https://etherscan.io/address/0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 9
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the permit signer role to a new key and revoke the old one before moving the signer's account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
  file: src/GSale.sol
  line: 646
  has: address recoveredSigner = PurchasePermitV2Lib.recoverSigner(permit, signature);
  says: the permit's signer is recovered from its signature
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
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
  source: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
  file: lib/sales/permits/PurchasePermitV2.sol
  line: 32
  has: return ECDSA.recover(digest(permit), signature);
  says: the recovery is plain ECDSA, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: gate
  source: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
  file: src/GSale.sol
  line: 561
  has: _validatePurchasePermit(purchasePermit, purchasePermitSignature);
  says: _processBid validates the permit before anything else
  for:
  - evidence-1
  - what
- id: bid-permit
  source: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
  file: src/GSale.sol
  lines:
  - 494
  - 502
  has: uint256 amountDelta = _processBid(token, bid, purchasePermit, purchasePermitSignature);
  says: replaceBidWithPermit goes through _processBid
  for:
  - evidence-1
  - what
- id: bid-approval
  source: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
  file: src/GSale.sol
  lines:
  - 540
  - 546
  has: uint256 amountDelta = _processBid(token, bid, purchasePermit, purchasePermitSignature);
  says: replaceBidWithApproval goes through _processBid
  for:
  - evidence-1
  - what
- id: grant
  source: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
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
  source: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 135
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin can revoke it from the old account
  for:
  - action
- id: roleadmin
  call: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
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
  call: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386'
  - '0'
  is: '0x9A1964E04d10ccFe1A9cE300d943F71c6E3aE24c'
  says: 0x9a1964e0 holds the permit signer role
  for:
  - action
- id: signer-count
  call: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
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
- id: admin-a
  call: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x17156a9d8388A3b158d57B29912380336324947C'
  says: 0x17156a9d holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
- id: admin-a-nocode
  code: '0x17156a9d8388a3b158d57b29912380336324947c'
  is: empty
  says: that admin account has no code
  for:
  - action
  - evidence-2
- id: admin-a-nonce
  nonce: '0x17156a9d8388a3b158d57b29912380336324947c'
  is: 136
  says: that admin has sent 136 transactions
  for:
  - notes
- id: admin-b
  call: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '1'
  is: '0xD677DCCD1E117fD9F1F247Fa2B8f94420aF970D0'
  says: 0xd677dccd holds DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
- id: admin-b-safe
  call: '0xd677dccd1e117fd9f1f247fa2b8f94420af970d0'
  fn: getThreshold()(uint256)
  is: '3'
  says: the second admin is a Safe with a threshold of 3
  for:
  - evidence-2
- id: stage
  call: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
  fn: stage()(uint8)
  is: '0'
  says: the sale is in PreOpen at the block
  for:
  - what
- id: committers
  call: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
  fn: numCommitters()(uint256)
  is: '0'
  says: nobody has bid
  for:
  - what
- id: open
  source: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
  file: src/GSale.sol
  line: 424
  has: function openAuction() external onlyRole(SALE_MANAGER_ROLE) onlyStage(Stage.PreOpen) {
  says: a sale manager can open the auction
  for:
  - notes
- id: team
  source: '0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f'
  file: src/GSale.sol
  line: 115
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
reviews:
- who: r-67cc3a0e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''The auction has never opened'' is not backed (stage is a one-block read, openAuction
    emits nothing, unsafeSetStage can restore PreOpen); the card should say ''The auction is not open and nobody
    has bid.'' (the card was edited after this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GSale (Echo): every bid needs a permit signed by the one purchase-permit signer role holder (ECDSA);
    admins (an EOA and a 3-of-5 Safe) can grant and revoke the role. INFORMATIONAL PQ-17 notice, not LOW. Refuter
    objected that ''never opened'' had no check: reader had it reworded to ''not open and nobody has bid''.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both bid functions (GSale.sol 502, 546) call _processBid: ECDSA.recover, then PURCHASE_PERMIT_SIGNER_ROLE required (646-649); role admin DEFAULT_ADMIN_ROLE, held by a live EOA and a Safe"
  claims: "a935df9dec3fdf538d189c4802ccf759b116c5fde6aba414726739c0aab3b1c8"
related: []
---

## What happens

This sale takes a bid only with a purchase permit whose ECDSA signature recovers an account holding the permit signer role. If that account takes real code, nobody can bid until an admin grants the role to a new key; an EIP-7702 delegation keeps working. The auction is not open and nobody has bid.

## Evidence

- [_validatePurchasePermit](https://etherscan.io/address/0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f#code) recovers the permit's signer with ECDSA and requires the signer role; both bid functions call it.
- [grantRole](https://etherscan.io/address/0x67cc3a0e4b6cdfeff1313cd69402df6fb6b11f4f#code) lets the default admin replace the signer; an account without code and a Safe hold that role.

## Reviewer notes

### Mechanism

replaceBidWithPermit (GSale.sol 494-502) and replaceBidWithApproval (540-546), the only ways to bid, call _processBid, which first calls _validatePurchasePermit (561). That function checks the sale id, expiry and that the permit's wallet is the caller, then recovers the signer with OpenZeppelin ECDSA.recover over the EIP-191 hash of the encoded permit (PurchasePermitV2.sol 32) and reverts unless the recovered address holds PURCHASE_PERMIT_SIGNER_ROLE (GSale.sol 646-649). The role's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0x0), so grantRole and revokeRole (AccessControl.sol 120, 135) let an admin replace the signer. At the block one account holds the signer role (0x9a1964e0, no code, nonce 0: it signs off chain; the source says permits are issued by Sonar). DEFAULT_ADMIN_ROLE is held by 0x17156a9d (no code, nonce 136) and 0xd677dccd (a Safe proxy, 3 of 5 owners). At the block the stage is PreOpen (stage() 0), no committer exists, and closeAuctionAtTimestamp (2025-12-20) is past; a sale manager can open the auction (openAuction, 424) and move the close time (setCloseAuctionAtTimestamp, 913), so the signed path is dormant, not closed. Cancellation, refunds, settlement and withdrawal use no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _validatePurchasePermit compares only the ECDSA.recover result with the role (GSale.sol 646-649; PurchasePermitV2.sol 32).
- Ruled out: a bid without a permit: both external bid functions call _processBid, which validates the permit first (GSale.sol 502, 546, 561).
- Ruled out: a path closed for good: the stage is PreOpen and the close time is past, but sale managers 0x17156a9d and 0xf694b9ba (no code) can open the auction and set a new close time.
- Ruled out: a failure with nobody migrating: ECDSA.recover uses the precompile without a fixed gas amount.
- Ruled out: the ERC-20 permit inside replaceBidWithPermit: it is wrapped in try/catch and the transfer then needs an approval; a bidder who loses permit is a separate notice for the token, not this card.
- Ruled out: other copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
