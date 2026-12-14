---
id: avantarteverifier-0a39d2fd-rotate-signer-before-migrating
format: 2
title: Avant Arte buyer approvals fail if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner, a plain account, can replace the
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  name: AvantArteVerifier
  project: avant-arte
  code: verified
  code_url: https://etherscan.io/address/0x0a39d2fde1d35c24c53ace06bc90b443587a6fce#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6140f00e4ff3936702e68744f2b5978885464cbb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with adminConfigure before the current signer key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  file: src/AvantArteVerifier.sol
  line: 93
  has: address theSigner = ECDSA.recover(ethSignedMessageHash, signature);
  says: verifySignature recovers the signer with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: msg
  source: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  file: src/AvantArteVerifier.sol
  line: 79
  has: keccak256(abi.encodePacked(listingId, identity))
  says: the signed message is the listing id and the bidder's address
  for:
  - evidence-1
- id: match
  source: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  file: src/AvantArteVerifier.sol
  line: 95
  has: if (theSigner != _signer) return false;
  says: only the stored signer is accepted
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: a zero recovery is reported as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 169
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - what
- id: onlymkt
  source: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  file: src/AvantArteVerifier.sol
  lines:
  - 110
  - 111
  has: if (msg.sender != marketplace || !listingIds[listingId])
  says: verify answers only the stored marketplace, for listings the admins registered
  for:
  - what
- id: verifycall
  source: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  file: src/AvantArteVerifier.sol
  line: 117
  has: return (verifySignature(listingId, identity, signature));
  says: verify's answer is the signature check
  for:
  - what
- id: reserve
  source: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  file: src/AvantArteVerifier.sol
  lines:
  - 113
  - 114
  has: if (requestAmount < reservePrices[listingId] && !hasBidOnListing[listingId][identity])
  says: a first bid below the reserve price returns false before any signature is read
  for:
  - what
- id: configure
  source: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  file: src/AvantArteVerifier.sol
  lines:
  - 44
  - 47
  has: _signer = signer;
  says: adminConfigure, open to the owner and admins, replaces the marketplace and the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admins
  source: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  file: src/AvantArteVerifier.sol
  line: 30
  has: if (!admins[msg.sender] && msg.sender != owner()) revert Unauthorized();
  says: admin functions are open to the owner and to admins
  for:
  - what
