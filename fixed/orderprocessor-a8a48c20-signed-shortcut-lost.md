---
id: orderprocessor-a8a48c20-signed-shortcut-lost
format: 2
title: Dinari users whose accounts take real code lose operator-submitted signed orders
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the operator's side earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8a48c202af4e73ad19513d37158a872a4ac79cb'
  name: OrderProcessor
  project: dinari
  code: verified
  code_url: https://etherscan.io/address/0x3f3d37a3ca88070e125b3cbfae07f77425f08c47#code
  proxy_of: '0x3f3d37a3ca88070e125b3cbfae07f77425f08c47'
  copies: 1
  upgradeable: 'yes'
  admin: '0x06b09f6008780771980bfe7d4bb821f5f1aa60a3'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users, before their accounts take real code, to approve the token and use createOrder or createOrderStandardFees
  once orders reopen.
evidence_level: source
checks:
- id: operator-sends
  source: '0x3f3d37a3ca88070e125b3cbfae07f77425f08c47'
  file: src/orders/OrderProcessor.sol
  lines:
  - 452
  - 457
  has: external whenOrdersNotPaused onlyOperator
  says: createOrderWithSignature can be sent only by an operator, and only while orders are not paused
  for:
  - evidence-1
  - what
  - justification

- id: operator-gate
  source: '0x3f3d37a3ca88070e125b3cbfae07f77425f08c47'
  file: src/orders/OrderProcessor.sol
  lines:
  - 334
  - 342
  has: if (!$._operators[account]) revert NotOperator();
  says: onlyOperator refuses a sender that is not in the operator list
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3f3d37a3ca88070e125b3cbfae07f77425f08c47'
  file: src/orders/OrderProcessor.sol
  lines:
  - 458
  - 466
  has: ECDSA.recover(_hashTypedDataV4(hashOrderRequest(order, orderSignature.deadline)), orderSignature.signature);
  says: the requester is the address recovered from the order signature with ECDSA, and the order is created for
    it
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x3f3d37a3ca88070e125b3cbfae07f77425f08c47'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 145
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the precompile and reports an invalid signature when no address comes back; there is no
    ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x3f3d37a3ca88070e125b3cbfae07f77425f08c47'
  file: src/orders/OrderProcessor.sol
  lines:
  - 547
  - 556
  has: 'return _createOrder(order, msg.sender, order.sell ? 0 : feeQuote.fee);'
  says: createOrder places the same order for the caller, with the same kind of operator-signed fee quote and no
    signature of the requester
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-standard
  source: '0x3f3d37a3ca88070e125b3cbfae07f77425f08c47'
  file: src/orders/OrderProcessor.sol
  lines:
  - 559
  - 568
  has: function createOrderStandardFees(Order calldata order) external whenOrdersNotPaused
  says: createOrderStandardFees places the same order for the caller at the standard fee, with no signature at all
  for:
  - action
  - justification
  - what
- id: pull
  source: '0x3f3d37a3ca88070e125b3cbfae07f77425f08c47'
  file: src/orders/OrderProcessor.sol
  lines:
  - 534
  - 543
  has: IERC20(order.paymentToken).safeTransferFrom(requester, $._vault, order.paymentTokenQuantity);
  says: an order burns or pulls the requester's own tokens, by allowance
  for:
  - action
  - whose
- id: refund
  source: '0x3f3d37a3ca88070e125b3cbfae07f77425f08c47'
  file: src/orders/OrderProcessor.sol
  lines:
  - 803
  - 813
  has: IERC20(order.paymentToken).safeTransfer(requester, feeRefund);
  says: fees escrowed for a buy order go back to the requester when it is cancelled
  for:
  - whose
- id: cancel-request
  source: '0x3f3d37a3ca88070e125b3cbfae07f77425f08c47'
  file: src/orders/OrderProcessor.sol
  lines:
  - 762
  - 772
  has: if (requester != msg.sender) revert NotRequester();
  says: the requester asks for cancellation by a direct call, with no signature
  for:
  - notes
- id: team
  source: '0x3f3d37a3ca88070e125b3cbfae07f77425f08c47'
  file: src/orders/OrderProcessor.sol
  lines:
  - 23
  - 25
  has: /// @author Dinari (https://github.com/dinaricrypto/sbt-contracts
  says: the verified source names Dinari as the author
  for:
  - project
  - what
- id: paused
  call: '0xa8a48c202af4e73ad19513d37158a872a4ac79cb'
  fn: ordersPaused()(bool)
  is: true
  says: orders are paused at the block
  for:
  - action
  - what
