---
id: tunnelcontract-0d9fa5e2-rotate-signer-before-migrating
format: 2
title: Bridge unlocks stop if its executors move their accounts to real code
status: confirmed
severity: HIGH
justification: "If the signers' accounts take real code, users' money stays locked unless a new set or an upgrade comes first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e'
  name: TunnelContract
  code: verified
  code_url: https://etherscan.io/address/0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554#code
  proxy_of: '0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554'
  copies: 2
  family: 2a3ce669a625094698e8c018cff67878
  upgradeable: 'yes'
value:
  usd: 40
  whose: users
  basis: held
activity:
  txs_90d: 48
impact: funds-locked
unfixed: third-party
action: Replace any executor key with updateExecutors, signed by three current executors, before moving that executor's
  account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554'
  file: contracts/utils/SigVerifier.sol
  line: 19
  has: require(signer == ecrecover(digest, v, r, s), "Invalid signature");
  says: each executor signature is recovered with ecrecover and must equal the named executor
  for:
  - evidence-1
  - justification
  - what
- id: members
  source: '0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554'
  file: contracts/utils/Permissions.sol
  line: 279
  has: require(isExecutor, "Non-executor");
  says: each named signer must be in the executor set of the given index
  for:
  - evidence-1
  - what
- id: threshold-code
  source: '0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554'
  file: contracts/utils/Permissions.sol
  line: 254
  has: require(executors.length >= $._exeThresholdForIndex[exeIndex], "Does not meet threshold");
  says: at least the threshold of executors must sign
  for:
  - evidence-1
- id: unlock
  source: '0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554'
  file: contracts/Tunnel/LockContract.sol
  line: 164
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: executeUnlock checks the executors' signatures before releasing tokens
  for:
  - what
- id: lock
  source: '0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554'
  file: contracts/Tunnel/LockContract.sol
  line: 99
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: executeLock checks the executors' signatures before confirming a deposit
  for:
  - what
- id: rotate
  source: '0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554'
  file: contracts/utils/Permissions.sol
  lines:
  - 182
  - 200
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: updateExecutors installs a new executor set signed by the current executors
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set
  call: '0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e'
  fn: executorsForIndex(uint256)(address[])
  args:
  - 0
  is:
  - '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  - '0x9e498dd03c5e984c105e83221aa911dec4844db5'
  - '0x294d04731908d5d1c3fdd0b1d752905472e667bb'
  - '0xcb7762b41379cca8c5cc3213f3ef9d000afbe3ae'
  says: the executor set of index 0 has four executors
  for:
  - justification
  - what
- id: threshold
  call: '0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e'
  fn: exeThresholdForIndex(uint256)(uint256)
  args:
  - 0
  is: 3
  says: the set of index 0 needs three signatures
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-next
  call: '0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e'
  fn: exeActiveSinceForIndex(uint256)(uint256)
  args:
  - 1
  reverts: true
  says: no later executor set exists, so set 0 is the active one
  for:
  - what
- id: e1
  code: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  is: empty
  says: executor 1 is an account without code
  for:
  - justification
- id: e2
  code: '0x9e498dd03c5e984c105e83221aa911dec4844db5'
  is: empty
  says: executor 2 is an account without code
  for:
  - justification
- id: e3
  code: '0x294d04731908d5d1c3fdd0b1d752905472e667bb'
  is: empty
  says: executor 3 is an account without code
  for:
  - justification
- id: e4
  code: '0xcb7762b41379cca8c5cc3213f3ef9d000afbe3ae'
  is: empty
  says: executor 4 is an account without code
  for:
  - justification
- id: admin
  call: '0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e'
  fn: getAdmin()(address)
  is: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  says: the admin is also executor 1
  for:
  - notes
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e'
  is: 20000000
  says: the bridge holds 20 USDC
  for:
  - whose
