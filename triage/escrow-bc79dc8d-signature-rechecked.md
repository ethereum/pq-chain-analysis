---
id: escrow-bc79dc8d-signature-rechecked
format: 2
title: Escrow seller loses the buyer's signed release if the buyer takes real code
status: candidate
severity: MEDIUM
justification: No update path; a buyer with real code voids the seller's release, and only the mediator can still pay the seller.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbc79dc8d36495967166c5b6fded1ade0f04be830"
  name: "Escrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbc79dc8d36495967166c5b6fded1ade0f04be830#code
  proxy_of: "0x59f2b254d440e366a694ceaa307e651df79be3d7"
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf08153f2340b32e011f70e316896e81362939acd"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Deploy new escrows that check a buyer with real code through ERC-1271, and stop deploying clones of this one.
evidence_level: source
checks:
- id: release-sig
  source: "0x59f2b254d440e366a694ceaa307e651df79be3d7"
  file: Escrow.sol
  lines: [285, 291]
  has: ".recover(signature) == buyer,"
  says: the release modifier requires the recovered signer to be the stored buyer
  for: [what, evidence-1, justification]
- id: release-fn
  source: "0x59f2b254d440e366a694ceaa307e651df79be3d7"
  file: Escrow.sol
  lines: [405, 418]
  has: "external onlyFunded onlyIncompleted onlyWithBuyerSignature(releaseMsgHash, _signature) { uint256 releaseAmount = depositAmount().sub(fee.mul(2)); status = Status.COMPLETE; emit FundsReleased(seller, releaseAmount); seller.transfer(releaseAmount);"
  says: releaseFunds pays the seller on the buyer's signature and checks nothing about who sends the transaction
  for: [what, evidence-1, justification]
- id: release-msg
  source: "0x59f2b254d440e366a694ceaa307e651df79be3d7"
  file: Escrow.sol
  lines: [362, 363]
  has: "abi.encodePacked(\"releaseFunds()\", escrowID, address(this))"
  says: the signed release message is fixed per escrow
  for: [what, notes]
- id: ecrecover
  source: "0x59f2b254d440e366a694ceaa307e651df79be3d7"
  file: Escrow.sol
  lines: [217, 218]
  has: "address signer = ecrecover(hash, v, r, s); require(signer != address(0), \"ECDSA: invalid signature\");"
  says: recovery uses the ecrecover precompile and reverts when it gives no address
  for: [what, evidence-1, justification]
- id: dispute
  source: "0x59f2b254d440e366a694ceaa307e651df79be3d7"
  file: Escrow.sol
  lines: [420, 442]
  has: "onlyMediator onlyIncompleted onlyWithParticipantSignature(resolveMsgHash, _signature)"
  says: resolveDispute is the mediator's, on a signature of the buyer or the seller, and splits the deposit as it decides
  for: [evidence-1, justification, what]
- id: participant
  source: "0x59f2b254d440e366a694ceaa307e651df79be3d7"
  file: Escrow.sol
  lines: [294, 302]
  has: "signer == buyer || signer == seller,"
  says: the mediator's ruling accepts the seller's own signature
  for: [justification, notes]
- id: mediator-gate
  source: "0x59f2b254d440e366a694ceaa307e651df79be3d7"
  file: Escrow.sol
  lines: [314, 317]
  has: "require(msg.sender == mediator,"
  says: only the mediator sends resolveDispute
  for: [justification, notes]
- id: refund
  source: "0x59f2b254d440e366a694ceaa307e651df79be3d7"
  file: Escrow.sol
  lines: [390, 399]
  has: "onlySeller onlyFunded onlyIncompleted { buyer.transfer(depositAmount());"
  says: refund is the seller's and returns the deposit to the buyer
  for: [what, justification, notes]
- id: deposit
  source: "0x59f2b254d440e366a694ceaa307e651df79be3d7"
  file: Escrow.sol
  lines: [380, 388]
  has: "onlyUnfunded onlyExactAmount(msg.value) { status = Status.PAID;"
  says: deposit funds the escrow with the exact amount
  for: [evidence-3, notes]
