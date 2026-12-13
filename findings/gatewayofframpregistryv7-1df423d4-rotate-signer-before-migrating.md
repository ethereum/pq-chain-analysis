---
id: gatewayofframpregistryv7-1df423d4-rotate-signer-before-migrating
format: 2
title: Offramp registry stops taking orders if its order signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the order signer's account moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1df423d40fb156dc1d51b56164cee839f901aa97'
  name: GatewayOfframpRegistryV7
  code: verified
  code_url: https://etherscan.io/address/0x1df423d40fb156dc1d51b56164cee839f901aa97#code
  copies: 3
  family: 59e6ce83777ee59edf20b31473b19a3b
  upgradeable: 'no'
  admin: '0xa93291964dabfda25b5797c0aeb989bbb67960db'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Replace the order signer with setOrderSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1df423d40fb156dc1d51b56164cee839f901aa97'
  file: src/GatewayOfframpRegistryV7.sol
  line: 248
  has: require(ECDSA.recoverCalldata(digest, solverSignature) == orderSigner, "Invalid solver signature");
  says: the signature is recovered with ECDSA and must match the stored orderSigner
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0x1df423d40fb156dc1d51b56164cee839f901aa97'
  file: src/GatewayOfframpRegistryV7.sol
  lines:
  - 174
  - 177
  has: _verifyAndConsumeSignature(offrampOrderArgs, solverSignature);
  says: createOrder checks the signer's signature before creating the order
  for:
  - evidence-1
- id: pull
  source: '0x1df423d40fb156dc1d51b56164cee839f901aa97'
  file: src/GatewayOfframpRegistryV7.sol
  line: 289
  has: IERC20(offrampOrderArgs.token).safeTransferFrom(_msgSender(), address(this), offrampOrderArgs.tokenAmountToLock);
  says: creating an order locks the caller's tokens in the registry
  for:
  - what
  - whose
- id: setter
  source: '0x1df423d40fb156dc1d51b56164cee839f901aa97'
  file: src/GatewayOfframpRegistryV7.sol
  lines:
  - 158
  - 162
  has: function setOrderSigner(address signer) external override onlyOwner {
  says: the owner can replace the order signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x1df423d40fb156dc1d51b56164cee839f901aa97'
  fn: owner()(address)
  is: '0xa93291964dabfda25b5797c0aeb989bbb67960db'
  says: the owner that can call setOrderSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xa93291964dabfda25b5797c0aeb989bbb67960db'
  min: 709
  says: the owner account has sent transactions and is live
  for:
  - notes
- id: signer
  call: '0x1df423d40fb156dc1d51b56164cee839f901aa97'
  fn: orderSigner()(address)
  is: '0xe47918da77c1646e9aaf0a19c3a351b7e64b98b2'
  says: the order signer is set at the block
  for:
  - what
- id: signer-code
  code: '0xe47918da77c1646e9aaf0a19c3a351b7e64b98b2'
  is: empty
  says: the order signer has no code at the block
  for:
  - notes
- id: unpaused
  call: '0x1df423d40fb156dc1d51b56164cee839f901aa97'
  fn: paused()(bool)
  is: false
  says: order creation is not paused
  for:
  - notes
- id: no1271
  bytecode: '0x1df423d40fb156dc1d51b56164cee839f901aa97'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: no1271s
  bytecode: '0x1df423d40fb156dc1d51b56164cee839f901aa97'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the runtime code
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1df423d40fb156dc1d51b56164cee839f901aa97'
  is: 0
  says: the registry holds no USDT
  for:
  - notes
- id: next
  call: '0x1df423d40fb156dc1d51b56164cee839f901aa97'
  fn: nextOrderId()(uint256)
  is: 9
  says: nine orders have been created
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1df423d4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Gateway offramp registry v7: createOrder accepts new orders only when an ECDSA signature recovers
    to the stored orderSigner (no ERC-1271); the owner, a live account, can replace it with setOrderSigner. Refunds
    and finalization need no signature. PQ-17, INFORMATIONAL (was LOW). Kept; the refuter agreed. The author notes
    two other addresses run this code; they were not reviewed here.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createOrder requires ECDSA recovery == stored orderSigner (line 248); onlyOwner setOrderSigner (158-162) with a live owner (709 txs); unpaused, no 1271."
  claims: "021cd5c0c3ccb9317fd30cd18beac013d5061241488662a1a6b75a88713fd16d"
related: []
---

## What happens

This registry locks a user's tokens for a Bitcoin offramp order only when the stored order signer approves the order with an ECDSA signature. If that signer's account moves to real code, new orders fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [createOrder](https://etherscan.io/address/0x1df423d40fb156dc1d51b56164cee839f901aa97#code) requires the ECDSA-recovered address to equal the stored orderSigner.
- The [owner](https://etherscan.io/address/0xa93291964dabfda25b5797c0aeb989bbb67960db) can replace the signer with setOrderSigner.

## Reviewer notes

### Mechanism

createOrder (lines 174-177) calls _verifyAndConsumeSignature, which hashes the order fields as EIP-712 data, rejects a reused digest and requires ECDSA.recoverCalldata(digest, signature) to equal the stored orderSigner (line 248). _createOrder then records the order and pulls the user's tokens with safeTransferFrom (line 289). setOrderSigner (lines 158-162, onlyOwner) replaces the signer with any non-zero address. refundOrder (order owner as caller, after the refund delay) and finalizeOfframpOrder (an authorized submitter with a Bitcoin SPV proof) use no signature, so orders already created can still be refunded or finalized if the signer stops counting. At block 26,438,999 the contract is not paused, the signer is 0xe479...98b2 (no code, never sent a transaction), and the owner is 0xa932...60db (no code, 709 transactions). renounceOwnership always reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the line compares the ECDSA-recovered address only, and the runtime code contains neither 1626ba7e nor its shifted form 0b135d3f.
- Ruled out: a direct path to create an order without the signer: createOrder is the only function that calls _createOrder.
- Ruled out: a rated issue: nothing breaks under the change unless the signer key's account moves to real code; no replay of this code is recorded, and the recovery uses the OpenZeppelin library, which forwards all gas.
- Ruled out: locked funds at the block: orders 0 to 8 (nextOrderId is 9) all have status Processed, and the contract holds 0 USDT, the token these orders used, and 0 ETH.
- Ruled out: other copies: the study counts 3 addresses running this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
