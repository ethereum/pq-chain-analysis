---
id: vault-a42409dc-rotate-signer-before-migrating
format: 2
title: XBorg vault's whitelist signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelisted deposits stop if the signer's account takes real code; the manager can replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  name: Vault
  project: xborg
  code: verified
  code_url: https://etherscan.io/address/0x2fbd994e736b4ecc83393486b78a7d608b2a3cb7#code
  proxy_of: '0x2fbd994e736b4ecc83393486b78a7d608b2a3cb7'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa8ad3b7407031091f27af3bfedf170edc77cf761'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setWhitelistSigner with a new key before the whitelist signer's account moves to real code.
evidence_level: source
checks:
- id: impl
  storage: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002fbd994e736b4ecc83393486b78a7d608b2a3cb7'
  says: the proxy runs the Vault implementation 0x2fbd994e
  for:
  - notes
- id: author
  source: '0x2fbd994e736b4ecc83393486b78a7d608b2a3cb7'
  file: contracts/Vault.sol
  line: 14
  has: /// @author XBorg
  says: the verified source names XBorg as its author
  for:
  - project
  - what
- id: ecdsa
  source: '0x2fbd994e736b4ecc83393486b78a7d608b2a3cb7'
  file: contracts/Vault.sol
  line: 112
  has: require(data.toEthSignedMessageHash().recover(_signature) == whitelistSigner, "WRONG_SIGNATURE");
  says: whitelistDeposit requires the ECDSA-recovered address to equal the stored whitelistSigner
  for:
  - evidence-1
  - justification
  - what
