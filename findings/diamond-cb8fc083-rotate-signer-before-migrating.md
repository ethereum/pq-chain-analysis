---
id: diamond-cb8fc083-rotate-signer-before-migrating
format: 2
title: Pass mints and free renewals stop if the signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account takes real code; an owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb8fc083cbe8e486e2d18e11ae56cd76fe2c45df'
  name: Diamond
  code: verified
  code_url: https://etherscan.io/address/0xcb8fc083cbe8e486e2d18e11ae56cd76fe2c45df#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setPublicKey with a new signing key before the current key's account moves to real code.
evidence_level: source
checks:
- id: facets
  call: '0xcb8fc083cbe8e486e2d18e11ae56cd76fe2c45df'
  fn: facetAddresses()(address[])
  is:
  - '0x643ddc5f567bb38a83d5402435787d232d36d91d'
  - '0x10e87dd48e30d22d8d9970bbdb93203fbadb1c77'
  - '0xe389732872e5ef555a2657fed64b80be300023ef'
  - '0xa4b8faea88a7ea4cca5e0787828ec1dc79dce0ce'
  says: the diamond routes to four facets
  for:
  - notes
- id: route-mint
  call: '0xcb8fc083cbe8e486e2d18e11ae56cd76fe2c45df'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x99dfdb3e'
  is: '0xa4b8faea88a7ea4cca5e0787828ec1dc79dce0ce'
  says: mint(uint8,bytes32,bytes32) runs TokenFacet
  for:
  - what
- id: route-renew
  call: '0xcb8fc083cbe8e486e2d18e11ae56cd76fe2c45df'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x8ba95b68'
  is: '0xa4b8faea88a7ea4cca5e0787828ec1dc79dce0ce'
  says: freeRenewSubscription runs TokenFacet
  for:
  - what
- id: ecdsa-mint
  source: '0xa4b8faea88a7ea4cca5e0787828ec1dc79dce0ce'
  file: contracts/facets/TokenFacet.sol
  lines:
  - 219
  - 221
  has: address signer = ecrecover(prefixedHashMessage, _v, _r, _s);
  says: the mint signature is recovered with ecrecover and compared with the stored publicKey
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-renew
  source: '0xa4b8faea88a7ea4cca5e0787828ec1dc79dce0ce'
  file: contracts/facets/TokenFacet.sol
  lines:
  - 231
  - 233
  has: return signer == getState().publicKey;
  says: the free renewal signature is recovered with ecrecover and compared with the stored publicKey
  for:
  - evidence-1
  - justification
  - what
- id: key
  call: '0xcb8fc083cbe8e486e2d18e11ae56cd76fe2c45df'
  fn: getPublicKey()(address)
  is: '0x0e6e6998dc06b5ca50291f666224e7fc2c852756'
  says: the stored signing key
  for:
  - evidence-1
  - what
- id: key-code
  code: '0x0e6e6998dc06b5ca50291f666224e7fc2c852756'
  is: empty
  says: the signing key's account has no code
  for:
  - notes
- id: key-nonce
  nonce: '0x0e6e6998dc06b5ca50291f666224e7fc2c852756'
  is: 0
  says: the signing key's account has sent no transaction
  for:
  - notes
- id: no1271
  bytecode: '0xa4b8faea88a7ea4cca5e0787828ec1dc79dce0ce'
  has: 1626ba7e
  absent: true
  says: TokenFacet's code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: cap
  call: '0xcb8fc083cbe8e486e2d18e11ae56cd76fe2c45df'
  fn: getMaxSupply()(uint256)
  is: 400
  says: the mint cap is 400
  for:
  - what
- id: supply
  call: '0xcb8fc083cbe8e486e2d18e11ae56cd76fe2c45df'
  fn: totalSupply()(uint256)
  is: 348
  says: 348 passes exist
  for:
  - what
- id: mint-try
  call: '0xcb8fc083cbe8e486e2d18e11ae56cd76fe2c45df'
  data: '0x99dfdb3e000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid signature
  says: a mint passes the cap check and stops only at the signature check
  for:
  - evidence-1
  - what
- id: renew-try
  call: '0xcb8fc083cbe8e486e2d18e11ae56cd76fe2c45df'
  data: '0x8ba95b680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid signature
  says: a free renewal stops at the signature check
  for:
  - evidence-1
  - what
