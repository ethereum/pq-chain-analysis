---
id: atomiclockcontract-1b5668ca-rotate-signer-before-migrating
format: 2
title: Bridge lock stops releasing tokens if its executor moves to real code
status: confirmed
severity: HIGH
justification: "If the signers' accounts take real code, users' money stays locked unless a new set or an upgrade comes first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b5668ca8edfc8af5dcb9de014b4b08ed5d0615f'
  name: AtomicLockContract
  label: 'deployed by Merlin Chain: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e#code
  proxy_of: '0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e'
  copies: 3
  family: 92213bc2823056ec92958e1a235a1bc4
  upgradeable: 'yes'
value:
  usd: 2300
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Replace the executor key with updateExecutors before moving that executor's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e'
  file: contracts/Permissions.sol
  line: 296
  has: require(signer == ecrecover(digest, v, r, s), "Invalid signature");
  says: each executor must equal the address recovered with ECDSA from its signature
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e'
  file: contracts/Permissions.sol
  line: 286
  has: require(isExecutor, "Non-executor");
  says: every signer must be in the stored executor set
  for:
  - evidence-1
  - what
- id: threshold
  source: '0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e'
  file: contracts/Permissions.sol
  line: 261
  has: require(executors.length >= $._exeThresholdForIndex[exeIndex], "Does not meet threshold");
  says: the number of signing executors must reach the stored threshold
  for:
  - what
- id: unlock
  source: '0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e'
  file: contracts/lock/AtomicLockContract.sol
  lines:
  - 135
  - 157
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: executeUnlock checks the executors' signatures before it pays the recipient
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e'
  file: contracts/Permissions.sol
  lines:
  - 176
  - 192
  has: function updateExecutors(
  says: updateExecutors installs a new executor set approved by the current executors' signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e'
  file: contracts/lock/AtomicLockContract.sol
  line: 26
  has: function _authorizeUpgrade(address newImplementation) internal override onlyAdmin {}
  says: the admin can upgrade the implementation
  for:
  - evidence-2
  - justification
  - what
- id: lockheld
  source: '0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e'
  file: contracts/lock/AtomicLockContract.sol
  line: 64
  has: IERC20(tokenAddr).safeTransferFrom(proposer, address(this), amount);
  says: users' locked tokens are held by this contract
  for:
  - whose
- id: execs
  call: '0x1b5668ca8edfc8af5dcb9de014b4b08ed5d0615f'
  fn: executorsForIndex(uint256)(address[])
  args:
  - 0
  is:
  - '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  says: the executor set holds one address
  for:
  - what
- id: thr
  call: '0x1b5668ca8edfc8af5dcb9de014b4b08ed5d0615f'
  fn: exeThresholdForIndex(uint256)(uint256)
  args:
  - 0
  is: 1
  says: the threshold is one signature
  for:
  - what
- id: nonext
  call: '0x1b5668ca8edfc8af5dcb9de014b4b08ed5d0615f'
  fn: exeActiveSinceForIndex(uint256)(uint256)
  args:
  - 1
  reverts: true
  says: no second executor set exists, so no rotation is pending
  for:
  - notes
- id: execeoa
  code: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  is: empty
  says: the executor is an account without code
  for:
  - notes
- id: admin
  call: '0x1b5668ca8edfc8af5dcb9de014b4b08ed5d0615f'
  fn: getAdmin()(address)
  is: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  says: the admin that can upgrade is set
  for:
  - evidence-2
  - justification
  - what
- id: admineoa
  nonce: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  is: 237
  says: the admin account has sent transactions
  for:
  - notes
- id: setter
  source: '0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e'
  file: contracts/Permissions.sol
  lines:
  - 176
  - 192
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: updateExecutors installs a new executor set only when the current executors' signatures pass
  for:
  - notes
- id: open-submit
  source: '0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e'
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1b5668ca, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AtomicLockContract behind a proxy (verified implementation 0x75ab2abb, BEVM Bridge channel):
    unlocks pay out only on an ECDSA signature from the one executor (threshold 1); the executor set can be swapped
    with updateExecutors (with a 36-hour to 5-day delay) and the live admin can upgrade: migration notice, INFORMATIONAL
    (PQ-17), down from the study''s LOW. The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeUnlock pays only after _checkMultiSignatures (AtomicLockContract.sol:135-157, Permissions.sol:296); one executor with threshold 1; admin can upgrade (line 26)"
  claims: "6d055e25c101c8ac160c16bb27d6f012a30ef782e64e7275353e87845580fe2d"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeUnlock is open to any caller (AtomicLockContract.sol:135) and only executor-signed updateExecutors (Permissions.sol:176-192) or an upgrade replaces the set; users' tokens stay held (line 64)"
  claims: "839604940d2c58afbca81af6ebe9e3e648aea7f2c4eac78e41053d342c59093b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; the live admin's upgrade, or a new signer set signed in time, prevents it. The checks were re-read at the card's block."
  claims: "a1c0081cbdf623787a0d8879468d08194973b64611c541cbfe72b6b6377ff529"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users' tokens lock; the live admin can upgrade and the one executor can rotate the set before migrating; checks re-ran at the block."
  claims: "a1c0081cbdf623787a0d8879468d08194973b64611c541cbfe72b6b6377ff529"
related: []
---

## What happens

This bridge lock pays users' locked tokens when its one executor signs; anyone sends executeUnlock. An executor account with real code cannot vouch there, as its code does not run in that call. Only executor signatures or an admin upgrade replace the set, so unlocks stop. EIP-7702 still works.

## Evidence

- [executeUnlock](https://etherscan.io/address/0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e#code) releases tokens only after an ECDSA signature from a listed executor.
- [updateExecutors](https://etherscan.io/address/0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e#code) installs a new set signed by the current one; the [admin](https://etherscan.io/address/0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1) can upgrade the code.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x75ab2abb (UUPS). executeUnlock (AtomicLockContract.sol, lines 135-162) builds an eth-signed digest of the request and calls _checkMultiSignatures; __checkExecutorsForIndex (Permissions.sol, lines 259-288) requires at least the threshold of distinct listed executors of the chosen index, and __checkSignature (line 296) requires each listed executor to equal ecrecover of its signature. executeLock and updateExecutors use the same check. At the block index 0 is the only executor set: one executor, 0x0014eb4a, an account with no code, threshold 1; index 1 does not exist, so no rotation is pending. updateExecutors (lines 176-208) installs a new set, effective 1.5 to 5 days later, when the current executors sign it. _authorizeUpgrade is onlyAdmin; the admin is 0x000039dd. Users' tokens locked without the vault flag stay in this contract (line 64) and leave it through executeUnlock or, for the proposer, cancelLock after expiry, which needs no signature. Amended text: executeUnlock takes any caller (open-submit); the executor's code never runs there to vouch, and only executor-signed updateExecutors (setter) or an admin upgrade replaces the set.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an executor with code: __checkSignature only compares the executor with ecrecover (Permissions.sol, line 296).
- Ruled out: a fixed gas amount: the recovery is Solidity's built-in ecrecover, which forwards all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: the proxy address's own verified source bundle holds a different AtomicLockContract (channel pumpBTC Bridge); the card follows the implementation the EIP-1967 slot names, whose source sets channel BEVM Bridge.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; the live admin's upgrade, or a new signer set signed in time, prevents it.
