---
id: reperc1155upgradeable-a78f7ca1-rotate-signer-before-migrating
format: 2
title: Achievement token mints stop if its signer moves to real code unrotated
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; an admin can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa78f7ca187419753a2c7ebeb9a3ea67dbddf8d99'
  name: REPERC1155Upgradeable
  code: verified
  code_url: https://etherscan.io/address/0x1c211646cb99d1557f93f06ce56c302b9493c02d#code
  proxy_of: '0x1c211646cb99d1557f93f06ce56c302b9493c02d'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Add a new signer with addSigner and remove the old one before moving the signer's account to real code.
evidence_level: source
checks:
- id: mint-fn
  source: '0x1c211646cb99d1557f93f06ce56c302b9493c02d'
  file: src/REPERC1155Upgradeable.sol
  lines:
  - 213
  - 218
  has: _verifyAndConsume(req, sig, uris);
  says: mintWithSignature verifies a signed request before it mints
  for:
  - what
  - whose
- id: recover-mint
  source: '0x1c211646cb99d1557f93f06ce56c302b9493c02d'
  file: src/REPERC1155Upgradeable.sol
  line: 407
  has: address recovered = ECDSA.recover(digest, sig);
  says: the mint signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role-mint
  source: '0x1c211646cb99d1557f93f06ce56c302b9493c02d'
  file: src/REPERC1155Upgradeable.sol
  line: 408
  has: if (!hasRole(SIGNER_ROLE, recovered)) revert InvalidSigner();
  says: the recovered address must hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: recover-uri
  source: '0x1c211646cb99d1557f93f06ce56c302b9493c02d'
  file: src/REPERC1155Upgradeable.sol
  line: 467
  has: address recovered = ECDSA.recover(digest, sig);
  says: the URI update signature is recovered with ECDSA
  for:
  - what
- id: role-uri
  source: '0x1c211646cb99d1557f93f06ce56c302b9493c02d'
  file: src/REPERC1155Upgradeable.sol
  line: 468
  has: if (!hasRole(SIGNER_ROLE, recovered)) revert InvalidSigner();
  says: the URI update signer must hold the signer role
  for:
  - what
- id: ecrecover
  source: '0x1c211646cb99d1557f93f06ce56c302b9493c02d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile, with no ERC-1271 path
  for:
  - what
- id: add
  source: '0x1c211646cb99d1557f93f06ce56c302b9493c02d'
  file: src/REPERC1155Upgradeable.sol
  lines:
  - 185
  - 186
  has: function addSigner(address account) external onlyRole(ADMIN_ROLE) {
  says: an ADMIN_ROLE holder can grant the signer role
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x1c211646cb99d1557f93f06ce56c302b9493c02d'
  file: src/REPERC1155Upgradeable.sol
  lines:
  - 190
  - 191
  has: function removeSigner(address account) external onlyRole(ADMIN_ROLE) {
  says: an ADMIN_ROLE holder can revoke the signer role
  for:
  - action
  - evidence-2
  - justification
- id: paused
  call: '0xa78f7ca187419753a2c7ebeb9a3ea67dbddf8d99'
  fn: paused()(bool)
  is: 'false'
  says: minting is not paused at the block
  for:
  - what
- id: supply
  call: '0xa78f7ca187419753a2c7ebeb9a3ea67dbddf8d99'
  fn: totalSupply()(uint256)
  is: '13386'
  says: 13,386 tokens have been minted to users and not burned
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a78f7ca1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A RepERC1155 proxy (verified implementation 0x1c211646): mints and URI updates need a signature
    that ecrecover returns as a SIGNER_ROLE holder, with no ERC-1271 path; minting is live with 13,386 tokens. An
    admin without code can rotate signers with addSigner and removeSigner. A PQ-17 migration notice, INFORMATIONAL
    (added at LOW); a candidate while the full list of role holders needs logs. The refuter agreed and found the
    deployment''s signer and admin both live keys without code.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature and updateTokenURIs accept only ECDSA.recover (lines 407-408, 467-468) by SIGNER_ROLE; addSigner/removeSigner (185-191) rotate it; node: unpaused, supply 13386"
  claims: "1156468978a57282edd8052afb1ece4e8fa54947529811a23e84bfaf62fdd480"
related: []
---

## What happens

This soulbound ERC-1155 token mints, and updates token URIs, only with an ECDSA signature from an account holding its signer role. It is not paused and has 13,386 tokens minted. If the signer's account takes real code, minting stops; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x1c211646cb99d1557f93f06ce56c302b9493c02d#code) recovers each mint signature with ECDSA and requires the signer role.
- An [admin](https://etherscan.io/address/0x1c211646cb99d1557f93f06ce56c302b9493c02d#code) can add and remove signers with addSigner and removeSigner.

## Reviewer notes

### Mechanism

mintWithSignature (line 213, whenNotPaused) calls _verifyAndConsume, which builds the EIP-712 digest, recovers it with OpenZeppelin ECDSA.recover (line 407, the ecrecover precompile at ECDSA.sol line 142) and reverts unless hasRole(SIGNER_ROLE, recovered) (line 408). updateTokenURIs does the same through _verifyAndConsumeUpdateRequest (lines 467-468). addSigner and removeSigner (lines 185-193, onlyRole(ADMIN_ROLE)) grant and revoke the signer role; grantRole by DEFAULT_ADMIN_ROLE does the same. The proxy is UUPS: _authorizeUpgrade is onlyRole(ADMIN_ROLE) (lines 499-501).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the source has none; recovery goes straight to ecrecover.
- Ruled out: an unused implementation: the address is an initialized proxy (EIP-712 name REPAchievements) with a total supply of 13,386 at the block.
- Ruled out: a direct mint without a signature: mintWithSignature is the only mint function in the source.
- Ruled out: a gas amount fixed in the code: OpenZeppelin ECDSA calls ecrecover with all gas.
- Ruled out: the payment recipient 0x0168…e518 as an admin: it holds neither ADMIN_ROLE nor DEFAULT_ADMIN_ROLE at the block.

### Questions

- Which accounts hold SIGNER_ROLE, ADMIN_ROLE and DEFAULT_ADMIN_ROLE at block 26,438,999? Role holders are not enumerable and only the RoleGranted/RoleRevoked logs show them; whether an admin is live to rotate the signer is not established.
- Which project runs this contract? Its contract URI points at app.r3p.xyz, but no check names the team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
