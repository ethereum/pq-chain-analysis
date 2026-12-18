---
id: vspblackcard-8a54f54c-rotate-signer-before-migrating
format: 2
title: Black Card auction signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Bids keep working while the signer has no real code; the owner can replace the key with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a54f54cf79a88347adde5ee51310d2535be5017'
  name: VSPBlackCard
  code: verified
  code_url: https://etherscan.io/address/0x8a54f54cf79a88347adde5ee51310d2535be5017#code
  copies: 1
  upgradeable: 'no'
  admin: '0xad5d3fe5dc6f73bacc1a7c40b16589d5e7a8e10c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call setSigner with a new key before the signer's account takes real code, or make that code answer ERC-1271.
evidence_level: source
checks:
- id: enter
  source: '0x8a54f54cf79a88347adde5ee51310d2535be5017'
  file: contracts/VSPBlackCard.sol
  line: 88
  has: require(verifySignature(nfts, nftValues, signature), "Invalid nft values");
  says: a bid needs a valid signature from the stored signer
  for:
  - what
- id: verify
  source: '0x8a54f54cf79a88347adde5ee51310d2535be5017'
  file: contracts/VSPBlackCard.sol
  line: 217
  has: return SignatureChecker.isValidSignatureNow(signer, signedHash, signature);
  says: the signature is checked against the stored signer with SignatureChecker
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x8a54f54cf79a88347adde5ee51310d2535be5017'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 30
  has: ECDSA.tryRecover(hash, signature);
  says: SignatureChecker recovers the signature with ECDSA first
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0x8a54f54cf79a88347adde5ee51310d2535be5017'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 37
  has: signer.staticcall(
  says: when the recovery does not match, the signer is asked through ERC-1271
  for:
  - action
  - what
- id: setter
  source: '0x8a54f54cf79a88347adde5ee51310d2535be5017'
  file: contracts/VSPBlackCard.sol
  lines:
  - 202
  - 205
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner replaces the signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
- id: create
  source: '0x8a54f54cf79a88347adde5ee51310d2535be5017'
  file: contracts/VSPBlackCard.sol
  lines:
  - 116
  - 124
  has: function createAuction(
  says: the owner opens an auction with its start time and length
  for:
  - what
- id: clear
  source: '0x8a54f54cf79a88347adde5ee51310d2535be5017'
  file: contracts/VSPBlackCard.sol
  lines:
  - 183
  - 189
  has: function clearAuction() public onlyOwner {
  says: the owner clears a concluded auction
  for:
  - what
- id: pull
  source: '0x8a54f54cf79a88347adde5ee51310d2535be5017'
  file: contracts/VSPBlackCard.sol
  line: 100
  has: ERC721(VSPNFT).transferFrom(_msgSender(), address(this), nfts[i]);
  says: a bid moves the bidder's own passes into the contract
  for:
  - notes
- id: signer
  call: '0x8a54f54cf79a88347adde5ee51310d2535be5017'
  fn: signer()(address)
  is: '0x2184012424f06ad36e25ba44e3d6288f07056082'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x2184012424f06ad36e25ba44e3d6288f07056082'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
  - what
- id: owner
  call: '0x8a54f54cf79a88347adde5ee51310d2535be5017'
  fn: owner()(address)
  is: '0xad5d3fe5dc6f73bacc1a7c40b16589d5e7a8e10c'
  says: the owner at the block
  for:
  - evidence-2
  - justification
- id: ownercode
  code: '0xad5d3fe5dc6f73bacc1a7c40b16589d5e7a8e10c'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
- id: begin
  call: '0x8a54f54cf79a88347adde5ee51310d2535be5017'
  fn: beginAuctionTime()(uint256)
  is: 1664931600
  says: the auction began on 5 October 2022
  for:
  - what
- id: bidtime
  call: '0x8a54f54cf79a88347adde5ee51310d2535be5017'
  fn: timeToBid()(uint256)
  is: 175547
  says: its bidding time was 175,547 seconds, so it ended on 7 October 2022
  for:
  - what
- id: ended
  call: '0x8a54f54cf79a88347adde5ee51310d2535be5017'
  fn: timeUntilAuctionEnds()(uint256)
  reverts_with: Auction has ended
  says: the contract reports the auction as ended
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8a54f54c, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Black Card auction signer must rotate its key before moving to real code. The Black Card auction
    takes a bid only when a stored signer key signed its NFT values. If the signer''s account takes real code that
    does not answer ERC-1271, its signatures stop counting; an EIP-7702 delegation keeps working. The last auction
    ended in October 2022; owner functions can open another. Call setSigner with a new key before the signer''s
    account takes real code, or make that code answer ERC-1271. INFORMATIONAL PQ-17 (confirmed), kept from the old
    entry. Refuter agree. Reader (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

The Black Card auction takes a bid only when a stored signer key signed its NFT values. If the signer's account takes real code that does not answer ERC-1271, its signatures stop counting; an EIP-7702 delegation keeps working. The last auction ended in October 2022; owner functions can open another.

## Evidence

- [verifySignature](https://etherscan.io/address/0x8a54f54cf79a88347adde5ee51310d2535be5017#code) checks the bid with SignatureChecker against the stored signer; ECDSA comes first.
- [setSigner](https://etherscan.io/address/0x8a54f54cf79a88347adde5ee51310d2535be5017#code) lets the owner, an account without real code, replace that key.

## Reviewer notes

### Mechanism

enterBid (line 85) requires verifySignature (line 88). verifySignature (lines 212-218) hashes the NFT ids and values and calls OpenZeppelin 4.7 SignatureChecker.isValidSignatureNow(signer, hash, signature). That tries ECDSA.tryRecover first and accepts when the recovered address equals the stored signer (SignatureChecker.sol line 30). Otherwise it makes a staticcall of isValidSignature to the signer (lines 35-37). Under EIP-8151 the recovery returns nothing for an account with real code, so a signer that moved to real code is accepted only if that code answers ERC-1271 with the magic value. The signer today is an account with no code and nonce 0. setSigner (lines 202-205) is onlyOwner and rejects the zero address. The owner is an account with no code and nonce 162. The auction ended in October 2022 (beginAuctionTime + timeToBid); the owner functions createAuction and clearAuction can open a new one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: SignatureChecker asks a signer with real code through isValidSignature after the ECDSA try (lines 35-37), so a signer whose new code answers it for these signatures still counts; the notice covers code that does not.
- Ruled out: Key unset or already a contract: signer() is set and its account has no code at the block.
- Ruled out: Owner unable to act: the owner is an account with no code that has sent 162 transactions.
- Ruled out: Direct path: enterBid has no entry that skips the signature (lines 85-113).
- Ruled out: Value: the contract holds no ETH and no VSP passes at the block; bidders' passes would sit in it during an auction.
- Ruled out: Other copies: none in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
