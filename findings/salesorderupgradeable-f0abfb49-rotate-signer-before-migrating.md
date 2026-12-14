---
id: salesorderupgradeable-f0abfb49-rotate-signer-before-migrating
format: 2
title: Sale payments stop if the order signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Payments stop only if the signing key moves to real code; a manager can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0abfb4903bccb12223f2c6e2c31c60bee330b15'
  name: SalesOrderUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x14d772d12c2973ed00449099afca82843f6a2613#code
  proxy_of: '0x14d772d12c2973ed00449099afca82843f6a2613'
  copies: 1
  upgradeable: 'yes'
  admin: '0xba26e20563df734824c6a9981435b4ea4077ced3'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace orderSigner with queueOrderSigner and executeOrderSigner before moving the signing key's account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x14d772d12c2973ed00449099afca82843f6a2613'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 496
  has: address recovered = ECDSA.recover(digest, signature);
  says: the order signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x14d772d12c2973ed00449099afca82843f6a2613'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 497
  has: if (recovered != orderSigner) revert InvalidOrderSigner(recovered);
  says: the payment reverts unless the recovered address is the stored order signer
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x14d772d12c2973ed00449099afca82843f6a2613'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 503
  has: paymentToken.safeTransferFrom(order.buyer, treasury, order.amount);
  says: a payment moves the buyer's tokens to the treasury
  for:
  - what
  - whose
- id: queue
  source: '0x14d772d12c2973ed00449099afca82843f6a2613'
  file: project/contracts/SalesOrderUpgradeable.sol
  lines:
  - 285
  - 292
  has: function queueOrderSigner(address newOrderSigner) external onlyRole(MANAGER_ROLE) {
  says: the manager role queues a new order signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execute
  source: '0x14d772d12c2973ed00449099afca82843f6a2613'
  file: project/contracts/SalesOrderUpgradeable.sol
  lines:
  - 295
  - 302
  has: orderSigner = update.value;
  says: the manager role installs the queued signer once its time has come
  for:
  - action
  - evidence-2
  - justification
  - what
- id: timelock
  source: '0x14d772d12c2973ed00449099afca82843f6a2613'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 39
  has: uint256 public constant CONFIG_TIMELOCK = 1 days;
  says: a queued change waits one day
  for:
  - evidence-2
  - what
- id: backend
  source: '0x14d772d12c2973ed00449099afca82843f6a2613'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 20
  has: The backend signs all payment terms
  says: the team's backend holds the order signing key
  for:
  - action
- id: signer
  call: '0xf0abfb4903bccb12223f2c6e2c31c60bee330b15'
  fn: orderSigner()(address)
  is: '0x69E8b308Bd7f1C56101256f4386f8aBc8429CA25'
  says: the stored order signer at the block
  for:
  - what
- id: signer-code
  code: '0x69e8b308bd7f1c56101256f4386f8abc8429ca25'
  is: empty
  says: the order signer has no code at the block
  for:
  - notes
- id: unpaused
  call: '0xf0abfb4903bccb12223f2c6e2c31c60bee330b15'
  fn: paused()(bool)
  is: false
  says: payments are not paused at the block
  for:
  - notes
- id: pending
  call: '0xf0abfb4903bccb12223f2c6e2c31c60bee330b15'
  fn: pendingOrderSigner()(address,uint256)
  is:
  - '0x0000000000000000000000000000000000000000'
  - 0
  says: no signer change is pending
  for:
  - notes
- id: ecrecover
  source: '0x14d772d12c2973ed00449099afca82843f6a2613'
  file: npm/@openzeppelin/contracts@5.4.0/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover is a plain ecrecover with no ERC-1271 path
  for:
  - notes
- id: admin-owner
  call: '0xba26e20563df734824c6a9981435b4ea4077ced3'
  fn: owner()(address)
  is: '0x0800991979C0EfAE4EeBaD76365992819D477F4D'
  says: the owner of the proxy admin, who can upgrade the code
  for:
  - notes
- id: manager-role
  call: '0xf0abfb4903bccb12223f2c6e2c31c60bee330b15'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0xbfef3159bddefc46b5e838212ebf4b5603fbf4b9'
  is: true
  says: a manager exists who can queue and execute a new signer
  for:
  - action
  - justification
- id: manager-live
  nonce: '0xbfef3159bddefc46b5e838212ebf4b5603fbf4b9'
  min: 9
  says: the manager is an account that has sent transactions
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f0abfb49, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-78, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SalesOrderUpgradeable proxy: payments need an ECDSA signature from the stored orderSigner, which
    a manager replaces after a one-day timelock. PQ-17 migration notice, INFORMATIONAL. Refuter agreed; correction:
    the author''s open question (who holds MANAGER_ROLE) is answered with the refuter''s checks, hasRole(MANAGER_ROLE,
    0xbfef3159bddefc46b5e838212ebf4b5603fbf4b9) true and that account''s nonce at least 9, so the card is confirmed.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; the card's claims, pattern and INFORMATIONAL rating fit the rules (migration notice)."
  claims: "3c00011ac68ce685b233fd544642ec7df8379d6055a67c2179b1e0d8a42da504"
related: []
---

## What happens

This contract takes buyers' token payments for sale orders only when the stored order signer has signed the order with ECDSA. If that key's account moves to real code, payments revert until a manager installs a new signer after a one-day delay; an EIP-7702 delegation keeps working.

## Evidence

- [pay](https://etherscan.io/address/0x14d772d12c2973ed00449099afca82843f6a2613#code) recovers the order signature with ECDSA and reverts unless it equals the stored orderSigner.
- [queueOrderSigner and executeOrderSigner](https://etherscan.io/address/0x14d772d12c2973ed00449099afca82843f6a2613#code) let the manager role replace the signer after a one-day timelock.

## Reviewer notes

### Mechanism

The proxy runs SalesOrderUpgradeable. pay and payBatch both call _pay, which checks the buyer is the caller, the order is unpaid, the token allowed and the deadline valid, then recovers the EIP-712 digest with OpenZeppelin ECDSA.recover (plain ecrecover) and reverts with InvalidOrderSigner unless the result equals orderSigner (lines 495-497). It then pulls the buyer's tokens straight to the treasury (line 503). orderSigner is replaced by queueOrderSigner then executeOrderSigner, both onlyRole(MANAGER_ROLE), with a one-day CONFIG_TIMELOCK (lines 285-303, 39). At the block orderSigner is 0x69e8b308bd7f1c56101256f4386f8abc8429ca25, an account without code; the contract is not paused and no signer change is pending. The proxy's admin 0xba26e20563df734824c6a9981435b4ea4077ced3 is an OpenZeppelin 5.0.0 ProxyAdmin (upgradeAndCall present) owned by 0x0800991979c0efae4eebad76365992819d477f4d, an account without code and nonce 0, presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _pay uses ECDSA.recover only (line 496), which calls ecrecover (ECDSA.sol line 148).
- Ruled out: a payment path without the signature: pay and payBatch both go through _pay (lines 199, 230).
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call that forwards all gas.
- Ruled out: the key already being a contract: orderSigner has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
