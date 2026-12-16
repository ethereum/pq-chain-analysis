---
id: projectsale-86b6ae1c-rotate-signer-before-migrating
format: 2
title: ProjectSale signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and its admin can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  name: ProjectSale
  project: finceptor
  code: verified
  code_url: https://etherscan.io/address/0x86b6ae1c53e737bb34ea3f275dcb750fd892e635#code
  copies: 12
  family: d77f002856307c3b8a1426fb932bd045
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke the old one before moving the signer account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: contracts/projectSale/ProjectSale.sol
  line: 696
  has: address signer = ECDSA.recover(digest, _signature);
  says: verify recovers the signer from the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: contracts/projectSale/ProjectSale.sol
  line: 697
  has: return hasRole(SIGNER, signer);
  says: verify requires the recovered address to hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: register
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: contracts/projectSale/ProjectSale.sol
  line: 348
  has: 'require(verify(msg.sender, _timestamp, _signature), "ProjectSalePro: Invalid signature");'
  says: register requires a valid signer signature
  for:
  - evidence-1
  - what
- id: deposit
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: contracts/projectSale/ProjectSale.sol
  line: 413
  has: 'require(verify(msg.sender, _timestamp, _signature), "ProjectSalePro: Invalid signature");'
  says: deposit requires a valid signer signature
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: empty
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 140
  has: if (signer == address(0)) {
  says: an empty recovery result is treated as an invalid signature
  for:
  - what
- id: invalid
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid recovery reverts the call
  for:
  - what
- id: grant
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 145
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: grantRole lets the role's admin add a member
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 160
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: revokeRole lets the role's admin remove a member
  for:
  - action
  - evidence-2
  - justification
- id: renounce
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 181
  has: 'require(account == _msgSender(), "AccessControl: can only renounce roles for self");'
  says: a signer can renounce its own role without migrating
  for:
  - notes
- id: roleadmin
  call: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin is the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminrole
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: contracts/projectSale/ProjectSale.sol
  line: 210
  has: _grantRole(DEFAULT_ADMIN_ROLE, msg.sender);
  says: the constructor grants the default admin role to the deployer
  for:
  - action
- id: signerrole
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: contracts/projectSale/ProjectSale.sol
  line: 211
  has: _grantRole(SIGNER, msg.sender);
  says: the constructor grants the signer role to the deployer
  for:
  - action
- id: times
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: contracts/projectSale/ProjectSale.sol
  lines:
  - 289
  - 304
  has: function updateTimes(SaleTimes memory _saleTimes) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: updateTimes is admin-only and sets new sale times
  for:
  - evidence-2
  - what
- id: status
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: contracts/projectSale/ProjectSale.sol
  line: 290
  has: 'require(_saleStatus == SaleStatus.NOT_FINALIZED, "ProjectSale: sale is finalized");'
  says: updateTimes requires the sale to be not finalized
  for:
  - what
- id: notfinal
  storage: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  slot: 6
  is: '0x000000000000008bf3ecc90b9c9456ed2dd0ba15d1c1f4ae9efcb30000000000'
  says: storage slot 6 packs sale status 0 (not finalized), fees 0 and the allocation provider
  for:
  - what
- id: init
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: contracts/projectSale/ProjectSale.sol
  line: 200
  has: _saleStatus = SaleStatus.NOT_FINALIZED;
  says: the constructor sets the sale status to not finalized
  for:
  - what
- id: cap
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: contracts/projectSale/ProjectSale.sol
  lines:
  - 214
  - 216
  has: function setSaleCap(uint256 _totalSaleValueCap) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: setSaleCap is admin-only and changes the sale cap
  for:
  - evidence-2
  - what
- id: saletimes
  call: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  fn: saleTimes()(uint256,uint256,uint256,uint256,uint256,uint256)
  is:
  - 1757682000
  - 1758286800
  - 1758459600
  - 1758546000
  - 1758549600
  - 1758636000
  says: the sale rounds ran from 12 to 23 September 2025
  for:
  - evidence-3
  - what
- id: sold
  call: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  fn: totalSaleValue()(uint256)
  is: 199999996000
  says: the total sale value is 199,999,996,000
  for:
  - evidence-3
  - what
- id: capvalue
  call: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  fn: totalSaleValueCap()(uint256)
  is: 199999996000
  says: the sale cap is 199,999,996,000, equal to the sale value
  for:
  - evidence-3
  - what
- id: participants
  call: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  fn: participantCount()(uint256)
  is: 72
  says: 72 addresses registered for the sale
  for:
  - evidence-3
- id: paused
  call: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: team
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: contracts/projectSale/ProjectSale.sol
  line: 19
  has: '@author Finceptor'
  says: the verified source names Finceptor as the contract's author
  for:
  - project
- id: directdeposit
  source: '0x86b6ae1c53e737bb34ea3f275dcb750fd892e635'
  file: contracts/projectSale/ProjectSale.sol
  line: 459
  has: usdToken.safeTransferFrom(msg.sender, saleClaimAddress, _amount);
  says: deposit sends the USD token from the depositor to the sale claim address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-86b6ae1c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ProjectSale 0x86b6ae1c: verify (ProjectSale.sol lines 682-698) recovers the signer with ECDSA and
    returns hasRole(SIGNER, signer); register (line 348) and deposit (line 413) require it; grantRole/revokeRole
    let the role admin replace the signer. PQ-17 INFORMATIONAL candidate (source): breaks only if the signer account
    takes real code; sale sold out (72 participants), admins can reopen times and raise the cap. Open question kept:
    role holders and admin renunciation are only in logs. Project finceptor from verified source line 19. Refuter
    agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: verify recovers the signer with ECDSA and returns hasRole(SIGNER, signer); register and deposit require verify; grantRole/revokeRole are role-admin gated; the sale is sold out with 72 participants and admins can reopen times; the open question on role holders is stated as a question and keeps the card a candidate; checks all re-ran green at block 26,438,999."
  claims: "4cb1b1e9ea006e10a580677980fa2b330286c1e1d7aad13f033e6379e4bf854d"
related: []
---

## What happens

The register and deposit functions need an ECDSA signature from a signer-role account. If that signer takes real code, its signatures fail and both calls revert until a new key gets the role; an EIP-7702 delegation still works. The sale ended in September 2025 and is sold out; admins can reopen it.

## Evidence

- The [verified source](https://etherscan.io/address/0x86b6ae1c53e737bb34ea3f275dcb750fd892e635#code) recovers each register and deposit signature with ECDSA and checks the signer role.
- [`grantRole` and `revokeRole`](https://etherscan.io/address/0x86b6ae1c53e737bb34ea3f275dcb750fd892e635#code) let the role's admin replace the signer; the admin can also set new sale times and raise the cap.
- The [sale rounds](https://etherscan.io/address/0x86b6ae1c53e737bb34ea3f275dcb750fd892e635) ran from 12 to 23 September 2025 and the sale is sold out, with 72 participants.

## Reviewer notes

### Mechanism

`verify` (ProjectSale.sol lines 682-698) builds an EIP-712 digest of (address, timestamp), recovers the signer with `ECDSA.recover` and returns `hasRole(SIGNER, signer)`. `register` (line 348) and `deposit` (line 413) both require `verify(msg.sender, _timestamp, _signature)`; `register` is limited to the registration window and `deposit` to the staking or public round. The SIGNER role is an AccessControl role: `grantRole` and `revokeRole` (AccessControl.sol lines 145 and 160) are callable by its admin, which `getRoleAdmin(SIGNER)` returns as DEFAULT_ADMIN_ROLE; the constructor grants both roles to the deployer (ProjectSale.sol lines 210-211). Under EIP-8151 `ecrecover` returns no address for an account with real code, `ECDSA.recover` reverts, and both calls fail for that signer until a new key holds SIGNER. At block 26,438,999 the rounds ended on 23 September 2025, totalSaleValue equals totalSaleValueCap (sold out, 72 participants), paused is false and `_saleStatus` is 0 (NOT_FINALIZED), so admin-only `updateTimes` (line 289) and `setSaleCap` (line 214) can reopen the sale. `deposit` transfers the USD token from the depositor directly to saleClaimAddress (line 459).

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: No ERC-1271 path: verify calls ECDSA.recover and hasRole directly (ProjectSale.sol lines 682-698).
- Ruled out: No fixed gas amount: ECDSA.recover calls the ecrecover precompile directly (ECDSA.sol line 139); nothing in ProjectSale caps gas to it.
- Ruled out: Not signature-rechecked: register and deposit check the signature in the same call that uses it, and the signer can renounce its own role (AccessControl.sol line 181) without migrating.
- Ruled out: Not signed-shortcut-lost: the recovered address is checked against the contract's signer role, not the caller or a named user; the user calls register and deposit directly.
- Ruled out: The sale is closed and sold out at the block, but updateTimes only checks NOT_FINALIZED (storage slot 6 low byte is 0) and both updateTimes and setSaleCap are admin-only, so a live admin can reopen it; paused() is false.
- Ruled out: Role membership at the block is only in event logs, not read here; the constructor granted SIGNER and DEFAULT_ADMIN_ROLE to the deployer (lines 210-211), and the card asks who holds them.
- Ruled out: 11 other addresses run the same code; this card is this address alone. The header value is $0 (0 ETH and no priced tokens); deposits go straight to saleClaimAddress.

### Questions

- Which addresses hold the SIGNER and DEFAULT_ADMIN_ROLE roles at block 26,438,999, and has the default admin role been renounced? The constructor granted both roles to the deployer; membership changes are only in event logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
