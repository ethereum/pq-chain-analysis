---
id: propserc721a-1cbb39dc-rotate-signer-before-migrating
format: 2
title: NFT mint stops if its signing key moves to real code without rotation
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing key's account takes real code; the admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cbb39dc424ea13476f8a9cb584e5932f4f2ab1c'
  name: PropsERC721A
  code: verified
  code_url: https://etherscan.io/address/0x7d830443a5fbf3aeb9041b12bdf49cbe2d7caf24#code
  proxy_of: '0x7d830443a5fbf3aeb9041b12bdf49cbe2d7caf24'
  copies: 4
  family: 62709719347bf833808749c7c18c3155
  admin: '0xddb08939f7c3b9ac229b238eb913cadb9d90d534'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signing key with setSignatureVerifier before moving that key's account to real code.
evidence_level: source
checks:
- id: mintcall
  source: '0x7d830443a5fbf3aeb9041b12bdf49cbe2d7caf24'
  file: contracts/standards/PropsERC721A/PropsERC721A.sol
  lines:
  - 230
  - 236
  has: revertOnInvalidMintSignature(
  says: mintWithSignature checks the signature of every cart item before minting
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7d830443a5fbf3aeb9041b12bdf49cbe2d7caf24'
  file: contracts/standards/PropsERC721A/PropsERC721A.sol
  lines:
  - 288
  - 302
  has: if (recoveredAddress != signatureVerifier) revert InvalidSignature();
  says: the signer is recovered with ECDSA and must equal the stored signatureVerifier
  for:
  - evidence-1
  - justification
  - what
- id: verifier
  call: '0x1cbb39dc424ea13476f8a9cb584e5932f4f2ab1c'
  fn: signatureVerifier()(address)
  is: '0x96f580f32888b0d1e4adf701847e36a5dcfaf5ce'
  says: the stored signing key at the block
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7d830443a5fbf3aeb9041b12bdf49cbe2d7caf24'
  file: contracts/standards/PropsERC721A/PropsERC721A.sol
  lines:
  - 364
  - 369
  has: signatureVerifier = _address;
  says: setSignatureVerifier replaces the key for a holder of CONTRACT_ADMIN_ROLE or a role above it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0x1cbb39dc424ea13476f8a9cb584e5932f4f2ab1c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x2ce8d04a9c35987429af538825cd2438cc5c5bb5dc427955f84daaa3ea105016'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE is the admin of CONTRACT_ADMIN_ROLE, so its holder passes the setter's role check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminrole
  call: '0x1cbb39dc424ea13476f8a9cb584e5932f4f2ab1c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xddb08939f7c3b9ac229b238eb913cadb9d90d534'
  is: true
  says: the admin holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0xddb08939f7c3b9ac229b238eb913cadb9d90d534'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
- id: signercode
  code: '0x96f580f32888b0d1e4adf701847e36a5dcfaf5ce'
  is: empty
  says: the signing key has no code at the block
  for:
  - notes
- id: supply
  call: '0x1cbb39dc424ea13476f8a9cb584e5932f4f2ab1c'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted at the block
  for:
  - what
- id: unpaused
  call: '0x1cbb39dc424ea13476f8a9cb584e5932f4f2ab1c'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1cbb39dc424ea13476f8a9cb584e5932f4f2ab1c'
  is: 0
  says: the address holds no ETH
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
- who: r-1cbb39dc, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PropsERC721A clone (Deadfellaz RIP TCGs): mintWithSignature needs an ECDSA signature of the stored
    signatureVerifier (no code, nonce 0, presumed live), no ERC-1271; not paused, nothing minted yet. The admin
    (no code, 1,652 transactions) can replace it with setSignatureVerifier. Migration notice, PQ-17, INFORMATIONAL.
    Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature compares an ECDSA-recovered signer to signatureVerifier (PropsERC721A.sol:302); admin holds DEFAULT_ADMIN_ROLE over setSignatureVerifier; path live: unpaused, 0 of 10000 minted"
  claims: "618f259961e8f242dd46b2440dc319b3e488845124695e9ae23cf0014839d991"
related: []
---

## What happens

This NFT contract mints a token when one stored key signs the buyer's order with ECDSA. If that key's account moves to real code, minting stops until the admin sets a new key; an EIP-7702 delegation keeps working. No token has been minted yet.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x7d830443a5fbf3aeb9041b12bdf49cbe2d7caf24#code) recovers each order's signer with ECDSA and reverts unless it equals the stored signatureVerifier.
- The [admin](https://etherscan.io/address/0xddb08939f7c3b9ac229b238eb913cadb9d90d534), an account without code, can replace the key with setSignatureVerifier.

## Reviewer notes

### Mechanism

The address is a minimal clone of PropsERC721A. mintWithSignature (lines 222-271) calls revertOnInvalidMintSignature for every cart item (line 233), which recovers the signer of a hash of buyer, uid, quantity, price, allocation and expiry with OpenZeppelin ECDSA and reverts with InvalidSignature unless it equals signatureVerifier (line 302). setSignatureVerifier (lines 364-369) needs CONTRACT_ADMIN_ROLE or a role above it; _hasMinRole walks up to DEFAULT_ADMIN_ROLE, the admin of CONTRACT_ADMIN_ROLE, which the admin holds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signing key with code: revertOnInvalidMintSignature compares the recovered address only (line 302).
- Ruled out: a pause that would close the path: mintWithSignature has no whenNotPaused guard and paused() is false.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all remaining gas (ECDSAUpgradeable line 152).
- Ruled out: the signing key 0x96f5…f5ce has no code and nonce 0 at the block; it is presumed live.
- Ruled out: unused clone: the address is initialized with its own name, admin and signer, so it is filed as an address of its own; other clones of the same code are their own rows.
- Ruled out: holdings: the address holds 0 ETH; mint payments go straight to receivingWallet, the admin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
