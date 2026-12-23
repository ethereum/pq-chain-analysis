---
id: boredbigfootbillionaires-bc1c5e6d-fixed-signer
format: 2
title: NFT sale refuses all vouchers if its fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher key moves to real code; nothing replaces the key and buyers cannot make
  it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da'
  name: BoredBigfootBillionaires
  code: verified
  code_url: https://etherscan.io/address/0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da#code
  copies: 1
  upgradeable: 'no'
  admin: '0x08710a1b718d832704d97b02448c4b3cabba8930'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the voucher key's account free of real code while the sale may reopen; a new key needs a new contract.
evidence_level: source
checks:
- id: signerconst
  source: '0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da'
  file: contracts/BoredBigfootBillionaires.sol
  line: 12
  has: address public verifiedSigner = 0xF41D419b73AC92f0f2C2135e798879CE9AB24B63;
  says: the voucher key is written into the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da'
  file: contracts/BoredBigfootBillionaires.sol
  line: 97
  has: return verifiedSigner == ECDSA.recover(hash, signature);
  says: the voucher must recover, by ECDSA only, to verifiedSigner
  for:
  - evidence-1
  - justification
  - what
- id: mintreq
  source: '0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da'
  file: contracts/BoredBigfootBillionaires.sol
  lines:
  - 65
  - 68
  has: matchSigner(hashTransaction(nonce, wallet), signature),
  says: mint requires the signer match
  for:
  - evidence-1
  - what
