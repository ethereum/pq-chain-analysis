---
id: reperc721upgradeable-a5ea5e2a-rotate-signer-before-migrating
format: 2
title: REP FLEX NFT mints stop if its signer moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the admin can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5ea5e2a5e40cb78494356fe7474d4376ed9b107'
  name: REPERC721Upgradeable
  code: verified
  code_url: https://etherscan.io/address/0x293549697bae5515d650c9fcbd68d46901c0e0a9#code
  proxy_of: '0x293549697bae5515d650c9fcbd68d46901c0e0a9'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer with addSigner and remove the old one before moving the signer's account to real code.
evidence_level: source
checks:
- id: mint-one
  source: '0x293549697bae5515d650c9fcbd68d46901c0e0a9'
  file: src/REPERC721Upgradeable.sol
  lines:
  - 254
  - 259
  has: _verifyAndConsume(req, sig, uri_);
  says: mintWithSignature verifies a signed request before it mints
  for:
  - what
- id: mint-batch
  source: '0x293549697bae5515d650c9fcbd68d46901c0e0a9'
  file: src/REPERC721Upgradeable.sol
  lines:
  - 294
  - 299
  has: _verifyAndConsumeBatch(req, sig, uris);
  says: batchMintWithSignature verifies a signed request before it mints
  for:
  - what
- id: recover-one
  source: '0x293549697bae5515d650c9fcbd68d46901c0e0a9'
  file: src/REPERC721Upgradeable.sol
  line: 503
  has: address recovered = ECDSA.recover(digest, sig);
  says: the mint signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role-one
  source: '0x293549697bae5515d650c9fcbd68d46901c0e0a9'
  file: src/REPERC721Upgradeable.sol
  line: 504
  has: if (!hasRole(SIGNER_ROLE, recovered)) revert InvalidSigner();
  says: the recovered address must hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: recover-batch
  source: '0x293549697bae5515d650c9fcbd68d46901c0e0a9'
  file: src/REPERC721Upgradeable.sol
  line: 549
  has: address recovered = ECDSA.recover(digest, sig);
  says: the batch mint signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: role-batch
  source: '0x293549697bae5515d650c9fcbd68d46901c0e0a9'
  file: src/REPERC721Upgradeable.sol
  line: 550
  has: if (!hasRole(SIGNER_ROLE, recovered)) revert InvalidSigner();
  says: the batch signer must hold the signer role
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x293549697bae5515d650c9fcbd68d46901c0e0a9'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile, with no ERC-1271 path
  for:
  - what
- id: add
  source: '0x293549697bae5515d650c9fcbd68d46901c0e0a9'
  file: src/REPERC721Upgradeable.sol
  lines:
  - 226
  - 227
  has: function addSigner(address account) external onlyRole(ADMIN_ROLE) {
  says: an ADMIN_ROLE holder can grant the signer role
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x293549697bae5515d650c9fcbd68d46901c0e0a9'
  file: src/REPERC721Upgradeable.sol
  lines:
  - 231
  - 232
  has: function removeSigner(address account) external onlyRole(ADMIN_ROLE) {
  says: an ADMIN_ROLE holder can revoke the signer role
  for:
  - action
  - evidence-2
  - justification
- id: admin-role
  call: '0xa5ea5e2a5e40cb78494356fe7474d4376ed9b107'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x12475759540eba8f9cbc8ab37b22ac3e79a122ab'
  is: 'true'
  says: 0x12475759...22ab holds ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
- id: admin-code
  code: '0x12475759540eba8f9cbc8ab37b22ac3e79a122ab'
  is: empty
  says: the admin is an account without code, presumed live
  for:
  - action
  - justification
- id: signer-role
  call: '0xa5ea5e2a5e40cb78494356fe7474d4376ed9b107'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x2dfa882ed25d5b740ce8d046f47317f019f1a187'
  is: 'true'
  says: 0x2dfa882e...a187 holds SIGNER_ROLE at the block
  for:
  - what
- id: signer-code
  code: '0x2dfa882ed25d5b740ce8d046f47317f019f1a187'
  is: empty
  says: the signer has no code yet, so its signatures still recover
  for:
  - what
- id: paused
  call: '0xa5ea5e2a5e40cb78494356fe7474d4376ed9b107'
  fn: paused()(bool)
  is: 'false'
  says: minting is not paused at the block
  for:
  - what
- id: supply
  call: '0xa5ea5e2a5e40cb78494356fe7474d4376ed9b107'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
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
- who: r-a5ea5e2a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: REP FLEX NFT proxy (REPERC721Upgradeable): every mint path recovers an ECDSA signature and requires
    the signer role, held by one account without code; PQ-17 migration notice, INFORMATIONAL, fixed by the admin''s
    addSigner then removeSigner. Refuter agreed with no objections.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mints recover with ECDSA.recover and require SIGNER_ROLE (src/REPERC721Upgradeable.sol:503-504, 549-550); addSigner/removeSigner rotate it; roles, pause and supply read true at the block."
  claims: "7c5dfbb6c75112f74d6bc2009322426b091d3eee1a76ce3b701d2149a0de081c"
related: []
---

## What happens

This NFT mints only with an ECDSA signature from an account holding its signer role. It is not paused and no tokens exist yet. If the signer's account takes real code, minting stops; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x293549697bae5515d650c9fcbd68d46901c0e0a9#code) recovers each mint signature with ECDSA and requires the signer role.
- An [admin](https://etherscan.io/address/0x293549697bae5515d650c9fcbd68d46901c0e0a9#code) can add and remove signers with addSigner and removeSigner.

## Reviewer notes

### Mechanism

mintWithSignature (line 254), batchMintWithSignature (line 294) and mintWithRank (line 368) are whenNotPaused and call _verifyAndConsume or _verifyAndConsumeBatch, which build the EIP-712 digest, recover it with OpenZeppelin ECDSA.recover (lines 503 and 549; ecrecover at ECDSA.sol line 142, all gas forwarded) and revert unless hasRole(SIGNER_ROLE, recovered) (lines 504 and 550). These are the only paths to _safeMint (lines 287 and 345). addSigner and removeSigner (lines 226-234, onlyRole(ADMIN_ROLE)) grant and revoke the signer role; grantRole by DEFAULT_ADMIN_ROLE (the role admin of SIGNER_ROLE) does the same. The proxy is UUPS: _authorizeUpgrade is onlyRole(ADMIN_ROLE) (lines 581-583). At the block, 0x2dfa882e...a187 holds SIGNER_ROLE and 0x12475759...22ab holds ADMIN_ROLE and DEFAULT_ADMIN_ROLE; neither has code. Both were granted in the proxy's creation transaction at block 25,319,678.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the source has none; ECDSA.recover goes straight to ecrecover (ECDSA.sol line 142).
- Ruled out: an unused implementation: the address is an initialized proxy (initializer version 1, EIP-712 domain REPERC721 bound to this address) and is not paused.
- Ruled out: a mint without a signature: every _safeMint call sits behind the signed checks; there is no admin mint.
- Ruled out: a gas amount fixed in the code: OpenZeppelin ECDSA calls ecrecover with all gas.
- Ruled out: the ERC-1155 mint inside mintWithRank: it is checked by the separate contract 0x8e4f6b86eb612759e376e86378efc60f1bd485e8 (EIP-712 name REPRanks), with its own signer role; not this card.
- Ruled out: the payment recipient 0x01686365833733f8c9fbe956a43afb07fc6be518 as an admin or signer: it holds none of the three roles at the block.
- Ruled out: funds held: the proxy holds 0 ETH; payments go straight to the payment recipient in the same call (lines 560-577).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