- id: maxsupply
  source: '0xa4b8faea88a7ea4cca5e0787828ec1dc79dce0ce'
  file: contracts/facets/TokenFacet.sol
  lines:
  - 140
  - 142
  has: function setMaxSupply(uint256 _maxSupply) public onlyOwner {
  says: an owner can set the mint cap
  for:
  - what
- id: maxsupply-try
  call: '0xcb8fc083cbe8e486e2d18e11ae56cd76fe2c45df'
  data: '0x6f8b44b000000000000000000000000000000000000000000000000000000000000001f4'
  from: '0xee3bd3e135a96db29b5a444df762730c8bbf162a'
  is: 0x
  says: the owner's call to raise the cap to 500 succeeds
  for:
  - what
- id: setkey
  source: '0xa4b8faea88a7ea4cca5e0787828ec1dc79dce0ce'
  file: contracts/facets/TokenFacet.sol
  lines:
  - 145
  - 146
  has: getState().publicKey = _publicKey;
  says: setPublicKey replaces the signing key, onlyOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xa4b8faea88a7ea4cca5e0787828ec1dc79dce0ce'
  file: contracts/libraries/LibDiamond.sol
  line: 62
  has: 'require(diamondStorage().contractOwner[msg.sender], "LibDiamond: Must be contract owner");'
  says: owner functions require the caller to be in the diamond's owner mapping
  for:
  - evidence-2
- id: owner
  call: '0xcb8fc083cbe8e486e2d18e11ae56cd76fe2c45df'
  fn: isOwner(address)(bool)
  args:
  - '0xee3bd3e135a96db29b5a444df762730c8bbf162a'
  is: true
  says: 0xee3b…162a is a diamond owner
  for:
  - evidence-2
  - justification
- id: owner-code
  code: '0xee3bd3e135a96db29b5a444df762730c8bbf162a'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xee3bd3e135a96db29b5a444df762730c8bbf162a'
  is: 132
  says: the owner has sent 132 transactions
  for:
  - notes
- id: setkey-try
  call: '0xcb8fc083cbe8e486e2d18e11ae56cd76fe2c45df'
  data: '0x097eb7590000000000000000000000002222222222222222222222222222222222222222'
  from: '0xee3bd3e135a96db29b5a444df762730c8bbf162a'
  is: 0x
  says: the owner's call to setPublicKey succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setkey-deny
  call: '0xcb8fc083cbe8e486e2d18e11ae56cd76fe2c45df'
  data: '0x097eb7590000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'LibDiamond: Must be contract owner'
  says: a non-owner cannot set the key
  for:
  - evidence-2
- id: airdrop
  source: '0xa4b8faea88a7ea4cca5e0787828ec1dc79dce0ce'
  file: contracts/facets/TokenFacet.sol
  lines:
  - 169
  - 170
  has: function airDropSubscriptionForToken(uint256 tokenId, uint256 daysNum) public onlyOwner {
  says: owners can add renewal days without a signature
  for:
  - evidence-3
- id: paid
  source: '0xa4b8faea88a7ea4cca5e0787828ec1dc79dce0ce'
  file: contracts/facets/TokenFacet.sol
  lines:
  - 104
  - 106
  has: function renewSubscription(uint256 tokenId) public payable {
  says: anyone can renew a pass by paying the renewal price
  for:
  - evidence-3
- id: cut
  source: '0x643ddc5f567bb38a83d5402435787d232d36d91d'
  file: contracts/facets/DiamondCutFacet.sol
  lines:
  - 22
  - 28
  has: LibDiamond.enforceIsContractOwner();
  says: diamondCut is owner-only and checks no signature
  for:
  - notes
- id: flip
  source: '0xe389732872e5ef555a2657fed64b80be300023ef'
  file: contracts/facets/OwnershipFacet.sol
  lines:
  - 8
  - 10
  has: LibDiamond.flipContractOwnerStatus(_newOwner);
  says: an owner can add or remove owners, without a signature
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
- who: r-cb8fc083, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice on the diamond; mint and free renewal live; owners'' setPublicKey writes the key both
    check; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint and freeRenewSubscription compare ecrecover with stored publicKey (TokenFacet.sol:219-221, 231-233); live (348/400, tries hit sig check); owner setPublicKey call succeeds"
  claims: "d9fd3a687097e4c2fa1653ef21053eb7b0d3c67ae6522b33fa2bf7a17ef656e4"
related: []
---

## What happens

Minting a pass and free renewals need an ECDSA signature from one stored key; no ERC-1271 is asked. Both are live: 52 of 400 passes are left to mint, and an owner can raise the cap. If the key's account takes real code, both stop until an owner sets a new key.

## Evidence

- [mint and freeRenewSubscription](https://etherscan.io/address/0xa4b8faea88a7ea4cca5e0787828ec1dc79dce0ce#code) accept only a signature whose ecrecover result is the stored key 0x0e6e…2756.
- [setPublicKey](https://etherscan.io/address/0xa4b8faea88a7ea4cca5e0787828ec1dc79dce0ce#code) lets a diamond owner, such as [0xee3b…162a](https://etherscan.io/address/0xee3bd3e135a96db29b5a444df762730c8bbf162a), replace the key.
- Owners can also add renewal days with [airDropSubscriptionForToken](https://etherscan.io/address/0xa4b8faea88a7ea4cca5e0787828ec1dc79dce0ce#code), and anyone can renew by paying.

## Reviewer notes

### Mechanism

The diamond's fallback delegates each call to the facet stored for its selector; four facets are routed: DiamondCutFacet, DiamondLoupeFacet, OwnershipFacet and TokenFacet. mint and freeRenewSubscription route to TokenFacet. mint checks the supply cap, then verifySignedAddress recovers an eth_sign hash of the sender and its mint nonce with ecrecover and compares it with the stored publicKey (lines 219-221); freeRenewSubscription does the same over token id, days and the token's nonce (lines 231-233). setPublicKey and setMaxSupply are onlyOwner, which asks LibDiamond's contractOwner mapping; 0xee3b…162a is an owner, an account without code that has sent 132 transactions. An owner can also add owners (flipOwnershipStatus) and replace facets (diamondCut).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the TokenFacet runtime code has no isValidSignature selector, and both checkers compare the ecrecover result only.
- Ruled out: another signed path: the cut, loupe and ownership facets check no signature; diamondCut and flipOwnershipStatus ask the owner mapping.
- Ruled out: a key already with code: the stored key's account has no code at the block and has sent no transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
