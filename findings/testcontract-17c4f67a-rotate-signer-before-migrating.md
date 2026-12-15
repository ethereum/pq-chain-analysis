---
id: testcontract-17c4f67a-rotate-signer-before-migrating
format: 2
title: Test NFT mint stops if its signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; an admin can set a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17c4f67a59888a3755bb7fcb09e48e6caacd7c6a'
  name: TestContract
  code: verified
  code_url: https://etherscan.io/address/0xef23ca97b249bf8f5d2c0cfceab9e2d4f1829d31#code
  proxy_of: '0xef23ca97b249bf8f5d2c0cfceab9e2d4f1829d31'
  copies: 3
  family: 882b281b59611652eade8d32893d7500
  upgradeable: 'yes'
  admin: '0x9ed0ffe0ad96ac63a51744358d51b85c9b13dd57'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xef23ca97b249bf8f5d2c0cfceab9e2d4f1829d31'
  file: contracts/TestContract.sol
  line: 141
  has: if (ECDSAUpgradeable.recover(hash, signature) != SIGNER_ADDRESS) {
  says: mint recovers the pass with ECDSA and requires the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xef23ca97b249bf8f5d2c0cfceab9e2d4f1829d31'
  file: contracts/TestContract.sol
  lines:
  - 181
  - 184
  has: SIGNER_ADDRESS = signer_;
  says: setSigner lets a holder of ROLE_SIGNER_ADMIN replace the signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: grant
  source: '0xef23ca97b249bf8f5d2c0cfceab9e2d4f1829d31'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 150
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the admin role of a role can grant it
  for:
  - action
- id: roleadmin
  call: '0x17c4f67a59888a3755bb7fcb09e48e6caacd7c6a'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x62f52358bd865b5db57a42baff62c914f73e3c8453a19367397e6405830b9780'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers ROLE_SIGNER_ADMIN
  for:
  - action
- id: signer-default-admin
  call: '0x17c4f67a59888a3755bb7fcb09e48e6caacd7c6a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4d722af7abfb720dcaaa2bf0bd96a49b816ca843'
  is: 'true'
  says: the signer account holds DEFAULT_ADMIN_ROLE, so it can grant ROLE_SIGNER_ADMIN
  for:
  - action
- id: signer
  call: '0x17c4f67a59888a3755bb7fcb09e48e6caacd7c6a'
  fn: SIGNER_ADDRESS()(address)
  is: '0x4d722af7abfb720dcaaa2bf0bd96a49b816ca843'
  says: the stored signer key at the block
  for:
  - what
- id: signer-eoa
  code: '0x4d722af7abfb720dcaaa2bf0bd96a49b816ca843'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
  - what
- id: supply
  call: '0x17c4f67a59888a3755bb7fcb09e48e6caacd7c6a'
  fn: totalSupply()(uint256)
  is: '3'
  says: 3 tokens are minted
  for:
  - what
- id: max
  call: '0x17c4f67a59888a3755bb7fcb09e48e6caacd7c6a'
  fn: MAX_SUPPLY()(uint256)
  is: '10'
  says: the cap is 10 tokens
  for:
  - what
- id: name
  call: '0x17c4f67a59888a3755bb7fcb09e48e6caacd7c6a'
  fn: name()(string)
  is: TestToken
  says: the token is named TestToken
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
- who: r-17c4f67a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TestContract, a proxied ERC721A test NFT whose mint takes a pass signed with ECDSA by one stored
    signer (SIGNER_ADDRESS); 3 of 10 tokens minted, so the path is open. PQ-17 migration notice, re-rated LOW to
    INFORMATIONAL: it breaks only if the signer''s account takes real code, and setSigner (ROLE_SIGNER_ADMIN, granted
    by DEFAULT_ADMIN_ROLE, which the signer account itself holds) replaces the key first. The refuter agreed on
    every part. Kept a candidate with the author''s two open questions (who holds ROLE_SIGNER_ADMIN, which needs
    RoleGranted logs; unpriced tokens held). No corrections.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires ECDSA recover to equal SIGNER_ADDRESS (TestContract.sol:141), setSigner rotates it (181-184), and the signer holds DEFAULT_ADMIN_ROLE, the admin of ROLE_SIGNER_ADMIN; the path is live at 3 of 10."
  claims: "95c63dd29a42085a1c4ed029273ca3d312bd2dada818c21bfc0ad33b07a1b6b9"
related: []
---

## What happens

This test NFT mints a token to a buyer only with a mint pass signed with ECDSA by one stored signer key; 3 of its 10 tokens are minted. If the signer's account takes real code, every pass is refused until a new key is set; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xef23ca97b249bf8f5d2c0cfceab9e2d4f1829d31#code) recovers the pass with ECDSA and reverts unless it is the stored signer; setSigner replaces that key.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy to TestContract (ERC721A). mint (TestContract.sol lines 105-146) hashes msg.sender, allowedQuantity, startTime, endTime and the contract address, recovers it with ECDSAUpgradeable.recover and reverts InvalidSignature unless the result equals SIGNER_ADDRESS (line 141). The sale window is carried in each signed pass, so no stored phase closes the path; supply is 3 of MAX_SUPPLY 10. setSigner (lines 181-184) lets a holder of ROLE_SIGNER_ADMIN replace SIGNER_ADDRESS. ROLE_SIGNER_ADMIN's admin role is DEFAULT_ADMIN_ROLE, held at the block by the signer account 0x4d722af7abfb720dcaaa2bf0bd96a49b816ca843 itself (an account without code), so it can grant ROLE_SIGNER_ADMIN by a direct call (grantRole, line 150) and rotate the key, even after its account takes code, since roles are checked by msg.sender. devMint (ROLE_DEPLOY_ADMIN) mints without a signature, but only to admins.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: mint has none (lines 137-143).
- Ruled out: a fixed gas amount for the recovery: ECDSAUpgradeable.recover uses Solidity's ecrecover, which forwards the gas available.
- Ruled out: the address unused as an implementation: the proxy is initialized; SIGNER_ADDRESS is set and 3 tokens are minted at the block.
- Ruled out: a closed path: no stored start, end or pause gates mint; the times come from the signed pass, and MAX_SUPPLY (10) is not reached (3).
- Ruled out: a buyer's own loss: the signed key is the operator's, not the buyer's; buyers act by direct call under onlyEOA.

### Questions

- Which account holds ROLE_SIGNER_ADMIN at block 26,438,999? Neither the signer nor the treasury does; it needs the RoleGranted logs of 0x17c4f67a59888a3755bb7fcb09e48e6caacd7c6a for role 0x62f52358bd865b5db57a42baff62c914f73e3c8453a19367397e6405830b9780.
- Does the address hold any unpriced token? Its ERC-20 transfer history was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
