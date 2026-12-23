---
id: kettle-96152d22-rotate-signer-before-migrating
format: 2
title: Kettle stops new loans if its auth signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the auth signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96152d223763790435a886db5dea3aeaa602e904'
  name: Kettle
  code: verified
  code_url: https://etherscan.io/address/0x96152d223763790435a886db5dea3aeaa602e904#code
  copies: 2
  family: 3cdb0bbc5f707f8f90ff7e63570f3a3a
  admin: '0x7cb76096b18cbc0b4de77f8af5990faea5eedd91'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the auth signer with setAuthSigner before that key's account takes real code.
evidence_level: source
checks:
- id: auth-use
  source: '0x96152d223763790435a886db5dea3aeaa602e904'
  file: contracts/OfferController.sol
  line: 264
  has: _verifyOfferAuthorization(authHash, _AUTH_SIGNER, signature);
  says: the auth signature is checked against the stored _AUTH_SIGNER
  for:
  - evidence-1
  - what
- id: auth-loan
  source: '0x96152d223763790435a886db5dea3aeaa602e904'
  file: contracts/OfferController.sol
  lines:
  - 66
  - 73
  has: _validateAuth(
  says: taking a loan offer validates the auth signature
  for:
  - what
- id: auth-borrow
  source: '0x96152d223763790435a886db5dea3aeaa602e904'
  file: contracts/OfferController.sol
  lines:
  - 144
  - 151
  has: _validateAuth(
  says: taking a borrow offer validates the auth signature
  for:
  - what
- id: auth-reneg
  source: '0x96152d223763790435a886db5dea3aeaa602e904'
  file: contracts/OfferController.sol
  lines:
  - 206
  - 213
  has: _validateAuth(
  says: taking a renegotiation offer validates the auth signature
  for:
  - what
- id: k-refi
  source: '0x96152d223763790435a886db5dea3aeaa602e904'
  file: contracts/Kettle.sol
  line: 650
  has: _takeLoanOffer(offer, auth, offerSignature, authSignature, newLien, lienId);
  says: refinance takes a loan offer with an auth signature
  for:
  - what
- id: k-reneg
  source: '0x96152d223763790435a886db5dea3aeaa602e904'
  file: contracts/Kettle.sol
  line: 764
  has: _takeRenegotiationOffer(offer, auth, offerSignature, authSignature, newLien, lienId);
  says: renegotiate takes a renegotiation offer with an auth signature
  for:
  - what
- id: recover
  source: '0x96152d223763790435a886db5dea3aeaa602e904'
  file: contracts/lib/Signatures.sol
  lines:
  - 371
  - 374
  has: address recoveredSigner = ecrecover(digest, v, r, s);
  says: _verify recovers with ecrecover and reverts unless it equals the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x96152d223763790435a886db5dea3aeaa602e904'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: setter
  source: '0x96152d223763790435a886db5dea3aeaa602e904'
  file: contracts/OfferController.sol
  lines:
  - 31
  - 33
  has: function setAuthSigner(address authSigner) public onlyOwner {
  says: setAuthSigner, owner only, replaces the stored auth signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x96152d223763790435a886db5dea3aeaa602e904'
  fn: owner()(address)
  is: '0x7cb76096b18cbc0b4de77f8af5990faea5eedd91'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x7cb76096b18cbc0b4de77f8af5990faea5eedd91'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: set-owner
  call: '0x96152d223763790435a886db5dea3aeaa602e904'
  data: '0x0532bca1000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x7cb76096b18cbc0b4de77f8af5990faea5eedd91'
  is: 0x
  says: a simulated setAuthSigner call from the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0x96152d223763790435a886db5dea3aeaa602e904'
  data: '0x0532bca1000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x8b572177c39f5998705546ef7f63c79f8cc26f2f'
  reverts_with: 'Ownable: caller is not the owner'
  says: the same call from the auth signer reverts with the Ownable error
  for:
  - evidence-2
  - what
- id: signer
  call: '0x96152d223763790435a886db5dea3aeaa602e904'
  fn: _AUTH_SIGNER()(address)
  is: '0x8b572177c39f5998705546ef7f63c79f8cc26f2f'
  says: the stored auth signer is set, and is not the owner
  for:
  - what
- id: signer-code
  code: '0x8b572177c39f5998705546ef7f63c79f8cc26f2f'
  is: empty
  says: the auth signer's account has no code
  for:
  - what
- id: repay
  source: '0x96152d223763790435a886db5dea3aeaa602e904'
  file: contracts/Kettle.sol
  lines:
  - 423
  - 426
  has: function repay(
  says: repay takes a lien and its id, no signature
  for:
  - what
- id: seize
  source: '0x96152d223763790435a886db5dea3aeaa602e904'
  file: contracts/Kettle.sol
  line: 778
  has: function seize(LienPointer[] calldata lienPointers) external {
  says: seize takes lien pointers, no signature
  for:
  - what
- id: nft
  call: '0x92fbf6a868bb125c558d9d9fd890779b77f8c247'
  fn: ownerOf(uint256)(address)
  args:
  - '31505933513853241217200433674'
  is: '0x96152d223763790435a886db5dea3aeaa602e904'
  says: the contract holds this KettleToken NFT at the block
  for:
  - notes
- id: nft-name
  call: '0x92fbf6a868bb125c558d9d9fd890779b77f8c247'
  fn: name()(string)
  is: KettleToken
  says: the NFT contract's name is KettleToken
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
- who: r-96152d22, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: live, new loans need the stored auth signer''s ECDSA signature, the owner can replace
    it, and repay and seize need none; makers'' own signatures are a separate notice. PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateAuth (OfferController.sol:264) ecrecovers against _AUTH_SIGNER, set and codeless at the block with no pause guard (path live); owner-only setAuthSigner simulated ok"
  claims: "80e7a80eb3a5567e110dc57497b57b93a2088c27fa734eab1887776a265e7fb3"
related: []
---

## What happens

New loans, refinances and renegotiations here need an ECDSA signature from the stored auth signer; that key is set and has no code, so the path is live. If its account takes real code they stop until the owner sets a new key; repay and seize need no signature.

## Evidence

- The [verified source](https://etherscan.io/address/0x96152d223763790435a886db5dea3aeaa602e904#code) checks the auth signature with ecrecover against the stored _AUTH_SIGNER, with no ERC-1271 path.
- setAuthSigner lets the [owner](https://etherscan.io/address/0x7cb76096b18cbc0b4de77f8af5990faea5eedd91) replace the auth signer; another caller is refused.

## Reviewer notes

### Mechanism

borrow, loan, refinance and renegotiate reach _takeLoanOffer, _takeBorrowOffer or _takeRenegotiationOffer, which call _validateAuth. It hashes the OfferAuth and calls _verifyOfferAuthorization with the stored _AUTH_SIGNER; _verify recovers with ecrecover and reverts unless the result equals that address. The auth's guards are its expiration, taker, offer hash and collateral hash, all per call. setAuthSigner (onlyOwner) replaces the key. repay and seize take no signature. At the block the auth signer 0x8b57...2f2f is set, has no code and differs from the owner 0x7cb7...dd91, an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no isValidSignature(bytes32,bytes) selector, and _verify only compares the recovered address.
- Ruled out: a direct call that replaces the auth signature: the auth signer is not the owner, and _validateAuth runs on every loan, refinance and renegotiation path.
- Ruled out: a key nobody can replace: a simulated setAuthSigner call from the owner succeeds; from the auth signer it reverts with the Ownable error.
- Ruled out: a gas limit fixed in the code: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: offer makers' own signatures are recovered the same way; that is a separate notice, not folded into this card.
- Ruled out: the contract holds one KettleToken NFT at the block (ownerOf); value.usd is 0, so whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
