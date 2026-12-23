---
id: creatorcollectionfactory-1909744a-fixed-signer
format: 2
title: Collection sales stop if the fixed fee signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fee key's account takes real code; only a new factory replaces that key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1909744a09fb0f14dee3d9476a2a8d2464cf8d25'
  name: CreatorCollectionFactory
  code: verified
  code_url: https://etherscan.io/address/0x1909744a09fb0f14dee3d9476a2a8d2464cf8d25#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new factory with another fee signer before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x1909744a09fb0f14dee3d9476a2a8d2464cf8d25'
  file: fees/MintFeeAuthority.sol
  line: 26
  has: if (ECDSA.recover(digest, signature) != mintFeeSigner) revert InvalidMintFee();
  says: collectMintFee recovers the quote's signer with ECDSA and reverts unless it is mintFeeSigner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x1909744a09fb0f14dee3d9476a2a8d2464cf8d25'
  file: fees/MintFeeAuthority.sol
  line: 9
  has: address public immutable mintFeeSigner;
  says: the fee signer is an immutable, fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: constructor
  source: '0x1909744a09fb0f14dee3d9476a2a8d2464cf8d25'
  file: src/CreatorCollectionFactory.sol
  line: 21
  has: constructor(address validator_, address feeSigner_) MintFeeAuthority(feeSigner_) {
  says: the fee signer is chosen when a factory is deployed
  for:
  - action
- id: signer
  call: '0x1909744a09fb0f14dee3d9476a2a8d2464cf8d25'
  fn: mintFeeSigner()(address)
  is: '0x67f88866331cc75b2fa0776cc24fe7adc03e04f2'
  says: the fee signer at the block
  for:
  - evidence-1
- id: bytecode-signer
  bytecode: '0x1909744a09fb0f14dee3d9476a2a8d2464cf8d25'
  has: 67f88866331cc75b2fa0776cc24fe7adc03e04f2
  says: the signer address is embedded in the factory's runtime code
  for:
  - action
  - justification
- id: signer-code
  code: '0x67f88866331cc75b2fa0776cc24fe7adc03e04f2'
  is: empty
  says: the signer's account has no code and no delegation at the block
  for:
  - justification
- id: signer-nonce
  nonce: '0x67f88866331cc75b2fa0776cc24fe7adc03e04f2'
  is: 0
  says: the signer has sent no transaction
  for:
  - justification
- id: nonce
  nonce: '0x1909744a09fb0f14dee3d9476a2a8d2464cf8d25'
  is: 3
  says: the factory created only the catalog and the implementation in its constructor, so no collection clone exists
  for:
  - what
- id: authority
  call: '0x9cab5e0fdce8c8755738a8906f297f1c96720c86'
  fn: mintFeeAuthority()(address)
  is: '0x1909744a09fb0f14dee3d9476a2a8d2464cf8d25'
  says: the collection code sends fee collection to this factory
  for:
  - what
- id: payer
  source: '0x1909744a09fb0f14dee3d9476a2a8d2464cf8d25'
  file: fees/MintFeeCollection.sol
  line: 11
  has: 'IMintFeeAuthority(mintFeeAuthority).collectMintFee{value: amount}(msg.sender, requestHash, authorization);'
  says: the minter sends the transaction and passes the signed quote to the factory
  for:
  - evidence-2
  - what
- id: mintwithfee
  source: '0x1909744a09fb0f14dee3d9476a2a8d2464cf8d25'
  file: src/NativePublicMint.sol
  lines:
  - 188
  - 189
  has: _collectMintFee(keccak256(abi.encode(request)), fee, authorization);
  says: mintWithFee collects the signed fee before minting
  for:
  - evidence-2
  - what
- id: mint-reverts
  source: '0x1909744a09fb0f14dee3d9476a2a8d2464cf8d25'
  file: src/NativePublicMint.sol
  lines:
  - 184
  - 185
  has: revert SaleUnavailable();
  says: the plain mint function always reverts
  for:
  - evidence-2
  - what
- id: mintbatch
  source: '0x1909744a09fb0f14dee3d9476a2a8d2464cf8d25'
  file: src/CreatorCollection.sol
  lines:
  - 100
  - 101
  has: external onlyOwner nonReentrant
  says: a collection owner mints directly without a fee signature
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1909744a, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-190, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CreatorCollectionFactory: every public mint of its collections needs a fee quote recovering to the
    immutable mintFeeSigner (no code, nonce 0); no setter, owner or proxy. Minters send the quote and cannot make
    the key vouch (unfixed: third-party). No collection exists yet (factory nonce 3); collection owners can still
    mint by mintBatch. PQ-17, INFORMATIONAL, liveness. Refuter agreed.'
- who: "reader-190"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintFeeSigner is immutable (MintFeeAuthority.sol:9,15) and embedded in the code; minters send mintWithFee with payer = msg.sender; no clone yet, createCollection is open"
  claims: "78700b340a483e274bc751ed7ba356dbba836ce4ea2cff6484c9d9685c129638"
related: []
---

## What happens

This factory's collections sell only with a fee quote signed by one key fixed in the factory. If that key's account takes real code, public mints fail; minters send the quote and cannot make the key vouch. An EIP-7702 delegation keeps working. No collection exists yet.

## Evidence

- [collectMintFee](https://etherscan.io/address/0x1909744a09fb0f14dee3d9476a2a8d2464cf8d25#code) recovers the quote's signer with ECDSA and requires the immutable mintFeeSigner.
- In the [collection code](https://etherscan.io/address/0x1909744a09fb0f14dee3d9476a2a8d2464cf8d25#code), mint always reverts and mintWithFee collects the signed fee first.

## Reviewer notes

### Mechanism

A collection clone's mintWithFee calls _collectMintFee, which calls collectMintFee on mintFeeAuthority, an immutable set to the deployer of the implementation: this factory (read at the block). collectMintFee decodes recipient, deadline and signature, builds an EIP-712 digest over payer (the minter), the request hash, msg.value, recipient and deadline, with the calling collection as verifying contract, and reverts unless ECDSA.recover returns mintFeeSigner. mintFeeSigner is an immutable set in the constructor; the factory has no owner, no setter and no proxy, and the signer address is embedded in its runtime code. The plain mint function always reverts, so mintWithFee is the only public mint. A failed recovery reverts the whole mint, so no ETH is lost, but every public mint of every collection of this factory stops for good. Collection owners can still mint directly with mintBatch, which checks no signature. At the block the factory's nonce is 3 (one for itself, two for the catalog and the implementation it creates in its constructor), so no collection clone exists yet; createCollection is permissionless, so the path can open at any time. The signer 0x67f8…04f2 has no code and has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: collectMintFee only compares the ECDSA result with mintFeeSigner (MintFeeAuthority.sol line 26).
- Ruled out: a way to replace the signer: mintFeeSigner is immutable, set only in the constructor (lines 9 and 15), the factory has no owner() and is not a proxy; the address is embedded in the runtime code.
- Ruled out: a direct path: mint() always reverts (NativePublicMint.sol lines 184-186); only the collection owner's mintBatch mints without the fee signature, which is not a public sale.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all remaining gas, so nothing breaks under the change without the signer migrating.
- Ruled out: an unused implementation: this address is the factory itself, called by its collections; the implementation 0x9cab…0c86 names it as factory and mintFeeAuthority.
- Ruled out: copies: the dossier lists none.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
