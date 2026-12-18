---
id: salesorderupgradeablev2-3f2abc81-rotate-signer-before-migrating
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
  address: "0x3f2abc818652451f88dd1c908e0a621b98f84a94"
  name: "SalesOrderUpgradeablev2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3f2abc818652451f88dd1c908e0a621b98f84a94#code
  proxy_of: "0x14138cc5ebd092a094845b0e75b2360a93a266fe"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x30eb9f16e5e105a563471aaff31512caaa53ecf0"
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
  source: '0x14138cc5ebd092a094845b0e75b2360a93a266fe'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 476
  has: if (order.buyer != _msgSender()) {
  says: the buyer sends the payment itself
  for:
  - what
- id: recover
  source: '0x14138cc5ebd092a094845b0e75b2360a93a266fe'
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
  source: '0x14138cc5ebd092a094845b0e75b2360a93a266fe'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 503
  has: paymentToken.safeTransferFrom(order.buyer, treasury, order.amount);
  says: the signed order then moves the buyer's payment to the treasury
  for:
  - what
  - evidence-1
- id: queue-signer
  source: '0x14138cc5ebd092a094845b0e75b2360a93a266fe'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 285
  has: function queueOrderSigner(address newOrderSigner) external onlyRole(MANAGER_ROLE) {
  says: a manager queues a new order signer
  for:
  - justification
  - action
  - evidence-2
- id: exec-signer
  source: '0x14138cc5ebd092a094845b0e75b2360a93a266fe'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 295
  has: function executeOrderSigner() external onlyRole(MANAGER_ROLE) {
  says: and executes it after the delay
  for:
  - justification
  - action
- id: signer
  call: '0x3f2abc818652451f88dd1c908e0a621b98f84a94'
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
  call: '0x3f2abc818652451f88dd1c908e0a621b98f84a94'
  fn: paused()(bool)
  is: false
  says: payments are open at the block
  for:
  - what
- id: manager-granted
  logs: '0x3f2abc818652451f88dd1c908e0a621b98f84a94'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  from: 26447645
  count: 1
  has: '0x00000000000000000000000038d03469ef550aa7dc545239ab9d588b68ce4f11'
  says: the role's only grant names 0x38d0...4f11
  for:
  - notes
- id: manager-kept
  logs: '0x3f2abc818652451f88dd1c908e0a621b98f84a94'
  topic: '0xf6391f5c32dd9dfbc8edaf94bc16ce15ee2e790a3bc8f3f5a3f8c002a4b0eb9f'
  topics:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  from: 26447645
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
  claims: "b5813076d05bca5ab1b1673508ea0aedd92138004ff06ccc4c3829d11ba81501"
related: [salesorderupgradeable-0afb39fe-rotate-signer-before-migrating]
---

## What happens

Buyers pay for sale orders through this contract, which moves their tokens to a treasury only for orders signed by
its order signer, recovered with ECDSA. If the signer's account takes real code, payments stop until a manager
installs a new signer.

## Evidence

- [_pay](https://etherscan.io/address/0x14138cc5ebd092a094845b0e75b2360a93a266fe#code) accepts an order only if ECDSA recovers the stored order signer, then pulls the buyer's payment.
- [The contract](https://etherscan.io/address/0x3f2abc818652451f88dd1c908e0a621b98f84a94#readContract) names one plain account as order signer; a manager replaces it through a queued update.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SalesOrderUpgradeablev2 0x14138cc5. pay and payBatch call _pay (lines 475-510),
which requires the buyer to be the sender, recovers the order's EIP-712 digest with OpenZeppelin's ECDSA.recover,
compares it with orderSigner (line 497) and transfers the buyer's tokens to the treasury (line 503).
queueOrderSigner and executeOrderSigner (lines 285-305) let a MANAGER_ROLE holder replace the signer after a delay.
Under EIP-8151 a signer whose account has real code is not recovered, so every order fails; the contract holds no
funds, so nothing is locked.

### Checks

- eth_getCode at block 26,590,000: 1,167 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x14138cc5ebd092a094845b0e75b2360a93a266fe
- EIP-1967 admin slot at block 26,590,000: 0x30eb9f16e5e105a563471aaff31512caaa53ecf0
- Sourcify/Blockscout for 0x3f2abc818652451f88dd1c908e0a621b98f84a94: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x14138cc5ebd092a094845b0e75b2360a93a266fe: verified, name SalesOrderUpgradeablev2
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: orderSigner 0x1123...6c58, no code, nonce 0; no signer update pending; not paused; nothing priced held; MANAGER_ROLE has one holder, 0x38d0...4f11 (granted at creation in block 26,447,645, never revoked), a plain account with nonce 0.
- Related: salesorderupgradeable-0afb39fe runs the same source (another build) with the same order signer.
- Not a copy of the SalesOrderUpgradeable card on 0xb6c220d5: its implementation 0x71c60319 has another code hash.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified implementation (task #558, row 188).
- 2026-12-09: confirmed by a second reading: MANAGER_ROLE's holders are read from the proxy's whole log history (blocks 26,447,645 to 26,590,000): one grant, never revoked.
