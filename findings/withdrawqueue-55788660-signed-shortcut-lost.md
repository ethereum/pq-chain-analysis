---
id: withdrawqueue-55788660-signed-shortcut-lost
format: 2
title: Withdraw queue users whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Signed submit and cancel stop for real-code accounts; both stay open by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5578866036fe1c30b05b99df83600658f102704d'
  name: WithdrawQueue
  code: verified
  code_url: https://etherscan.io/address/0x5578866036fe1c30b05b99df83600658f102704d#code
  copies: 6
  family: 23d36a7f6b2db0aa95967b08af7527ba
  upgradeable: 'no'
  admin: '0x0000000000417626ef34d62c4dc189b021603f2f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users whose accounts take real code to submit and cancel withdrawal orders by a direct call, not by
  signature.
evidence_level: source
checks:
- id: submit-sig
  source: '0x5578866036fe1c30b05b99df83600658f102704d'
  file: src/base/Roles/WithdrawQueue.sol
  lines:
  - 550
  - 556
  has: depositor = ECDSA.recover(hash, params.signatureParams.eip2612Signature);
  says: a signed submit recovers the depositor with ECDSA and requires it to be the intended depositor
  for:
  - evidence-1
  - justification
  - what
- id: submit-direct
  source: '0x5578866036fe1c30b05b99df83600658f102704d'
  file: src/base/Roles/WithdrawQueue.sol
  lines:
  - 557
  - 560
  has: depositor = msg.sender;
  says: without a signature the caller itself must be the depositor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel-sig
  source: '0x5578866036fe1c30b05b99df83600658f102704d'
  file: src/base/Roles/WithdrawQueue.sol
  lines:
  - 307
  - 309
  has: address signer = ECDSA.recover(hash, cancelSignature);
  says: a signed cancel recovers the signer with ECDSA and requires it to own the order
  for:
  - evidence-2
  - justification
  - what
- id: cancel-direct
  source: '0x5578866036fe1c30b05b99df83600658f102704d'
  file: src/base/Roles/WithdrawQueue.sol
  lines:
  - 287
  - 290
  has: if (ownerOf(orderIndex) != msg.sender)
  says: cancelOrder lets the order's owner cancel by calling it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pull-shares
  source: '0x5578866036fe1c30b05b99df83600658f102704d'
  file: src/base/Roles/WithdrawQueue.sol
  line: 423
  has: offerAsset.safeTransferFrom(depositor, address(this), params.amountOffer);
  says: submitting an order moves the depositor's vault shares into the queue
  for:
  - what
  - whose
- id: refund
  source: '0x5578866036fe1c30b05b99df83600658f102704d'
  file: src/base/Roles/WithdrawQueue.sol
  line: 628
  has: offerAsset.safeTransfer(order.refundReceiver, order.amountOffer);
  says: a cancelled order returns the user's shares to its refund receiver
  for:
  - whose
- id: pub-submit
  call: '0xc34fd9a670aed5f67b7033274b4e91804303d037'
  fn: isCapabilityPublic(address,bytes4)(bool)
  args:
  - '0x5578866036fe1c30b05b99df83600658f102704d'
  - '0x13bd894c'
  is: true
  says: anyone may call submitOrder at the block
  for:
  - action
  - justification
  - what
- id: pub-cancel
  call: '0xc34fd9a670aed5f67b7033274b4e91804303d037'
  fn: isCapabilityPublic(address,bytes4)(bool)
  args:
  - '0x5578866036fe1c30b05b99df83600658f102704d'
  - '0x514fcac7'
  is: true
  says: anyone may call cancelOrder at the block
  for:
  - action
  - justification
  - what
- id: pub-cancel-sig
  call: '0xc34fd9a670aed5f67b7033274b4e91804303d037'
  fn: isCapabilityPublic(address,bytes4)(bool)
  args:
  - '0x5578866036fe1c30b05b99df83600658f102704d'
  - '0x5fbc4735'
  is: true
  says: anyone may call cancelOrderWithSignature at the block
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x5578866036fe1c30b05b99df83600658f102704d'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-55788660, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WithdrawQueue: signed submit (line 550) and signed cancel (line 307) check the signature with
    ECDSA only, no ERC-1271; plain submitOrder and cancelOrder do the same without a signature, and the authority
    opens all three to anyone. A user whose account takes real code loses only the signed way. Re-rated LOW to INFORMATIONAL
    PQ-19. The queue is empty (16 of 16 orders processed) and holds no shares; the teller is not paused. Five other
    addresses run this code (copies, no rows per README step 5). Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: signed submit and cancel recover with ECDSA only; direct submitOrder and cancelOrder do the same, and the authority makes all three public. INFORMATIONAL PQ-19 fits."
  claims: "9e9add0032d93ae029fa39fd543bcfa097320d7fc0b9f06fb5d0dc70a018bdd6"
related: []
---

## What happens

This queue takes users' vault shares and pays them out later. A user can submit or cancel an order by calling it, or let anyone send it with the user's ECDSA signature. Once an account takes real code, its signature no longer counts; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyDepositor](https://etherscan.io/address/0x5578866036fe1c30b05b99df83600658f102704d#code) recovers the depositor with ECDSA, or else requires the caller to be the depositor.
- [cancelOrderWithSignature](https://etherscan.io/address/0x5578866036fe1c30b05b99df83600658f102704d#code) recovers the order's owner with ECDSA; cancelOrder lets that owner cancel directly.

## Reviewer notes

### Mechanism

submitOrder (public capability in the RolesAuthority at 0xc34f…d037) calls _verifyDepositor (lines 529-580): with submitWithSignature it recovers the signer of a hash over the order, nonce, fee module, chain and queue with ECDSA.recover and requires it to equal intendedDepositor; otherwise it requires msg.sender == intendedDepositor. It then pulls amountOffer of the vault shares from the depositor (line 423) and mints a receipt NFT. cancelOrderWithSignature (lines 297-310) recovers the signer of a Cancel hash and requires it to be ownerOf(orderIndex); cancelOrder (lines 287-290) does the same for msg.sender. Both mark the order for refund to refundReceiver. No ERC-1271 call anywhere in the code. At the block: 16 orders submitted, all 16 processed, receipt supply 0, queue holds no shares and no ETH, teller not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for depositors with code: the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a rated issue: the signature is used once when the order is sent; a relayer holding an unsent signature loses nothing, and the depositor can still submit directly.
- Ruled out: a closed path: submitOrder, cancelOrder and cancelOrderWithSignature are public capabilities in the authority at the block, and the teller is not paused.
- Ruled out: the EIP-2612 permit the queue calls belongs to the vault token, not this contract; with a failed permit an ordinary approve still works (lines 574-577).
- Ruled out: copies: 5 more addresses run this code; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
