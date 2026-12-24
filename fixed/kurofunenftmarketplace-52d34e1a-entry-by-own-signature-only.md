---
id: kurofunenftmarketplace-52d34e1a-entry-by-own-signature-only
format: 2
title: Kurofune sellers whose accounts take real code can no longer sell by listing
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the buyer loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  name: KurofuneNFTMarketplace
  project: kurofune
  code: verified
  code_url: https://etherscan.io/address/0x52d34e1a216c22a93b0490adaad26aa75beae528#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b3378e89d60643b59f8822ba0405ce4072707a0'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Tell sellers that buyers can no longer take their signed listings here once their account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  file: contracts/KurofuneMarketplace.sol
  line: 77
  has: address signer = ecrecover(hash, params.v, params.r, params.s);
  says: the listing's signer is recovered with the built-in ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: recover2
  source: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  file: contracts/KurofuneMarketplace.sol
  line: 82
  has: signer = ecrecover(getEthSignedMessageHash(hash), params.v, params.r, params.s);
  says: a second attempt recovers from the eth_sign form of the same hash
  for:
  - evidence-1
- id: match
  source: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  file: contracts/KurofuneMarketplace.sol
  lines:
  - 78
  - 83
  has: return signer == params.nftOwner;
  says: the recovered address must equal the seller named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  file: contracts/KurofuneMarketplace.sol
  line: 90
  has: 'require(validate(params), "Error-003: invalid sign parameters");'
  says: a sale reverts when the seller's signature does not recover
  for:
  - action
  - evidence-2
  - evidence-3
  - what
- id: value
  source: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  file: contracts/KurofuneMarketplace.sol
  lines:
  - 87
  - 92
  has: 'require(value == params.amount * params.price, "Error-005: invalid value");'
  says: the caller pays the listing's price with the call
  for:
  - evidence-2
  - evidence-3
  - what
  - justification