- id: set-mediator
  source: "0x59f2b254d440e366a694ceaa307e651df79be3d7"
  file: Escrow.sol
  lines: [449, 452]
  has: "function setMediator(address payable _newMediator) external onlyOwner {"
  says: the escrow's owner can replace the mediator
  for: [notes]
- id: no-1271
  bytecode: "0x59f2b254d440e366a694ceaa307e651df79be3d7"
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for: [action, justification]
- id: status
  call: "0xbc79dc8d36495967166c5b6fded1ade0f04be830"
  fn: status()(uint8)
  is: 0
  says: the escrow is awaiting payment at the block
  for: [what, evidence-3]
- id: initialized
  call: "0xbc79dc8d36495967166c5b6fded1ade0f04be830"
  fn: initialized()(bool)
  is: true
  says: the escrow is initialized
  for: [evidence-3]
- id: funded
  call: "0xbc79dc8d36495967166c5b6fded1ade0f04be830"
  fn: funded()(bool)
  is: false
  says: the escrow is not funded at the block
  for: [what, evidence-3]
- id: completed
  call: "0xbc79dc8d36495967166c5b6fded1ade0f04be830"
  fn: completed()(bool)
  is: false
  says: the escrow is not completed
  for: [evidence-3]
- id: deposit-amount
  call: "0xbc79dc8d36495967166c5b6fded1ade0f04be830"
  fn: depositAmount()(uint256)
  is: "1015000000000000"
  says: the exact deposit is 0.001015 ETH
  for: [evidence-3]
- id: buyer
  call: "0xbc79dc8d36495967166c5b6fded1ade0f04be830"
  fn: buyer()(address)
  is: "0x146cfed833cc926b16b0da9257e8a281c2add9f3"
  says: the stored buyer
  for: [evidence-3, notes]
- id: buyer-eoa
  code: "0x146cfed833cc926b16b0da9257e8a281c2add9f3"
  is: empty
  says: the buyer has no code at the block, so its signature recovers today
  for: [evidence-3, what]
- id: seller
  call: "0xbc79dc8d36495967166c5b6fded1ade0f04be830"
  fn: seller()(address)
  is: "0x19cbf6ef090348bc3fd7f734dd8a815ef2780573"
  says: the stored seller
  for: [evidence-3, notes]
- id: seller-eoa
  code: "0x19cbf6ef090348bc3fd7f734dd8a815ef2780573"
  is: empty
  says: the seller has no code at the block
  for: [evidence-3]
- id: deposit-call
  call: "0xbc79dc8d36495967166c5b6fded1ade0f04be830"
  fn: deposit()()
  from: "0x146cfed833cc926b16b0da9257e8a281c2add9f3"
  value: "1015000000000000"
  is: []
  says: a deposit of the exact amount from the buyer succeeds at the block, so the escrow can still be funded
  for: [evidence-3, notes]
- id: mediator
  call: "0xbc79dc8d36495967166c5b6fded1ade0f04be830"
  fn: mediator()(address)
  is: "0x51276911472b1b1de2ee41249eb4c95e47cd399d"
  says: the escrow's mediator
  for: [notes]
- id: mediator-owners
  call: "0x51276911472b1b1de2ee41249eb4c95e47cd399d"
  fn: required()(uint256)
  is: 2
  says: the mediator is a multisig that needs two confirmations
  for: [notes]
- id: first-escrow-seller
  call: "0x06fe87a7becf63c627cf83845f896312d7edd7c4"
  fn: seller()(address)
  is: "0xa17a59f6fedb80ab179cecb77b560e89ab7c1aca"
  says: the seller of the factory's first escrow
  for: [evidence-2]
- id: first-escrow-done
  call: "0x06fe87a7becf63c627cf83845f896312d7edd7c4"
  fn: status()(uint8)
  is: 4
  says: the factory's first escrow is complete
  for: [evidence-2]
- id: first-release
  tx: "0x7d411ba7d4db27273e499e4f4cb63abc4356fb95db4a7f2dd67d4b036d1b4a37"
  to: "0x06fe87a7becf63c627cf83845f896312d7edd7c4"
  ok: true
  says: a release of the factory's first escrow succeeded
  for: [evidence-2]
