---
id: liqdrentalvault-fe979f41-entry-by-own-signature-only
format: 2
title: NFT lenders whose accounts take real code can no longer post rental offers
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the sender loses the rental or earns the rent, so it calls the wallet."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  name: LiqdRentalVault
  code: verified
  code_url: https://etherscan.io/address/0xfe979f415ab88e4516f7590e8fb3dc5e10589b81#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3381e86306145b062ced14790b01ac5384d23d82'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell lenders with real code at their account to accept borrowers' signed requests instead of signing offers.
evidence_level: source
checks:
- id: sender
  source: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  file: contracts/wallet/LiqdRentalVault.sol
  line: 230
  has: address borrower = msg.sender;
  says: the caller of acceptLenderRentalRequest is the borrower
  for:
  - evidence-1
  - what
  - justification

- id: not-lender
  source: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  file: contracts/wallet/LiqdRentalVault.sol
  line: 232
  has: require(_request.lender != borrower, "SAME_LENDER_BORROWER");
  says: the lender cannot send the call that checks its own offer
  for:
  - evidence-1
  - what
  - justification

- id: lender-sig
  source: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  file: contracts/wallet/LiqdRentalVault.sol
  lines:
  - 255
  - 259
  has: _payloadHash.toEthSignedMessageHash().recover(_lenderSig) ==
  says: the address recovered from the offer must equal the lender, or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pull-nft
  source: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  file: contracts/wallet/LiqdRentalVault.sol
  lines:
  - 264
  - 271
  has: NftTransferLibrary.transferNft(
  says: the lender's NFT is taken from the lender's own account when the offer is accepted
  for:
  - what
  - whose
- id: rent
  source: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  file: contracts/wallet/LiqdRentalVault.sol
  lines:
  - 276
  - 281
  has: _request.payAmount - platformFee
  says: the rent less the platform fee moves from the borrower, who is the caller, to the lender
  for:
  - evidence-2
  - what
  - whose
  - justification

- id: create
  source: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  file: contracts/wallet/LiqdRentalVault.sol
  lines:
  - 294
  - 303
  has: _createRental(
  says: accepting the offer creates the rental with the caller as borrower
  for:
  - evidence-2
  - what
- id: wallet-user
  source: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  file: contracts/wallet/LiqdRentalVault.sol
  lines:
  - 468
  - 474
  has: ILiqdRentalWallet(wallet).initialize(
  says: the rental wallet that receives the NFT is initialized to the borrower
  for:
  - evidence-2
- id: lender-direct
  source: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  file: contracts/wallet/LiqdRentalVault.sol
  lines:
  - 165
  - 173
  has: if (msg.sender != _request.lender) {
  says: a lender that sends acceptBorrowerRentalRequest itself needs no signature of its own
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code, so an account with real code is not asked
  for:
  - justification
  - what
- id: weth-on
  call: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  fn: isAvailableCurrency(address)(bool)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: true
  says: WETH is an enabled rent currency at the block, so offers can be accepted
  for:
  - notes
- id: usdc-on
  call: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  fn: isAvailableCurrency(address)(bool)
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  is: true
  says: USDC is an enabled rent currency at the block
  for:
  - notes
- id: dai-on
  call: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  fn: isAvailableCurrency(address)(bool)
  args:
  - '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  is: true
  says: DAI is an enabled rent currency at the block
  for:
  - notes
- id: usdt-on
  call: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  fn: isAvailableCurrency(address)(bool)
  args:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: true
  says: USDT is an enabled rent currency at the block
  for:
  - notes
- id: eth-off
  call: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  fn: isAvailableCurrency(address)(bool)
  args:
  - '0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE'
  is: false
  says: ETH is not an enabled rent currency at the block
  for:
  - notes
- id: rentals
  call: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  fn: totalRentals()(uint256)
  is: 4
  says: four rentals were created up to the block
  for:
  - notes
- id: close
  source: '0xfe979f415ab88e4516f7590e8fb3dc5e10589b81'
  file: contracts/wallet/LiqdRentalVault.sol
  lines:
  - 423
  - 445
  has: function closeRental(uint256 _rentalId) external {
  says: closing an expired rental takes no signature and returns the NFT to the lender
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe979f41, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-189, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: LiqdRentalVault: a lender''s signed offer is sent by the borrower, never by the lender. PQ-21
    INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21 interim). The path is live: its currencies are
    enabled and four rentals exist. Refuter agreed.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: LiqdRentalVault: a lender's signed offer is sent by the borrower, never by the lender. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead's 20"
  claims: "7a76db3b5ef8efcba4ff714ceabc5841e40f10428629f9dce036e8d9b76a0212"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the borrower who sends the call loses the rental when the lender's signature fails, and a lender who sends it loses the rent, so either can call the signer's wallet first and that wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the sender loses the rental or earns the rent, so it calls the wallet.; checks re-ran on the node at the block"
  claims: "9f0ab86121daa1d6313994e6a339af599cbf63af897043e37f14618c6c3a0b8b"

related: []
---

## What happens

Lenders offer NFTs for rent by signing an ECDSA offer; the borrower sends acceptLenderRentalRequest, pays the rent and gets the rental. A lender that sends a borrower's signed request earns the rent. The sender loses or earns the rental, so it can call the signer's wallet first.

## Evidence

- [acceptLenderRentalRequest](https://etherscan.io/address/0xfe979f415ab88e4516f7590e8fb3dc5e10589b81#code) takes its caller as the borrower and requires the recovered signer to equal the lender.
- [The same function](https://etherscan.io/address/0xfe979f415ab88e4516f7590e8fb3dc5e10589b81#code) moves the rent from the caller to the lender and sets up the rental for the caller.
- [acceptBorrowerRentalRequest](https://etherscan.io/address/0xfe979f415ab88e4516f7590e8fb3dc5e10589b81#code) asks for the lender's signature only when the caller is not the lender.

## Reviewer notes

### Mechanism

LENDER'S OFFER: acceptLenderRentalRequest (lines 226-304) sets borrower = msg.sender, refuses the lender, and requires recover(_lenderSig) == _request.lender. Any other account can send it. The sender earns no payment: it pays the rent (the platform fee goes to the dao) and gets the NFT's use, in a rental wallet initialized to it. The borrower or lender sends the call and loses the rental or earns the rent (checks sender, rent, lender-direct); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. BORROWER'S REQUEST: acceptBorrowerRentalRequest (130-219) and acceptBorrowerCollectionRentalRequest (314-419) can be sent by anyone. They always recover the borrower's signature, and the lender's only when the sender is not the lender. A lender that sends earns the rent less the fee; the borrower can send its own request itself. A borrower can send them itself with the lender's signature, or use acceptLenderRentalRequest with no signature of its own. Recovery is OpenZeppelin ECDSA.recover, with no ERC-1271 path; an EIP-7702 delegation still recovers. STATE: the path is live. It has no pause, and WETH, USDC, DAI and USDT are enabled as rent currencies; ETH is not. Four rentals were ever created.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-19: a lender with real code can still rent out by sending acceptBorrowerRentalRequest, but that needs a borrower's signed request first. No function posts the lender's own offer without a signature, so this stays an entry notice.
- Ruled out: funds locked by the signature: closeRental (lines 423-445) takes no signature and anyone can call it after expiry. It returns the NFT with safeTransferFrom, so a lender account with code must accept NFTs; that is not a signature check.
- Ruled out: a signature checked again later: each signature is checked in the call that uses it, and the stored copies are never recovered again.
- Ruled out: fixed gas: the recovery is Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: an upgrade: the address is not a proxy; the owner's functions set currencies, fees, the rental implementation and the invoke verifier, not the signature check.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
