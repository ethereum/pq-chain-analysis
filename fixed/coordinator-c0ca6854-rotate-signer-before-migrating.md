---
id: coordinator-c0ca6854-rotate-signer-before-migrating
format: 2
title: Coordinator's executor and publisher must rotate keys before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signing key moves to real code; the owner Safe can add a new key and remove the old
  one first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  name: Coordinator
  code: verified
  code_url: https://etherscan.io/address/0xc0ca685456363ed2d7521dfc47e0be165a99eb44#code
  copies: 16
  family: f9e9ca2770c1059502755ce146af9aa2
  upgradeable: 'no'
  admin: '0x6454cf0127a153295435160768c85225cd19bf15'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Add a new executor or publisher with addExecutor or addPublisher, and remove the old one, before moving
  its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 1567
  has: address recoveredAddress = digest.recover(_signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 1568
  - 1571
  has: if (!isExecutor && !isPublisher) {
  says: the recovered address must be a stored executor or publisher, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: ozver
  source: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: last updated v4.9.0
  says: the recovery library is OpenZeppelin ECDSA 4.9.0, plain ecrecover with no ERC-1271
  for:
  - what
- id: withdraw
  source: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 1000
  has: _verifySignature(_collateralProxy, messageHash, _executorPublisherSalt, _executorPublisherSignature);
  says: withdrawAsset checks the executor or publisher signature
  for:
  - what
  - whose
- id: withdraw-transfer
  source: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 1015
  has: _transferCollateralCommon(_collateralProxy, _asset, _recipient, _amountNative, 0, _directTransfer);
  says: withdrawAsset then moves the asset from the user's collateral contract to the recipient
  for:
  - whose
- id: pay
  source: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 1199
  has: _verifySignature(_collateralProxy, messageHash, _salt, _signature);
  says: payments out of a collateral contract check the same signature
  for:
  - what
- id: addexec
  source: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 467
  has: function addExecutor(address _executor) external onlyOwner {
  says: the owner can add an executor
  for:
  - action
  - evidence-3
  - justification
- id: rmexec
  source: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 489
  - 493
  has: function removeExecutor(address _executor) external onlyOwner {
  says: the owner can remove an executor, but not the last one
  for:
  - action
  - evidence-3
- id: addpub
  source: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 421
  has: function addPublisher(address _publisher) external onlyOwner {
  says: the owner can add a publisher
  for:
  - action
  - evidence-3
  - justification
- id: rmpub
  source: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 442
  - 446
  has: function removePublisher(address _publisher) external onlyOwner {
  says: the owner can remove a publisher, but not the last one
  for:
  - action
  - evidence-3
- id: owner
  call: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  fn: owner()(address)
  is: '0x6454cf0127a153295435160768c85225cd19bf15'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
- id: safe-threshold
  call: '0x6454cf0127a153295435160768c85225cd19bf15'
  fn: getThreshold()(uint256)
  is: 4
  says: the owner is a Safe that needs four signatures
  for:
  - evidence-3
- id: safe-version
  call: '0x6454cf0127a153295435160768c85225cd19bf15'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - evidence-3
- id: exec-count
  storage: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the executors array holds one key
  for:
  - notes
- id: pub-count
  storage: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the publishers array holds one key
  for:
  - notes
- id: exec0
  call: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  fn: executors(uint256)(address)
  args:
  - 0
  is: '0xb92949bdf09f4193599ae7700211751ab5f74acd'
  says: the stored executor
  for:
  - notes
- id: pub0
  call: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  fn: publishers(uint256)(address)
  args:
  - 0
  is: '0xcbd8eae56e5d51c82e9b901ff535906077c5ab32'
  says: the stored publisher
  for:
  - notes
- id: exec-code
  code: '0xb92949bdf09f4193599ae7700211751ab5f74acd'
  is: empty
  says: the executor account has no code at the block
  for:
  - notes
- id: pub-code
  code: '0xcbd8eae56e5d51c82e9b901ff535906077c5ab32'
  is: empty
  says: the publisher account has no code at the block
  for:
  - notes
- id: exec-nonce
  nonce: '0xb92949bdf09f4193599ae7700211751ab5f74acd'
  is: 15399
  says: the executor key is in use, a nonce of 15399
  for:
  - notes
- id: pub-nonce
  nonce: '0xcbd8eae56e5d51c82e9b901ff535906077c5ab32'
  is: 761
  says: the publisher key is in use, a nonce of 761
  for:
  - notes
- id: withdraw-tx
  tx: '0xd0b19b370699689aa014a6f83d0e8b725490f750d8de33c3ec725b5bc56d9f06'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: an ERC-4337 bundle whose user operation calls withdrawAsset on this coordinator succeeded
  for:
  - evidence-2
- id: withdraw-log
  logs: '0xc0ca685456363ed2d7521dfc47e0be165a99eb44'
  topic: '0x342e7ff505a8a0364cd0dc2ff195c315e43bce86b204846ecd36913e117b109e'
  from: 25797019
  to: 25797019
  has: a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000093cd9c78227c498addd5925975deea9866c9b6040000000000000000000000000000000000000000000000000000000ba41cef80
  says: the coordinator emitted Withdrawal of 50,000 USDC (50,000,000,000 units) to 0x93cd9c78227c498addd5925975deea9866c9b604
  for:
  - evidence-2
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c0ca6854, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Coordinator: executor and publisher signatures OZ 4.9 ECDSA only, owner Safe can add and remove
    keys; PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Coordinator: executor and publisher signatures OZ 4.9 ECDSA only, owner Safe can add and remove keys; PQ-17 INFORMATIONAL. Refuter agreed."
  claims: "362f67d90bef4efe7b1d12b16d3eb9413d48d86e4884a669da38776412e0024f"
related: []
---

## What happens

This coordinator lets users withdraw from or pay out of their collateral contracts when its stored executor or publisher signs with ECDSA. A key whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xc0ca685456363ed2d7521dfc47e0be165a99eb44#code) recovers the signature with ECDSA and reverts unless it comes from a stored executor or publisher.
- [A user withdrawal](https://etherscan.io/tx/0xd0b19b370699689aa014a6f83d0e8b725490f750d8de33c3ec725b5bc56d9f06) of 50,000 USDC from a collateral contract went through this coordinator's withdrawAsset.
- The [owner](https://etherscan.io/address/0x6454cf0127a153295435160768c85225cd19bf15), a Safe with a threshold of four, can add and remove executors and publishers.

## Reviewer notes

### Mechanism

withdrawAsset (line 978) and makePaymentFromCollateral / makePaymentFromCollateralForStatement (via _makePaymentFromCollateral, line 1199) call _verifySignature (lines 1545-1576). It builds an EIP-712 digest, recovers it with OpenZeppelin ECDSA 4.9.0 (line 1567), and reverts with InvalidSignature unless the recovered address is in the stored executors or publishers arrays (lines 1568-1571). On success withdrawAsset also asks the collateral contract to verify its admins' signatures and then moves the asset from the collateral to the recipient (line 1015); the payments move it to the treasury. At the block the arrays hold one executor (0xb92949bdf09f4193599ae7700211751ab5f74acd, no code, a nonce of 15399) and one publisher (0xcbd8eae56e5d51c82e9b901ff535906077c5ab32, no code, a nonce of 761). The owner, a Safe 1.4.1 with threshold 4, can add keys (addExecutor line 467, addPublisher line 421) and remove them (lines 489, 442); removal refuses the last key, so a rotation adds the new key before removing the old. Nothing pauses the contract; expiresAt is an argument of each call. The signed path is live: a 4337 bundle at block 25797019 called withdrawAsset and the coordinator emitted Withdrawal for 50,000 USDC.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: An ERC-1271 or code-first path for a signer with code: the contract uses only OpenZeppelin ECDSA 4.9.0 recover (ECDSA.sol line 2, Coordinator line 1567), which never asks the signer's code; no SignatureChecker is imported.
- Ruled out: A direct call by the key holder doing the same act: no executor- or publisher-only function sends collateral to a user's recipient; liquidateAsset (onlyExecutor) only moves collateral to the treasury against a published statement, so this is not a signed shortcut beside a direct path.
- Ruled out: A signature another party already acted on and that is rechecked later: each signature is checked in the same call that uses it, with a per-collateral nonce, so this is not a rated rechecked-signature finding.
- Ruled out: Breaks by itself: no replay of this address's own transactions is in the study's record; the family's replays (0x32eb97ea..., 0xb1ab0c07...) run on another copy, 0x2a6070558151d47410ce9e72f8a3483946e5cf35, whose code hash differs (0x1900413f...), and fail there on the sender's gas limit under EIP-8151 alone; that is a separate question for that copy, not this address. The recovery here forwards all gas through Solidity's ecrecover, with no fixed gas amount.
- Ruled out: Unused implementation: this address is not a proxy and holds its own state (one executor, one publisher, an owner) and emitted Withdrawal in a real transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
