---
id: escrow-bc79dc8d-signature-rechecked
format: 2
title: Escrow seller loses the buyer's signed release if the buyer takes real code
status: confirmed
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
  copies: 7
  family: "0x140736b4a627e2d40cc3bd9f31b38f9c393f3ca2d1fe519966a52fc109d40bc4"
  upgradeable: "no"
  admin: "0xf08153f2340b32e011f70e316896e81362939acd"
value:
  usd: 0
  whose: users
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
- id: release-run
  call: '0x51276911472b1b1de2ee41249eb4c95e47cd399d'
  from: '0x146cfed833cc926b16b0da9257e8a281c2add9f3'
  value: '1015000000000000'
  data: '0x06ee39e600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041cb1166c2b902fbaa4876520283f2eda2daf163ce657dafb00ff4e5104d5bc2f723496b31ecddd356554e0f104668b95c8db7bbb522fb82e784a3466b81933a2d1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x51276911472b1b1de2ee41249eb4c95e47cd399d':
      code: '0x3615605e5760006000600060003473bc79dc8d36495967166c5b6fded1ade0f04be8305af15036600060003760006000366000600073bc79dc8d36495967166c5b6fded1ade0f04be8305af13d600060003e6059573d6000fd5b3d6000f35b00'
    '0xbc79dc8d36495967166c5b6fded1ade0f04be830':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000dc4bc07eb4186e528c2940fc79e6cb3123b1ffbd'
  is: '0x'
  says: a stub deposits, then sends a release signed by a test key set as buyer, and the escrow accepts it
  for: [what, evidence-1, justification]
- id: ruling-run
  call: '0x51276911472b1b1de2ee41249eb4c95e47cd399d'
  from: '0x146cfed833cc926b16b0da9257e8a281c2add9f3'
  value: '1015000000000000'
  data: '0x508fe58300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004160a172903907a5645bdc6c0cc9aa47ed0c511a5520f5e2c0a468cb2f211dbeca2243d0051af727cf50f43f7230cdfddcd0fea2ed16a29de01b18c6e9eff79ccd1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x51276911472b1b1de2ee41249eb4c95e47cd399d':
      code: '0x3615605e5760006000600060003473bc79dc8d36495967166c5b6fded1ade0f04be8305af15036600060003760006000366000600073bc79dc8d36495967166c5b6fded1ade0f04be8305af13d600060003e6059573d6000fd5b3d6000f35b00'
    '0xbc79dc8d36495967166c5b6fded1ade0f04be830':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000000001dc4bc07eb4186e528c2940fc79e6cb3123b1ffbd'
  is: '0x'
  says: a stub at the mediator deposits, then rules 100% to a test key set as seller on its signature, and it passes
  for: [what, evidence-1, justification, notes]
- id: ruling-seller
  call: '0xdc4bc07eb4186e528c2940fc79e6cb3123b1ffbd'
  from: '0x146cfed833cc926b16b0da9257e8a281c2add9f3'
  value: '1015000000000000'
  data: '0x508fe58300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004160a172903907a5645bdc6c0cc9aa47ed0c511a5520f5e2c0a468cb2f211dbeca2243d0051af727cf50f43f7230cdfddcd0fea2ed16a29de01b18c6e9eff79ccd1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xdc4bc07eb4186e528c2940fc79e6cb3123b1ffbd':
      code: '0x3615605e5760006000600060003473bc79dc8d36495967166c5b6fded1ade0f04be8305af15036600060003760006000366000600073bc79dc8d36495967166c5b6fded1ade0f04be8305af13d600060003e6059573d6000fd5b3d6000f35b00'
    '0xbc79dc8d36495967166c5b6fded1ade0f04be830':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000000001dc4bc07eb4186e528c2940fc79e6cb3123b1ffbd'
  reverts_with: Only the mediator can call this function.
  says: the same ruling sent by the seller itself is refused
  for: [what, justification, notes]
- id: mediator-live
  nonce: "0xf5e68b30907c15be17c61f4e5bfdf7e9f71633cd"
  min: 1
  says: one of the mediator multisig's two owners has sent transactions
  for: [notes]
- id: mediator-live-2
  nonce: "0x74220bebdabc283e1bd23deb4a6341379891c36c"
  min: 1
  says: the multisig's other owner has sent transactions too
  for: [notes]
- id: past-ruling
  tx: "0x72be7eda82c88252b3a71fcbe25b061efb1dd4dd3bd4575b13156f288e519287"
  to: "0x0da379017a0fbc482ad62a45a7cda985fcc32a0a"
  ok: true
  says: a mediator's ruling settled another escrow of this factory
  for: [notes]
- id: whose-deposit
  source: "0x59f2b254d440e366a694ceaa307e651df79be3d7"
  file: Escrow.sol
  lines: [380, 388]
  has: "emit FundsDeposited(msg.sender, msg.value);"
  says: the deposit is the buyer's payment, held for the buyer and the seller
  for: [whose]
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, keeps recovering an EIP-7702 delegation, and lowers a warm signer's price
  for: [what, justification]
sources:
- who: "skylenet:T-01a2a915-7df7-70f3-9ab0-d8f40a77df0d, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every fact and check re-ran. Release and mediator ruling simulated on a funded escrow; the seller depends on the mediator, who can pay it in full, so MEDIUM holds. No duplicate."
  claims: "84b4f2b618d766876eaf5d4168781a42d0e881bc88d930e85fac3c809ad986b4"
related: []
---

## What happens

This escrow pays its seller on the buyer's signed release, which the seller can hold after delivering. If the buyer's account takes real code first, it stops recovering and only the buyer's code could vouch. The seller is then paid only if the mediator rules for it. It holds nothing today.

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
- The factory's 18 clones, read at the block: 16 are completed, a state no function resets. This escrow and the DAI escrow 0xfe90…006e are open; that one runs other code and has its own card (erc20escrow-fe90f595), and its buyer already has real code, so no release can be signed there.
- Rating: MEDIUM. The contract cannot change, and the release dies. Nothing is locked: the mediator can still pay the seller in full on the seller's own signature (simulated with a test key), and rulings have been made on other escrows. It is not LOW, because the seller cannot do this itself and the mediator chooses the split, 0 to 100%. It is not HIGH, because the money can always leave by the mediator or by the seller's refund.
- Ruled out: a migration notice: the buyer cannot take the deposit back without migrating; refund is the seller's.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000 and judged from verified source and state at that block.
- 2026-12-24: read again by parithosh:01a257b2-46d3: release and ruling simulated on a funded escrow, both open questions answered, MEDIUM kept.
- 2026-12-26: #5638: at block 26,714,000 the escrow is still unfunded and holds nothing, so nobody has a stake; its buyer and its seller have no code.
