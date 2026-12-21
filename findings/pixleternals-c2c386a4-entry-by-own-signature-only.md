---
id: pixleternals-c2c386a4-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code cannot have offers accepted here
status: confirmed
severity: INFORMATIONAL
justification: Works until a maker moves its account to real code; the taker sends acceptOffer, so the maker cannot
  vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  name: PixlEternals
  code: verified
  code_url: https://etherscan.io/address/0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8e1b6e0e776d80a4f9ae2f7bf38f6c4ec671839'
value:
  usd: 54
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell makers to finish signed offers here before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: signer
  source: '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  file: F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  lines:
  - 102
  - 123
  has: return ecrecover(geth_modified_hash, v, r, s);
  says: signerOfHash recovers with ecrecover over the eth-signed hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: offer-hash
  source: '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  file: F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  lines:
  - 207
  - 214
  has: require(offer.maker==_signer, "maker not signer");
  says: getValidOfferHash requires the recovered signer to equal offer.maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller
  source: '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  file: F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  line: 228
  has: require(caller!=offer.maker, "caller is the maker");
  says: the caller cannot be the maker
  for:
  - evidence-2
  - justification
  - what
- id: taker
  source: '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  file: F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  line: 231
  has: require(caller==offer.taker || offer.taker==address(0), "caller not the taker");
  says: the caller must be the taker named in the offer or any taker when none is named
  for:
  - evidence-2
  - what
