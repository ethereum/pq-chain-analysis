---
id: salesorderupgradeablev2-859f9bb3-rotate-signer-before-migrating
format: 2
title: Order signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The stored order signer is matched by ECDSA recovery; a replacement can be set before that signer
  moves to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x859f9bb3c7f17d9317e8d8fda283c0317d683c4c'
  name: SalesOrderUpgradeablev2
  code: verified
  code_url: https://etherscan.io/address/0x0cbc94b42136141913cd4dbf9c12dfbec89caaa6#code
  proxy_of: '0x0cbc94b42136141913cd4dbf9c12dfbec89caaa6'
  copies: 1
  upgradeable: 'yes'
  admin: '0xee93ca2c7729da2ac2eade88fdebb594bd3070f2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Rotate the order signer with queueOrderSigner, then executeOrderSigner after the timelock, before migrating
  the key.
evidence_level: source
checks:
- id: contract-line
  source: '0x0cbc94b42136141913cd4dbf9c12dfbec89caaa6'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 22
  has: contract SalesOrderUpgradeablev2 is
  says: the contract is declared with this name
  for:
  - name
- id: pay-header
  source: '0x0cbc94b42136141913cd4dbf9c12dfbec89caaa6'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 475
  has: function _pay(SaleOrder calldata order, bytes calldata signature) private {
  says: _pay takes an order and a signature
  for:
  - evidence-1
- id: recover
  source: '0x0cbc94b42136141913cd4dbf9c12dfbec89caaa6'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 496
  has: address recovered = ECDSA.recover(digest, signature);
  says: line 496 recovers an address from the digest and the signature with ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0cbc94b42136141913cd4dbf9c12dfbec89caaa6'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 497
  has: if (recovered != orderSigner) revert InvalidOrderSigner(recovered);
  says: line 497 reverts when the recovered address differs from orderSigner
  for:
  - evidence-1
  - justification
  - what
- id: queue-header
  source: '0x0cbc94b42136141913cd4dbf9c12dfbec89caaa6'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 285
  has: function queueOrderSigner(address newOrderSigner) external onlyRole(MANAGER_ROLE) {
  says: queueOrderSigner takes a new signer and carries the MANAGER_ROLE guard
  for:
  - action
- id: exec-header
  source: '0x0cbc94b42136141913cd4dbf9c12dfbec89caaa6'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 295
  has: function executeOrderSigner() external onlyRole(MANAGER_ROLE) {
  says: executeOrderSigner carries the MANAGER_ROLE guard
  for:
  - action
- id: exec-write
  source: '0x0cbc94b42136141913cd4dbf9c12dfbec89caaa6'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 301
  has: orderSigner = update.value;
  says: line 301 assigns the queued value to orderSigner
  for:
  - action
  - justification
  - what
- id: signer-read
  call: '0x859f9bb3c7f17d9317e8d8fda283c0317d683c4c'
  fn: orderSigner()(address)
  is: '0x730643774779024974D02BBa9e2525480C4bE0ce'
  says: orderSigner reads this address through the proxy
  for:
  - what
- id: signer-code
  code: '0x730643774779024974d02bba9e2525480c4be0ce'
  is: empty
  says: the signer address has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x730643774779024974d02bba9e2525480c4be0ce'
  is: 0
  says: the signer address has sent no transaction
  for:
  - what
- id: paused-read
  call: '0x859f9bb3c7f17d9317e8d8fda283c0317d683c4c'
  fn: paused()(bool)
  is: false
  says: paused() reads false through the proxy
  for:
  - what
- id: impl-slot
  storage: '0x859f9bb3c7f17d9317e8d8fda283c0317d683c4c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000cbc94b42136141913cd4dbf9c12dfbec89caaa6'
  says: the EIP-1967 implementation slot holds the implementation address
  for:
  - proxy_of
  - upgradeable
- id: admin-slot
  storage: '0x859f9bb3c7f17d9317e8d8fda283c0317d683c4c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000ee93ca2c7729da2ac2eade88fdebb594bd3070f2'
  says: the EIP-1967 admin slot holds the admin address
  for:
  - admin
  - upgradeable
- id: timelock-const
  source: '0x0cbc94b42136141913cd4dbf9c12dfbec89caaa6'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 39
  has: uint256 public constant CONFIG_TIMELOCK = 1 days;
  says: CONFIG_TIMELOCK is 1 days
  for:
  - action
- id: queue-unlock
  source: '0x0cbc94b42136141913cd4dbf9c12dfbec89caaa6'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 290
  has: uint64 executeAfter = _unlockTime();
  says: queueOrderSigner sets executeAfter from _unlockTime()
  for:
  - action
- id: unlock-fn
  source: '0x0cbc94b42136141913cd4dbf9c12dfbec89caaa6'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 543
  has: return uint64(block.timestamp + CONFIG_TIMELOCK);
  says: _unlockTime adds CONFIG_TIMELOCK to the block time
  for:
  - action
- id: exec-ready
  source: '0x0cbc94b42136141913cd4dbf9c12dfbec89caaa6'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 297
  has: _requireReady(update.executeAfter);
  says: executeOrderSigner calls _requireReady on executeAfter
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x859f9bb3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored order signer is matched by ECDSA recovery; a replacement can
    be set before that signer moves to real code. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: lines 496-497 (recover, compare), line 301 write, signer-read/code/nonce, paused false, and the queue/execute path with MANAGER_ROLE guards and 1-day timelock all match source and node. No isValidSignature alternative exists in the source. Rule 6: the card states what it reads (paused false, signer has no code and no tx) and leaves MANAGER_ROLE holder and per-order guards as stated open questions of a candidate."
  claims: "079b42bae5f62f898164704070f4f87ae758aca37dd454f3de7aae7de4ca6fad"
related: []
---

## What happens

Line 497 reverts unless the address recovered from the order signature equals orderSigner. orderSigner reads an address with no code that has sent no transaction; paused() reads false. Line 301 writes a new orderSigner.

## Evidence

- [_pay](https://etherscan.io/address/0x0cbc94b42136141913cd4dbf9c12dfbec89caaa6#code) recovers the order signature with ECDSA and compares it with orderSigner.

## Reviewer notes

### Mechanism

recover and compare are lines 496-497 of _pay (pay-header). queue-header and exec-header show the replacement path and its role guard; exec-write is the assignment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-read, signer-code and signer-nonce read the current signer at the block.

### Questions

- Which account holds MANAGER_ROLE (the guard of queueOrderSigner and executeOrderSigner) is not read here: it shows only in RoleGranted logs.
- The per-order guards of _pay (token allowlist, order deadline, paid order id) depend on caller inputs and are not read, so whether a given order can run is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