- id: factory-sig
  source: "0xf0fe1fadb8f780586e52d950c6066ed4e329a640"
  file: EscrowFactory.sol
  lines: [1166, 1176]
  has: "onlyWithValidEscrowSig(_cfg, _expiry, _signature) returns (Escrow) { Escrow escrow = cloneAndInitEscrow(_cfg);"
  says: new clones are deployed only on the factory owner's signature
  for: [action, notes]
- id: factory-nonce
  nonce: "0xf0fe1fadb8f780586e52d950c6066ed4e329a640"
  is: 19
  says: the factory has created 18 contracts
  for: [notes]
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, keeps recovering an EIP-7702 delegation, and lowers a warm signer's price
  for: [what, justification]
sources:
- who: "skylenet:T-01a2a915-7df7-70f3-9ab0-d8f40a77df0d, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This escrow pays its seller when the buyer's signed release is submitted, which the seller holds once it has delivered. If the buyer's account takes real code first, that signature stops recovering: the seller is paid only if the mediator rules for it. The escrow is not funded at the block.

## Evidence

- [releaseFunds](https://etherscan.io/address/0x59f2b254d440e366a694ceaa307e651df79be3d7#code) pays the seller on the buyer's signature, recovered with ecrecover, whoever submits it; [resolveDispute](https://etherscan.io/address/0x59f2b254d440e366a694ceaa307e651df79be3d7#code) lets only the mediator pay out instead.
- On the factory's [first escrow](https://etherscan.io/address/0x06fe87a7becf63c627cf83845f896312d7edd7c4), the buyer's signed release was submitted later by the seller, in [this transaction](https://etherscan.io/tx/0x7d411ba7d4db27273e499e4f4cb63abc4356fb95db4a7f2dd67d4b036d1b4a37).
- [This escrow](https://etherscan.io/address/0xbc79dc8d36495967166c5b6fded1ade0f04be830) is initialized but not funded; a deposit of exactly 0.001015 ETH opens it, and its buyer and seller have no code.

## Reviewer notes

### Mechanism

EIP-1167 clone of Escrow (0x59f2b254d440e366a694ceaa307e651df79be3d7), deployed by EscrowFactory 0xf0fe1fadb8f780586e52d950c6066ed4e329a640. deposit (380-388; fallback 372-374) funds it with the exact amount. releaseFunds (405-418) runs onlyWithBuyerSignature (285-291): ECDSA.recover over a release message fixed per escrow (362-363) must equal the stored buyer; it then pays the seller. It does not look at msg.sender, so the buyer can sign once and hand the signature to the seller, who submits it after delivering. Under EIP-8151 ecrecover gives no address once the buyer's account has real code (217-218 then revert), so that release fails for good. The buyer cannot take the deposit back alone: refund (390-399) is the seller's and sends it to the buyer; resolveDispute (420-442) is the mediator's (314-317), on the buyer's or seller's signature (294-302), at a split the mediator chooses. The seller's own signature still works there, so money still moves, but only by the mediator's ruling or by the seller refunding. The vouch of the amended text does not help: only the buyer's code could vouch, and the buyer is the one who gains.

### Checks

- State at block 26,700,000: initialized, status 0, not funded, not completed; deposit 0.001015 ETH; buyer and seller have no code; a deposit call from the buyer succeeds.
- Mediator 0x5127…399d is a multisig needing 2 confirmations; the escrow's owner can replace it (449-452).
- The factory made 18 clones (nonce 19). The first is complete; its release transaction was sent from its seller's address (Etherscan shows the sender), which is how this template is used.
- Ruled out: an ERC-1271 path: the implementation has no 1626ba7e selector.
- Ruled out: the other clones of this implementation: those read are completed, a state no function resets.

### Questions

- Is MEDIUM right, or LOW because the mediator's ruling on the seller's own signature keeps the payout open to the seller?
- The factory's other clone open at the block (a DAI escrow) has a buyer with real code, so no buyer signature can exist there; does it need a line on this card?

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000 and judged from verified source and state at that block.
