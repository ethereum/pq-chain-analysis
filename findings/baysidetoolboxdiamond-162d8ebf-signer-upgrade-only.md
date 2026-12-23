---
id: baysidetoolboxdiamond-162d8ebf-signer-upgrade-only
format: 2
title: Allowlist mint refuses vouchers once the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can then swap the signer by a diamond cut.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x162d8ebf644f3e189c9ce604cf2be6a29a869f2c'
  name: BaysideToolboxDiamond
  code: verified
  code_url: https://etherscan.io/address/0x162d8ebf644f3e189c9ce604cf2be6a29a869f2c#code
  copies: 1
  admin: '0xb6db52699c7bd56ffb91e1185c4d05f97dc12358'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Add a facet that replaces the stored signer, through diamondCut, before the signing key's account moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x63638e80ae141423b57a910146a55ec7fad3432b'
  file: contracts/facets/ERC721AFacet.sol
  lines:
  - 212
  - 217
  has: keccak256(abi.encodePacked(msg.sender)).toEthSignedMessageHash().recover(signature) ==
  says: mint recovers the buyer's voucher with ECDSA and requires it to equal s.signingAddress
  for:
  - evidence-1
  - justification
  - what
- id: mintgate
  source: '0x63638e80ae141423b57a910146a55ec7fad3432b'
  file: contracts/facets/ERC721AFacet.sol
  line: 218
  has: require(s.mintOpen, "Mint not open");
  says: the signed mint also requires mintOpen
  for:
  - evidence-1
  - what
- id: mintclosed
  call: '0x162d8ebf644f3e189c9ce604cf2be6a29a869f2c'
  fn: mintOpen()(bool)
  is: false
  says: mintOpen is false at the block
  for:
  - what
- id: public
  source: '0x63638e80ae141423b57a910146a55ec7fad3432b'
  file: contracts/facets/ERC721AFacet.sol
  lines:
  - 207
  - 209
  has: require(s.publicMintOpen, "Public mint not open");
  says: mintPublic mints without a signature when publicMintOpen is set
  for:
  - what
- id: publicopen
  call: '0x162d8ebf644f3e189c9ce604cf2be6a29a869f2c'
  fn: publicMintOpen()(bool)
  is: true
  says: publicMintOpen is true at the block
  for:
  - what
- id: facet
  call: '0x162d8ebf644f3e189c9ce604cf2be6a29a869f2c'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xdb7fd408'
  is: '0x63638e80ae141423b57a910146a55ec7fad3432b'
  says: mint(uint256,bytes) runs in the ERC721AFacet at 0x63638e80
  for:
  - evidence-1
- id: signer
  storage: '0x162d8ebf644f3e189c9ce604cf2be6a29a869f2c'
  slot: '0x7'
  is: '0x000000000000000000000000b86631ea656a1fdabd90554c5a10a580b40bfacb'
  says: the stored signingAddress is 0xb86631ea656a1fdabd90554c5a10a580b40bfacb
  for:
  - action
  - what
- id: signercode
  code: '0xb86631ea656a1fdabd90554c5a10a580b40bfacb'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: cut
  source: '0xebcdd502f920a4d370cfc4b21b24add47f4515a2'
  file: contracts/facets/DiamondCutAndLoupeFacet.sol
  lines:
  - 21
  - 25
  has: ) external override onlyOwner {
  says: diamondCut, which adds or replaces facets, is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cutfacet
  call: '0x162d8ebf644f3e189c9ce604cf2be6a29a869f2c'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1f931c1c'
  is: '0xebcdd502f920a4d370cfc4b21b24add47f4515a2'
  says: diamondCut runs in the facet at 0xeBcdD502
  for:
  - evidence-2
- id: owner
  call: '0x162d8ebf644f3e189c9ce604cf2be6a29a869f2c'
  fn: owner()(address)
  is: '0xb6db52699c7bd56ffb91e1185c4d05f97dc12358'
  says: the diamond's owner is 0xb6db5269
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  nonce: '0xb6db52699c7bd56ffb91e1185c4d05f97dc12358'
  is: 35
  says: the owner has sent 35 transactions by the block
  for:
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-162d8ebf, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-206, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT diamond; PQ-17, INFORMATIONAL, unfixed: third-party. Buyers submit vouchers of one stored signer
    that they cannot make vouch, and only a new facet through the owner''s diamondCut can replace it. The allowlist
    mint is closed at the block and the owner can reopen it. The refuter agreed; no correction.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers the voucher and compares it with the stored signer (212-217); no facet writes it, and diamondCut is onlyOwner; the public mint is open and needs no voucher."
  claims: "d95e64373c485089fbd753b0a140fed8adc906b42c0e12f8d7b2bd571f26a756"
related: []
---

## What happens

The allowlist mint accepts a buyer's voucher only if it recovers to one stored signer. If that signer's account takes real code, its vouchers fail; buyers cannot make it vouch, and the owner can swap it by a diamond cut. Now the allowlist mint is closed; the voucher-free public mint is open.

## Evidence

- [mint](https://repo.sourcify.dev/contracts/full_match/1/0x63638e80AE141423B57A910146A55ec7faD3432b/) recovers the voucher and requires it to equal the stored signingAddress, then requires mintOpen.
- [diamondCut](https://repo.sourcify.dev/contracts/full_match/1/0xeBcdD502f920a4d370cfC4B21B24add47F4515a2/) is owner-only; it is the way to add code that changes the signer.

## Reviewer notes

### Mechanism

The diamond delegates mint(uint256,bytes) to the ERC721AFacet at 0x63638e80. mint hashes msg.sender, applies the Ethereum signed-message prefix, recovers the signature with OpenZeppelin ECDSA (which reverts on a zero result) and requires the result to equal s.signingAddress (storage slot 7, 0xb86631ea, an account with no code and nonce 0). It then requires s.mintOpen and runs _mint (supply cap 600, 157 minted; per-wallet cap; exact price) and forwards the balance to the royalties recipient. s.mintOpen is false at the block (slot 8, setMintOpen is owner-only), so the signed path is dormant and the owner can reopen it. mintPublic needs no signature and publicMintOpen is true. No facet at this address writes s.signingAddress: the ERC721AFacet's setters cover price, caps, flags, URI and royalties, and the OwnershipFacet only reads or transfers ownership. diamondCut (facet 0xeBcdD502, onlyOwner) can add such a setter. The owner is an account with no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: mint compares the ECDSA result directly with signingAddress (lines 212-217) and asks nothing else.
- Ruled out: A path closed for good: mintOpen is false at the block, but setMintOpen (owner-only) reopens it and the owner is a live account with nonce 35.
- Ruled out: An empty answer that matches: OpenZeppelin ECDSA.recover reverts when ecrecover returns zero, so a signer with code does not let anyone pass.
- Ruled out: Unverified code: the diamond and its three facets are verified on Sourcify.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
