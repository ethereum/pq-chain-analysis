---
id: sealededitions-984d88f7-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code can no longer list new editions
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a seller moves its account to real code; editions already open keep selling.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x984d88f728d30be0061c0b746d966804b15a749e'
  name: SealedEditions
  code: verified
  code_url: https://etherscan.io/address/0x984d88f728d30be0061c0b746d966804b15a749e#code
  copies: 1
  admin: '0xeccd4292a82ed3882d96bdcb87d0ffe2b8eddd58'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell sellers to open new editions before moving their accounts to real code; buyers then mint them without
  a signature.
evidence_level: source
checks:
- id: ecdsa
  source: '0x984d88f728d30be0061c0b746d966804b15a749e'
  file: contracts/shared/EIP712Base.sol
  line: 35
  has: ecrecover(keccak256(abi.encodePacked(
  says: the signature is recovered with ECDSA and the recovered address returned as is
  for:
  - evidence-1
  - what
- id: seller-sig
  source: '0x984d88f728d30be0061c0b746d966804b15a749e'
  file: contracts/editions/SealedEditions.sol
  line: 143
  has: address seller = _verifySellMintOffer(offer);
  says: mintNew takes the seller as whoever signed the offer
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0x984d88f728d30be0061c0b746d966804b15a749e'
  file: contracts/editions/SealedEditions.sol
  line: 95
  has: require(seller != address(0) && UserCollection(offer.nftContract).isAdmin(seller), "!auth");
  says: a new edition needs a non-zero recovered seller that is an admin of the collection
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: buyer-sender
  source: '0x984d88f728d30be0061c0b746d966804b15a749e'
  file: contracts/editions/SealedEditions.sol
  line: 115
  has: to[0] = msg.sender;
  says: the first mint goes to the sender, the buyer
  for:
  - what
  - whose
- id: new-token
  source: '0x984d88f728d30be0061c0b746d966804b15a749e'
  file: contracts/editions/SealedEditions.sol
  line: 120
  has: mintExtensionNew(to, amounts, uris)
  says: the signed first mint creates the new token on the collection
  for:
  - what
- id: edition-set
  source: '0x984d88f728d30be0061c0b746d966804b15a749e'
  file: contracts/editions/SealedEditions.sol
  line: 125
  has: editionsMinted[editionHash] += amount;
  says: the first mint records the edition as opened
  for:
  - action
  - evidence-2
  - what
- id: mint-direct
  source: '0x984d88f728d30be0061c0b746d966804b15a749e'
  file: contracts/editions/SealedEditions.sol
  lines:
  - 211
  - 234
  has: require(newMinted <= maxToMint && minted > 0, ">maxToMint");
  says: mint and mintExisting take no signature and mint more of an edition already opened, within its dates and
    cap
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x984d88f728d30be0061c0b746d966804b15a749e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-984d88f7, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-185, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SealedEditions (verified, not a proxy): a new ERC1155 edition opens only through mintNew, whose seller
    is the ECDSA signer of an offer and must be an admin of the collection (plus a sequencer attestation, a separate
    stored key the owner can replace); later mints of an open edition need no signature; no ERC-1271 path. PQ-21,
    INFORMATIONAL, impact liveness, whose users. Kept as covered, with no unfixed, under the lead''s ruling of 2026-12-21
    (#4194, details on #209): nothing stops the seller from sending the first mint itself, so its own wallet can
    vouch in that transaction. The author and refuter agreed; my only correction is whose users (checks auth, buyer-sender).'
- who: "reader-185"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok: mintNew takes the seller from the ECDSA-recovered offer signer, requires a non-zero admin of the collection, mints to the sender and opens the edition, and later mints of an open edition need no signature; the code never asks ERC-1271. Nothing stops the seller from sending the first mint itself, so its own wallet can vouch in that transaction: the amended text covers this card and it carries no unfixed (the lead's ruling of 2026-12-21 on #4194: covered only when the signer can send the checking transaction itself)."
  claims: "cdc523065a3c82b07b165a4df4d320073b7fb9c353400052fbcebaaa931fb0aa"
related: []
---

## What happens

A collection admin lists a new edition by signing an offer; a buyer sends it, and that first mint creates the token. Once a seller's account has real code, its offers fail; an EIP-7702 delegation keeps working. Editions already open stay mintable without a signature.

## Evidence

- [mintNew](https://etherscan.io/address/0x984d88f728d30be0061c0b746d966804b15a749e#code) recovers the seller from the offer's ECDSA signature and requires a collection admin.
- [mint](https://etherscan.io/address/0x984d88f728d30be0061c0b746d966804b15a749e#code) mints more of an edition that already exists by direct call, with no signature.

## Reviewer notes

### Mechanism

mintNew and mintNewWithMerkle (SealedEditions.sol lines 141-167) recover the seller from the offer's EIP-712 ECDSA signature (_verifySellMintOffer, EIP712Base line 35). For a nonce not used before, verifyNewMint (lines 91-130) requires the seller to be non-zero and isAdmin on the collection, the offer counter above accountCounter, and an attestation recovered to the stored sequencer over an offer hash that includes msg.sender. It then calls mintExtensionNew on the collection, sends the mint to msg.sender, records editionsMinted for the edition hash and pays the seller its share. After that, mint and mintWithMerkle (lines 204-234) are public and need no signature: they require editionsMinted above zero (line 214) and the dates, and pay the seller. Under EIP-8151 a seller whose account has real code recovers as zero and fails '!auth'; no ERC-1271 path exists. Nothing in the code stops the seller from being msg.sender itself, so under the amended text a seller whose wallet vouches can send the first mint of an edition in its own transaction, after which buyers mint by direct call: the amended text covers this contract. State at block 26,438,999: owner 0xeccd...dd58 (an account without code, nonce 23), sequencer 0xca2a...eeac (no code, nonce 0, signs off chain), 2e-7 ETH held. Recent use of the address was not read (no logs).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for sellers with code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector is in the runtime code.
- Ruled out: a direct way to open a new edition: editMint and airdrop (lines 169-181, 238-258) need an edition hash already minted (minted > 0); only verifyNewMint calls mintExtensionNew.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas; nothing breaks with nobody migrating.
- Ruled out: the sequencer's attestation (line 112) is a separate notice on a stored key: the owner, an account without code that has sent 23 transactions, can replace it with changeAdminConfig (lines 33-39). It is not part of this card.
- Ruled out: unfixed: not set. The seller who would lose can send the first mint itself (msg.sender is only hashed into the attested offer, line 98) and vouch in that transaction; later mints need no signature.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