- id: accept
  source: '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  file: F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  line: 267
  has: function acceptOffer(Offer memory offer, bytes memory signature, bytes memory witnessSignature) external
    payable reentrancyGuard {
  says: acceptOffer is external and the taker sends it
  for:
  - evidence-2
  - justification
  - what
- id: paused
  source: '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  file: F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  lines:
  - 224
  - 225
  has: require(!marketPaused, "marketplace paused");
  says: acceptOffer requires the market not paused
  for:
  - evidence-3
  - what
- id: pause-fn
  source: '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  file: F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  lines:
  - 86
  - 88
  has: function pauseMarket(bool pauseTrading) external onlyOwner {
  says: the owner can pause and reopen the market
  for:
  - evidence-3
  - what
- id: paused-val
  call: '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  fn: marketPaused()(bool)
  is: true
  says: the market is paused at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  fn: owner()(address)
  is: '0xb8e1b6e0e776d80a4f9ae2f7bf38f6c4ec671839'
  says: the owner at the block is 0xB8E1B6e0E776D80A4F9aE2f7Bf38F6C4EC671839
  for:
  - whose
- id: transfer
  source: '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  file: F/Dropbox/Code/CCNFT/contracts/base/ERC721Tradeable.sol
  line: 285
  has: _safeTransfer(offer.maker, caller, offer.makerIds[i], "");
  says: acceptOffer moves the maker's tokens to the caller
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  is: 30000000000000000
  says: the contract holds 0.03 ETH at the block
  for:
  - whose
- id: treasury-out
  source: '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  file: F/Dropbox/Code/CCNFT/contracts/base/ERC721Extended.sol
  lines:
  - 113
  - 122
  has: (bool success, ) = treasury.call{value:amount}("");
  says: the owner can send the contract's ETH to the treasury
  for:
  - whose
- id: treasury
  call: '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  fn: treasury()(address)
  is: '0xb067079fe999ecec5c9af10de6554ec6efe7ffc6'
  says: the treasury address at the block
  for:
  - whose
- id: no-1271
  selector: '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
- id: no-1271-legacy
  selector: '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
- id: code
  code: '0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f'
  is: contract
  bytes: 21148
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 2,316 recoveries on this code, the last at block 23,927,302
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c2c386a4, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PixlEternals 0xc2c386a4: acceptOffer (ERC721Tradeable.sol 267-322) is external payable and the taker
    sends it; _getValidOfferHash (207-238) recovers the signer with signerOfHash (102-123, ecrecover 122) and requires
    offer.maker == _signer (214), caller != offer.maker (228), caller == offer.taker or offer.taker == address(0)
    (231). It also requires !marketPaused (225); marketPaused is true at the block and the owner 0xB8E1B6e0E776D80A4F9aE2f7Bf38F6C4EC671839
    can reopen it with pauseMarket (86-88), so the path is dormant, not closed. Passing moves the maker''s tokens
    to the caller (284-286) and the payment to the maker (317). The mint path compares with _mintMarshal (PixlEternals.sol
    115), which setMintMarshal (49-51) replaces, a separate rotatable-signer path. PQ-21 entry-by-own-signature-only,
    migration notice, INFORMATIONAL, liveness: a maker whose account takes real code cannot have an offer accepted;
    the taker sends and the maker''s account is never called before the check, so the maker cannot vouch; unfixed:
    no-vouch (lead ruling #4197). No ERC-1271 path; the contract holds 0.03 ETH, the owner''s treasury balance (treasuryOut
    113-122, treasury 0xB067079FE999ECEC5c9af10de6554Ec6efE7FFC6), whose: operator. Refuter r-c2c386a4 agreed; draft
    and refute written in the reader session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source and call checks at the block: acceptOffer recovers the maker with ecrecover against offer.maker, the taker is the caller, the market pause is read, the transfers and the held ETH with the owner's treasury withdrawal are checked, and there is no ERC-1271 path."
  claims: "93e8644cfa3954071e954a49d520ee93e0d8261fb0f6f64a578025bccfd56dcd"
related: []
---

## What happens

acceptOffer trades a maker's tokens when the taker sends it and the signature recovers the maker. The taker sends and the maker is not the caller, so a maker with real code cannot vouch. The market is paused at the block and can be reopened; an EIP-7702 delegation works.

## Evidence

- [ERC721Tradeable.sol](https://etherscan.io/address/0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f#code) recovers the offer's maker with ecrecover and requires it to equal offer.maker; no ERC-1271 path.
- [acceptOffer](https://etherscan.io/address/0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f#code) is sent by the taker, who cannot be the maker, so the maker is not the caller.
- [acceptOffer](https://etherscan.io/address/0xc2c386a477c3fb22af32d7ded90e6e3c4091a75f#code) requires the market not paused; the owner can unpause with pauseMarket.

## Reviewer notes

### Mechanism

ERC721Tradeable.sol: acceptOffer (267-322) is external payable and the taker sends it. It calls _getValidOfferHash (207-238): hashOffer (129-...) builds the offer hash, signerOfHash (102-123) recovers with ecrecover over the eth-signed hash (122), and it requires offer.maker == _signer (214), caller != offer.maker (228) and caller == offer.taker or offer.taker == address(0) (231), and the payment matches (234). It also requires !marketPaused (225); marketPaused() is true at the block and the owner (0xB8E1B6e0E776D80A4F9aE2f7Bf38F6C4EC671839) can reopen it with pauseMarket (86-88). Neither ERC-1271 selector is in the runtime code, so an empty recovery does not equal a nonzero maker and the require reverts. acceptOffer then moves the maker's tokens to the caller (284-286), the taker's tokens to the maker (289-291) and the payment to the maker (317). The taker sends and the maker's account is never called before the check, so a maker whose account has real code cannot vouch. The mint path compares with _mintMarshal (PixlEternals.sol 115), a stored signer setMintMarshal (49-51) replaces, so it is a separate rotatable-signer path. The contract holds 0.03 ETH at the block, withdrawable by the owner to the treasury (ERC721Extended.sol 113-122, treasury 0xB067079FE999ECEC5c9af10de6554Ec6efE7FFC6). The census records 2,316 recoveries on this code, the last at block 23,927,302.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with real code: the runtime code has neither isValidSignature selector and signerOfHash recovers with ecrecover only.
- Ruled out: a direct call for the maker: acceptOffer is the function that fills an offer and it needs the maker's signature (274, 211-214).
- Ruled out: the maker is the caller: acceptOffer requires caller != offer.maker (228) and caller == offer.taker or any caller when none is named (231), so the maker is not the caller.
- Ruled out: the maker is called first: acceptOffer checks the signature and the caller (274) before the transfers (284-291) and never calls the maker's account.
- Ruled out: a closed path: the market is paused at the block (marketPaused true) but the owner can reopen it with pauseMarket (86-88); the census records 2,316 recoveries, the last at block 23,927,302.
- Ruled out: a fixed or tight gas amount: ecrecover is called with all remaining gas (122).
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