- id: msg
  source: '0x2fbd994e736b4ecc83393486b78a7d608b2a3cb7'
  file: contracts/Vault.sol
  line: 111
  has: bytes32 data = keccak256(abi.encodePacked(_index, msg.sender));
  says: the signed message is the fundraise index and the depositor
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x2fbd994e736b4ecc83393486b78a7d608b2a3cb7'
  file: contracts/Vault.sol
  lines:
  - 201
  - 205
  has: function setWhitelistSigner(address _whitelistSigner) external onlyRole(MANAGER_ROLE) {
  says: the manager role can replace the whitelist signer
  for:
  - action
  - evidence-2
  - justification
- id: create
  source: '0x2fbd994e736b4ecc83393486b78a7d608b2a3cb7'
  file: contracts/Vault.sol
  line: 86
  has: ) external onlyRole(MANAGER_ROLE) {
  says: createFundraise is open to the manager role
  for:
  - what
- id: upgrade
  source: '0x2fbd994e736b4ecc83393486b78a7d608b2a3cb7'
  file: contracts/Vault.sol
  line: 276
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: the default admin role authorises upgrades
  for:
  - admin
- id: signer
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: whitelistSigner()(address)
  is: '0x1efe3c7f31f2dee70e9655fd57ea7021e2d649c3'
  says: the stored whitelist signer
  for:
  - what
- id: signercode
  code: '0x1efe3c7f31f2dee70e9655fd57ea7021e2d649c3'
  is: empty
  says: the whitelist signer has no code at the block
  for:
  - what
- id: manager
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - 0
  is: '0xa8ad3b7407031091f27af3bfedf170edc77cf761'
  says: the holder of MANAGER_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mgrcount
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  is: 1
  says: one account holds MANAGER_ROLE
  for:
  - evidence-2
- id: mgrnonce
  nonce: '0xa8ad3b7407031091f27af3bfedf170edc77cf761'
  min: 552
  says: 'the manager account has sent 552 transactions: a live key'
  for:
  - action
- id: admin
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xa8ad3b7407031091f27af3bfedf170edc77cf761'
  says: the holder of DEFAULT_ADMIN_ROLE, which authorises upgrades
  for:
  - admin
- id: admincount
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds DEFAULT_ADMIN_ROLE
  for:
  - admin
- id: total
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: totalFundraises()(uint256)
  is: 4
  says: four fundraises were created
  for:
  - what
- id: run0
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: getFundraiseRunning(uint256)(bool)
  args:
  - 0
  is: false
  says: fundraise 0 is not running
  for:
  - what
- id: run1
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: getFundraiseRunning(uint256)(bool)
  args:
  - 1
  is: false
  says: fundraise 1 is not running
  for:
  - what
- id: run2
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: getFundraiseRunning(uint256)(bool)
  args:
  - 2
  is: false
  says: fundraise 2 is not running
  for:
  - what
- id: run3
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: getFundraiseRunning(uint256)(bool)
  args:
  - 3
  is: false
  says: fundraise 3 is not running
  for:
  - what
- id: wl0
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: getFundraiseWhitelisted(uint256)(bool)
  args:
  - 0
  is: false
  says: fundraise 0 does not use the whitelist
  for:
  - what
- id: wl1
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: getFundraiseWhitelisted(uint256)(bool)
  args:
  - 1
  is: false
  says: fundraise 1 does not use the whitelist
  for:
  - what
- id: wl2
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: getFundraiseWhitelisted(uint256)(bool)
  args:
  - 2
  is: false
  says: fundraise 2 does not use the whitelist
  for:
  - what
- id: wl3
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: getFundraiseWhitelisted(uint256)(bool)
  args:
  - 3
  is: false
  says: fundraise 3 does not use the whitelist
  for:
  - what
- id: c0
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: getFundraiseCompleted(uint256)(bool)
  args:
  - 0
  is: true
  says: fundraise 0 is completed
  for:
  - what
- id: c1
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: getFundraiseCompleted(uint256)(bool)
  args:
  - 1
  is: true
  says: fundraise 1 is completed
  for:
  - what
- id: c2
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: getFundraiseCompleted(uint256)(bool)
  args:
  - 2
  is: true
  says: fundraise 2 is completed
  for:
  - what
- id: c3
  call: '0xa42409dc86055ed41c2e6c5a1c060f90b24690f5'
  fn: getFundraiseCompleted(uint256)(bool)
  args:
  - 3
  is: true
  says: fundraise 3 is completed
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
- who: r-a42409dc, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Vault proxy whitelistDeposit checks its own whitelistSigner; manager can setWhitelistSigner.
    Dormant. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "89b95e651020f7e4ee517f721013c28486f46752bd15e3114831d1616eeced67"
related: []
---

## What happens

XBorg's vault takes deposits to a whitelisted fundraise only with an ECDSA signature from its whitelist signer. If that signer's account takes real code, those deposits fail; an EIP-7702 delegation still works. All four fundraises are completed, none whitelisted; the manager can open new ones.

## Evidence

- [whitelistDeposit](https://etherscan.io/address/0x2fbd994e736b4ecc83393486b78a7d608b2a3cb7#code) recovers the signer of the fundraise index and the sender and requires it to equal whitelistSigner.
- [setWhitelistSigner](https://etherscan.io/address/0x2fbd994e736b4ecc83393486b78a7d608b2a3cb7#code) lets the manager role replace the signer; one account holds that role.

## Reviewer notes

### Mechanism

The proxy delegates to the Vault implementation named in its EIP-1967 slot. whitelistDeposit (Vault.sol lines 110-114) hashes the fundraise index and msg.sender, recovers the signer with ECDSA and requires it to equal the stored whitelistSigner, then deposits. deposit (lines 116-119) needs no signature but reverts when the fundraise has whitelistEnabled. _deposit requires the fundraise to be running and respects the tier allocations. setWhitelistSigner (lines 201-205) and setWhitelist (line 197) are MANAGER_ROLE-only; createFundraise (lines 77-108) is MANAGER_ROLE-only. At the block the whitelist signer is an account with no code; the single MANAGER_ROLE and DEFAULT_ADMIN_ROLE holder is an account with no code and nonce 552. All four fundraises have ended and have whitelistEnabled false, so the signed path is dormant until the manager creates a whitelisted fundraise.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: whitelistDeposit compares only the ECDSA-recovered address (line 112).
- Ruled out: a closed path: the manager role holder is a live account (nonce 552, no code) that can create a new whitelisted fundraise (line 86).
- Ruled out: a direct path: deposit needs no signature but reverts on whitelisted fundraises (line 117); the manager can turn the whitelist off per fundraise with setWhitelist (line 197).
- Ruled out: unused implementation: this is the proxy in use, with its own signer, roles and four fundraises; the implementation 0x2fbd994e was removed as not in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
