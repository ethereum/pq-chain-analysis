---
id: wallet-9c389cda-rotate-signer-before-migrating
format: 2
title: Replace the wallet owner before the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can set a new owner with changeOwner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  name: Wallet
  code: verified
  code_url: https://etherscan.io/address/0x9c389cda6e651b3d10c4fda48af4badc903989b7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x32897b1bf1d5e930e80a2adfaaa600c8d592e07c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call changeOwner to set a new owner before moving the current owner's account to real code.
evidence_level: source
checks:
- id: wallet-code
  code: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  is: contract
  bytes: 6479
  says: this address is a 6,479-byte contract, not an EIP-7702 delegation
  for:
  - notes
- id: iaccount
  source: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  file: Wallet.sol
  line: 2626
  has: contract Wallet is IAccount, ReentrancyGuard {
  says: the contract is an ERC-4337 account implementing IAccount
  for:
  - what
- id: iaccount-import
  source: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  file: Wallet.sol
  line: 765
  has: // File @account-abstraction/contracts/interfaces/IAccount.sol@v0.6.0
  says: the verified source includes the ERC-4337 v0.6 IAccount interface
  for:
  - what
- id: owner
  call: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  fn: owner()(address)
  is: '0x32897b1bf1d5e930e80a2adfaaa600c8d592e07c'
  says: the stored owner at the block is 0x32897b1bf1d5e930e80a2adfaaa600c8d592e07c
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0x32897b1bf1d5e930e80a2adfaaa600c8d592e07c'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x32897b1bf1d5e930e80a2adfaaa600c8d592e07c'
  is: 83
  says: the owner is a live key that has sent 83 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: entrypoint
  call: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the wallet stores the EntryPoint address 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789
  for:
  - evidence-3
  - what
- id: entrypoint-code
  code: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: contract
  says: the stored EntryPoint address holds contract code
  for:
  - notes
- id: gate
  source: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  file: Wallet.sol
  line: 2671
  has: require(msg.sender == entryPoint, "Only EntryPoint can call");
  says: validateUserOp accepts calls only from the stored EntryPoint
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  file: Wallet.sol
  line: 2672
  has: address recovered = ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), userOp.signature);
  says: validateUserOp recovers the user operation signature with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  file: Wallet.sol
  line: 2673
  has: 'return owner == recovered ? 0 : 1;'
  says: the recovered address must equal the stored owner for validation to return 0
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  file: Wallet.sol
  lines:
  - 2323
  - 2324
  has: 'address signer = ecrecover(hash, v, r, s); require(signer != address(0), "ECDSA: invalid signature");'
  says: the ECDSA library reverts when ecrecover returns no address
  for:
  - justification
  - what
- id: ecrecover-line
  source: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  file: Wallet.sol
  line: 2323
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover builtin directly, with no gas argument or capped call
  for:
  - notes
