---
id: n2mfactory-00000000-rotate-signer-before-migrating
format: 2
title: Collection factory signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the stored signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000001594c61dd8a6804da9ab58ed2483ce'
  name: N2MFactory
  code: verified
  code_url: https://etherscan.io/address/0x00000000001594c61dd8a6804da9ab58ed2483ce#code
  copies: 1
  admin: '0xc5557771673109cab9d05358e1d280fab5225977'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 238
impact: liveness
action: Set a new creation signer with newContractImplementationsAndSigner before the current signer's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x00000000001594c61dd8a6804da9ab58ed2483ce'
  file: contracts/N2MFactory.sol
  line: 245
  has: address signer = ECDSA.recoverCalldata(
  says: delegatedCreation recovers the signer of the creation request with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x00000000001594c61dd8a6804da9ab58ed2483ce'
  file: contracts/N2MFactory.sol
  line: 261
  has: if (signer != _delegatedCreationSigner && signer != owner) revert InvalidSignature();
  says: the recovered address must be the stored creation signer or the named owner
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0x00000000001594c61dd8a6804da9ab58ed2483ce'
  file: contracts/N2MFactory.sol
  line: 243
  has: ) external payable override {
  says: 'delegatedCreation is external with no modifier: no pause or role gate'
  for:
  - what
- id: starts-owner
  source: '0x00000000001594c61dd8a6804da9ab58ed2483ce'
  file: contracts/N2MFactory.sol
  line: 244
  has: LibClone.checkStartsWith(collectionId, owner);
  says: the collection id must start with the named owner
  for:
  - what
- id: mint-owner
  source: '0x00000000001594c61dd8a6804da9ab58ed2483ce'
  file: contracts/N2MFactory.sol
  line: 275
  has: _mint(owner, uint256(uint160((collection))));
  says: the ownership NFT of the new collection goes to the named owner
  for:
  - what
- id: empty-revert
  source: '0x00000000001594c61dd8a6804da9ab58ed2483ce'
  file: solady/utils/ECDSA.sol
  lines:
  - 120
  - 122
  has: mstore(0x00, 0x8baa579f) // `InvalidSignature()`.
  says: an empty answer from the precompile reverts the call
  for:
  - what
- id: fullgas
  source: '0x00000000001594c61dd8a6804da9ab58ed2483ce'
  file: solady/utils/ECDSA.sol
  line: 111
  has: gas(), // Amount of gas left for the transaction.
  says: the precompile gets all remaining gas, no fixed amount
  for:
  - notes
- id: setter
  source: '0x00000000001594c61dd8a6804da9ab58ed2483ce'
  file: contracts/N2MFactory.sol
  line: 145
  has: function newContractImplementationsAndSigner(
  says: a function replaces implementations and the creation signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x00000000001594c61dd8a6804da9ab58ed2483ce'
  file: contracts/N2MFactory.sol
  line: 149
  has: ) external payable onlyOwner {
  says: only the factory owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-set
  source: '0x00000000001594c61dd8a6804da9ab58ed2483ce'
  file: contracts/N2MFactory.sol
  lines:
  - 132
  - 134
  has: _delegatedCreationSigner = delegatedCreationSigner_;
  says: it stores a new signer when the argument is non-zero
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x00000000001594c61dd8a6804da9ab58ed2483ce'
  fn: owner()(address)
  is: '0xc5557771673109cab9d05358e1d280fab5225977'
  says: the factory owner at the block, who can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xc5557771673109cab9d05358e1d280fab5225977'
  is: empty
  says: the owner is an account with no code, a live key
  for:
  - evidence-2
  - justification
- id: signer-slot
  storage: '0x00000000001594c61dd8a6804da9ab58ed2483ce'
  slot: '0x7'
  is: '0x00000000000000000000000000000000156d54b85de04c897356026a5ff2cbc9'
  says: 'slot 7 holds _delegatedCreationSigner: 0x00000000156d54b85de04c897356026a5ff2cbc9, set at the block'
  for:
  - what
- id: signer-code
  code: '0x00000000156d54b85de04c897356026a5ff2cbc9'
  is: empty
  says: the stored signer has no code, so it still signs at the block
  for:
  - what
- id: impl-set
  call: '0x00000000001594c61dd8a6804da9ab58ed2483ce'
  fn: getImplementation(bytes32)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000a248a99f797ec03160a76b18415074'
  says: implementation type 0 (the type a recent creation used) maps to an implementation, so a creation has code
    to clone
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-red2483ce, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-17 (confirmed): Collection factory signer must rotate its
    key before moving to real code. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: N2MFactory.sol:245,261 recover and compare with stored _delegatedCreationSigner (slot 7, no code); onlyOwner setter at 145-149/132-134 with a code-less owner settles it"
  claims: "c8d2203782d0264fa89fa2c7f5cc7669f1cf381f639b9c34ba44a66a3edb190c"
related: []
---

## What happens

This factory creates an NFT collection for an owner when the call carries an ECDSA signature of a stored signer or of that owner. The path has no pause and is open at the block. If the signer's account takes real code, creation on its signature stops until the factory owner sets a new signer.

## Evidence

- [delegatedCreation](https://etherscan.io/address/0x00000000001594c61dd8a6804da9ab58ed2483ce#code) recovers the signature with ECDSA and accepts only the stored signer or the named owner.
- The [owner](https://etherscan.io/address/0xc5557771673109cab9d05358e1d280fab5225977) can replace the signer with newContractImplementationsAndSigner; an EIP-7702 delegation keeps signing.

## Reviewer notes

### Mechanism

delegatedCreation (N2MFactory.sol 237-276) checks that collectionId starts with the named owner, recovers an EIP-191 signature over selector, chain id, collection data, owner, collectionId and type with Solady ECDSA.recoverCalldata (staticcall with all gas; reverts InvalidSignature on empty output), and accepts it if the signer is the stored _delegatedCreationSigner (slot 7) or the owner. It then clones the implementation of the given type, calls it with the collection data and mints the ownership NFT to the owner. The function has no modifier, pause or counter; multicall and multicallN2M_001Taw5z reach it by delegatecall with the same checks. newContractImplementationsAndSigner (onlyOwner, Solady Ownable) sets a new signer when the argument is non-zero; it cannot unset it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: recoverCalldata is ECDSA only and delegatedCreation asks no contract (lines 245-261).
- Ruled out: Fixed gas: the precompile gets gas() (ECDSA.sol line 111).
- Ruled out: The owner branch is a signed shortcut with a direct twin: the owner can call createCollection with the same collectionId (salt must start with msg.sender, line 617) and gets the same clone and NFT (line 176). Not filed here.
- Ruled out: Proxy or implementation: not a proxy; owner and signer set in the constructor, no initializer.
- Ruled out: Replays: none listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
