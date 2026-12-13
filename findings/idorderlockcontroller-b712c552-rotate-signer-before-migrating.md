---
id: idorderlockcontroller-b712c552-rotate-signer-before-migrating
format: 2
title: Name renewals stop if the order signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the order signer moves its account to real code; the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  name: IDOrderLockController
  code: verified
  code_url: https://etherscan.io/address/0xb712c5528697cb0791a48b7612b788b80f0f86b2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the order signer with setOrderSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  file: src/lockControllers/IDOrderLockController.sol
  line: 191
  has: if (ECDSA.recover(digest, signature) != orderSigner) revert InvalidOrderSignature();
  says: the order signature is recovered with ECDSA and must equal the stored orderSigner
  for:
  - evidence-1
  - justification
  - what
- id: signerset
  source: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  file: src/lockControllers/IDOrderLockController.sol
  line: 170
  has: if (orderSigner == address(0)) revert OrderSignerNotSet();
  says: renewWithOrder reverts while no order signer is set
  for:
  - notes
- id: pausable
  source: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  file: src/lockControllers/IDOrderLockController.sol
  line: 168
  has: ) public whenNotPaused {
  says: renewWithOrder runs only while the contract is not paused
  for:
  - notes
- id: onlypath
  source: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  file: src/lockControllers/IDOrderLockController.sol
  line: 238
  has: idRegistry.extendLock(node, newExpiration);
  says: renewWithOrder extends the name's lock in the registry; it is the contract's only call to extendLock
  for:
  - what
- id: ozzero
  source: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero result from ecrecover is reported as an invalid signature
  for:
  - justification
  - what
- id: ozrevert
  source: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on an invalid signature, before the caller compares any signer
  for:
  - justification
  - what
- id: setter
  source: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  file: src/lockControllers/IDOrderLockController.sol
  lines:
  - 249
  - 253
  has: function setOrderSigner(address _orderSigner) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: a holder of DEFAULT_ADMIN_ROLE replaces orderSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  fn: orderSigner()(address)
  is: '0x6787486609c7b137c56a751ac475d6f310fcda25'
  says: the order signer is set to 0x6787...da25
  for:
  - evidence-1
  - what
- id: signereoa
  code: '0x6787486609c7b137c56a751ac475d6f310fcda25'
  is: empty
  says: the order signer's account has no code
  for:
  - notes
- id: signernonce
  nonce: '0x6787486609c7b137c56a751ac475d6f310fcda25'
  is: 0
  says: the order signer's account has sent no transaction
  for:
  - notes
- id: paused
  call: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: mindur
  call: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  fn: minRenewalDuration()(uint64)
  is: 86400
  says: the shortest renewal is 86400 seconds
  for:
  - notes
- id: maxdur
  call: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  fn: maxRenewalDuration()(uint64)
  is: 315360000
  says: the longest renewal is 315360000 seconds
  for:
  - notes
- id: minchars
  call: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  fn: minChars()(uint16)
  is: 3
  says: labels need at least 3 bytes
  for:
  - notes
- id: maxchars
  call: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  fn: maxChars()(uint16)
  is: 255
  says: labels may have at most 255 bytes
  for:
  - notes
- id: admin
  call: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef'
  is: true
  says: 0xf8e0...72b4ef holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admineoa
  code: '0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef'
  is: empty
  says: the admin's account has no code
  for:
  - action
  - evidence-2
- id: registry
  call: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  fn: idRegistry()(address)
  is: '0x09b4e31944dba5608861ea5c5d40a677774f8723'
  says: the registry whose names it renews is 0x09b4...8723
  for:
  - notes
- id: lockctl
  source: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  file: src/IDRegistry.sol
  line: 531
  has: function extendLock(bytes32 node, uint256 newExpiration) external onlyLockController(node) {
  says: in the registry source bundled with this contract, only a name's lock controllers may call extendLock
  for:
  - notes
- id: token
  storage: '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  slot: '0x7'
  is: '0x00000000000000000001518097ce28f5f432eb442020aab045a979920d2162b6'
  says: slot 7 holds the payment token 0x97ce...62b6 in its low 20 bytes, packed with minRenewalDuration 86400 (0x015180)
  for:
  - notes
- id: tokenname
  call: '0x97ce28f5f432eb442020aab045a979920d2162b6'
  fn: name()(string)
  is: Mock USDC
  says: the payment token is named Mock USDC
  for:
  - notes
- id: tokenbal
  call: '0x97ce28f5f432eb442020aab045a979920d2162b6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  is: 0
  says: the contract holds 0 of its payment token
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  is: 0
  says: the contract holds 0 wei
  for:
  - notes
- id: controller-added
  logs: '0x09b4e31944dba5608861ea5c5d40a677774f8723'
  topic: '0x042c882fd78a9a2221a964bd3c511deb22452ff7748f78412c81c07e07da2410'
  from: 24587610
  to: 24587610
  has: b712c5528697cb0791a48b7612b788b80f0f86b2
  says: the registry added this contract as a lock controller of one name
  for:
  - notes
- id: controller-now
  call: '0x09b4e31944dba5608861ea5c5d40a677774f8723'
  fn: isLockController(bytes32,address)(bool)
  args:
  - '0x725bba392c81d30f1b230ec7756a4857a7c80702fabd02346b86b36af8b20e5a'
  - '0xb712c5528697cb0791a48b7612b788b80f0f86b2'
  is: true
  says: this contract is still that name's lock controller
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b712c552, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IDOrderLockController: renewWithOrder accepts only an ECDSA signature from the stored orderSigner
    (line 191); no ERC-1271. The admin 0xf8e0 (live, 173 transactions) can replace it with setOrderSigner. Live:
    not paused, signer set, and still the lock controller of a name in registry 0x09b4. LOW -> INFORMATIONAL PQ-17,
    liveness. Reader''s correction: answered the author''s open question from the registry''s LockControllerAdded
    log (block 24,587,610) and isLockController at the block (checks controller-added and controller-now), so the
    card is confirmed. The refuter agreed. The payment token is named Mock USDC, so this may be a test deployment.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: renewWithOrder's ECDSA check and admin signer setter establish PQ-17; pinned reads confirm unpaused guards and registry lock-controller authority, with no duplicate."
  claims: "03908e7ea17fea89ae8f3dad2acda094eb3508fd35864d13e3f01e71a52c72ed"
related: []
---

## What happens

This controller renews registry names at a price set in an order that its one stored order signer signs with ECDSA. If that signer's account takes real code, every order is refused until the admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [renewWithOrder](https://etherscan.io/address/0xb712c5528697cb0791a48b7612b788b80f0f86b2#code) recovers the order signature with ECDSA and reverts unless it equals the stored order signer.
- setOrderSigner lets the [admin](https://etherscan.io/address/0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef), an account without code, replace the signer.

## Reviewer notes

### Mechanism

renewWithOrder requires a nonzero orderSigner and an unpaused contract, builds the EIP-712 digest of the order, marks it used and reverts unless ECDSA.recover(digest, signature) equals orderSigner. It then needs the name to have an owner in the registry, a duration and label length within the set limits and a nonzero price, takes the price in the payment token and calls the registry's extendLock. Under EIP-8151 ecrecover returns zero when the signer's account has real code, so ECDSA.recover reverts with ECDSAInvalidSignature before any comparison with orderSigner; an EIP-7702 delegation still recovers. setOrderSigner, gated by DEFAULT_ADMIN_ROLE, replaces the signer; 0xf8e0...72b4ef holds that role and has no code. At the block the signed path is live by its own guards: orderSigner is 0x6787...da25, an account with no code that has never sent a transaction; the contract is not paused; durations run from 86400 to 315360000 seconds and labels from 3 to 255 bytes. The payment token, slot 7, is 0x97ce...62b6, a token named Mock USDC; the contract holds 0 of it and 0 ETH. Whether the registry 0x09b4...8723 accepts its extendLock for any name is not read: the registry source bundled here lets only a name's lock controllers call it. The registry added this contract as lock controller of node 0x725bba39 at block 24,587,610, and isLockController is still true at the block, so extendLock can run.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an order signer with code: renewWithOrder compares only the ECDSA recovery with orderSigner (line 191), and verifyRenewalOrder does the same.
- Ruled out: a failure with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 148), no fixed gas amount.
- Ruled out: a direct path that renews without a signed order: extendLock is called only from renewWithOrder (line 238).
- Ruled out: the buyer's USDC permit at line 214 is the payment token's own signature check, wrapped in try/catch, and the buyer can approve directly; it is not this contract's recovery.
- Ruled out: an unused implementation: not a proxy, no initialize; the constructor set its state and the signer, limits and admin are set at the block. The dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