- id: usdc-locked
  call: '0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e'
  fn: lockedBalanceOf(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 20000000
  says: all 20 USDC are locked deposits of users
  for:
  - whose
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e'
  is: 20000000
  says: the bridge holds 20 USDT
  for:
  - whose
- id: usdt-locked
  call: '0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e'
  fn: lockedBalanceOf(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 20000000
  says: all 20 USDT are locked deposits of users
  for:
  - whose
- id: setter
  source: '0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554'
  file: 'contracts/utils/Permissions.sol'
  lines: [182, 200]
  has: '_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);'
  says: 'updateExecutors installs a new set only with the current executors'' threshold signatures'
  for:
  - notes
- id: open-submit
  source: '0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554'
  file: 'contracts/Tunnel/LockContract.sol'
  lines: [158, 158]
  has: 'function executeUnlock(bytes32 reqId, bytes32[] memory r, bytes32[] memory yParityAndS, address[] memory executors, uint256 exeIndex) external {'
  says: 'executeUnlock has no caller check'
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: upgrade-admin
  source: '0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554'
  file: contracts/Tunnel/TunnelContract.sol
  line: 29
  has: function upgradeTunnel(uint64 version) public onlyProxy onlyAdmin {
  says: the admin can upgrade the code by a direct call
  for:
  - justification
  - what
  - notes
- id: admin-live
  nonce: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  min: 882
  says: the admin has sent 882 transactions, so its key is in use
  for:
  - justification
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d9fa5e2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Taker EVM Bridge tunnel (a proxy): unlocks and confirmations need ecrecover signatures from 3
    of its 4 executors, so they stop if two move to real code before updateExecutors replaces them. A migration
    notice (PQ-17), re-rated from the old LOW to INFORMATIONAL. The 20 USDC and 20 USDT held equal lockedBalanceOf
    (users'' deposits). The refuter agreed. Another tunnel of the same hub, 0x0ac8238970ba348f8f2c8b5e6632c3e57889c8a5
    (MemeCore Bridge, a different implementation), is listed on the task.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeLock/executeUnlock/updateExecutors need 3 of 4 set-0 executors via ecrecover (SigVerifier.sol:19, Permissions.sol:254); all four have no code; updateExecutors rotates"
  claims: "58cf0e5c91e90b1cd4d95cb08f70c46cd9f0e74af5ba0691246ce64789370981"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeUnlock (LockContract.sol:158) takes any caller and needs 3 of 4 executors; only updateExecutors signed by them or an admin upgrade replaces the set; 20 USDC and 20 USDT are locked deposits"
  claims: "51da14c287ada1bf5e86499f67189b79b5400a857a52b7fea92c16f877f23307"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; the live admin's upgrade, or a new signer set signed in time, prevents it. The checks were re-read at the card's block."
  claims: "4c1b04af77a69ee8403406ad692f50b5f0dc0ed720ae6adc7c55355448d93f28"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users' USDC and USDT lock; 3 of 4 executors can install a new set before migrating; checks re-ran at the block."
  claims: "4c1b04af77a69ee8403406ad692f50b5f0dc0ed720ae6adc7c55355448d93f28"
- who: "skylenet:T-01a2ae8f-308b-7764-ae7c-b03047272fe1, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users' USDC and USDT lock if signers migrate; 3 of 4 executors can install a new set and the live admin can upgrade; checks re-ran at the block."
  claims: "bc3b0b92f716f588e884ca7dd1d0526a7f8c1c5328ef69b638a525efc3ed271a"
related: []
---

## What happens

This bridge releases locked tokens only with ECDSA signatures from 3 of its 4 executors; anyone submits them. An executor whose account takes real code cannot vouch, as its code does not run there; only the executors' signatures or an upgrade replace the set, so if two move, users' unlocks stop.

## Evidence

- The [verified source](https://etherscan.io/address/0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554#code) recovers each executor signature with ecrecover and needs as many signers as the threshold.
- [updateExecutors](https://etherscan.io/address/0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554#code) installs a new executor set signed by the current one.

## Reviewer notes

### Mechanism

The proxy runs TunnelContract (lock mode). executeLock and executeUnlock (LockContract.sol) call _checkMultiSignatures, which requires at least exeThresholdForIndex[exeIndex] distinct executors of the active set and checks each one with __checkSignature: ecrecover of the digest must equal the named executor (SigVerifier.sol line 19). Solidity's ecrecover forwards all gas, so no gas amount is fixed. updateExecutors (Permissions.sol line 182) installs a new set after 1.5 to 5 days, signed by the current set through the same check. The admin cannot replace executors; it acts by direct call (upgradeTunnel, addToken, transferAdmin). Set 0 is active: four executors, threshold 3, no later set. One executor migrating leaves three, enough to rotate; two leave unlocks and updates stuck until an admin upgrade. Amended text: executeUnlock takes any caller (open-submit); the executor's code never runs there to vouch, and only updateExecutors (setter) or an admin upgrade replaces the set.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for executors with code: __checkSignature only compares ecrecover's result (SigVerifier.sol lines 13-20).
- Ruled out: a direct path that releases locked tokens without executor signatures: executeUnlock needs them; cancelLock only refunds a pending lock to its proposer after 72 hours, and cancelUnlock only restores the locked balance.
- Ruled out: executors already with code: all four are accounts without code at the block.
- Ruled out: a fixed gas amount or a failing replay: the recovery uses Solidity's ecrecover, and the dossier lists no replay.
- Ruled out: the admin 0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c is also an executor; admin acts are direct calls, unaffected, and transferAdmin can replace it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; the live admin's upgrade, or a new signer set signed in time, prevents it.
- 2026-12-25: #5326: a check added for the admin's upgrade and one for the admin's address, after the DeepSeek reader's note.
