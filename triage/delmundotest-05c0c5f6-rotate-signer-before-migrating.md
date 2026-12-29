---
id: delmundotest-05c0c5f6-rotate-signer-before-migrating
format: 2
title: Mint voucher signer is a role holder recovered with ECDSA
status: candidate
severity: INFORMATIONAL
justification: The voucher signer is recovered with ECDSA and must hold MINTER_ROLE; the holder read here has no
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  name: DelMundoTest
  code: verified
  code_url: https://etherscan.io/address/0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059#code
  copies: 3
  family: 9dc976f26b6bfb9b8bc884f0db058c72
  admin: '0x348f389d3c8b68cdb089e101b2e6838ffff7a20e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  file: src/DelMundoTest.sol
  line: 23
  has: contract DelMundoTest is OwnableBasic
  says: the contract is named DelMundoTest
  for:
  - name
- id: redeem-hdr
  source: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  file: src/DelMundoTest.sol
  line: 319
  has: function redeem(NFTVoucher calldata voucher, bytes32[] calldata merkleProof)
  says: redeem takes a voucher
  for:
  - evidence-1
  - what
- id: redeem-fn
  source: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  file: src/DelMundoTest.sol
  lines:
  - 319
  - 343
  has: if (isWhitelistPeriodActive()) {
  says: 'the whole redeem body: a whitelist branch, then the minting call'
  for:
  - what
- id: redeem-call
  source: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  file: src/DelMundoTest.sol
  line: 342
  has: return _mintWithVoucher(voucher);
  says: redeem calls the minting function
  for:
  - evidence-1
  - what
- id: mint-fn
  source: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  file: src/DelMundoTest.sol
  lines:
  - 349
  - 378
  has: function _mintWithVoucher(NFTVoucher calldata voucher) internal returns (uint256) {
  says: the whole minting function
  for:
  - evidence-1
- id: verify-line
  source: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  file: src/DelMundoTest.sol
  line: 351
  has: address signer = _verify(voucher);
  says: the minting function takes the signer from the verify function
  for:
  - what
- id: verify-fn
  source: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  file: src/DelMundoTest.sol
  lines:
  - 305
  - 308
  has: function _verify(NFTVoucher calldata voucher) internal view returns (address) {
  says: the whole verify function
  for:
  - evidence-1
- id: recover
  source: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  file: src/DelMundoTest.sol
  line: 307
  has: return ECDSA.recover(digest, voucher.signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role-line
  source: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  file: src/DelMundoTest.sol
  line: 353
  has: if (!hasRole(MINTER_ROLE, signer)) {
  says: a signer without the minter role is refused
  for:
  - evidence-1
  - justification
  - what
- id: minter-role
  call: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  fn: MINTER_ROLE()(bytes32)
  is: '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  says: the role id of MINTER_ROLE
  for:
  - what
- id: grant-log
  logs: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  from: 24261424
  to: 24261424
  has: 348f389d3c8b68cdb089e101b2e6838ffff7a20e
  says: in block 24,261,424 the minter role was granted to the account 0x348f389d3c8b68cdb089e101b2e6838ffff7a20e
  for:
  - what
- id: has-role
  call: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x348f389d3c8b68cdb089e101b2e6838ffff7a20e'
  is: true
  says: that account holds the minter role at the block
  for:
  - what
- id: holder-code
  code: '0x348f389d3c8b68cdb089e101b2e6838ffff7a20e'
  is: empty
  says: that account has no code at the block
  for:
  - justification
  - what
- id: holder-nonce
  nonce: '0x348f389d3c8b68cdb089e101b2e6838ffff7a20e'
  is: 548
  says: that account has a nonce of 548
  for:
  - what
- id: admin-role
  call: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role of the minter role is the zero role
  for:
  - notes
- id: zero-held
  call: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x348f389d3c8b68cdb089e101b2e6838ffff7a20e'
  is: false
  says: that account does not hold the zero role
  for:
  - notes
- id: grant-guard
  source: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole is guarded by the role's admin role
  for:
  - notes
- id: ws-start
  call: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  fn: whitelistStartTime()(uint256)
  is: 1768724747
  says: the whitelist start reads 1768724747
  for:
  - what
- id: ws-end
  call: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  fn: whitelistEndTime()(uint256)
  is: 1768731947
  says: the whitelist end reads 1768731947
  for:
  - what
- id: safe-hdr
  source: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  file: src/DelMundoTest.sol
  line: 380
  has: function safeMint(address to, uint256 tokenId)
  says: safeMint takes a recipient and a token id, no voucher
  for:
  - what
- id: safe-guard
  source: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  file: src/DelMundoTest.sol
  line: 381
  has: external onlyRay
  says: safeMint carries the onlyRay modifier
  for:
  - what
- id: onlyray-line
  source: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  file: src/DelMundoTest.sol
  line: 107
  has: if (!hasRole(ADMIN_ROLE, msg.sender)) {
  says: onlyRay refuses a caller without ADMIN_ROLE
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x05c0c5f6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The voucher signer is recovered with ECDSA and must hold MINTER_ROLE; the
    holder read here has no code. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ECDSA.recover at DelMundoTest.sol:307, hasRole(MINTER_ROLE) at :353, holder no code/nonce 548, whitelist times read; live state stated as unread in a candidate."
  claims: "9806f8c26d9dc23661179bdabe6e9e032e5d27a7958368554c0b3c5ab9117332"
related: []
---

## What happens

redeem recovers a voucher signer with ECDSA; it must hold MINTER_ROLE. A holder has no code and nonce 548. The whitelist start and end read 1768724747 and 1768731947. safeMint carries onlyRay, which refuses a caller without ADMIN_ROLE. Whether redeem can run now was not read here.

## Evidence

- [redeem](https://etherscan.io/address/0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059#code) passes the voucher to a function that recovers its signer with ECDSA and checks the role.

## Reviewer notes

### Mechanism

redeem-fn: the whole redeem body; redeem-call: it calls the minting function; verify-line and recover: the signer is recovered with ECDSA; role-line: the signer must hold MINTER_ROLE (minter-role is its id). grant-log and has-role: one account holds the role at the block; holder-code and holder-nonce read that account. admin-role, zero-held and grant-guard: the grant function is guarded by the role's admin role, which reads zero, and the account does not hold zero.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: verify-fn and mint-fn: the whole _verify body and the whole minting function; their text is what each check shows, nothing else is claimed about them.

### Questions

- Whether any account holds the role that guards grantRole and revokeRole for the minter role (only RoleGranted logs show it): not read, so who can replace the minter is unread.
- Whether the ERC-721C transfer hooks accept the mint, so whether redeem completes for a valid voucher: not read.
- Whether the block time is past the whitelist end is not stated here; the guards of redeem beyond the lines read are unread.
- safeMint's body was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: confirmed (check zero-held) the minter-role holder (0x348f389d) does not itself hold the zero/admin role that guards grantRole; could not identify who does (getRoleMemberCount is absent, so the role is not enumerable, and a wider log scan is out of reach here). Moved from fixed/ to triage/, still a candidate, pending that answer.
