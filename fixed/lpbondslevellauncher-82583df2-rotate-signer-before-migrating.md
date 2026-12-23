---
id: lpbondslevellauncher-82583df2-rotate-signer-before-migrating
format: 2
title: Bond level launches stop if the oracle key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the oracle key's account moves to real code; the admin Safe can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82583df2f93390eb6387a73d098ba2d71dd95f37'
  name: LPBondsLevelLauncher
  project: energi-core
  code: verified
  code_url: https://etherscan.io/address/0x58ed060a7f93e8a44c55d71107313c611391975e#code
  proxy_of: '0x58ed060a7f93e8a44c55d71107313c611391975e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x50a1ae6fc3ca527a1a845078839750a020348b4b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the oracle key with setSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: launch
  source: '0x58ed060a7f93e8a44c55d71107313c611391975e'
  file: contracts/launchpad/LPBondsLevelLauncher.sol
  line: 280
  has: function launchLevel(LevelParams calldata params) external nonReentrant whenNotPaused {
  says: launchLevel carries no role check
  for:
  - what
- id: verify
  source: '0x58ed060a7f93e8a44c55d71107313c611391975e'
  file: contracts/launchpad/LPBondsLevelLauncher.sol
  lines:
  - 1126
  - 1127
  has: 'require(recoveredSigner == signer, "LPBondsLevelLauncher: Invalid signature");'
  says: the quote's signer is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: hop-mint
  source: '0x58ed060a7f93e8a44c55d71107313c611391975e'
  file: contracts/launchpad/LPBondsLevelLauncher.sol
  line: 689
  has: _verifySignature(basePositionId, hop.amount0, hop.amount1, hop.signature, caller);
  says: launchToTarget's mint hops check the same signature
  for:
  - what
- id: hop-deploy
  source: '0x58ed060a7f93e8a44c55d71107313c611391975e'
  file: contracts/launchpad/LPBondsLevelLauncher.sol
  line: 753
  has: _verifySignature(originBasePositionId, hop.amount0, hop.amount1, hop.signature, caller);
  says: launchToTarget's deploy hops check the same signature
  for:
  - what
- id: setter
  source: '0x58ed060a7f93e8a44c55d71107313c611391975e'
  file: contracts/launchpad/LPBondsLevelLauncher.sol
  lines:
  - 967
  - 973
  has: function setSigner(address newSigner) external onlyRole(ADMIN_ROLE) {
  says: setSigner replaces the stored key; it needs ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: oracle-key
  source: '0x58ed060a7f93e8a44c55d71107313c611391975e'
  file: contracts/launchpad/LPBondsLevelLauncher.sol
  line: 229
  has: Trusted oracle key (lp-bond-amount-fetcher)
  says: the signer is the team's price oracle key
  for:
  - action
- id: pull
  source: '0x58ed060a7f93e8a44c55d71107313c611391975e'
  file: contracts/launchpad/LPBondsLevelLauncher.sol
  line: 345
  has: IERC20(_gmi).safeTransferFrom(caller, address(this), seedGmiAmount + feeAmount);
  says: a launch pulls the caller's GMI through the contract
  for:
  - whose
- id: team
  source: '0x58ed060a7f93e8a44c55d71107313c611391975e'
  file: contracts/launchpad/LPBondsLevelLauncher.sol
  line: 18
  has: /// @author Energi Core
  says: the verified source names Energi Core as its author
  for:
  - project
- id: signer
  call: '0x82583df2f93390eb6387a73d098ba2d71dd95f37'
  fn: signer()(address)
  is: '0x300b46f9dd871d2aca4f36a833f02274b3989912'
  says: the stored oracle key is set
  for:
  - what
- id: signer-code
  code: '0x300b46f9dd871d2aca4f36a833f02274b3989912'
  is: empty
  says: the oracle key's account has no code at the block
  for:
  - notes
- id: nonce-now
  call: '0x82583df2f93390eb6387a73d098ba2d71dd95f37'
  fn: nonce()(uint256)
  is: 14
  says: 14 signed quotes have been accepted
  for:
  - what
- id: nonce-before
  call: '0x82583df2f93390eb6387a73d098ba2d71dd95f37'
  fn: nonce()(uint256)
  is: 13
  at: 26300000
  says: one signed quote was accepted after block 26,300,000
  for:
  - what
- id: paused
  call: '0x82583df2f93390eb6387a73d098ba2d71dd95f37'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: role-admin
  call: '0x82583df2f93390eb6387a73d098ba2d71dd95f37'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x60ce6f9071462af38ad20aa22d9934a528d97ec5'
  is: true
  says: the Safe holds ADMIN_ROLE, which setSigner needs
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role-old
  call: '0x82583df2f93390eb6387a73d098ba2d71dd95f37'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x8c2376446bc23a2287a43fbd08dbb274c0f11024'
  is: false
  says: the stored adminMultiSig no longer holds ADMIN_ROLE
  for:
  - notes
- id: safe-threshold
  call: '0x60ce6f9071462af38ad20aa22d9934a528d97ec5'
  fn: getThreshold()(uint256)
  is: 3
  says: the admin Safe needs 3 of its owners
  for:
  - evidence-2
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
- who: r76-82583df2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; Energi LPBondsLevelLauncher proxy launches check an ECDSA quote
    against the stored oracle key; the admin Safe (3 of 6) can setSigner. Live: nonce rose after block 26,300,000.
    Added by reader-76 step 5. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: launch quotes recovered and compared with stored oracle key; admin Safe setSigner; live: 14 accepted, recent"
  claims: "099a4c862377f7315b15e5e17fc43ff9dc3da3f703c3412920b9662abdbcbd73"
related: []
---

## What happens

Anyone can launch a bond level here, but only with a price quote signed by the stored oracle key; 14 were accepted, the last within 139,000 blocks. If that key's account moves to real code, launches stop until the admin Safe sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x58ed060a7f93e8a44c55d71107313c611391975e#code) recovers the quote's signer with ECDSA and requires it to equal the stored signer.
- setSigner replaces the key; a [Safe that needs 3 owners](https://etherscan.io/address/0x60ce6f9071462af38ad20aa22d9934a528d97ec5) holds the role it requires.

## Reviewer notes

### Mechanism

The proxy runs LPBondsLevelLauncher (implementation 0x58ed060a). launchLevel (line 280, no role check, whenNotPaused) requires a non-zero signer (line 307) and calls _resolveSeedGmiAmount, which increments nonce and calls _verifySignature; launchToTarget calls _verifySignature for both mint hops (line 689) and deploy hops (line 753). _verifySignature (lines 1122-1127) builds an EIP-191 hash of (positionId, amount0, amount1, this, nonce, caller), recovers it with OpenZeppelin ECDSA and requires the result to equal the stored signer. setSigner (lines 967-973, onlyRole(ADMIN_ROLE)) replaces it. At block 26,438,999 the signer is 0x300b46f9, an account with no code and nonce 0 (it only signs off-chain); the contract is not paused; DEX ids 1 and 2 are registered and active; the operator registry is set; nonce is 14, and was 13 at block 26,300,000, so a signed launch succeeded within the last 140,000 blocks. ADMIN_ROLE, DEFAULT_ADMIN_ROLE and MAINTAINER_ROLE are held by the Safe 0x60ce6f90 (version 1.4.1, threshold 3, six owners), which also owns the ProxyAdmin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySignature has none (lines 1122-1127).
- Ruled out: the old note's open question on who can call setSigner: adminMultiSig 0x8c237644 holds none of the three roles at the block (hasRole false); the Safe 0x60ce6f90 holds all three.
- Ruled out: a closed path: the contract is not paused, the signer is set, and nonce rose from 13 to 14 between blocks 26,300,000 and 26,438,999.
- Ruled out: a rated issue under EIP-8151 alone: OpenZeppelin ECDSA calls the precompile with all remaining gas; the dossier lists no replays.
- Ruled out: funds at stake here: the address holds 0 ETH and about 0.0000021 GMI at the block; recoverERC20 and recoverETH (DEFAULT_ADMIN_ROLE) move anything held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
