---
id: romiddleescrow-4618783b-rotate-signer-before-migrating
format: 2
title: "RoMiddleEscrow new orders stop if the order signer's account takes code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the order signer's account takes real code; the owner can propose another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4618783b7b303acc3f88b1ce52ac54f52ab233dd"
  name: "RoMiddleEscrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4618783b7b303acc3f88b1ce52ac54f52ab233dd#code
  proxy_of:
  copies: 1
  family: "0x23a3f5766879c5f7855b26329475b8ac2e1fdf5002158f0af3df941b758627cd"
  upgradeable: "no"
  admin: "0x17bd8ff6ab1dc93cab2c9bcd97dc01e5e8d766ab"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner proposes and applies another order signer before the signer's account takes code."
evidence_level: "source"
checks:
- id: fund-recover
  source: "0x4618783b7b303acc3f88b1ce52ac54f52ab233dd"
  file: src/RoMiddleEscrow.sol
  line: 277
  has: "if (ECDSA.recover(orderId, signature) != orderSigner) revert BadSignature();"
  says: funding an order requires the stored orderSigner's signature over the order id
  for: [what, evidence-1]
- id: signer-propose
  source: "0x4618783b7b303acc3f88b1ce52ac54f52ab233dd"
  file: src/RoMiddleEscrow.sol
  lines: [577, 580]
  has: "function propose(Param param, bytes32 value) external onlyOwner {"
  says: the owner proposes a new signer through a timelock
  for: [justification, action]
- id: signer-apply
  source: "0x4618783b7b303acc3f88b1ce52ac54f52ab233dd"
  file: src/RoMiddleEscrow.sol
  lines: [588, 598]
  has: "if (param == Param.Signer) orderSigner = a;"
  says: applyParam writes the proposed signer after the timelock
  for: [justification, action]
- id: signer
  call: "0x4618783b7b303acc3f88b1ce52ac54f52ab233dd"
  fn: orderSigner()(address)
  is: "0x9e067e93ae985a51b1cad70a5d6f32316213b7a4"
  says: the stored order signer at the block
  for: [what, notes]
- id: signer-code
  code: "0x9e067e93ae985a51b1cad70a5d6f32316213b7a4"
  is: empty
  says: the order signer's account has no code
  for: [notes]
- id: signer-nonce
  nonce: "0x9e067e93ae985a51b1cad70a5d6f32316213b7a4"
  is: 0
  says: the order signer's account has sent no transaction, so it is presumed live
  for: [notes]
- id: owner-nonce
  nonce: "0x17bd8ff6ab1dc93cab2c9bcd97dc01e5e8d766ab"
  is: 0
  says: the owner has sent no transaction and is presumed live
  for: [action, notes]
- id: owner-code
  code: "0x17bd8ff6ab1dc93cab2c9bcd97dc01e5e8d766ab"
  is: empty
  says: the owner is an account with no code
  for: [notes]
- id: no-1271
  bytecode: "0x4618783b7b303acc3f88b1ce52ac54f52ab233dd"
  has: "1626ba7e"
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for: [what, notes]
- id: no-1271-legacy
  bytecode: "0x4618783b7b303acc3f88b1ce52ac54f52ab233dd"
  has: "20c13b0b"
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for: [notes]
- id: existing-orders
  source: "0x4618783b7b303acc3f88b1ce52ac54f52ab233dd"
  file: src/RoMiddleEscrow.sol
  lines: [475, 487]
  has: "if (block.timestamp < uint256(o.fundedAt) + STUCK_AFTER) revert TooEarly();"
  says: release and refundStuck settle funded orders without the order signer
  for: [what]
- id: unfunded-refund
  source: "0x4618783b7b303acc3f88b1ce52ac54f52ab233dd"
  file: src/RoMiddleEscrow.sol
  lines: [307, 312]
  has: "if (block.timestamp <= t.payBy) revert NotExpiredYet();"
  says: a deposit whose order was never funded is refunded to the buyer after payBy, with no signature
  for: [notes]
- id: no-pending
  call: "0x4618783b7b303acc3f88b1ce52ac54f52ab233dd"
  fn: pending(uint8)(bytes32,uint64)
  args: [0]
  is: ["0x0000000000000000000000000000000000000000000000000000000000000000", 0]
  says: no signer change is pending at the block
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fund (RoMiddleEscrow.sol:277) needs ECDSA.recover to equal stored orderSigner, no ERC-1271; propose/applyParam (577-598) rotate it after a 2-day timelock; node reads match"
  claims: "7658925b8a14e2339d28c2857a169b52032580382bb49bfb6e8f6c5420736f3d"
related: []
---

## What happens

This middleman escrow funds a new order only against a signature from its stored order signer over the order id. A signer whose account takes real code is no longer recovered, so new orders stop until the owner proposes another and the timelock passes; existing orders continue.

## Evidence

- [fund](https://etherscan.io/address/0x4618783b7b303acc3f88b1ce52ac54f52ab233dd#code) requires the stored orderSigner's signature; [propose and applyParam](https://etherscan.io/address/0x4618783b7b303acc3f88b1ce52ac54f52ab233dd#code) rotate it through a timelock.

## Reviewer notes

### Mechanism

fund(Terms, signature) hashes the terms into the order id and requires ECDSA.recover(orderId, signature) to return the stored orderSigner, then pulls the price from the buyer's box into escrow. The signer is set in the constructor and changed only through propose(Param.Signer, value) by the owner, which schedules it at block.timestamp + TIMELOCK, and applyParam, which anyone may call once the timelock passes and writes orderSigner. Under EIP-8151 an order signer whose account has real code is not recovered, so every new order reverts BadSignature until rotation completes; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 313 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x23a3f576`, 1 address of the sweep runs this code.
- Read at the block: orderSigner 0x9e06…b7a4 (no code, nonce 0), owner and feeRecipient 0x17bd…66ab (no code, nonce 0), no pending owner, no pending signer change, not paused, no open order, balance 0.
- Ruled out: ERC-1271: OpenZeppelin ECDSA.recover only, and the runtime code holds neither 0x1626ba7e nor 0x20c13b0b. Other writers of orderSigner: only the constructor and applyParam (line 597); the escrow makes no delegatecall (it only creates and calls its deposit-box clones) and is no proxy.
- Ruled out: a direct twin: no function lets the order signer approve an order by calling. Ruled out locked funds: a deposit whose order is never funded returns to the buyer by refundUnfunded after payBy, and funded orders settle by onReport, release and refundStuck without the signer.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): title reworded so it does not read as already stopped; added checks for the signer and owner at the block, ERC-1271 absence, the signer-free settlement paths and the empty pending change.
