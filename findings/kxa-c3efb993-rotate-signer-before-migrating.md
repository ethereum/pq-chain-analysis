---
id: kxa-c3efb993-rotate-signer-before-migrating
format: 2
title: KxA allowlist signers must rotate their keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code, and the mint window is closed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3efb993c5bbedf1ad08bd202efd15d83e6d4d5f'
  name: KxA
  project: alexandria-labs
  code: verified
  code_url: https://etherscan.io/address/0x2364cb35e20e95a8577b1a112483af36aac318f6#code
  proxy_of: '0x2364cb35e20e95a8577b1a112483af36aac318f6'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa760bcd059b8d23f719d8ca3a020060949725f8e'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Grant the allowlist role, then replace a signer key with setAllowlistSigners before moving that signer's
  account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2364cb35e20e95a8577b1a112483af36aac318f6'
  file: contracts/KxA.sol
  line: 426
  has: address allowlistSigner = digest.recover(_signature);
  says: the allowlist signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2364cb35e20e95a8577b1a112483af36aac318f6'
  file: contracts/KxA.sol
  lines:
  - 427
  - 431
  has: if (allowlistSigner == allowlistSigners[0]) {
  says: the recovered address is compared with the two stored signer keys, for 1 or 2 free mints
  for:
  - evidence-1
  - what
- id: freemint
  source: '0x2364cb35e20e95a8577b1a112483af36aac318f6'
  file: contracts/KxA.sol
  lines:
  - 223
  - 228
  has: freeMints = _checkFreeMints(msg.sender, allowlistSignature);
  says: mintChapter1 lowers the buyer's payment by the free mints the signature grants
  for:
  - what
- id: zero
  source: '0x2364cb35e20e95a8577b1a112483af36aac318f6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 160
  has: if (signer == address(0)) {
  says: a zero recovery is an invalid signature, which recover turns into a revert
  for:
  - justification
  - what
- id: rotate
  source: '0x2364cb35e20e95a8577b1a112483af36aac318f6'
  file: contracts/KxA.sol
  lines:
  - 411
  - 413
  has: function setAllowlistSigners(address[] memory allowlistSigners_) external onlyRole(ALLOWLIST_ROLE) {
  says: a holder of ALLOWLIST_ROLE replaces the signer keys
  for:
  - action
  - evidence-2
- id: setend
  source: '0x2364cb35e20e95a8577b1a112483af36aac318f6'
  file: contracts/KxA.sol
  line: 196
  has: function setMintEndDate(uint256 newMintEndDate) external onlyRole(TOKEN_SETTER_ROLE) {
  says: a holder of TOKEN_SETTER_ROLE moves the end of the mint window
  for:
  - what
- id: team
  source: '0x2364cb35e20e95a8577b1a112483af36aac318f6'
  file: contracts/KxA.sol
  line: 28
  has: /// @custom:security-contact tech@alexandrialabs.xyz
  says: the verified source names Alexandria Labs as its security contact
  for:
  - project
- id: signer0
  call: '0xc3efb993c5bbedf1ad08bd202efd15d83e6d4d5f'
  fn: allowlistSigners(uint256)(address)
  args:
  - 0
  is: '0x772eb96ea213a03ab0a33df21741063ad2ddb049'
  says: the first allowlist signer key, read through the proxy
  for:
  - evidence-1
  - what
- id: signer1
  call: '0xc3efb993c5bbedf1ad08bd202efd15d83e6d4d5f'
  fn: allowlistSigners(uint256)(address)
  args:
  - 1
  is: '0x9a39119c463e5f981286d56355c64d9d5b06f90b'
  says: the second allowlist signer key, read through the proxy
  for:
  - evidence-1
  - what
- id: code0
  code: '0x772eb96ea213a03ab0a33df21741063ad2ddb049'
  is: empty
  says: the first signer key's account has no code at the block
  for:
  - notes
- id: code1
  code: '0x9a39119c463e5f981286d56355c64d9d5b06f90b'
  is: empty
  says: the second signer key's account has no code at the block
  for:
  - notes
- id: paused
  call: '0xc3efb993c5bbedf1ad08bd202efd15d83e6d4d5f'
  fn: paused()(bool)
  is: false
  says: mints are not paused at the block
  for:
  - notes
- id: end
  call: '0xc3efb993c5bbedf1ad08bd202efd15d83e6d4d5f'
  fn: mintEndDate()(uint256)
  is: 1681401600
  says: the mint window ended at 2023-04-13 16:00 UTC
  for:
  - justification
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time is 2026-11-18, after the end of the mint window
  for:
  - justification
  - what
- id: minted
  call: '0xc3efb993c5bbedf1ad08bd202efd15d83e6d4d5f'
  fn: totalSupply(uint256)(uint256)
  args:
  - 1
  is: 2046
  says: 2,046 chapter 1 tokens exist, so the collection was used
  for:
  - notes
- id: grant
  source: '0x2364cb35e20e95a8577b1a112483af36aac318f6'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 150
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: a holder of a role's admin role grants that role
  for:
  - action
  - evidence-2
- id: roleadmin
  source: '0x2364cb35e20e95a8577b1a112483af36aac318f6'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 134
  - 135
  has: return _roles[role].adminRole;
  says: a role's admin is its stored admin role, zero (DEFAULT_ADMIN_ROLE) unless set, and KxA never sets one
  for:
  - action
  - evidence-2
- id: alcount
  call: '0xc3efb993c5bbedf1ad08bd202efd15d83e6d4d5f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x26a560d834a19637eccba4611bbc09fb32970bb627da0a70f14f83fdc9822cbc'
  is: 0
  says: nobody holds ALLOWLIST_ROLE at the block
  for:
  - action
  - evidence-2
- id: adcount
  call: '0xc3efb993c5bbedf1ad08bd202efd15d83e6d4d5f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds DEFAULT_ADMIN_ROLE at the block
  for:
  - evidence-2
- id: admember
  call: '0xc3efb993c5bbedf1ad08bd202efd15d83e6d4d5f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xc45e44c23a25bf29b7cc6cc5cb6974ac6408ed63'
  says: the holder of DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
- id: admincode
  code: '0xc45e44c23a25bf29b7cc6cc5cb6974ac6408ed63'
  is: contract
  bytes: 171
  says: the DEFAULT_ADMIN_ROLE holder is a contract of 171 bytes
  for:
  - evidence-2
- id: splitter
  source: '0x2364cb35e20e95a8577b1a112483af36aac318f6'
  file: contracts/KxA.sol
  line: 128
  has: __PaymentSplitter_init(accounts_, paymentSplit_);
  says: the contract is a payment splitter that pays out only to the payees set when it was initialized
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c3efb993, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card says users'' funds, but what KxA holds is PaymentSplitter revenue paid only to
    its payees (the team); the card should say operator (the card was edited after this answer)'
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KxA proxy: chapter-1 free mints count only on an ECDSA signature from one of two stored allowlist
    signers; the mint window ended in 2023, so the path is dormant. Nobody holds the allowlist role; the one default
    admin, a contract, could grant it, whether it does stays a question. INFORMATIONAL (PQ-17), a migration notice.
    The refuter objected that the card called the money users''; the contract is a payment splitter paying its set
    payees, so the reader set whose to operator with a source check, resubmitted and kept the refuter''s answer
    as refute-before-edit.json.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: free mints compare ECDSA with two stored signers (ecdsa, match, freemint); window ended (end, now); role holders read: none for allowlist, one admin contract"
  claims: "592d928966060c3ab33f66296736e48ff838de1c07e46915da087ca1f7ae0eaf"
related: []
---

## What happens

A chapter 1 buyer gets one or two free mints for a signature from one of two stored signer keys. If a signer's account takes real code, its signatures make the mint revert; an EIP-7702 delegation keeps working. The mint window closed in April 2023; the token-setter role can move its end date.

## Evidence

- [The verified source](https://etherscan.io/address/0x2364cb35e20e95a8577b1a112483af36aac318f6#code) recovers the allowlist signature with ECDSA and compares it with the two stored signer keys.
- Nobody holds the role that calls setAllowlistSigners; the [admin contract](https://etherscan.io/address/0xc45e44c23a25bf29b7cc6cc5cb6974ac6408ed63) holds the role that can grant it.

## Reviewer notes

### Mechanism

The proxy runs KxA. mintChapter1 checks the mint window (mintStartDate, mintEndDate) and mintLimit; with a non-empty signature it calls _checkFreeMints, which rejects a used signature, recovers the signer of the caller's address hash with ECDSA and grants 1 free mint for allowlistSigners[0] and 2 for allowlistSigners[1]; any other signer gives 0 and the buyer pays full price. The mint passes the whenNotPaused hook. Under EIP-8151 a signer with real code recovers the zero address, which the ECDSA library turns into a revert, so the mint with that signature fails. At the block: both signer keys are accounts without code; the contract is not paused; mintEndDate is 1681401600 (2023-04-13) against a block time of 1794969479 (2026-11-18), so the signed path is dormant; 2,046 chapter 1 tokens exist. setAllowlistSigners (ALLOWLIST_ROLE) replaces the keys and setMintEndDate (TOKEN_SETTER_ROLE) reopens the window. Nobody holds ALLOWLIST_ROLE. KxA never calls _setRoleAdmin, so every role's admin is DEFAULT_ADMIN_ROLE, whose one holder is the contract 0xc45e…ed63 (171 bytes, not read); grantRole lets it grant ALLOWLIST_ROLE and TOKEN_SETTER_ROLE. Whether that contract can make the call is not shown.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _checkFreeMints has none.
- Ruled out: a zero recovery matching an unset key: the ECDSA library reverts on the zero address before the comparison.
- Ruled out: the implementation 0x2364cb35 alone: its constructor disables initializers; this proxy is the address in use.

### Questions

- Can the DEFAULT_ADMIN_ROLE holder 0xc45e44c23a25bf29b7cc6cc5cb6974ac6408ed63, a 171-byte contract whose code was not read, call grantRole on this proxy? If it cannot, nobody shown can replace the allowlist keys, and only an UPGRADER_ROLE holder (not read) could change the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