- id: unpause
  source: '0x3f3d37a3ca88070e125b3cbfae07f77425f08c47'
  file: src/orders/OrderProcessor.sol
  lines:
  - 373
  - 377
  has: function setOrdersPaused(bool pause) external onlyOwner
  says: the owner can pause and reopen orders
  for:
  - action
  - evidence-2
  - what
- id: unpause-live
  call: '0xa8a48c202af4e73ad19513d37158a872a4ac79cb'
  data: '0x4b5e68900000000000000000000000000000000000000000000000000000000000000000'
  from: '0x06b09f6008780771980bfe7d4bb821f5f1aa60a3'
  is: 0x
  says: setOrdersPaused(false) succeeds when the owner sends it at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0xa8a48c202af4e73ad19513d37158a872a4ac79cb'
  fn: owner()(address)
  is: '0x06b09f6008780771980bfe7d4bb821f5f1aa60a3'
  says: the owner is an account without a contract, and it is set
  for:
  - evidence-2
- id: owner-eoa
  code: '0x06b09f6008780771980bfe7d4bb821f5f1aa60a3'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: set-operator
  source: '0x3f3d37a3ca88070e125b3cbfae07f77425f08c47'
  file: src/orders/OrderProcessor.sol
  lines:
  - 383
  - 387
  has: function setOperator(address account, bool status) external onlyOwner
  says: the owner adds and removes operators by a direct call
  for:
  - notes
- id: old-operator
  call: '0xa8a48c202af4e73ad19513d37158a872a4ac79cb'
  fn: isOperator(address)(bool)
  args:
  - '0x2bf22fd411c71b698bf6e0e937b1b948339ec369'
  is: false
  says: the operator that sent the cited transaction is no longer an operator at the block
  for:
  - notes
- id: then-operator
  call: '0xa8a48c202af4e73ad19513d37158a872a4ac79cb'
  fn: isOperator(address)(bool)
  args:
  - '0x2bf22fd411c71b698bf6e0e937b1b948339ec369'
  at: 24033384
  is: true
  says: the sender of the cited transaction was an operator then
  for:
  - evidence-3
- id: signed-tx
  tx: '0x339831d4baf884e8b4bfe5b3be0b475b8b0a4afe12dd58aa9166a6e68599b8be'
  to: '0xa8a48c202af4e73ad19513d37158a872a4ac79cb'
  ok: true
  says: a successful transaction sent to this contract by the operator
  for:
  - evidence-3
- id: signed-log
  logs: '0xa8a48c202af4e73ad19513d37158a872a4ac79cb'
  topic: '0x3b7ebb563e299d7dc7724ac9ed06c49e897512c20fcf670581d2cbc9a0510171'
  topics:
  - '0xad2078928818ad7d7a251a27b406fabc1abe18d229c72f85bfa63248f622d37a'
  - '0x0000000000000000000000004fd04553468610e5a88a2cffa38e057c954312da'
  from: 24033385
  to: 24033385
  count: 1
  says: it created an order whose requester is another account than the sender, which only the signed path does
  for:
  - evidence-3
- id: still-minter
  call: '0x43c72ea1736072f42f785e704e5244cc5b9a6779'
  data: '0x40c10f190000000000000000000000004fd04553468610e5a88a2cffa38e057c954312da0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xa8a48c202af4e73ad19513d37158a872a4ac79cb'
  is: 0x
  says: a Dinari share token still lets this contract mint at the block, so it is not a retired copy
  for:
  - notes
- id: mint-gated
  call: '0x43c72ea1736072f42f785e704e5244cc5b9a6779'
  data: '0x40c10f190000000000000000000000004fd04553468610e5a88a2cffa38e057c954312da0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'AC: unauthorized'
  says: the same mint from an arbitrary address is refused
  for:
  - notes
- id: operator-live
  call: '0xa8a48c202af4e73ad19513d37158a872a4ac79cb'
  fn: isOperator(address)(bool)
  args:
  - '0xc3a8e958deefbe0f9bc70a76647c09e95b1ba511'
  is: true
  says: an operator is registered at the block
  for:
  - notes
- id: operator-eoa
  code: '0xc3a8e958deefbe0f9bc70a76647c09e95b1ba511'
  is: empty
  says: that operator is a plain account, not a forwarder a user could call
  for:
  - notes
- id: set-after-pause
  logs: '0xa8a48c202af4e73ad19513d37158a872a4ac79cb'
  topic: '0x0b59c2c3c368212b3f37e17950d77dde61df255a50fdd2409f82380b624b17ad'
  from: 25296700
  to: 25297000
  min: 1
  says: the owner still changed this contract's settings after the pause
  for:
  - notes
