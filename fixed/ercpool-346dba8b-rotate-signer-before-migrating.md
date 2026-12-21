---
id: ercpool-346dba8b-rotate-signer-before-migrating
format: 2
title: Archethic UCO pool stops bridging if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the pool signer's account takes real code, and the owner multisig can replace
  that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x346dba8b51485ffbd4b07b0bcb84f48117751ad9'
  name: ERCPool
  project: archethic
  code: verified
  code_url: https://etherscan.io/address/0x69e8997e3a25292b66c8eece5c8c82394a07fd29#code
  proxy_of: '0x69e8997e3a25292b66c8eece5c8c82394a07fd29'
  copies: 2
  family: e17ab6fb0973fe212d8cdf9bb000d338
  upgradeable: 'yes'
  admin: '0xeca37f68c9ca7964fc0b3a7ab4f0d6e964f8fd68'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the pool signer with setArchethicPoolSigner before that key's account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x69e8997e3a25292b66c8eece5c8c82394a07fd29'
  file: contracts/Pool/PoolBase.sol
  line: 234
  has: address signer = ECDSA.recover(signedMessageHash, _v, _r, _s);
  says: provisionHTLC recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x69e8997e3a25292b66c8eece5c8c82394a07fd29'
  file: contracts/Pool/PoolBase.sol
  lines:
  - 235
  - 237
  has: if (signer != archethicPoolSigner) {
  says: the recovered address must equal the stored pool signer, else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x69e8997e3a25292b66c8eece5c8c82394a07fd29'
  file: contracts/Pool/PoolBase.sol
  lines:
  - 132
  - 139
  has: archethicPoolSigner = _archPoolSigner;
  says: setArchethicPoolSigner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-guard
  source: '0x69e8997e3a25292b66c8eece5c8c82394a07fd29'
  file: contracts/Pool/PoolBase.sol
  line: 133
  has: _checkOwner();
  says: only the owner can call setArchethicPoolSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x69e8997e3a25292b66c8eece5c8c82394a07fd29'
  file: contracts/Pool/ERCPool.sol
  line: 83
  has: _token.mint(address(htlcContract), _amount);
  says: with a mintable token the pool mints the amount into the new swap contract
  for:
  - what
- id: team
  source: '0x69e8997e3a25292b66c8eece5c8c82394a07fd29'
  file: contracts/Pool/PoolBase.sol
  lines:
  - 12
  - 13
  has: /// @author Archethic Foundation
  says: the verified source names the Archethic Foundation as author of this bridge pool
  for:
  - project
- id: signer
  call: '0x346dba8b51485ffbd4b07b0bcb84f48117751ad9'
  fn: archethicPoolSigner()(address)
  is: '0x16c1c9f1abcf2ba9e8d853827339dbeceaa91077'
  says: the stored pool signer at the block
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x16c1c9f1abcf2ba9e8d853827339dbeceaa91077'
  is: empty
  says: the pool signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x346dba8b51485ffbd4b07b0bcb84f48117751ad9'
  fn: owner()(address)
  is: '0xeca37f68c9ca7964fc0b3a7ab4f0d6e964f8fd68'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xeca37f68c9ca7964fc0b3a7ab4f0d6e964f8fd68'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a multisig with threshold 2
  for:
  - evidence-2
  - justification
  - what
- id: unlocked
  call: '0x346dba8b51485ffbd4b07b0bcb84f48117751ad9'
  fn: locked()(bool)
  is: 'false'
  says: the pool is not locked at the block
  for:
  - what
- id: mintable
  call: '0x346dba8b51485ffbd4b07b0bcb84f48117751ad9'
  fn: mintableToken()(bool)
  is: 'true'
  says: the pool mints its token rather than paying from a balance
  for:
  - what
- id: minter
  call: '0x1a688d3d294ee7bcc1f59011de93d608dc21c377'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x346dba8b51485ffbd4b07b0bcb84f48117751ad9'
  is: 'true'
  says: the pool holds the UCO token's minter role
  for:
  - what
- id: token
  call: '0x346dba8b51485ffbd4b07b0bcb84f48117751ad9'
  fn: token()(address)
  is: '0x1a688d3d294ee7bcc1f59011de93d608dc21c377'
  says: the pool's token
  for:
  - what
- id: symbol
  call: '0x1a688d3d294ee7bcc1f59011de93d608dc21c377'
  fn: symbol()(string)
  is: UCO
  says: the pool's token is UCO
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
- who: r-346dba8b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Archethic ERCPool proxy, in use: it mints UCO for a bridged swap only when the signature recovers
    to the stored pool signer, with no ERC-1271 path; the pool is unlocked and holds the minter role, so the path
    is live. A signer whose account takes real code stops counting, so it is a PQ-17 migration notice, INFORMATIONAL,
    re-rated from LOW: the owner, a live 2-of-3 Safe, sets a new signer with setArchethicPoolSigner first. The swap
    contracts it deploys fix their own signer and are other addresses. The refuter agreed with no objections; no
    corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: ECDSA recover must equal stored pool signer, pool unlocked with UCO minter role (live), 2-of-3 owner can replace signer; team named in source. INFORMATIONAL PQ-17 fits."
  claims: "d9125c288c6bbb67b5d3115ebbe658ffd0bc616f94b355d0d50fa75f2da732c4"
related: []
---

## What happens

This Archethic bridge pool mints UCO into a new swap contract when a user brings a signature that recovers to the stored pool signer. If that signer's account takes real code, every provisioning reverts until the owner multisig sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [provisionHTLC](https://etherscan.io/address/0x69e8997e3a25292b66c8eece5c8c82394a07fd29#code) recovers an ECDSA signature and reverts unless it matches the stored archethicPoolSigner.
- Only the [owner](https://etherscan.io/address/0xeca37f68c9ca7964fc0b3a7ab4f0d6e964f8fd68), a 2-of-3 multisig, can replace the signer with setArchethicPoolSigner.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy running ERCPool (PoolBase). provisionHTLC (PoolBase.sol 185-254) builds keccak256(sha256(archethicHTLCAddress), hash, chainid, msg.sender, amount), wraps it as an eth_signed message, recovers it with OpenZeppelin ECDSA.recover (line 234) and reverts with InvalidSignature unless it equals archethicPoolSigner (line 235). It then deploys a SignedHTLC_ERC and, as mintableToken is true, mints UCO into it (ERCPool.sol 70-85); the pool holds the token's MINTER_ROLE. setArchethicPoolSigner (PoolBase.sol 132-139) replaces the signer after _checkOwner; the owner is a 2-of-3 Safe. The pool is unlocked at the block. mintHTLC (the other direction) needs no signature in the pool itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: provisionHTLC calls only ECDSA.recover and compares the address (lines 234-235).
- Ruled out: unused implementation: this is the proxy, initialized, with 58 provisioned and 386 minted swaps listed at the block, and the stored signer set.
- Ruled out: key state: archethicPoolSigner is 0x16c1c9f1abcf2ba9e8d853827339dbeceaa91077, an account with no code and nonce 0, so it signs off-chain only.
- Ruled out: children: each SignedHTLC_ERC and ChargeableHTLC_ERC this pool deploys stores the signer as an immutable poolSigner, and SignedHTLC_ERC refund also needs its signature; 9 of the 58 provisioned swaps are still pending at the block. Rotating the pool signer does not change those; they are separate contracts and not this card.
- Ruled out: breaks by itself: the pool uses OpenZeppelin ECDSA.recover, which forwards all gas to the precompile; no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
