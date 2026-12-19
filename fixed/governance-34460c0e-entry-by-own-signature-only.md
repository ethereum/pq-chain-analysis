---
id: governance-34460c0e-entry-by-own-signature-only
format: 2
title: zkSync Lite NFT creators with real code can no longer register a factory
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a creator moves its own account to real code; registering first avoids it.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34460c0eb5074c29a9f6fe13b8e7e23a0d08af01'
  name: Governance
  code: verified
  code_url: https://etherscan.io/address/0x3fbc7c6c2437de24f91b2ca61fc7ad3d2d62f4c8#code
  proxy_of: '0x3fbc7c6c2437de24f91b2ca61fc7ad3d2d62f4c8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x38a43f4330f24fe920f943409709fc9a6084c939'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have NFT creators register their own factory before moving their accounts to real code.
evidence_level: source
checks:
- id: reg
  source: '0x3fbc7c6c2437de24f91b2ca61fc7ad3d2d62f4c8'
  file: cache/solpp-generated-contracts/Governance.sol
  has: nftFactories[_creatorAccountId][_creatorAddress] = NFTFactory(msg.sender);
  says: the caller is stored as the creator's factory
  lines:
  - 194
  - 199
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3fbc7c6c2437de24f91b2ca61fc7ad3d2d62f4c8'
  file: cache/solpp-generated-contracts/Governance.sol
  has: require(recoveredAddress == _creatorAddress, "ws");
  says: the signature must recover to the creator
  line: 198
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x3fbc7c6c2437de24f91b2ca61fc7ad3d2d62f4c8'
  file: cache/solpp-generated-contracts/Utils.sol
  has: address recoveredAddress = ecrecover(_messageHash, signV, signR, signS);
  says: the recovery is plain ecrecover
  line: 47
  for:
  - what
- id: default
  source: '0x3fbc7c6c2437de24f91b2ca61fc7ad3d2d62f4c8'
  file: cache/solpp-generated-contracts/Governance.sol
  has: return defaultFactory;
  says: without a registered factory, the default one is used
  lines:
  - 216
  - 218
  for:
  - justification
  - what
- id: dfset
  call: '0x34460c0eb5074c29a9f6fe13b8e7e23a0d08af01'
  fn: defaultFactory()(address)
  is: '0x7c770595a2be9a87cf49b35ea9bc534f1a59552d'
  says: the default factory is set
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34460c0e, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: zkSync Lite NFT creators with real code can no longer register a factory. zkSync Lite''s Governance
    registers an NFT factory for a creator only with the creator''s ECDSA signature naming that factory, sent by
    the factory. A creator whose account takes real code can no longer register one; its NFTs use the default factory,
    which is set. Have NFT creators register their own factory before moving their accounts to real code. INFORMATIONAL
    PQ-21 (candidate), moved from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

zkSync Lite's Governance registers an NFT factory for a creator only with the creator's ECDSA signature naming that factory, sent by the factory. A creator whose account takes real code can no longer register one; its NFTs use the default factory, which is set.

## Evidence

- [registerNFTFactoryCreator](https://etherscan.io/address/0x3fbc7c6c2437de24f91b2ca61fc7ad3d2d62f4c8#code) requires the recovered address to equal the creator; the caller must be the factory.

## Reviewer notes

### Mechanism

registerNFTFactoryCreator (Governance.sol, lines 189-201) builds a message naming the creator's account ID, the creator and msg.sender as the factory, recovers it with Utils.recoverAddressFromEthSignature (ECDSA only, Utils.sol lines 31-50) and requires the creator's address. It then stores msg.sender as the creator's factory. getNFTFactory (lines 213-222) falls back to defaultFactory when none is registered; defaultFactory is set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a creator with code: recoverAddressFromEthSignature uses ecrecover only (Utils.sol line 47).
- Ruled out: a direct path: the factory registered is msg.sender, so a creator cannot register by its own call.

### Questions

- How many NFTFactoryRegisteredCreator logs (topic 0xa31b86f0827cd4eabf087b77e866f658278cb60e2d7c291d407edaada53408e0) has 0x34460c0eb5074c29a9f6fe13b8e7e23a0d08af01 emitted before block 26,438,999, and when was the last? zkSync Lite is archived on L2BEAT.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