- id: toggle
  source: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  file: src/AvantArteVerifier.sol
  lines:
  - 37
  - 39
  has: function toggleAdmin(address admin, bool isAdmin) external onlyOwner {
  says: the owner names and removes admins
  for:
  - evidence-2
- id: owner
  call: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  fn: owner()(address)
  is: '0x6140f00e4ff3936702e68744f2b5978885464cbb'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  code: '0x6140f00e4ff3936702e68744f2b5978885464cbb'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x6140f00e4ff3936702e68744f2b5978885464cbb'
  is: 1745
  says: the owner has sent 1,745 transactions
  for:
  - notes
- id: signer
  storage: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  slot: '0x2'
  is: '0x163ce0175f3f44beeb62229888e297d3a66f7eb9'
  says: the stored signer is 0x163c...7eb9
  for:
  - notes
- id: signereoa
  code: '0x163ce0175f3f44beeb62229888e297d3a66f7eb9'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: mkt
  call: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  fn: marketplace()(address)
  is: '0x3a3548e060be10c2614d0a4cb0c03cc9093fd799'
  says: the marketplace allowed to call verify
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  is: '0'
  says: the verifier holds no ETH
  for:
  - notes
- id: team
  source: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  file: src/AvantArteVerifier.sol
  lines:
  - 13
  - 16
  has: Avant Arte ecosystem
  says: the verified source names Avant Arte
  for:
  - project
- id: l13062
  call: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  fn: listingIds(uint40)(bool)
  args:
  - '13062'
  is: 'true'
  says: listing 13062 is registered with this verifier
  for:
  - evidence-3
  - justification
  - what
- id: l13065
  call: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  fn: listingIds(uint40)(bool)
  args:
  - '13065'
  is: 'true'
  says: listing 13065 is registered with this verifier
  for:
  - evidence-3
  - justification
  - what
- id: l13088
  call: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  fn: listingIds(uint40)(bool)
  args:
  - '13088'
  is: 'true'
  says: listing 13088 is registered with this verifier
  for:
  - evidence-3
  - justification
  - what
- id: mktlisting
  call: '0x3a3548e060be10c2614d0a4cb0c03cc9093fd799'
  data: '0xe1f332f10000000000000000000000000000000000000000000000000000000000003306'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000033060000000000000000000000006b20c1b89b8eaa2c2ec5d73b561d57919d9cc8a4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a39d2fde1d35c24c53ace06bc90b443587a6fce00000000000000000000000000000000000000000000000000000000686d79ec00000000000000000000000000000000000000000000000000000000686d82200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f627cf523d8fffe80af88753381752fdc266a3270000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000ef9e7d2ac9e8ffba1f0d5e25550b39f6263ab34b00000000000000000000000000000000000000000000000000000000000000640000000000000000000000003f19ef86498fb8f5ca555a3b5ab6b25f3eab406c00000000000000000000000000000000000000000000000000000000000026ac'
  says: listing 13062 is offers-only (type 4), names this verifier, is not finalized, has sold none; seller 0x6b20...c8a4
  for:
  - evidence-3
  - what
- id: mkt13065
  call: '0x3a3548e060be10c2614d0a4cb0c03cc9093fd799'
  data: '0xe1f332f10000000000000000000000000000000000000000000000000000000000003309'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000033090000000000000000000000006b20c1b89b8eaa2c2ec5d73b561d57919d9cc8a4000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a39d2fde1d35c24c53ace06bc90b443587a6fce00000000000000000000000000000000000000000000000000000000686d9be800000000000000000000000000000000000000000000000000000000686da1c40000000000000000000000000000000000000000000000000000000000000004000000000000000000000000f627cf523d8fffe80af88753381752fdc266a3270000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000ef9e7d2ac9e8ffba1f0d5e25550b39f6263ab34b00000000000000000000000000000000000000000000000000000000000000640000000000000000000000003f19ef86498fb8f5ca555a3b5ab6b25f3eab406c00000000000000000000000000000000000000000000000000000000000026ac'
  says: the marketplace's listing 13065 is offers-only (type 4), names this verifier and is finalized
  for:
  - evidence-3
  - what
- id: mkt13088
  call: '0x3a3548e060be10c2614d0a4cb0c03cc9093fd799'
  data: '0xe1f332f10000000000000000000000000000000000000000000000000000000000003320'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000033200000000000000000000000006b20c1b89b8eaa2c2ec5d73b561d57919d9cc8a4000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000190000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a39d2fde1d35c24c53ace06bc90b443587a6fce00000000000000000000000000000000000000000000000000000000686fe38000000000000000000000000000000000000000000000000000000000687135000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f627cf523d8fffe80af88753381752fdc266a3270000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000ef9e7d2ac9e8ffba1f0d5e25550b39f6263ab34b00000000000000000000000000000000000000000000000000000000000000640000000000000000000000003f19ef86498fb8f5ca555a3b5ab6b25f3eab406c00000000000000000000000000000000000000000000000000000000000026ac'
  says: the marketplace's listing 13088 is offers-only (type 4), names this verifier and is finalized
  for:
  - evidence-3
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block's timestamp is past listing 13062's end time
  for:
  - notes
- id: addlisting
  source: '0x0a39d2fde1d35c24c53ace06bc90b443587a6fce'
  file: src/AvantArteVerifier.sol
  lines:
  - 52
  - 55
  has: listingIds[listingId] = add;
  says: addOrRemoveListing, open to the owner and admins, registers a listing with the verifier
  for:
  - justification
  - what
- id: impl
  storage: '0x3a3548e060be10c2614d0a4cb0c03cc9093fd799'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008f7dc0c580d3c7f27a4f8560f0927a5e2c30dd30'
  says: the marketplace is a proxy that runs the code at 0x8f7d...dd30
  for:
  - evidence-3
  - what
- id: offerexpired
  source: '0x8f7dc0c580d3c7f27a4f8560f0927a5e2c30dd30'
  file: contracts/libs/SettlementLib.sol
  line: 157
  has: '"Listing is expired"'
  says: makeOffer refuses a listing whose end time has passed
  for:
  - evidence-3
  - what
- id: offerverify
  source: '0x8f7dc0c580d3c7f27a4f8560f0927a5e2c30dd30'
  file: contracts/libs/SettlementLib.sol
  lines:
  - 159
  - 160
  has: IIdentityVerifier(listing.details.identityVerifier).verify(
  says: after that, makeOffer asks the listing's verifier
  for:
  - notes
- id: bidtype
  source: '0x8f7dc0c580d3c7f27a4f8560f0927a5e2c30dd30'
  file: contracts/libs/SettlementLib.sol
  line: 88
  has: require(MarketplaceLib.isAuction(listing.details.type_), "Not available to bid");
  says: bid refuses any listing that is not an auction, whatever its dates
  for:
  - notes
- id: offer13062
  call: '0x3a3548e060be10c2614d0a4cb0c03cc9093fd799'
  fn: offer(uint40,bool)
  args:
  - '13062'
  - 'false'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Listing is expired
  says: an offer on listing 13062 is refused as expired
  for:
  - evidence-3
  - justification
  - what
- id: offer13065
  call: '0x3a3548e060be10c2614d0a4cb0c03cc9093fd799'
  fn: offer(uint40,bool)
  args:
  - '13065'
  - 'false'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Listing is expired
  says: an offer on listing 13065 is refused as expired
  for:
  - evidence-3
  - justification
  - what
- id: offer13088
  call: '0x3a3548e060be10c2614d0a4cb0c03cc9093fd799'
  fn: offer(uint40,bool)
  args:
  - '13088'
  - 'false'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Listing is expired
  says: an offer on listing 13088 is refused as expired
  for:
  - evidence-3
  - justification
  - what
- id: modifysrc
  source: '0x8f7dc0c580d3c7f27a4f8560f0927a5e2c30dd30'
  file: contracts/libs/MarketplaceLib.sol
  lines:
  - 316
  - 322
  has: (!isAuction(listing.details.type_) && listing.totalSold == 0)
  says: modifyListing lets the seller set new times on a listing that is not finalized and has sold nothing
  for:
  - evidence-3
  - what
- id: modify13062
  call: '0x3a3548e060be10c2614d0a4cb0c03cc9093fd799'
  data: '0x1ea58a3200000000000000000000000000000000000000000000000000000000000033060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afd86c0000000000000000000000000000000000000000000000000000000006b0cc900'
  from: '0x6b20c1b89b8eaa2c2ec5d73b561d57919d9cc8a4'
  is: 0x
  says: listing 13062's seller can set it to run from 1795000000 to 1796000000
  for:
  - evidence-3
  - justification
  - what
- id: sellereoa
  code: '0x6b20c1b89b8eaa2c2ec5d73b561d57919d9cc8a4'
  is: empty
  says: the seller 0x6b20...c8a4 is an account without code
  for:
  - what
- id: create
  call: '0x3a3548e060be10c2614d0a4cb0c03cc9093fd799'
  data: '0xe9594c3200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a39d2fde1d35c24c53ace06bc90b443587a6fce000000000000000000000000000000000000000000000000000000006afd86c0000000000000000000000000000000000000000000000000000000006b0cc9000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f627cf523d8fffe80af88753381752fdc266a327000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000ef9e7d2ac9e8ffba1f0d5e25550b39f6263ab34b00000000000000000000000000000000000000000000000000000000000000640000000000000000000000003f19ef86498fb8f5ca555a3b5ab6b25f3eab406c00000000000000000000000000000000000000000000000000000000000026ac0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6140f00e4ff3936702e68744f2b5978885464cbb'
  is: '0x00000000000000000000000000000000000000000000000000000000000054d2'
  says: createListing, sent by the verifier's owner, opens a new offers-only listing naming this verifier
  for:
  - justification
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
- who: r-0a39d2fd, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AvantArteVerifier 0x0a39d2fd: verify answers only marketplace 0x3a35...d799 (a proxy to 0x8f7d...dd30)
    for registered listings. It recovers an ECDSA signature over (listing id, buyer) and accepts only the stored
    signer 0x163c...7eb9. A zero recovery makes OpenZeppelin''s recover revert. The owner 0x6140...4cbb, a plain
    account, or an admin it names can replace the signer with adminConfigure. Dormant at block 26438999: registered
    listings 13062, 13065 and 13088 are offers-only (type 4), so bid refuses them by type, and offer reverts ''Listing
    is expired'' on all three. Two restart routes: 13062 is not finalized and has sold nothing, so its seller 0x6b20...c8a4,
    a plain account, can reopen it with modifyListing (simulated). The owner can also open a new listing naming
    this verifier with createListing (simulated) and register it with addOrRemoveListing. INFORMATIONAL, PQ-17 rotate-signer-before-migrating;
    it holds no ETH. A refuter objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only buyer approvals, owner/admin signer rotation, expired listings and successful reopening of 13062; no duplicate is filed."
  claims: "ff576a399436ee341cf49c3a2aba2524e1318f135b53a217dcf72d0d740eeac9"
related: []
---

## What happens

The verifier approves buyers only with an ECDSA signature from a key the owner or an admin can set. If that key's account takes real code, approvals revert; EIP-7702 delegation still works. Listings 13062, 13065 and 13088 take no offers today; 13062's seller can reopen it, the owner open a new one.

## Evidence

- [verifySignature](https://etherscan.io/address/0x0a39d2fde1d35c24c53ace06bc90b443587a6fce#code) recovers the signer of (listing, bidder) with ECDSA and accepts only the stored signer.
- [adminConfigure](https://etherscan.io/address/0x0a39d2fde1d35c24c53ace06bc90b443587a6fce#code) replaces the signer; the owner, a plain account, or an admin it names can call it.
- [offer](https://etherscan.io/address/0x3a3548e060be10c2614d0a4cb0c03cc9093fd799#code) reverts 'Listing is expired' on offers-only listings 13062, 13065 and 13088; 13062's seller can reopen it.

## Reviewer notes

### Mechanism

verify (lines 100-118) answers only the stored marketplace 0x3a35...d799 and only for listing ids the owner or an admin registered with addOrRemoveListing; a first bid below the reserve price returns false (lines 113-114) before any signature is read. Every other call goes to verifySignature (lines 74-97), which hashes the listing id and bidder's address with the signed-message prefix, recovers the signer with OpenZeppelin ECDSA.recover and returns true only if it equals the stored _signer (slot 2, 0x163c...7eb9, an account without code). OpenZeppelin's recover reverts on a zero recovery, so under EIP-8151, once the signer's account has real code, the signer's signature reverts and verify can no longer return true. adminConfigure (lines 44-47) rewrites the marketplace and the signer; it is open to the owner 0x6140...4cbb, an account without code, and to admins it names with toggleAdmin. At the block, the marketplace's (proxy to 0x8f7d...dd30) listings 13062, 13065 and 13088 name this verifier, are registered with it and are offers-only (type 4); bid refuses that type (SettlementLib line 88), so offer is the call that reaches verify, and it reverts 'Listing is expired' on all three (line 157). 13065 and 13088 are finalized. 13062 is not and has sold nothing, so its seller 0x6b20...c8a4, an account without code, can reopen it with modifyListing. createListing, sent by the owner, opens a new listing naming this verifier, which addOrRemoveListing (lines 52-55) then registers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature recovers with ECDSA only (lines 74-97).
- Ruled out: the same act without the signature: verify has no other branch that returns true (lines 110-117).
- Ruled out: a gas budget fixed in code: OpenZeppelin ECDSA calls ecrecover through Solidity with all gas (ECDSA line 148).
- Ruled out: an implementation behind a proxy: the address holds 6,113 bytes of its own code, with its own owner, marketplace and signer in storage.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
