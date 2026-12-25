---
id: atomiclockcontract-3111653d-signer-quorum
format: 2
title: "Bridge lock releases tokens on three of six forgeable executor keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys release the locked tokens; the admin can upgrade the lock."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3111653db0e7094b111b8e435df9193b62c2c576"
  name: "AtomicLockContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3111653db0e7094b111b8e435df9193b62c2c576#code
  proxy_of: "0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 121
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the lock to check post-quantum executor signatures on releases."
evidence_level: source
checks:
- id: "ecrecover"
  source: "0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a"
  file: "contracts/Permissions.sol"
  line: 296
  has: "require(signer == ecrecover(digest, v, r, s), \"Invalid signature\");"
  says: "each executor must equal the address ecrecover returns"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "threshold"
  source: "0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a"
  file: "contracts/Permissions.sol"
  line: 261
  has: "require(executors.length >= $._exeThresholdForIndex[exeIndex], \"Does not meet threshold\");"
  says: "at least the threshold of executors must sign"
  for:
  - what
  - evidence-1
- id: "execunlock"
  source: "0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a"
  file: "contracts/lock/AtomicLockContract.sol"
  lines: [135, 144]
  has: "_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);"
  says: "executeUnlock checks the executors' signatures"
  for:
  - what
  - evidence-1
- id: "count3"
  call: "0x3111653db0e7094b111b8e435df9193b62c2c576"
  fn: "exeThresholdForIndex(uint256)(uint256)"
  args: [0]
  is: 3
  says: "the active set's threshold is 3"
  for:
  - what
  - evidence-2
  - justification
- id: "count6"
  call: "0x3111653db0e7094b111b8e435df9193b62c2c576"
  fn: "executorsForIndex(uint256)(address[])"
  args: [0]
  is: ["0x078bb71a6ad43883ece9a4db3d5edcaf789a7ec8", "0x9721bed20447602c8875d96b2c7f6cfe2838b4b1", "0xe8ccbb36816e5f2fb69fbe6fbd46d7e370435d84", "0x82e36ab70c9ee7ef4b0ba1a980e0edd437046a81", "0x419766775e5aa82967eec11e80bcb231ddb9aba1", "0xcebf3dbf1ef3d27168fa9fee8ab14dd5818aa76d"]
  says: "the active set has six executors"
  for:
  - what
  - evidence-2
- id: "onlyset"
  call: "0x3111653db0e7094b111b8e435df9193b62c2c576"
  fn: "exeActiveSinceForIndex(uint256)(uint256)"
  args: [1]
  reverts: true
  says: "no second executor set exists, so set 0 is the active one"
  for:
  - notes
- id: "rotate"
  source: "0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a"
  file: "contracts/Permissions.sol"
  lines: [176, 199]
  has: "$._executorsForIndex.push(newExecutors);"
  says: "updateExecutors installs a new executor set once the current executors sign it"
  for:
  - evidence-3
- id: "setter"
  source: "0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a"
  file: "contracts/Permissions.sol"
  lines: [176, 192]
  has: "_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);"
  says: "updateExecutors installs a new executor set only when the current executors' signatures pass"
  for:
  - evidence-3
- id: "open-submit"
  source: "0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a"
  file: "contracts/lock/AtomicLockContract.sol"
  lines: [135, 135]
  has: "function executeUnlock(bytes32 reqId, bytes32[] memory r, bytes32[] memory yParityAndS, address[] memory executors, uint256 exeIndex) external {"
  says: "executeUnlock does not restrict who submits the signatures"
  for:
  - evidence-1
- id: "lockheld"
  source: "0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a"
  file: "contracts/lock/AtomicLockContract.sol"
  line: 64
  has: "IERC20(tokenAddr).safeTransferFrom(proposer, address(this), amount);"
  says: "users' locked tokens are held by this contract"
  for:
  - what
  - whose
- id: "adm"
  call: "0x3111653db0e7094b111b8e435df9193b62c2c576"
  fn: "getAdmin()(address)"
  says: "the admin that can upgrade the lock"
  is: "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
  for:
  - justification
  - action
  - admin
- id: "proposer0"
  call: "0x3111653db0e7094b111b8e435df9193b62c2c576"
  fn: "proposerOfIndex(uint256)(address)"
  args: [0]
  is: "0x666d6b8a44d226150ca9058beebafe0e3ac065a2"
  says: "the lock's first proposer"
  for:
  - notes
- id: "proposer1"
  call: "0x3111653db0e7094b111b8e435df9193b62c2c576"
  fn: "proposerOfIndex(uint256)(address)"
  args: [1]
  is: "0xb3d29057fbf7cc83f498898fc516bfbdc71a4249"
  says: "the lock's second proposer"
  for:
  - notes
- id: "proposers-end"
  call: "0x3111653db0e7094b111b8e435df9193b62c2c576"
  fn: "proposerOfIndex(uint256)(address)"
  args: [2]
  reverts: true
  says: "there is no third proposer"
  for:
  - notes
- id: "proposer0-key"
  code: "0x666d6b8a44d226150ca9058beebafe0e3ac065a2"
  is: delegation
  says: "the first proposer is a key account with an EIP-7702 delegation"
  for:
  - notes
- id: "proposer1-key"
  code: "0xb3d29057fbf7cc83f498898fc516bfbdc71a4249"
  is: empty
  says: "the second proposer is a key account"
  for:
  - notes
- id: "proposer1-sent"
  nonce: "0xb3d29057fbf7cc83f498898fc516bfbdc71a4249"
  min: 1000
  says: "its key has sent transactions, so its public key is on chain"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa0c-fe38-727a-b2a4-cbbf3fbd287f, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeUnlock needs 3 of 6 ecrecover'd executors (Permissions.sol:261-296) on a proposed request; two key-account proposers; the admin upgrades"
  claims: "eb989f18e67c9b383bd3a2df8eb6e0dd4533e6f44544d81554acedeca2779906"
related:
- atomiclockcontract-3111653d-rotate-signer-before-migrating
---

## What happens

This bridge lock holds tokens users locked for another chain. It releases them when three of its six executors sign with ECDSA, whoever submits the signatures. A quantum attacker who derives three keys can sign releases of the tokens.

## Evidence

- [The lock](https://etherscan.io/address/0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a#code) recovers each executor's signature with ecrecover and needs as many as the threshold.
- The active set has [six executors](https://etherscan.io/address/0x3111653db0e7094b111b8e435df9193b62c2c576) and a threshold of three.
- A [new set](https://etherscan.io/address/0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a#code) takes the current executors' signatures, still ECDSA.

## Reviewer notes

### Mechanism

executeUnlock calls _checkMultiSignatures (Permissions.sol): threshold three of six in set 0, ecrecover per signature. A release must be proposed first, by a listed proposer whose ordinary account key the same attacker derives. _authorizeUpgrade is the admin's. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 92 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a can upgrade: _authorizeUpgrade in AtomicLockContract does not always revert
- Sourcify for 0x3111653db0e7094b111b8e435df9193b62c2c576: verified, name ERC1967Proxy
- Sourcify for 0x1a3be6cd0ac1de19d3358dc6ef00a99eabf62d4a: verified, name AtomicLockContract
- value at block 26,700,000: 0.00 ETH + 2 priced tokens = $121
- Ruled out: a second executor set: none exists.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on executeUnlock at the block: a proposed request, set 0 active with no next set, three distinct executors' signatures; no pause exists. Two proposers, both key accounts. The path is live.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: proposers and guards checked; MEDIUM kept (step 3: the admin's upgrade).
