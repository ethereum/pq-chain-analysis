---
id: mintwrapperfactory-c92147c6-rotate-signer-before-migrating
format: 2
title: Attested wrapper creation stops if the attester account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the attester account takes real code; a delegation keeps counting and the owner can
  replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc92147c6369874848197e6f04f158b3d941a5229'
  name: MintWrapperFactory
  code: verified
  code_url: https://etherscan.io/address/0xc92147c6369874848197e6f04f158b3d941a5229#code
  copies: 2
  family: af80e6a6f11b1ea2af5b2e2cf8e258b8
  upgradeable: 'no'
  admin: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Set a fresh attester key with setCreatorCoreAttester before the current attester account takes real code.
evidence_level: source
checks:
- id: manifold
  source: '0xc92147c6369874848197e6f04f158b3d941a5229'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 488
  - 500
  has: function _isManifoldERC721Creator
  says: creations require a Manifold creator-core interface on the creator
  for:
  - what
- id: attest-tx
  tx: '0x0cca58544a9162ff2856fdacd87c22e1a65df62781ce42d3a851cf801add99b7'
  to: '0xc92147c6369874848197e6f04f158b3d941a5229'
  ok: true
  says: a real attested wrapper creation to this factory succeeded
  for:
  - evidence-2
  - what
- id: compare
  source: '0xc92147c6369874848197e6f04f158b3d941a5229'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 425
  - 436
  has: ) == creatorCoreAttester;
  says: the recovered address must equal the stored attester key
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: attester
  call: '0xc92147c6369874848197e6f04f158b3d941a5229'
  fn: creatorCoreAttester()(address)
  is: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  says: the attester key stored at the block
  for:
  - what
- id: ecrecover
  source: '0xc92147c6369874848197e6f04f158b3d941a5229'
  file: contracts/MintWrapperFactory.sol
  line: 477
  has: recovered = ecrecover(digest, v, r, s);
  says: each attestation is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: revert
  source: '0xc92147c6369874848197e6f04f158b3d941a5229'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 396
  - 407
  has: revert CreatorAttestationInvalid();
  says: a failed attestation reverts the whole creation
  for:
  - evidence-2
  - what
