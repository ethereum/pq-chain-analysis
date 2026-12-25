---
id: atomiclockcontract-1b5668ca-signer-key
format: 2
title: "Bridge lock releases users' tokens on one executor's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key releases the locked tokens; the admin can upgrade the lock."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1b5668ca8edfc8af5dcb9de014b4b08ed5d0615f"
  name: "AtomicLockContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1b5668ca8edfc8af5dcb9de014b4b08ed5d0615f#code
  proxy_of: "0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2300
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the lock to check a post-quantum executor signature on releases."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e"
  file: "contracts/Permissions.sol"
  line: 296
  has: "require(signer == ecrecover(digest, v, r, s), \"Invalid signature\");"
  says: "each executor must equal the address recovered with ECDSA from its signature"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "member"
  source: "0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e"
  file: "contracts/Permissions.sol"
  line: 286
  has: "require(isExecutor, \"Non-executor\");"
  says: "every signer must be in the stored executor set"
  for:
  - what
  - evidence-1
- id: "threshold"
  source: "0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e"
  file: "contracts/Permissions.sol"
  line: 261
  has: "require(executors.length >= $._exeThresholdForIndex[exeIndex], \"Does not meet threshold\");"
  says: "the number of signing executors must reach the stored threshold"
  for:
  - what
  - evidence-1
- id: "unlock"
  source: "0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e"
  file: "contracts/lock/AtomicLockContract.sol"
  lines: [135, 157]
  has: "_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);"
  says: "executeUnlock checks the executors' signatures before it pays the recipient"
  for:
  - what
  - evidence-1
- id: "rotate"
  source: "0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e"
  file: "contracts/Permissions.sol"
  lines: [176, 192]
  has: "function updateExecutors("
  says: "updateExecutors installs a new executor set approved by the current executors' signatures"
  for:
  - notes
- id: "upgrade"
  source: "0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e"
  file: "contracts/lock/AtomicLockContract.sol"
  line: 26
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyAdmin {}"
  says: "the admin can upgrade the implementation"
  for:
  - evidence-3
  - justification
  - action
- id: "lockheld"
  source: "0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e"
  file: "contracts/lock/AtomicLockContract.sol"
  line: 64
  has: "IERC20(tokenAddr).safeTransferFrom(proposer, address(this), amount);"
  says: "users' locked tokens are held by this contract"
  for:
  - what
  - whose
- id: "execs"
  call: "0x1b5668ca8edfc8af5dcb9de014b4b08ed5d0615f"
  fn: "executorsForIndex(uint256)(address[])"
  args: [0]
  is: ["0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"]
  says: "the executor set holds one address"
  for:
  - what
  - evidence-2
  - justification
- id: "thr"
  call: "0x1b5668ca8edfc8af5dcb9de014b4b08ed5d0615f"
  fn: "exeThresholdForIndex(uint256)(uint256)"
  args: [0]
  is: 1
  says: "the threshold is one signature"
  for:
  - what
  - evidence-1
  - justification
- id: "nonext"
  call: "0x1b5668ca8edfc8af5dcb9de014b4b08ed5d0615f"
  fn: "exeActiveSinceForIndex(uint256)(uint256)"
  args: [1]
  reverts: true
  says: "no second executor set exists, so no rotation is pending"
  for:
  - evidence-2
- id: "admin"
  call: "0x1b5668ca8edfc8af5dcb9de014b4b08ed5d0615f"
  fn: "getAdmin()(address)"
  is: "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
  says: "the admin that can upgrade is set"
  for:
  - evidence-3
  - justification
  - admin
- id: "open-submit"
  source: "0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e"
  file: "contracts/lock/AtomicLockContract.sol"
  lines: [135, 135]
  has: "function executeUnlock(bytes32 reqId, bytes32[] memory r, bytes32[] memory yParityAndS, address[] memory executors, uint256 exeIndex) external {"
  says: "executeUnlock checks the signatures, not the account that sends it"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: executeUnlock (AtomicLockContract.sol 135-157) recovers each executor with ECDSA against a set of one and threshold one, no other set is pending, and the admin can upgrade"
  claims: "16ca2f744a4e44f638877f9cc7802b3879196524354ae2c9221969ff4a56e3a0"
related:
- atomiclockcontract-1b5668ca-rotate-signer-before-migrating
---

## What happens

This bridge lock holds tokens users locked for another chain. It releases them when its one executor signs with ECDSA; any account can submit the signature. A quantum attacker who derives that key can sign releases of the tokens.

## Evidence

- [The lock](https://etherscan.io/address/0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e#code) recovers each executor signature with ecrecover and needs as many as the threshold, which is one.
- The only [executor](https://etherscan.io/address/0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c) is one account, and no other set is pending.
- Its [admin](https://etherscan.io/address/0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1) can upgrade the lock.

## Reviewer notes

### Mechanism

executeUnlock (AtomicLockContract.sol 135-162) builds the request's digest and calls _checkMultiSignatures (Permissions.sol 259-296): threshold one, one listed executor, ecrecover. A release must first be proposed; the proposer's key is an ordinary account key, which the same attacker derives. updateExecutors installs a new set on the executor's own signature, still ECDSA. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 92 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e can upgrade: _authorizeUpgrade in AtomicLockContract does not always revert
- Sourcify for 0x1b5668ca8edfc8af5dcb9de014b4b08ed5d0615f: verified, name ERC1967Proxy
- Sourcify for 0x75ab2abb77c70d6a3592795e7240c3a6ae9ce10e: verified, name AtomicLockContract
- value at block 26,700,000: 0.00 ETH + 3 priced tokens = $2,300
- Ruled out: a second executor set: none exists.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; MEDIUM kept (exposure rubric, step 3: the admin, an account in use, upgrades the lock).
