---
id: atomiclockcontract-3111653d-rotate-signer-before-migrating
format: 2
title: Bridge lock executors must be replaced before moving their accounts to real code
status: confirmed
severity: HIGH
justification: "If the signers' accounts take real code, users' money stays locked unless a new set or an upgrade comes first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3111653db0e7094b111b8e435df9193b62c2c576'
  name: AtomicLockContract
  code: verified
  code_url: https://etherscan.io/address/0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a#code
  proxy_of: '0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 121
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Replace any executor key with updateExecutors before that executor's account moves to real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a'
  file: contracts/Permissions.sol
  line: 296
  has: require(signer == ecrecover(digest, v, r, s), "Invalid signature");
  says: each executor must equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a'
  file: contracts/Permissions.sol
  line: 261
  has: require(executors.length >= $._exeThresholdForIndex[exeIndex], "Does not meet threshold");
  says: at least the threshold of executors must sign
  for:
  - what
- id: execlock
  source: '0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a'
  file: contracts/lock/AtomicLockContract.sol
  lines:
  - 73
  - 82
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: executeLock checks the executors' signatures
  for:
  - what
- id: execunlock
  source: '0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a'
  file: contracts/lock/AtomicLockContract.sol
  lines:
  - 135
  - 144
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: executeUnlock checks the executors' signatures
  for:
  - what
- id: count3
  call: '0x3111653db0e7094b111b8e435df9193b62c2c576'
  fn: exeThresholdForIndex(uint256)(uint256)
  args:
  - 0
  is: 3
  says: the active set's threshold is 3
  for:
  - what
- id: count6
  call: '0x3111653db0e7094b111b8e435df9193b62c2c576'
  fn: executorsForIndex(uint256)(address[])
  args:
  - 0
  is:
  - '0x078bb71a6ad43883ece9a4db3d5edcaf789a7ec8'
  - '0x9721bed20447602c8875d96b2c7f6cfe2838b4b1'
  - '0xe8ccbb36816e5f2fb69fbe6fbd46d7e370435d84'
  - '0x82e36ab70c9ee7ef4b0ba1a980e0edd437046a81'
  - '0x419766775e5aa82967eec11e80bcb231ddb9aba1'
  - '0xcebf3dbf1ef3d27168fa9fee8ab14dd5818aa76d'
  says: the active set has six executors
  for:
  - what
- id: onlyset
  call: '0x3111653db0e7094b111b8e435df9193b62c2c576'
  fn: exeActiveSinceForIndex(uint256)(uint256)
  args:
  - 1
  reverts: true
  says: no second executor set exists, so set 0 is the active one
  for:
  - notes
- id: rotate
  source: '0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a'
  file: contracts/Permissions.sol
  lines:
  - 176
  - 199
  has: $._executorsForIndex.push(newExecutors);
  says: updateExecutors installs a new executor set once the current executors sign it
  for:
  - action
  - justification
  - what
- id: delay
  source: '0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a'
  file: contracts/Permissions.sol
  lines:
  - 183
  - 184
  has: 5 days
  says: a new set takes effect between 1.5 and 5 days after the update
  for:
  - what
- id: setter
  source: '0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a'
  file: contracts/Permissions.sol
  lines:
  - 176
  - 192
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: updateExecutors installs a new executor set only when the current executors' signatures pass
  for:
  - notes