- id: exec-gate
  source: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  file: Wallet.sol
  lines:
  - 2716
  - 2717
  has: function execute(address to, uint256 value, bytes calldata data) external nonReentrant { require(msg.sender
    == entryPoint, "Not authorized");
  says: execute requires the caller to be the stored EntryPoint
  for:
  - evidence-3
  - what
- id: transfer-gate
  source: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  file: Wallet.sol
  lines:
  - 2689
  - 2690
  has: function transferToken(address recipient, uint256 amount) external nonReentrant { require(msg.sender == entryPoint,
    "Not authorized");
  says: transferToken requires the caller to be the stored EntryPoint
  for:
  - evidence-3
  - what
- id: approve-gate
  source: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  file: Wallet.sol
  lines:
  - 2676
  - 2677
  has: function approveToken(address spender, uint256 amount) external nonReentrant { require(msg.sender == entryPoint,
    "Not authorized");
  says: approveToken requires the caller to be the stored EntryPoint
  for:
  - notes
- id: lockup-gate
  source: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  file: Wallet.sol
  lines:
  - 2700
  - 2701
  has: function transferToLockUp(address lockupContract) external nonReentrant { require(msg.sender == entryPoint,
    "Not authorized");
  says: transferToLockUp requires the caller to be the stored EntryPoint
  for:
  - notes
- id: batch-gate
  source: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  file: Wallet.sol
  lines:
  - 2726
  - 2731
  has: require(msg.sender == entryPoint, "Not authorized");
  says: executeBatch requires the caller to be the stored EntryPoint
  for:
  - notes
- id: change-owner
  source: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  file: Wallet.sol
  lines:
  - 2642
  - 2645
  has: function changeOwner(address newOwner) external { require(msg.sender == owner, "Not authorized"); require(newOwner
    != address(0), "Invalid address"); owner = newOwner;
  says: changeOwner lets the current owner set a new owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: change-owner-ok
  call: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  fn: changeOwner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x32897b1bf1d5e930e80a2adfaaa600c8d592e07c'
  is: 0x
  reverts: false
  says: a direct call from the owner to changeOwner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: change-owner-guard
  call: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  fn: changeOwner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Not authorized
  says: another account calling changeOwner reverts Not authorized
  for:
  - notes
- id: update-ep
  source: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  file: Wallet.sol
  lines:
  - 2648
  - 2649
  has: function updateEntryPoint(address newEntryPoint) external { require(msg.sender == owner, "Not authorized");
  says: updateEntryPoint lets the owner replace the stored EntryPoint
  for:
  - notes
- id: no-1271
  bytecode: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - notes
- id: created
  tx: '0xf20276e593132217b3b76401f718e6ce2f4583fa6fb00c48fa59db82055bb345'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a transaction to the EntryPoint in block 21,893,442 succeeded
  for:
  - notes
- id: executed
  logs: '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  topic: '0xcaf938de11c367272220bfd1d2baa99ca46665e7bc4d85f00adb51b90fe1fa9f'
  from: 21893442
  to: 21893442
  count: 1
  says: the wallet emitted Executed in block 21,893,442
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9c389cda6e651b3d10c4fda48af4badc903989b7'
  is: 0
  says: the wallet holds no ETH at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return nothing for an account with real code
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9c389cda-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wallet 0x9c389cda is an ERC-4337 account: validateUserOp (Wallet.sol 2666-2674) requires caller ==
    entryPoint (0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789), recovers the eth-signed userOpHash with ECDSA.recover
    (2672) and returns 0 only when recovered == owner (2673); approveToken, transferToken, transferToLockUp, execute
    and executeBatch require the stored EntryPoint; changeOwner (2642-2646) is owner-only and simulated from the
    owner succeeds; owner() 0x32897b1bf1d5e930e80a2adfaaa600c8d592e07c holds no code, nonce 83. ECDSA library reverts
    on empty ecrecover (2323-2324); no ERC-1271 selector; no fixed gas; wallet emitted Executed in block 21,893,442.
    PQ-17 migration notice INFORMATIONAL fits. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: Wallet.sol (contract Wallet, line 2626) is an ERC-4337 account; validateUserOp (2666-2674) requires caller == entryPoint (2671, entryPoint 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789), recovers the eth-signed userOpHash with OpenZeppelin ECDSA.recover (2672) and returns 0 only when recovered == owner (2673); approveToken, transferToken, transferToLockUp, execute and executeBatch require the stored EntryPoint; changeOwner (2642-2646) and updateEntryPoint are owner-only; changeOwner simulated from the owner succeeds. owner() 0x32897b1bf1d5e930e80a2adfaaa600c8d592e07c holds no code and has nonce 83. ECDSA library reverts on empty ecrecover (2323-2324); no ERC-1271 selector; no fixed gas; wallet emitted Executed in block 21,893,442 (tx 0xf20276e5... to the EntryPoint succeeded). PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "79793ff7d54615f657b1a881fb090f567084c791b7074ccc5ebff788b23c7eb6"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "7ed8103c9f469f1eedcc1047a626d4c27b530bb34efae475babf45d8c49f65ac"
related: []
---

## What happens

This ERC-4337 wallet runs calls and token transfers from its stored EntryPoint after an ECDSA recovery equals the owner. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches. It can also call changeOwner directly.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x9c389cda6e651b3d10c4fda48af4badc903989b7#code) recovers the user operation signature with ECDSA and accepts it only when it equals the stored owner.
- [changeOwner](https://etherscan.io/address/0x9c389cda6e651b3d10c4fda48af4badc903989b7#code) lets the current owner set a new owner; the owner is an account without code that has sent transactions.
- [execute](https://etherscan.io/address/0x9c389cda6e651b3d10c4fda48af4badc903989b7#code) and transferToken accept calls only from the stored EntryPoint.

## Reviewer notes

### Mechanism

Wallet.sol (contract Wallet, line 2626) is an ERC-4337 account. validateUserOp (lines 2666-2674) requires the caller to be the stored EntryPoint (line 2671), recovers the eth-signed userOpHash with OpenZeppelin ECDSA.recover (line 2672) and returns 0 only when the recovered address equals the stored owner (line 2673). approveToken (2676), transferToken (2689), transferToLockUp (2700), execute (2716) and executeBatch (2726) all require the caller to be the stored EntryPoint. changeOwner (2642-2646) and updateEntryPoint (2648-2655) require the caller to be the owner. The ECDSA library reverts when ecrecover returns no address (lines 2323-2324). Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts and no user operation validates until the owner key is replaced; an EIP-7702 delegation still recovers. At the block owner() is 0x32897b1bf1d5e930e80a2adfaaa600c8d592e07c, an account without code with nonce 83, and entryPoint() is 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789, the EntryPoint contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an owner with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and validateUserOp only recovers with ECDSA and compares with owner (lines 2671-2673).
- Ruled out: A direct call by the owner for the same acts: execute, executeBatch, approveToken, transferToken and transferToLockUp all require msg.sender == entryPoint (lines 2677, 2690, 2701, 2717, 2731); the owner's direct calls only replace the owner (changeOwner) or the EntryPoint (updateEntryPoint).
- Ruled out: A closed or dormant signed path: the code has no pause; owner() is 0x32897b1bf1d5e930e80a2adfaaa600c8d592e07c, an account without code with nonce 83, and entryPoint() is the EntryPoint contract 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789, so the signed path can be used today.
- Ruled out: A break with nobody migrating: the source calls the ecrecover builtin directly (line 2323) with no gas cap, so no gas amount is fixed in the code; the dossier lists no replay for this address.
- Ruled out: This address is a wallet instance, not an implementation: it is a 6,479-byte contract whose constructor set owner and entryPoint (both non-zero), and it emitted Executed in block 21,893,442, the block of the successful transaction 0xf20276e593132217b3b76401f718e6ce2f4583fa6fb00c48fa59db82055bb345 to the EntryPoint. It holds no ETH at the block.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
