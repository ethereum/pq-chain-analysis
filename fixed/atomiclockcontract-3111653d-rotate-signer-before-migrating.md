---
id: atomiclockcontract-3111653d-rotate-signer-before-migrating
format: 2
title: Bridge lock executors must be replaced before moving their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an executor moves its account to real code; the executors can replace their own set
  first.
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
  basis: held
activity: {}
impact: liveness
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
related: []
---

## What happens

This bridge lock completes locks and unlocks only when 3 of its 6 executors sign with ECDSA. An executor whose account moves to real code can no longer sign; an EIP-7702 delegation keeps working. The executors can replace their set with a signed update that takes effect 1.5 to 5 days later.

## Evidence

- [__checkSignature](https://etherscan.io/address/0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a#code) requires each listed executor to equal the ecrecover result, with no ERC-1271 path.

## Reviewer notes

### Mechanism

executeLock (lines 73-82) and executeUnlock (lines 135-144) of AtomicLockContract call _checkMultiSignatures in Permissions. It requires at least the threshold of distinct executors from the active set (line 261) and, for each, __checkSignature requires signer == ecrecover(digest, v, r, s) (line 296). updateExecutors (lines 176-208) installs a new set and threshold when the current threshold of executors signs it, effective 1.5 to 5 days later. The admin can also upgrade the code (_authorizeUpgrade is onlyAdmin). At the block the active set is index 0: six executors, threshold 3, all EOAs; the admin is an EOA that has sent 237 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for executors with code: __checkSignature compares only with ecrecover (line 296).
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover call forwards all gas.
- Ruled out: an unset key: getActiveExecutors returns six non-zero executors at the block, none with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
