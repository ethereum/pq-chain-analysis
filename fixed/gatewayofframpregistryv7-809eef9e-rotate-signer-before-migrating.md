---
id: gatewayofframpregistryv7-809eef9e-rotate-signer-before-migrating
format: 2
title: Offramp order creation stops if its order signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the order signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x809eef9e6108259c0b9dcd53bc8072be4be4d9ca'
  name: GatewayOfframpRegistryV7
  code: verified
  code_url: https://etherscan.io/address/0x809eef9e6108259c0b9dcd53bc8072be4be4d9ca#code
  copies: 4
  family: 0b0f7b8e38edeb321ca2ed7b0aa8aaaf
  upgradeable: 'no'
  admin: '0xa93291964dabfda25b5797c0aeb989bbb67960db'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Set a new order signer with setOrderSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x809eef9e6108259c0b9dcd53bc8072be4be4d9ca'
  file: src/GatewayOfframpRegistryV7.sol
  line: 247
  has: require(ECDSA.recoverCalldata(digest, solverSignature) == orderSigner, "Invalid solver signature");
  says: the approval is recovered with ECDSA and must equal the stored orderSigner
  for:
  - evidence-1
  - justification
  - what
- id: create
  source: '0x809eef9e6108259c0b9dcd53bc8072be4be4d9ca'
  file: src/GatewayOfframpRegistryV7.sol
  lines:
  - 174
  - 177
  has: _verifyAndConsumeSignature(offrampOrderArgs, solverSignature);
  says: createOrder checks the signature before creating the order
  for:
  - evidence-1
  - what
- id: pull
  source: '0x809eef9e6108259c0b9dcd53bc8072be4be4d9ca'
  file: src/GatewayOfframpRegistryV7.sol
  line: 289
  has: IERC20(offrampOrderArgs.token).safeTransferFrom(_msgSender(), address(this), offrampOrderArgs.tokenAmountToLock);
  says: an order locks the caller's tokens in the registry
  for:
  - what
  - whose
- id: refund
  source: '0x809eef9e6108259c0b9dcd53bc8072be4be4d9ca'
  file: src/GatewayOfframpRegistryV7.sol
  lines:
  - 180
  - 189
  has: function refundOrder(uint256 orderId, address receiver) external override onlyOwner {
  says: locked tokens leave by owner refund or by finalization, without the order signer
  for:
  - whose
- id: setter
  source: '0x809eef9e6108259c0b9dcd53bc8072be4be4d9ca'
  file: src/GatewayOfframpRegistryV7.sol
  lines:
  - 158
  - 162
  has: orderSigner = signer;
  says: setOrderSigner, owner only, replaces the stored order signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x809eef9e6108259c0b9dcd53bc8072be4be4d9ca'
  fn: owner()(address)
  is: '0xa93291964dabfda25b5797c0aeb989bbb67960db'
  says: the owner who can call setOrderSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x809eef9e6108259c0b9dcd53bc8072be4be4d9ca'
  fn: orderSigner()(address)
  is: '0xa93291964dabfda25b5797c0aeb989bbb67960db'
  says: the order signer is the owner's account
  for:
  - action
  - evidence-2
- id: signercode
  code: '0xa93291964dabfda25b5797c0aeb989bbb67960db'
  is: empty
  says: the owner and signer account has no code
  for:
  - evidence-2
- id: signernonce
  nonce: '0xa93291964dabfda25b5797c0aeb989bbb67960db'
  is: 709
  says: the owner and signer account has sent 709 transactions
  for:
  - evidence-2
- id: noorders
  call: '0x809eef9e6108259c0b9dcd53bc8072be4be4d9ca'
  fn: nextOrderId()(uint256)
  is: 0
  says: no order has been created
  for:
  - what
- id: notpaused
  call: '0x809eef9e6108259c0b9dcd53bc8072be4be4d9ca'
  fn: paused()(bool)
  is: false
  says: order creation is not paused
  for:
  - notes
- id: usdt
  call: '0x809eef9e6108259c0b9dcd53bc8072be4be4d9ca'
  fn: allowedTokens(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 1
  says: USDT is an allowed token
  for:
  - notes
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x809eef9e6108259c0b9dcd53bc8072be4be4d9ca'
  is: 0
  says: the registry holds no USDT
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-809eef9e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice: one stored order signer, replaceable with setOrderSigner by a live owner;
    refuter agreed.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; one stored order signer replaceable by a live owner, a migration notice at INFORMATIONAL as the rules say."
  claims: "b0449e60f5eccb0da2bd132eb588cffe8fd3281a397b2b42fc8a3ab6deceafba"
related: []
---

## What happens

New offramp orders, which lock a user's tokens until a Bitcoin payment is proven, need an ECDSA approval from a stored order signer. If that signer's account takes real code, new orders stop until the owner sets another signer; an EIP-7702 delegation keeps working. No order exists here yet.

## Evidence

- [createOrder](https://etherscan.io/address/0x809eef9e6108259c0b9dcd53bc8072be4be4d9ca#code) requires the recovered address to equal orderSigner; the owner replaces it with setOrderSigner.
- The [owner and order signer](https://etherscan.io/address/0xa93291964dabfda25b5797c0aeb989bbb67960db) are one account without code, which has sent 709 transactions.

## Reviewer notes

### Mechanism

createOrder (lines 174-177) calls _verifyAndConsumeSignature, which hashes the order with EIP-712 and requires ECDSA.recoverCalldata(digest, signature) == orderSigner (line 247), then _createOrder pulls the user's tokens into the registry (line 289). setOrderSigner (lines 158-162, onlyOwner) replaces orderSigner. Finalization (authorized submitter with a Bitcoin SPV proof) and refundOrder (owner, after the refund delay) use no signature, so tokens already locked are not affected. At the block the owner and orderSigner are the same EOA 0xa932...60db; since onlyOwner checks the caller, that account could still call setOrderSigner after taking real code, if its code can make the call. nextOrderId is 0: no order was ever created; USDT is allowed and the registry holds no USDT; the contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: line 247 compares the recovered address only.
- Ruled out: a second path to create an order without the signature: createOrder is the only caller of _createOrder (lines 174-177).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin's ECDSA uses the ecrecover builtin with all gas.
- Ruled out: a paused or closed path: paused() is false and the owner is a live EOA (nonce 709).
- Ruled out: other copies of this code (3 more addresses) are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