- id: rotate
  source: '0xc92147c6369874848197e6f04f158b3d941a5229'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 253
  - 257
  has: function setCreatorCoreAttester(address attester_) external onlyOwner {
  says: an owner-only function replaces the attester key
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct
  source: '0xc92147c6369874848197e6f04f158b3d941a5229'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 323
  - 325
  has: if (!isApprovedCreatorCore(creator)) revert CreatorCoreNotApproved();
  says: the unsigned creation paths check only the approved creator codehash and the core's owner, with no signature
  for:
  - what
- id: digest
  source: '0xc92147c6369874848197e6f04f158b3d941a5229'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 448
  - 462
  has: block.chainid, wrapperOwner
  says: the signature covers the factory, the chain, the caller, the core and the codehashes
  for:
  - notes
- id: deadline
  source: '0xc92147c6369874848197e6f04f158b3d941a5229'
  file: contracts/MintWrapperFactory.sol
  lines:
  - 421
  - 424
  has: if (deadline < block.timestamp) return false;
  says: an attestation past its deadline stops counting
  for:
  - notes
- id: owner
  call: '0xc92147c6369874848197e6f04f158b3d941a5229'
  fn: owner()(address)
  is: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  says: the owner that can replace the attester key
  for:
  - action
  - justification
- id: owner-code
  code: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  is: delegation
  says: the owner's account holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - action
  - justification
- id: owner-alive
  nonce: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  min: 1
  says: the owner has sent transactions and can act
  for:
  - notes
- id: attester-code
  code: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  is: empty
  says: the attester account has no code today; taking real code is what would break its signatures here
  for:
  - justification
- id: attester-nonce
  nonce: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  is: 0
  says: the attester account has never sent a transaction; it signs only off chain
  for:
  - notes
- id: rotate-tx
  tx: '0xa7df30c4acbc2b8ac5b0ef9b66984836f29cc8a11e752ea1e5bf478748d330a0'
  to: '0xc92147c6369874848197e6f04f158b3d941a5229'
  ok: true
  says: a real transaction to this factory that set the attester key succeeded
  for:
  - evidence-3
- id: attest-event
  logs: '0xc92147c6369874848197e6f04f158b3d941a5229'
  topic: '0xe3ee576f54a6b7cf3f908b178e926c77bb42857d818def8101e38a06bdbf962d'
  topics:
  - '0x000000000000000000000000c8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  from: 26160711
  to: 26160711
  count: 1
  says: in that block the factory emitted one attester-updated event naming the current attester
  for:
  - evidence-3
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc92147c6369874848197e6f04f158b3d941a5229'
  is: 0
  says: the factory held no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c92147c6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MintWrapperFactory, a second copy of the family carded in batch 12 (verified source): the two
    attested wrapper-creation paths recover each attestation with plain ecrecover (MintWrapperFactory.sol:477) and
    require it to equal the stored, owner-replaceable creatorCoreAttester (0xc8c0e35b, an EOA with no code and zero
    transactions), with the attestation checked in the same call (caller-bound digest and deadline) and no ERC-1271
    selector in the 6,896 runtime bytes. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — the attested paths
    revert once the attester''s account takes real code, until the owner (a live EOA holding an EIP-7702 delegation,
    7,043 nonces) sets another key; the rotation is proven live by the one CreatorCoreAttesterUpdated event at block
    26,160,711. The unsigned createWrapper/createContinuationWrapper paths never read the key, so only the attested
    creations stop. A real attested creation succeeded at block 26,160,595 (path not dormant); the row''s second
    same-code address is not covered by this card (stated). 0 ETH held; project left empty (no label or team check).
    Author and refuter agree (19 re-run checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms every claim: attested paths revert unless ecrecover equals stored creatorCoreAttester (l.436,477); the key is keyless, unused; onlyOwner setter replaces it; unsigned paths skip it."
  claims: "29fd18bc688494d0797ee6052c5ec88f3cce755f57c0d1630353e540c6f1d0c2"
related: []
---

## What happens

The factory deploys mint wrappers for Manifold creator cores. Attaching a wrapper to an owner-approved implementation also needs a signature from the stored attester key. If that account takes real code, attested creations revert until the owner sets another key; unsigned ones keep working.

## Evidence

- The [verified source](https://etherscan.io/address/0xc92147c6369874848197e6f04f158b3d941a5229#code) recovers each attestation with ECDSA and accepts it only from the stored attester key.
- An [attested creation](https://etherscan.io/tx/0x0cca58544a9162ff2856fdacd87c22e1a65df62781ce42d3a851cf801add99b7) succeeded: the signature recovered the stored attester key.
- The owner set the current attester key in a [transaction](https://etherscan.io/tx/0xa7df30c4acbc2b8ac5b0ef9b66984836f29cc8a11e752ea1e5bf478748d330a0); setCreatorCoreAttester can set a new one.

## Reviewer notes

### Mechanism

createWrapperWithCoreAttestation and createContinuationWrapperWithCoreAttestation call _requireCreatorCoreAttestation: the creator must expose a Manifold creator-core interface, its owner must be the caller, and the given implementation and creator codehashes must match the on-chain code. _isCreatorCoreAttestationValid then requires the implementation codehash to be owner-approved, the deadline to be in the future, and a 65-byte signature whose ecrecover recovery equals the stored creatorCoreAttester; any miss reverts CreatorAttestationInvalid. The digest binds the factory address, the chain id, the caller, the creator core, the implementation, the beacon, both codehashes and the deadline. setCreatorCoreAttester (onlyOwner) writes a new key; owner() at the block is 0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f, an account holding an EIP-7702 delegation, which EIP-8151 still recovers, and 7,043 sent transactions. The stored attester 0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e has no code and has never sent a transaction, so it signs only off chain. If that account takes real code, ecrecover stops returning it, every attestation fails, and both attested creations revert for every caller until the owner writes another key. The unsigned createWrapper and createContinuationWrapper never read the key.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with code: none; the only signature check is a plain ecrecover compared with the stored key (lines 425-436, 477).
- Ruled out: A signature re-checked after others relied on it: no; the attestation is verified inside the creation call itself, and the digest binds the factory, the chain, the caller, the core and the codehashes (lines 448-462) with a deadline (lines 421-424).
- Ruled out: Whether the fault reaches the unsigned paths: createWrapper and createContinuationWrapper check only the approved creator codehash and the core's owner (lines 322-325) and never read the attester key.
- Ruled out: A dead or missing rotation path: the owner is set, has sent 7,043 transactions, and its account holds an EIP-7702 delegation, which the change still recovers, so it can still call the setter.
- Ruled out: The fixed-gas form of the fault: the recovery is a plain Solidity ecrecover running with the call's remaining gas (line 477), not a fixed 3,000-gas stipend.
- Ruled out: The study's tables list one more address running this code; its state and keys are its own, and this card covers only this address.
- Ruled out: Holdings: the factory held no ETH at the block (Multicall3 read) and the scaffold read no priced tokens; its own withdrawFees moves any balance to the fee recipient (lines 300-308).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