- id: treasury-fee
  source: '0x3f3d37a3ca88070e125b3cbfae07f77425f08c47'
  file: src/orders/OrderProcessor.sol
  line: 634
  has: IERC20(order.paymentToken).safeTransfer($._treasury, fees);
  says: each order sends the protocol fee to the treasury
  for:
  - what
  - justification

- id: treasury
  call: '0xa8a48c202af4e73ad19513d37158a872a4ac79cb'
  fn: treasury()(address)
  is: '0xf96b974fe330c29e80121e33ed4071c283257979'
  says: the treasury that receives the protocol fee is 0xf96b...
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a8a48c20, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Dinari''s order contract: the user signs an order, only an operator sends it, and createOrder places
    the same order directly: PQ-19, INFORMATIONAL, liveness, no-vouch. Dormant: orders are paused, and the owner
    can reopen them. Not retired: it keeps its minter role and an operator, and the owner changed a setting after
    the pause, though the refuter found a newer Dinari contract, 0xf60f689e, that also takes orders. The fee quote''s
    operator key is another matter (PQ-17; the owner replaces it directly). Mine: the action names both direct calls,
    and the notes and evidence the registered operator and the quote.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Dinari's order contract: the user signs an order, only an operator sends it, and createOrder places the same order directly: PQ-19, INFORMATIONAL, live"
  claims: "8a647c8c8d46cb3ded3d87edb1c3003d52b4b5187a1e6feb8530caa492844476"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the operator sends the order and its side earns the fee it quotes, paid to treasury 0xf96b, so it can call the requester's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the operator's side earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "d6daa6a6ce1e09f96e50fc292a95c905bb74f63e53bbf927ad25e9e9d155a1eb"

related: []
---

## What happens

Dinari's order contract takes share-token orders that users sign and operators submit. Orders are paused. A user whose account takes real code loses this path; it can still order by direct call once orders reopen. The operator earns the fee and can call the signer's wallet first.

## Evidence

- [createOrderWithSignature](https://etherscan.io/address/0x3f3d37a3ca88070e125b3cbfae07f77425f08c47#code) recovers the user from the order signature with ECDSA and accepts only an operator as sender.
- [createOrder](https://etherscan.io/address/0x3f3d37a3ca88070e125b3cbfae07f77425f08c47#code) places the same order for its caller, on an operator-signed fee quote and without the caller's signature.
- [An operator's transaction](https://etherscan.io/tx/0x339831d4baf884e8b4bfe5b3be0b475b8b0a4afe12dd58aa9166a6e68599b8be) placed an order for another account through the signed path.

## Reviewer notes

### Mechanism

createOrderWithSignature (OrderProcessor.sol 452-467) is whenOrdersNotPaused and onlyOperator. It recovers the requester from the EIP-712 order request with OpenZeppelin ECDSA, with no ERC-1271 path; with real code at the requester the precompile returns nothing and the library reverts. An EIP-7702 delegation keeps recovering. The recovered address becomes the order's requester, whose tokens are burned (sell) or pulled (buy). The same _createOrder runs for msg.sender in createOrder (547-556, same operator-signed fee quote) and in createOrderStandardFees (559-568, no quote; standard fee on buys, none on sells), so the signed path is a shortcut. The operator sends the call and its side earns the protocol fee it quotes to the treasury (the operator signs the fee quote and each order sends fees to treasury 0xf96b (checks treasury, treasury-fee)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. All three order functions are paused at the block; the owner, an account without code, can reopen them, so the signed path is dormant, not closed. Cancelling needs no signature: the requester calls requestCancel, an operator calls cancelOrder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a retired copy: orders are paused and the operator that sent the cited transaction has been removed, but a Dinari share token still accepts a mint from this contract at the block, and refuses it from another address. Another operator, a plain account, is still registered, and the owner changed a setting after the pause.
- Ruled out: own signature as the only entry or exit: createOrder and createOrderStandardFees take the order from the caller, and requestCancel takes the cancellation (lines 547-568, 762-772).
- Ruled out: a signature relied on and checked again later: it is checked once, in the call that creates the order; fills and cancellations check none.
- Ruled out: a second issue folded in: the fee quote (lines 469-477) is signed by an operator key, which the owner replaces by a direct call to setOperator. That key is a separate matter and not this card's.
- Ruled out: the token permit an operator can batch before the signed order (selfPermit): the token checks that signature, not this contract; a direct approve replaces it.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover, which forwards the remaining gas.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
