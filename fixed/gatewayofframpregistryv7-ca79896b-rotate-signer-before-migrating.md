---
id: gatewayofframpregistryv7-ca79896b-rotate-signer-before-migrating
format: 2
title: Offramp order signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The order-signer check breaks only if the order signer moves to real code; the owner can set a new
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  name: GatewayOfframpRegistryV7
  code: verified
  code_url: https://etherscan.io/address/0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c#code
  copies: 4
  family: c80e90020abb64a6d00b53b649f90db8
  upgradeable: 'no'
  admin: '0x1bf42bbf47411d47a6e3368e3b938c09968e4859'
value:
  usd: 100
  whose: users
  basis: held
activity:
  txs_90d: 3450
impact: liveness
action: Have the owner call setOrderSigner with a new key before the order signer's account moves to real code.
evidence_level: source
checks:
- id: create
  source: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  file: src/GatewayOfframpRegistryV7.sol
  lines:
  - 174
  - 177
  has: _verifyAndConsumeSignature(offrampOrderArgs, solverSignature);
  says: createOrder checks the signer's approval before it opens the order
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  file: src/GatewayOfframpRegistryV7.sol
  line: 247
  has: require(ECDSA.recoverCalldata(digest, solverSignature) == orderSigner, "Invalid solver signature");
  says: the approval is recovered with ECDSA and must equal the stored order signer
  for:
  - evidence-1
  - justification
  - what
