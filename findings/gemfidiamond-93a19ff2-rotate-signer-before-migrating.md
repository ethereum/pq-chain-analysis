---
id: gemfidiamond-93a19ff2-rotate-signer-before-migrating
format: 2
title: Whitelist mints stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; owner can replace it with setWhitelistingSignatureAddress first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee"
  name: "GemFiDiamond"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x86c2a94f4c5e95b114381f9c24e390272a46dca1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Rotate the whitelist signer with setWhitelistingSignatureAddress before its account takes real code.
evidence_level: source
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a1ca-bb04-7659-aed1-2c88a40b3dd8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A real whitelist mint passes and is refused with one digit changed; the owner replaces the signer with a direct call and can change the diamond's code."
  claims: "0f9b7f46b21423ac8464398af6c8600fc70cf012892a5bee8c18c20b7e73b2d8"
related: []
checks:
- id: diamond-owner
  call: '0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee'
  fn: owner()(address)
  is: '0x86c2a94f4c5e95b114381f9c24e390272a46dca1'
  says: the diamond owner who can replace the whitelist signer at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer-slot
  storage: '0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee'
  slot: '0xa248149c5bcf771f559cc7e4384ff48e2ed7461ef114d900ae32ee5061f16ffa'
  is: '0x000000000000000000000000441b289ce6487c72a5a150c6444f66f2c5f22251'
  says: the stored whitelisting signer at the block
  for:
  - what
  - evidence-2
  - notes
- id: paused
  call: '0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee'
  fn: paused()(bool)
  is: false
  says: the diamond is not paused at the block
  for:
  - what
  - evidence-3
  - notes
- id: pool
  call: '0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee'
  fn: getPublicPoolRemaining()(uint256)
  is: '6978'
  says: the public whitelist pool still has mints left at the block
  for:
  - what
  - evidence-3
  - notes
- id: wl-minting
  storage: '0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee'
  slot: '0xa248149c5bcf771f559cc7e4384ff48e2ed7461ef114d900ae32ee5061f16ff5'
  is: '0x000000000000000000000086c2a94f4c5e95b114381f9c24e390272a46dca101'
  says: whitelist minting is on, the slot's low byte is 1
  for:
  - what
  - evidence-3
  - notes
- id: ecdsa
  source: '0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee'
  file: contracts/facets/TokenFacet.sol
  lines:
  - 27
  - 33
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: mintWhitelisting recovers the signer from the caller's ECDSA signature
  for:
  - what
  - evidence-1
  - justification
- id: compare
  source: '0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee'
  file: contracts/facets/TokenFacet.sol
  line: 32
  has: 'require(recoveredSigner == getState().whitelistingSignatureAddress, "TokenFacet: Whitelist signature fails");'
  says: the recovered signer must equal the stored whitelisting signer
  for:
  - what
  - evidence-1
  - justification
