---
id: marketplace-4f9a27c4-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code cannot sell carbon credits here
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the buyer loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f9a27c4e00e37d9cddddfa30f05e9182c23c817'
  name: Marketplace
  code: verified
  code_url: https://etherscan.io/address/0x4f9a27c4e00e37d9cddddfa30f05e9182c23c817#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell sellers to sell before moving to real code, or deploy a marketplace that also accepts ERC-1271 signatures.
evidence_level: source
checks:
- id: purchase
  source: '0x4f9a27c4e00e37d9cddddfa30f05e9182c23c817'
  file: contracts/implementations/Marketplace.sol
  lines:
  - 131
  - 151
  has: _verifySaleOrder(
  says: purchaseToken, open while unpaused, verifies the seller's signed order before the sale
  for:
  - evidence-2
  - what
- id: recover
  source: '0x4f9a27c4e00e37d9cddddfa30f05e9182c23c817'
  file: contracts/implementations/libraries/SigRecovery.sol
  line: 45
  has: recoveredAddress = ecrecover(hashOfMessage, v, r, s);
  says: the signer is recovered with ecrecover, with no gas amount set and no other way to accept a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x4f9a27c4e00e37d9cddddfa30f05e9182c23c817'
  file: contracts/implementations/Marketplace.sol
  lines:
  - 102
  - 109
  has: if (recoveredAddress != _saleOrder.seller) {
  says: the sale reverts unless the recovered address is the seller named in the order
  for:
  - action
  - evidence-1
  - justification
  - what
- id: backend
  source: '0x4f9a27c4e00e37d9cddddfa30f05e9182c23c817'
  file: contracts/implementations/Marketplace.sol
  lines:
  - 70
  - 82
  has: if (!AccessManager.hasRole(LibIMPT.IMPT_BACKEND_ROLE, recoveredAddress)) {
  says: a backend key must have signed the order together with the buyer's address
  for:
  - evidence-2
- id: buyer
  source: '0x4f9a27c4e00e37d9cddddfa30f05e9182c23c817'
  file: contracts/implementations/Marketplace.sol
  lines:
  - 88
  - 90
  has: if (_authorisationParams.to != msg.sender) {
  says: only the buyer named in the backend's authorisation can send the call
  for:
  - evidence-2
  - justification
  - what
- id: pay
  source: '0x4f9a27c4e00e37d9cddddfa30f05e9182c23c817'
  file: contracts/implementations/Marketplace.sol
  lines:
  - 166
  - 170
  has: _saleOrder.seller,
  says: the buyer's tokens go to the seller
  for:
  - what
  - whose
  - justification

- id: deliver
  source: '0x4f9a27c4e00e37d9cddddfa30f05e9182c23c817'
  file: contracts/implementations/Marketplace.sol
  lines:
  - 181
  - 187
  has: CarbonCreditNFT.safeTransferFrom(
  says: the seller's credits go to the buyer
  for:
  - what
  - whose
  - justification

- id: unpaused
  call: '0x4f9a27c4e00e37d9cddddfa30f05e9182c23c817'
  fn: paused()(bool)
  args: []
  is: false
  says: the marketplace is not paused at the block
  for:
  - evidence-2
- id: nft
  call: '0x4f9a27c4e00e37d9cddddfa30f05e9182c23c817'
  fn: CarbonCreditNFT()(address)
  args: []
  is: '0x84A983138ca21150F052d361CA325aeC462eCa3B'
  says: the credit token this marketplace sells
  for:
  - evidence-3
- id: nft-market
  call: '0x84a983138ca21150f052d361ca325aec462eca3b'
  fn: MarketplaceContract()(address)
  args: []
  is: '0x4f9A27c4E00e37d9cDdDdFA30F05e9182c23c817'
  says: the credit token names this contract as its marketplace at the block
  for:
  - evidence-3
- id: nft-unpaused
  call: '0x84a983138ca21150f052d361ca325aec462eca3b'
  fn: paused()(bool)
  args: []
  is: false
  says: the credit token is not paused at the block
  for:
  - evidence-3
- id: nft-direct
  call: '0x84a983138ca21150f052d361ca325aec462eca3b'
  fn: safeTransferFrom(address,address,uint256,uint256,bytes)
  args:
  - '0x0f904C1C2cE72A62564174f6e7AD7eff507192D8'
  - '0xEB7273e57db530c6f22bB4D1b8a725dc0596258E'
  - 1
  - 1
  - 0x
  from: '0x0f904C1C2cE72A62564174f6e7AD7eff507192D8'
  reverts_with: '0x120ade59'
  says: the credit token refuses a direct transfer sent by the from account itself (TransferMethodDisabled)
  for:
  - notes
- id: backend-count
  call: '0x113bc880af9ad5114e66615f151972c36c6b0617'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  is: 1
  says: one account holds the backend role at the block
  for:
  - notes
- id: backend-member
  call: '0x113bc880af9ad5114e66615f151972c36c6b0617'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  - 0
  is: '0x0f904C1C2cE72A62564174f6e7AD7eff507192D8'
  says: the account that holds the backend role
  for:
  - notes
- id: backend-eoa
  code: '0x0f904c1c2ce72a62564174f6e7ad7eff507192d8'
  is: empty
  says: the backend role's holder has no code at the block, so it can sign
  for:
  - notes
- id: backend-admin
  call: '0x113bc880af9ad5114e66615f151972c36c6b0617'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the backend role
  for:
  - notes
- id: admin-member
  call: '0x113bc880af9ad5114e66615f151972c36c6b0617'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xEB7273e57db530c6f22bB4D1b8a725dc0596258E'
  says: an account holds the default admin role at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x4f9a27c4e00e37d9cddddfa30f05e9182c23c817'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: no-1271-legacy
  bytecode: '0x4f9a27c4e00e37d9cddddfa30f05e9182c23c817'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - action
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code that has not vouched, and still recovers
    an EIP-7702 delegation
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4f9a27c4, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-184, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Marketplace for carbon credits: the backend-approved buyer sends the sale, which recovers the seller''s
    signature. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21 interim). The backend key is
    a role an admin replaces, so it is covered and gets no row. The path is live. Refuter agreed; no correction.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Marketplace for carbon credits: the backend-approved buyer sends the sale, which recovers the seller's signature. PQ-21 INFORMATIONAL, liveness, unfixe"
  claims: "ac128ab57fbb9629fc705e8aeab44cfcd4fab42dde90e3e429bac64051feb1e6"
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
  claims: "2586755f0022f74535937281e522af9c503b61c2a6dbe25725c9355498953fa7"

related: []
---

## What happens

This marketplace sells a user's carbon credits when a buyer submits the sale order that the seller signed. The buyer sends the call and loses the purchase if the seller's signature fails, so it can call the seller's wallet first. An EIP-7702 delegation still works.

## Evidence

- [_verifySaleOrder](https://etherscan.io/address/0x4f9a27c4e00e37d9cddddfa30f05e9182c23c817#code) rejects the sale unless the recovered address is the seller named in the order.
- [purchaseToken](https://etherscan.io/address/0x4f9a27c4e00e37d9cddddfa30f05e9182c23c817#code) requires its sender to be the buyer the backend approved, and it is not paused.
- The [credit token](https://etherscan.io/address/0x84a983138ca21150f052d361ca325aec462eca3b) names this contract as its marketplace and is not paused.

## Reviewer notes

### Mechanism

purchaseToken (Marketplace.sol 131-197, whenNotPaused) encodes the sale order and calls _verifySaleOrder (97-129): SigRecovery.recoverAddressFromMessage ends in ecrecover (SigRecovery.sol 45), and the result must equal _saleOrder.seller (107-109). _verifyBackendSignature (64-91) then requires a second signature from a holder of IMPT_BACKEND_ROLE over the order, an expiry and the buyer, and requires that buyer to be msg.sender (88-90). The buyer pays the seller and the treasury in the IMPT token, and the credits move from seller to buyer (166-187). Under EIP-8151 alone the recovery returns nothing for a seller with real code, so the comparison reverts with InvalidSignature. The seller keeps its credits until a buyer calls its wallet first. The path is live from the guards read at the block: the marketplace and the credit token are unpaused, the token points at this marketplace, and the backend role has one holder, an account without code. Whether the backend service still signs orders is not known. The buyer sends the call and loses by it (the purchase fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy).
- Ruled out: Direct path: purchaseToken is the only function that sells, and it has no branch that takes the seller as sender. The credit token refuses a holder's own safeTransferFrom (nft-direct). Its transfer with a backend signature moves credits without a payment, so it is not a sale.
- Ruled out: Signature relied on earlier (PQ-15): the order is checked in the same call that pays the seller, so no buyer has paid before the check.
- Ruled out: Path closed: both contracts are unpaused at the block, and the backend role has a holder without code (unpaused, nft-unpaused, backend-count, backend-member, backend-eoa).
- Ruled out: Backend key (PQ-17): a second recovered address must hold a role in the access manager. The role's admin is the default admin role, which has a holder at the block (backend-admin, admin-member). It is a separate issue from the seller's signature and is not on this card.
- Ruled out: Fixed gas (PQ-14): the recovery uses the ecrecover builtin, which sets no gas amount (recover).


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