- id: oz-zero
  source: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  file: dependencies/@openzeppelin-contracts-5.5.0/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: the recovery uses ecrecover and treats a zero result as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  file: src/GatewayOfframpRegistryV7.sol
  lines:
  - 158
  - 162
  has: function setOrderSigner(address signer) external override onlyOwner {
  says: the owner can replace the order signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  fn: owner()(address)
  is: '0x1bf42bbf47411d47a6e3368e3b938c09968e4859'
  says: the owner is 0x1bf42bbf…4859
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x1bf42bbf47411d47a6e3368e3b938c09968e4859'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x1bf42bbf47411d47a6e3368e3b938c09968e4859'
  is: 6906
  says: 'the owner has sent 6,906 transactions: a live key'
  for:
  - action
  - evidence-2
- id: signer
  call: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  fn: orderSigner()(address)
  is: '0xf118768675322061b6168e9bba86d60d64874fd3'
  says: the stored order signer is 0xf118…4fd3
  for:
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf118768675322061b6168e9bba86d60d64874fd3'
  is: empty
  says: the order signer has no code at the block
  for:
  - evidence-3
  - justification
- id: signer-nonce
  nonce: '0xf118768675322061b6168e9bba86d60d64874fd3'
  is: 0
  says: the order signer has never sent a transaction; it only signs
  for:
  - evidence-3
- id: finalize
  source: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  file: src/GatewayOfframpRegistryV7.sol
  lines:
  - 195
  - 202
  has: require(isAuthorized[_msgSender()], "Submitter unauthorized");
  says: an open order settles on an authorized submitter's Bitcoin proof, without the signer
  for:
  - what
- id: refund
  source: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  file: src/GatewayOfframpRegistryV7.sol
  lines:
  - 180
  - 189
  has: function refundOrder(uint256 orderId, address receiver) external override onlyOwner {
  says: the owner refunds an open order after the delay, without the signer
  for:
  - what
- id: lock
  source: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  file: src/GatewayOfframpRegistryV7.sol
  line: 289
  has: IERC20(offrampOrderArgs.token).safeTransferFrom(_msgSender(), address(this), offrampOrderArgs.tokenAmountToLock);
  says: an order locks the caller's tokens in the registry until it settles or is refunded
  for:
  - whose
- id: owner-field
  source: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  file: src/GatewayOfframpRegistryV7.sol
  line: 277
  has: order.owner = offrampOrderArgs.owner;
  says: each order records the user who owns it
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  is: '100200000'
  says: the registry holds 100.2 USDT locked by orders
  for:
  - whose
- id: next
  call: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  fn: nextOrderId()(uint256)
  is: '1705'
  says: 1,705 orders have been opened
  for:
  - evidence-3
- id: tx-last
  tx: '0x68f165f77db05f8e1dfdde6eb75383f3ae2bc733040a8b997d9403472d87517d'
  ok: true
  says: the transaction that opened order 1,704 in block 26,438,927 succeeded
  for:
  - evidence-3
- id: log-last
  logs: '0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c'
  topic: '0xb1097d7e6850fa70db709f5252632fc8f90b012b3ceedd083df4b89a13f9db10'
  from: 26438927
  to: 26438927
  count: 1
  says: one OrderCreated log in block 26,438,927
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ca79896b-r, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Breaks only if the order signer moves to real code'' is false for orders sent
    with tight gas limits: tx 0xc8cbad95956e406b9377e268038a589aa11e49f021c8fcdbd634910dacebc017 (via 0x50c4e75a…5909)
    had limit 392,259, least passing 390,953 by eth_call bisect at block 26,404,218 from the same sender with the
    same calldata and value 0 (margin 1,306 < 3,100), and its dossier replay reverts under EIP-8151 alone. Say instead:
    ''The order-signer check breaks only if the order signer moves to r (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GatewayOfframpRegistryV7: createOrder (the only way to open an order) needs an EIP-712 approval
    of stored orderSigner 0xf118 (no code, no ERC-1271); the live owner can setOrderSigner; no unsigned twin, so
    not the automation ruling. LOW -> INFORMATIONAL PQ-17, liveness, whose users (100.2 USDT). Refuter''s justification
    fix applied by the reader; resubmitted ACCEPTED. Its tight order 0xc8cbad95 belongs to front contract 0x50c4e75a,
    added as its own gas row.'
related: []
---

## What happens

This registry opens a Bitcoin offramp order only with an EIP-712 approval from its stored order signer, recovered with ECDSA. If that signer's account takes real code, new orders stop until the owner sets another signer; open orders still settle or refund. An EIP-7702 delegation keeps working.

## Evidence

- [createOrder](https://etherscan.io/address/0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c#code) requires the order signer's ECDSA approval and asks no signer through ERC-1271.
- [setOrderSigner](https://etherscan.io/address/0xca79896bcec80aa7628d67c6fac85bdf6ae63b1c#code) lets the owner, an account without code that sent 6,906 transactions, replace the signer.
- [The last order found](https://etherscan.io/tx/0x68f165f77db05f8e1dfdde6eb75383f3ae2bc733040a8b997d9403472d87517d), number 1,704 in block 26,438,927, passed with signer 0xf118…4fd3, which has no code.

## Reviewer notes

### Mechanism

createOrder (lines 174-177) calls _verifyAndConsumeSignature (244-249): the EIP-712 digest of the order fields must be unused and ECDSA.recoverCalldata of the solver signature must equal the stored orderSigner, else the call reverts. recoverCalldata (OpenZeppelin 5.5 ECDSA, 133-137) wraps ecrecover (line 190) and reverts on a zero result, so under EIP-8151 a signer with real code is refused; there is no ERC-1271 or code-size branch. _createOrder (251-302) then pulls the tokens from the caller and stores the order. setOrderSigner (158-162) is onlyOwner; owner() is 0x1bf42bbf…4859, an account with no code and nonce 6,906 at the block. orderSigner() is 0xf118…4fd3, no code, nonce 0 (it only signs). The registry is not paused and not upgradeable. Orders already open do not need the signer again: finalizeOfframpOrder (195-238) needs an authorized submitter and a Bitcoin proof, refundOrder (180-192) is onlyOwner after the delay. nextOrderId is 1,705; every order since deployment (block 25,823,539) was created through one of three contracts, 0x559b33f8, 0x2e0880e9 and 0x4e6dcac7 (OrderCreated sender field, logs read in 2,000-block ranges).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: recoverCalldata only calls ecrecover and reverts on a zero result (ECDSA.sol 133-137, 190-193).
- Ruled out: a direct path: createOrder is the only way to open an order and always checks the approval (lines 174-177, 244-249).
- Ruled out: a signature others already acted on: the approval is checked in the same call that opens the order, before any tokens move, so a refused approval leaves the caller's tokens where they were.
- Ruled out: a fixed gas amount: the recovery's STATICCALL takes GAS (bytecode 5282805260015afa).
- Ruled out: a tight sender limit: the one tight transaction found, 0xc8cbad95 (block 26,404,219, a limit 1,306 above the least that passes), calls 0x50c4e75a512f2a14a7b304787adf79c4531a5909, which reaches this registry through two more contracts; that gas row belongs to 0x50c4e75a and is filed under this address's sender-gas-limits row as a row to add.
- Ruled out: a stopped registry: paused() is false and the last order found is in block 26,438,927.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
