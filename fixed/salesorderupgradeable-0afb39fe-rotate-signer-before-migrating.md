---
id: salesorderupgradeable-0afb39fe-rotate-signer-before-migrating
format: 2
title: Sale order contract stops taking payments if its order signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the order signer's account takes real code; a manager can queue a new signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0afb39fed7a46a119752bc43b7edbc5b3ddaf5ea"
  name: "SalesOrderUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0afb39fed7a46a119752bc43b7edbc5b3ddaf5ea#code
  proxy_of: "0xa8113b5a72ab992d06b39eecfcf12fa422f27b0c"
  copies: 3
  family: "0x8638bc7713843634fd6f7c16acd4996b8b28d8ad6b1572aef1cfffa54be3fb8f"
  upgradeable: "yes"
  admin: "0x77c5a209b3104fe3277305d1852ae2a46a123386"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Queue and execute a fresh order signer before the current signer's account takes real code.
evidence_level: source
checks:
- id: buyer-sender
  source: '0xa8113b5a72ab992d06b39eecfcf12fa422f27b0c'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 476
  has: if (order.buyer != _msgSender()) {
  says: the buyer sends the payment itself
  for:
  - what
- id: recover
  source: '0xa8113b5a72ab992d06b39eecfcf12fa422f27b0c'
  file: project/contracts/SalesOrderUpgradeable.sol
  lines:
  - 496
  - 497
  has: if (recovered != orderSigner) revert InvalidOrderSigner(recovered);
  says: an order is accepted only if ECDSA recovers the stored order signer
  for:
  - what
  - evidence-1
- id: pull
  source: '0xa8113b5a72ab992d06b39eecfcf12fa422f27b0c'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 503
  has: paymentToken.safeTransferFrom(order.buyer, treasury, order.amount);
  says: the signed order then moves the buyer's payment to the treasury
  for:
  - what
  - evidence-1
- id: queue-signer
  source: '0xa8113b5a72ab992d06b39eecfcf12fa422f27b0c'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 285
  has: function queueOrderSigner(address newOrderSigner) external onlyRole(MANAGER_ROLE) {
  says: a manager queues a new order signer
  for:
  - justification
  - action
  - evidence-2
- id: exec-signer
  source: '0xa8113b5a72ab992d06b39eecfcf12fa422f27b0c'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 295
  has: function executeOrderSigner() external onlyRole(MANAGER_ROLE) {
  says: and executes it after the delay
  for:
  - justification
  - action
- id: signer
  call: '0x0afb39fed7a46a119752bc43b7edbc5b3ddaf5ea'
  fn: orderSigner()(address)
  is: '0x1123e3238449f3d93bb9428b9aed66fee04c6c58'
  says: the order signer is 0x1123...6c58
  for:
  - evidence-2
- id: signer-code
  code: '0x1123e3238449f3d93bb9428b9aed66fee04c6c58'
  is: empty
  says: the signer's account has no code
  for:
  - justification
- id: not-paused
  call: '0x0afb39fed7a46a119752bc43b7edbc5b3ddaf5ea'
  fn: paused()(bool)
  is: false
  says: payments are open at the block
  for:
  - what
- id: manager-granted
  logs: '0x0afb39fed7a46a119752bc43b7edbc5b3ddaf5ea'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  from: 26447701
  count: 1
  has: '0x00000000000000000000000038d03469ef550aa7dc545239ab9d588b68ce4f11'
  says: the role's only grant names 0x38d0...4f11
  for:
  - notes
- id: manager-kept
  logs: '0x0afb39fed7a46a119752bc43b7edbc5b3ddaf5ea'
  topic: '0xf6391f5c32dd9dfbc8edaf94bc16ce15ee2e790a3bc8f3f5a3f8c002a4b0eb9f'
  topics:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  from: 26447701
  count: 0
  says: and no MANAGER_ROLE was ever revoked
  for:
  - notes
- id: manager-code
  code: '0x38d03469ef550aa7dc545239ab9d588b68ce4f11'
  is: empty
  says: the manager's account has no code
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Second reading: _pay accepts only an ECDSA signature recovering the stored order signer; the signer is a plain account and MANAGER_ROLE's one holder is read from the proxy's whole log history."
  claims: "5c19b2416ac3d33a58a1ebd9a9b9eb8b8d1f02cd76aa3ef39d178862282a0c43"
related: []
---

## What happens

Buyers pay for sale orders through this contract, which moves their tokens to a treasury only for orders signed by
its order signer, recovered with ECDSA. If the signer's account takes real code, payments stop until a manager
installs a new signer.

## Evidence

- [_pay](https://etherscan.io/address/0xa8113b5a72ab992d06b39eecfcf12fa422f27b0c#code) accepts an order only if ECDSA recovers the stored order signer, then pulls the buyer's payment.
- [The contract](https://etherscan.io/address/0x0afb39fed7a46a119752bc43b7edbc5b3ddaf5ea#readContract) names one plain account as order signer; a manager replaces it through a queued update.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SalesOrderUpgradeable 0xa8113b5a. pay and payBatch call _pay (lines 475-510),
which requires the buyer to be the sender, recovers the order's EIP-712 digest with OpenZeppelin's ECDSA.recover,
compares it with orderSigner (line 497) and transfers the buyer's tokens to the treasury (line 503).
queueOrderSigner and executeOrderSigner (lines 285-305) let a MANAGER_ROLE holder replace the signer after a delay.
Under EIP-8151 a signer whose account has real code is not recovered, so every order fails; the contract holds no
funds, so nothing is locked.

### Checks

- eth_getCode at block 26,590,000: 1,167 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xa8113b5a72ab992d06b39eecfcf12fa422f27b0c
- EIP-1967 admin slot at block 26,590,000: 0x77c5a209b3104fe3277305d1852ae2a46a123386
- Sourcify/Blockscout for 0x0afb39fed7a46a119752bc43b7edbc5b3ddaf5ea: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xa8113b5a72ab992d06b39eecfcf12fa422f27b0c: verified, name SalesOrderUpgradeable
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: orderSigner 0x1123...6c58, no code, nonce 0; no signer update pending; not paused; nothing priced held; MANAGER_ROLE has one holder, 0x38d0...4f11 (granted at creation in block 26,477,701, never revoked), a plain account with nonce 0.
- Copies: 0x29b1919682698be423c15ca7b816c3c904a1bde7 and 0xdb15d48881a770741c91f4949f2f52ee2812a613 (rows 161, 162) run implementations with the same code hash and the same order signer, not paused.
- Not a copy of the SalesOrderUpgradeable card on 0xb6c220d5: its implementation 0x71c60319 has another code hash.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified implementation (task #558, rows 160-162).
- 2026-12-09: confirmed by a second reading: MANAGER_ROLE's holders are read from the proxy's whole log history (blocks 26,477,701 to 26,590,000): one grant, never revoked.
