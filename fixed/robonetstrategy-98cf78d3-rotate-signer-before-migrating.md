---
id: robonetstrategy-98cf78d3-rotate-signer-before-migrating
format: 2
title: Ditto pool's order signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Orders work until the signer's account takes real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98cf78d3ff5fb46ca3c5a9b07ab8e3d2a81affdb'
  name: RoboNetStrategy
  code: verified
  code_url: https://etherscan.io/address/0x9f2b2f5b3733520564c4365856d4f7b54d4fc977#code
  proxy_of: '0x9f2b2f5b3733520564c4365856d4f7b54d4fc977'
  copies: 2
  family: c1f118e24fcfc8f580305eee760b9d54
  upgradeable: 'no'
  admin: '0x994fb94309e0082a1b22c5fa2251a9b495f894c0'
value:
  usd: 859
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner before the owner's account moves to real code, then remove the old one.
evidence_level: source
checks:
- id: recover
  source: '0x9f2b2f5b3733520564c4365856d4f7b54d4fc977'
  file: contracts/pool/impl/strat/RoboNetStrategy.sol
  lines:
  - 194
  - 199
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: validateOrder recovers the signer with ECDSA and reverts unless it is an active signer
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x9f2b2f5b3733520564c4365856d4f7b54d4fc977'
  file: contracts/pool/impl/strat/RoboNetStrategy.sol
  lines:
  - 97
  - 114
  has: function addSigner(address signer) external override onlyOwner {
  says: the owner adds a signer
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x9f2b2f5b3733520564c4365856d4f7b54d4fc977'
  file: contracts/pool/impl/strat/RoboNetStrategy.sol
  lines:
  - 125
  - 132
  has: function removeSigner(address signer) external override onlyOwner {
  says: the owner removes a signer
  for:
  - action
- id: owner
  call: '0x98cf78d3ff5fb46ca3c5a9b07ab8e3d2a81affdb'
  fn: owner()(address)
  is: '0x994fb94309e0082a1b22c5fa2251a9b495f894c0'
  says: the pool's owner at the block
  for:
  - action
  - justification
  - what
- id: ownereoa
  code: '0x994fb94309e0082a1b22c5fa2251a9b495f894c0'
  is: empty
  says: the owner has no code at the block
  for:
  - justification
- id: active
  storage: '0x98cf78d3ff5fb46ca3c5a9b07ab8e3d2a81affdb'
  slot: '0x78fcd300e850f8e7277eac2f9d8e4f41a898a6e1db423217758b8194257e502b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000101'
  says: the owner's entry in the signer mapping (slot 20) is active
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-98cf78d3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RoboNetStrategy pool proxy (implementation 0x9f2b2f5b, verified): Seaport orders are accepted
    only when the ECDSA signer is in the stored signer list (the owner''s key, active); direct buys and sells are
    off, so PQ-17, not PQ-19; the owner can addSigner directly; liquidity providers withdraw directly. Re-rated
    from LOW to INFORMATIONAL PQ-17; holds 0.476 WETH. The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back every claim: validateOrder accepts only an ECDSA signature from an active stored signer, the owner is an EOA whose signer entry is active, and owner-only addSigner and removeSigner allow rotation; INFORMATIONAL PQ-17 migration notice with liveness impact follows the rules."
  claims: "ed1e357656a6e442110d96132ef4673f5c6725c40d03774d86f0e410e15cf3eb"
related: []
---

## What happens

This pool trades through Seaport only on orders signed with ECDSA by a signer it stores; the pool's owner is that signer today. If the signer's account takes real code, its orders are refused; an EIP-7702 delegation keeps working.

## Evidence

- [validateOrder](https://etherscan.io/address/0x9f2b2f5b3733520564c4365856d4f7b54d4fc977#code) recovers the order signature with ECDSA and reverts unless the signer is active.
- [addSigner](https://etherscan.io/address/0x9f2b2f5b3733520564c4365856d4f7b54d4fc977#code) lets the owner add a new signer key.

## Reviewer notes

### Mechanism

This address is a clone of RoboNetStrategy. validateOrder (lines 165-215), called by Seaport, recovers the order signature with OpenZeppelin ECDSA.recover (line 194) and reverts unless _strategistSigners[recovered].active (lines 197-199). isValidSignature (lines 224-232) applies the same check. The initializer adds owner() as a signer (lines 302-303). addSigner and removeSigner are onlyOwner (lines 97, 125); onlyOwner compares msg.sender with the stored owner, so an owner whose account has code still calls them. A removed key cannot be re-added (lines 109-110). At the block the owner is an EOA and its mapping entry (slot 20) is active.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: validateOrder only calls ECDSA.recover and checks the mapping (lines 194-199).
- Ruled out: an unset key: the owner's entry in the signer mapping reads active and previously active at the block.
- Ruled out: fixed gas: OpenZeppelin ECDSA.recover forwards all gas to the precompile.
- Ruled out: the other copy of this code is a separate address with its own state; it is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