- id: dates
  source: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  file: contracts/KurofuneMarketplace.sol
  line: 93
  has: require(block.timestamp >= params.startDate && block.timestamp <= params.endDate
  says: a listing is open between its own dates
  for:
  - evidence-3
- id: buyer721
  source: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  file: contracts/KurofuneMarketplace.sol
  line: 111
  has: transferFrom(params.nftOwner, msg.sender, params.tokenId);
  says: 'the caller is the buyer: the ERC-721 goes to msg.sender'
  for:
  - action
  - what
  - justification

- id: buyer1155
  source: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  file: contracts/KurofuneMarketplace.sol
  line: 113
  has: safeTransferFrom(params.nftOwner, msg.sender, params.tokenId, params.amount
  says: 'the caller is the buyer: the ERC-1155 goes to msg.sender'
  for:
  - what
  - justification

- id: nft721
  source: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  file: contracts/KurofuneMarketplace.sol
  line: 111
  has: IERC721(params.assestClass).transferFrom(params.nftOwner
  says: the ERC-721 leaves the seller's own wallet during the sale
  for:
  - evidence-2
  - justification
- id: nft1155
  source: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  file: contracts/KurofuneMarketplace.sol
  line: 113
  has: IERC1155(params.assestClass).safeTransferFrom(params.nftOwner
  says: the ERC-1155 leaves the seller's own wallet during the sale
  for:
  - evidence-2
  - justification
- id: pay
  source: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  file: contracts/KurofuneMarketplace.sol
  line: 107
  has: 'payable(params.nftOwner).call{value: value - serviceFee - royaltyFee}'
  says: the sale price, less fees, goes to the seller, a user
  for:
  - evidence-2
  - whose
- id: withdraw
  source: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  file: contracts/KurofuneMarketplace.sol
  lines:
  - 143
  - 148
  has: 'payable(owner()).call{value: address(this).balance}'
  says: the ETH left in the contract goes to its owner
  for:
  - whose
- id: open
  source: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  file: contracts/KurofuneMarketplace.sol
  line: 86
  has: function transfer(TransferParams memory params) external payable nonReentrant {
  says: 'the sale function has no modifier but the reentrancy lock: no pause and no caller restriction'
  for:
  - evidence-3
- id: team
  source: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  file: contracts/KurofuneMarketplace.sol
  line: 42
  has: keccak256("Kurofune"),
  says: the signing domain in the verified source names Kurofune
  for:
  - project
  - what
- id: no1271
  selector: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: unlocked
  storage: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  slot: 0
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the reentrancy lock is released at the block
  for:
  - notes
- id: fee
  call: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  fn: serviceFeePercent()(uint256)
  is: 25
  says: the service fee setting at the block
  for:
  - notes
- id: owner
  call: '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  fn: owner()(address)
  is: '0x1b3378e89d60643b59f8822ba0405ce4072707a0'
  says: the owner, who sets the fee and withdraws, at the block
  for:
  - notes
- id: owner-eoa
  code: '0x1b3378e89d60643b59f8822ba0405ce4072707a0'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x52d34e1a216c22a93b0490adaad26aa75beae528'
  is: 180750000000000
  says: the contract holds 0.00018075 ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-52d34e1a, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-184, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KurofuneNFTMarketplace: a buyer sends transfer with the seller''s ECDSA-signed listing; no direct
    listing and no ERC-1271 path. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch under the lead''s 2026-12-21 15:00
    interim (the seller loses, the buyer sends). The path is open. Refuter agreed; no correction.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. KurofuneNFTMarketplace: a buyer sends transfer with the seller's ECDSA-signed listing; no direct listing and no ERC-1271 path. PQ-21 INFORMATIONAL, liv"
  claims: "c6463b00183137b428d201e98dd1389968840f82065d9c7c72a49bd74c2f25b8"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the buyer loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "04f8715917cdcb3b816a720a7ddf78cee845267445ab3bca5b8bffddef00745a"

related: []
---

## What happens

Kurofune's marketplace sells an NFT when a buyer pays and submits the seller's ECDSA-signed listing. The buyer sends that call and loses the purchase if the seller's signature fails, so it can call the seller's wallet first. An EIP-7702 delegation keeps working.

## Evidence

- [validate](https://etherscan.io/address/0x52d34e1a216c22a93b0490adaad26aa75beae528#code) accepts a listing when ecrecover returns the seller named in the call; it has no ERC-1271 path.
- [transfer](https://etherscan.io/address/0x52d34e1a216c22a93b0490adaad26aa75beae528#code) needs that check to pass, then sends the NFT from the seller's wallet to the caller, who pays.
- The [sale function](https://etherscan.io/address/0x52d34e1a216c22a93b0490adaad26aa75beae528#code) has no pause: it asks for payment, a valid signature and a date inside the listing's period.

## Reviewer notes

### Mechanism

transfer (KurofuneMarketplace.sol, lines 86-126) is payable and has no caller restriction beyond a non-zero sender. It requires a positive payment (88), validate(params) (90), amount <= amountTotal (91), payment equal to amount times price (92) and a time inside the listing's dates (93). validate (74-84) hashes the listing and calls the built-in ecrecover on the EIP-712 hash, then on its eth_sign form; one result must equal params.nftOwner, the seller named in the call. transfer then pays the royalty receiver and the seller, and moves the NFT from the seller's wallet to msg.sender by transferFrom or safeTransferFrom (110-114). Under EIP-8151 alone a seller whose account has real code no longer recovers in either attempt, so transfer reverts with Error-003. The buyer sends the call and loses by it (the purchase fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The path is live at the block by its guards: the code has no pause, the reentrancy lock is released and the service fee is 25, which the code turns into 0.25% of the payment. When it was last used is not known. The owner is an account without code; it can set the fee and withdraw the contract's ETH, and neither function lists an NFT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a seller with code: validate (lines 74-84) has none, and the selector 0x1626ba7e is absent from the code.
- Ruled out: a listing by direct call: the contract's other functions set the fee, withdraw ETH or read data; none records a listing or sells without validate. A seller can still transfer its NFT or sell it elsewhere.
- Ruled out: the seller sending the call itself: it would be the buyer too, because the NFT goes to msg.sender (lines 111, 113).
- Ruled out: a signature relied on before and checked later: the buyer pays in the same call that checks it, and a failure reverts the payment.
- Ruled out: funds of a seller locked here: the NFT stays in the seller's wallet until the sale, and the payment is forwarded in the same call; the 0.00018075 ETH here goes to the owner through withdraw.
- Ruled out: a fixed gas amount: lines 77 and 82 call the built-in ecrecover, which forwards the remaining gas.
- Ruled out: a 2,300-gas payout: the seller is paid by a call that forwards the remaining gas (line 107).


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