- id: payable
  source: '0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da'
  file: contracts/BoredBigfootBillionaires.sol
  lines:
  - 53
  - 62
  has: ) external payable {
  says: 'mint is payable and has no caller restriction: the buyer sends it'
  for:
  - what
- id: slot
  storage: '0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da'
  slot: '0x7'
  is: '0x000000000000000000000000f41d419b73ac92f0f2c2135e798879ce9ab24b63'
  says: verifiedSigner, storage slot 7, still holds the key set at deployment
  for:
  - evidence-2
  - justification
- id: signereoa
  code: '0xf41d419b73ac92f0f2c2135e798879ce9ab24b63'
  is: empty
  says: the voucher key's account has no code at the block
  for:
  - what
- id: noupgrade
  selector: '0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgrade function
  for:
  - evidence-2
  - justification
- id: nosetter
  source: '0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da'
  file: contracts/BoredBigfootBillionaires.sol
  lines:
  - 108
  - 135
  has: function setPriceOfNFT(uint256 price) external onlyOwner {
  says: the owner setters change the sale status, price and URIs only; none writes verifiedSigner
  for:
  - evidence-2
- id: saleclosed
  call: '0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da'
  fn: saleLive()(bool)
  is: 'false'
  says: the paid sale is closed at the block
  for:
  - what
- id: toggle
  source: '0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da'
  file: contracts/BoredBigfootBillionaires.sol
  lines:
  - 108
  - 110
  has: saleLive = !saleLive;
  says: the owner can reopen the sale
  for:
  - action
  - what
- id: owner
  call: '0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da'
  fn: owner()(address)
  is: '0x08710a1b718d832704d97b02448c4b3cabba8930'
  says: the owner at the block
  for:
  - evidence-3
  - what
- id: ownernonce
  nonce: '0x08710a1b718d832704d97b02448c4b3cabba8930'
  min: 900
  says: the owner is a live account that has sent 900 transactions
  for:
  - what
- id: gift
  source: '0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da'
  file: contracts/BoredBigfootBillionaires.sol
  lines:
  - 38
  - 42
  has: require(giftLive, "GIFTING_CLOSED");
  says: the owner's mintGift needs no voucher, only giftLive
  for:
  - evidence-3
- id: giftlive
  call: '0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da'
  fn: giftLive()(bool)
  is: 'true'
  says: gifting is open at the block
  for:
  - evidence-3
- id: withdraw
  source: '0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da'
  file: contracts/BoredBigfootBillionaires.sol
  lines:
  - 100
  - 106
  has: payable(memberOne).transfer((currentBalance * 445) / 1000);
  says: the sale proceeds go only to four member addresses fixed in the code
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
- id: member4
  source: '0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da'
  file: contracts/BoredBigfootBillionaires.sol
  line: 16
  has: address private memberFour = 0xF41D419b73AC92f0f2C2135e798879CE9AB24B63;
  says: the voucher key is also one of the team's four payout members
  for:
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bc1c5e6d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BoredBigfootBillionaires: mint accepts only vouchers signed by verifiedSigner, fixed in the code
    (line 12) and checked with ECDSA only (line 97), with no setter or upgrade; buyers send mint; the sale is closed
    but the live owner can reopen it (3,335 of 10,000 minted); withdraw pays four fixed members (whose operator).
    PQ-17 INFORMATIONAL, liveness, unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19. Refuter agrees;
    no corrections.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. BoredBigfootBillionaires: mint accepts only vouchers signed by verifiedSigner, fixed in the code (line 12) and checked with ECDSA only (line 97), with"
  claims: "713f70921233d96fac01fed65c8e5a8becbdf42fedf1f2131efe2b0bff38b7c9"
related: []
---

## What happens

This NFT sale mints to a buyer who pays and brings a voucher signed by one key fixed in the code. If that key's account takes real code, every voucher fails, and the buyers who send them cannot make the key vouch. The sale is closed at this block; the owner can reopen it.

## Evidence

- [mint](https://etherscan.io/address/0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da#code) requires the voucher to recover to verifiedSigner, an address written into the code.
- [The contract](https://etherscan.io/address/0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da#code) has no function that changes verifiedSigner and no upgrade function.
- [The owner](https://etherscan.io/address/0xbc1c5e6d1f9c0cf1eb25a1fb53acd1f6485bf6da#code) can still mint gifts without a voucher; gifting is open at this block.

## Reviewer notes

### Mechanism

mint (lines 53-76) is payable and open to any caller. It requires the sale to be live, the price paid, an unused nonce, and matchSigner(hashTransaction(nonce, wallet), signature). matchSigner (line 97) compares verifiedSigner with ECDSA.recover of the eth-signed hash of (nonce, wallet). verifiedSigner is set at line 12 (storage slot 7) and no function writes it; the contract is not a proxy and has no upgrade function. Under EIP-8151, once 0xf41d...4b63 has real code, ecrecover returns nothing, OpenZeppelin's recover reverts with 'ECDSA: invalid signature', and every paid mint reverts. The buyer sends the call; only the signer's own code could vouch, and the buyer cannot make it run. The ETH of a reverted mint goes back to the buyer, so what is lost is the sale (the team's proceeds) and the buyers' access. withdraw (lines 100-106) sends the whole balance to four member addresses fixed in the code; the signer is also memberFour (line 16). At the block saleLive is false, giftLive is true, totalSupply is 3,335 of 10,000, and the owner 0x0871...8930 is an account without code with nonce 900, so it can reopen the sale.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: direct-path: mintGift (lines 38-51) lets the owner mint without a voucher while giftLive is true; buyers have no direct path to a paid mint.
- Ruled out: path-closed: the sale is closed (saleLive false), but toggleSaleStatus is onlyOwner and the owner is a live account without code (nonce 900), so the path can reopen.
- Ruled out: key-state: verifiedSigner() returns 0xf41d419b73ac92f0f2c2135e798879ce9ab24b63, an account without code at the block, so the key is set and is not already a contract.
- Ruled out: erc1271: matchSigner has no ERC-1271 or code-size branch; it compares only ECDSA.recover's result.
- Ruled out: gas: ECDSA.recover uses the ecrecover builtin with all remaining gas; no fixed gas amount.
- Ruled out: unused-implementation: not a proxy or clone; the address itself minted 3,335 tokens.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