- id: open-submit
  source: '0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a'
  file: contracts/lock/AtomicLockContract.sol
  lines:
  - 135
  - 135
  has: function executeUnlock(bytes32 reqId, bytes32[] memory r, bytes32[] memory yParityAndS, address[] memory executors, uint256 exeIndex) external {
  says: executeUnlock has no caller check
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: lockheld
  source: '0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a'
  file: contracts/lock/AtomicLockContract.sol
  line: 64
  has: IERC20(tokenAddr).safeTransferFrom(proposer, address(this), amount);
  says: users' locked tokens are held by this contract
  for:
  - whose
- id: upgrade-admin
  source: '0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a'
  file: contracts/lock/AtomicLockContract.sol
  line: 26
  has: function _authorizeUpgrade(address newImplementation) internal override onlyAdmin {}
  says: the admin can upgrade the code by a direct call
  for:
  - justification
  - what
  - notes
- id: admin-now
  call: '0x3111653db0e7094b111b8e435df9193b62c2c576'
  fn: getAdmin()(address)
  is: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  says: the admin at the block
  for:
  - justification
  - what
  - notes
- id: admin-live
  nonce: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  min: 237
  says: the admin has sent 237 transactions, so its key is in use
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3111653d-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: executeLock (lines 73-82) and executeUnlock (lines 135-144) of AtomicLockContract call _checkMultiSignatures
    in Permissions. It requires at least the threshold of distinct executors from the active set (line 261) and,
    for each, __checkSignature requires signer == ecrecover(digest, v, r, s) (line 296). updateExecutors (lines
    176-208) installs a new set and threshold when the current threshold of executors signs it, effective 1.5 to
    5 days later. The admin can also upgrade the code (_authorizeUpgrade is onlyAdmin). INFORMATIONAL PQ-17 (was
    LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines confirm ecrecover-only checks for a 3-of-6 executor set, all six are codeless EOAs at the block, and updateExecutors lets the executors rotate; INFORMATIONAL PQ-17 migration notice fits the rules."
  claims: "b35e8c3e5f85f67045ca20e1ebcc05a5931689d031455f115bef1d30bed9578b"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: open executeUnlock (AtomicLockContract.sol:135), a 3-of-6 set that only executor-signed updateExecutors or an upgrade (line 26) replaces; tokens are held at line 64 and leave via executeUnlock"
  claims: "a0c73f4b24a2a174624a606c0e9624b9345a29291c0e356d9d851e403e61eaba"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeUnlock is open (AtomicLockContract.sol:135), updateExecutors needs the set's own signatures (Permissions.sol:192), upgrade is onlyAdmin (:26); executed locks leave only via executeUnlock"
  claims: "1b339e754c3dfbd817957c52aca835278ee70a180df423205688cb4fe8c1bb62"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; the live admin's upgrade, or a new signer set signed in time, prevents it. The checks were re-read at the card's block."
  claims: "6e2fe58099b2510fb1cd153c47dca3837ece5784551fb7ca275994f0bb31c6f0"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users' tokens lock; 3 of 6 executors can install a new set before migrating; checks re-ran at the block."
  claims: "6e2fe58099b2510fb1cd153c47dca3837ece5784551fb7ca275994f0bb31c6f0"
- who: "skylenet:T-01a2ae8f-308b-7764-ae7c-b03047272fe1, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users' tokens lock if signers migrate; 3 of 6 executors can install a new set and the live admin can upgrade; checks re-ran at the block."
  claims: "381417e5a20302fce93ff79b756f49c624e17f5c6fcb9cd69aa813eeca0e9933"
related: []
---

## What happens

This bridge lock completes locks and unlocks when 3 of its 6 executors sign; anyone sends executeUnlock. An executor account with real code cannot vouch there, as its code does not run in that call. Only executor signatures or an upgrade replace the set, so unlocks stop. EIP-7702 still works.

## Evidence

- [__checkSignature](https://etherscan.io/address/0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a#code) requires each listed executor to equal the ecrecover result, with no ERC-1271 path.

## Reviewer notes

### Mechanism

executeLock (lines 73-82) and executeUnlock (lines 135-144) of AtomicLockContract call _checkMultiSignatures in Permissions. It requires at least the threshold of distinct executors from the active set (line 261) and, for each, __checkSignature requires signer == ecrecover(digest, v, r, s) (line 296). updateExecutors (lines 176-208) installs a new set and threshold when the current threshold of executors signs it, effective 1.5 to 5 days later. The admin can also upgrade the code (_authorizeUpgrade is onlyAdmin). At the block the active set is index 0: six executors, threshold 3. Amended text: executeUnlock takes any caller (open-submit); the executor's code never runs there to vouch, and only executor-signed updateExecutors (setter) or an admin upgrade replaces the set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for executors with code: __checkSignature compares only with ecrecover (line 296).
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover call forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; the live admin's upgrade, or a new signer set signed in time, prevents it.
- 2026-12-25: #5326: a check added for the admin's upgrade and one for the admin's address, after the DeepSeek reader's note.