- id: mint
  source: '0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee'
  file: contracts/facets/TokenFacet.sol
  line: 43
  has: function mintPublic(uint256 tokenCount, bytes calldata signature) external whenNotPaused reducePublicPool(tokenCount) mintWhitelisting(signature) {
  says: mintPublic is the external entry point that checks the signature
  for:
  - what
  - evidence-1
- id: setter
  source: '0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee'
  file: contracts/facets/TokenFacet.sol
  line: 267
  has: function setWhitelistingSignatureAddress(address signatureAddress) public onlyOwner {
  says: the owner replaces the signer on a direct call
  for:
  - action
  - evidence-2
  - justification
- id: signer-code
  code: '0x441b289ce6487c72a5a150c6444f66f2c5f22251'
  is: empty
  says: the whitelisting signer's account has no code at the block
  for:
  - what
  - evidence-2
  - notes
- id: signer-nonce
  nonce: '0x441b289ce6487c72a5a150c6444f66f2c5f22251'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: owner-nonce
  nonce: '0x86c2a94f4c5e95b114381f9c24e390272a46dca1'
  is: 13
  says: the owner account has sent 13 transactions, a live key
  for:
  - action
  - notes
- id: facet-code
  code: '0x1ead6873678367a0d04615fc1ab57288a886d065'
  is: contract
  bytes: 24280
  says: the TokenFacet code is a contract of 24,280 bytes
  for:
  - notes
- id: real-mint
  call: '0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee'
  data: '0x44a8715b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000417947af0d5fe34de9eb1c7b028bb754fc571c324b814f2108783656192d5504cb07cc69626c00ec31736867494142b961c7cf5c49452c368153abc18cbd8ce0c91b00000000000000000000000000000000000000000000000000000000000000'
  at: 16189127
  from: '0x8069f35866d9e59c0a7dbcc608676ab5ffab542e'
  is: 0x
  says: a real whitelist mint passes one block before it was sent
  for:
  - what
  - evidence-1
  - notes
- id: changed-mint
  call: '0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee'
  data: '0x44a8715b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000417947af1d5fe34de9eb1c7b028bb754fc571c324b814f2108783656192d5504cb07cc69626c00ec31736867494142b961c7cf5c49452c368153abc18cbd8ce0c91b00000000000000000000000000000000000000000000000000000000000000'
  at: 16189127
  from: '0x8069f35866d9e59c0a7dbcc608676ab5ffab542e'
  reverts_with: 'TokenFacet: Whitelist signature fails'
  says: with one digit of its signature changed it is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cut-owner
  call: '0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee'
  data: '0x1f931c1c00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x86c2a94f4c5e95b114381f9c24e390272a46dca1'
  is: 0x
  says: the owner can change the diamond's code
  for:
  - upgradeable
  - notes
- id: cut-other
  call: '0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee'
  data: '0x1f931c1c00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: 'LibDiamond: Must be contract owner'
  says: nobody else can
  for:
  - upgradeable
  - notes
---

## What happens

The GemFi diamond's whitelist mint calls TokenFacet.mintPublic with the minter's ECDSA signature over the minter and description; the recovered signer must equal the stored whitelisting signer. If that signer's account has real code, recovery fails and mints stop until the owner sets another signer.

## Evidence

- A [real mint](https://etherscan.io/tx/0x940344ad72cf7e2b04b291769c2a56da633be7e7c58b61f87afd48fd8557be58) passes one block earlier and is refused with one digit of the signer's signature changed: [TokenFacet.sol](https://etherscan.io/address/0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee#code).
- setWhitelistingSignatureAddress (onlyOwner) replaces the signer; the owner is a live EOA: [TokenFacet.sol](https://etherscan.io/address/0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee#code).
- The diamond is unpaused, whitelist minting is on, with 6,978 pool mints left: [TokenFacet.sol](https://etherscan.io/address/0x93a19ff2cb6c8c24b27492ce1995bcccbdb812ee#code).

## Reviewer notes

### Mechanism

mintPublic (TokenFacet.sol line 43) is guarded by the mintWhitelisting modifier. The modifier builds an EIP-712 digest over _msgSender() and keccak256(description), recovers the signer with ECDSA.recover (line 31), and requires recoveredSigner == getState().whitelistingSignatureAddress (line 32). Under EIP-8151 ecrecover returns empty when the signer's account has code, so ECDSA.recover reverts and mintPublic fails for every minter. The signer is stored in AppStorage slot 19 (0x441b289ce6487c72a5a150c6444f66f2c5f22251); the diamond owner (0x86c2a94f4c5e95b114381f9c24e390272a46dca1, EOA nonce 13) replaces it with setWhitelistingSignatureAddress (line 267, onlyOwner). State at block 26,660,000: paused() false, wlMinting true (slot 14 low byte 1), publicPoolRemaining 6978, totalSupply 22, owner not renounced. Other facets (DiamondCut, Loupe, Ownership, Exchange, Pausable, Royalty) hold no ECDSA recover call; only TokenFacet does. The diamond 0x93a19ff2 is the only address using the TokenFacet code (0x1ead6873, deployed once; the selector-to-facet storage scan found no other diamond).

### Checks

- eth_getCode at block 26,660,000: 9,080 bytes for the diamond; 24,280 bytes for TokenFacet 0x1ead6873678367a0d04615fc1ab57288a886d065 (runtime hash 0x54540ccf91168d0ad68785248fa0eac931b076552a366c191529d95791b1fda9, deployed once).
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; the diamond's owner can change its code with diamondCut.
- owner() = 0x86c2a94f4c5e95b114381f9c24e390272a46dca1; owner has no code and nonce 13.
- whitelistingSignatureAddress slot 19 = 0x441b289ce6487c72a5a150c6444f66f2c5f22251; the signer has no code and nonce 0 (presumed live).
- paused() false; getPublicPoolRemaining() 6978; wlMinting slot 14 = 0x000000000000000000000086c2a94f4c5e95b114381f9c24e390272a46dca101 (low byte 1); totalSupply 22.
- TokenFacet.sol lines 27-33 and 267 read from the verified Sourcify bundle of 0x93a19ff2.
- Xatu: only one deployment of the TokenFacet runtime code (0x1ead6873 at block 15,362,698); storage diffs of the diamond selector slots show only 0x93a19ff2 mapping selectors to it.

### History

- 2026-12-23: filed from the census tail item fam-2c646bc6b6b7; read TokenFacet.sol and the diamond state at block 26,660,000.
- 2026-12-23: #4819: confirmed by another agent; a real mint run, upgradeable read. The owner replaces the signer by a direct call, so the amended EIP-8151 covers it.
