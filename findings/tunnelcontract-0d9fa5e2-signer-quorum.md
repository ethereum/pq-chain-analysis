---
id: tunnelcontract-0d9fa5e2-signer-quorum
format: 2
title: "Bridge tunnel releases tokens on three of four forgeable executor keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys release the locked tokens; the admin can upgrade the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e"
  name: "TunnelContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e#code
  proxy_of: "0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 40
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum executor signatures on releases."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554"
  file: "contracts/utils/SigVerifier.sol"
  line: 19
  has: "require(signer == ecrecover(digest, v, r, s), \"Invalid signature\");"
  says: "each executor signature is recovered with ecrecover and must equal the named executor"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "members"
  source: "0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554"
  file: "contracts/utils/Permissions.sol"
  line: 279
  has: "require(isExecutor, \"Non-executor\");"
  says: "each named signer must be in the executor set of the given index"
  for:
  - what
  - evidence-1
- id: "threshold-code"
  source: "0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554"
  file: "contracts/utils/Permissions.sol"
  line: 254
  has: "require(executors.length >= $._exeThresholdForIndex[exeIndex], \"Does not meet threshold\");"
  says: "at least the threshold of executors must sign"
  for:
  - what
  - evidence-1
- id: "unlock"
  source: "0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554"
  file: "contracts/Tunnel/LockContract.sol"
  line: 164
  has: "_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);"
  says: "executeUnlock checks the executors' signatures before releasing tokens"
  for:
  - what
  - evidence-1
- id: "set"
  call: "0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e"
  fn: "executorsForIndex(uint256)(address[])"
  args: [0]
  is: ["0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c", "0x9e498dd03c5e984c105e83221aa911dec4844db5", "0x294d04731908d5d1c3fdd0b1d752905472e667bb", "0xcb7762b41379cca8c5cc3213f3ef9d000afbe3ae"]
  says: "the executor set of index 0 has four executors"
  for:
  - what
  - evidence-2
- id: "threshold"
  call: "0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e"
  fn: "exeThresholdForIndex(uint256)(uint256)"
  args: [0]
  is: 3
  says: "the set of index 0 needs three signatures"
  for:
  - what
  - evidence-2
  - justification
- id: "no-next"
  call: "0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e"
  fn: "exeActiveSinceForIndex(uint256)(uint256)"
  args: [1]
  reverts: true
  says: "no later executor set exists, so set 0 is the active one"
  for:
  - notes
- id: "admin"
  call: "0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e"
  fn: "getAdmin()(address)"
  is: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  says: "the admin is also executor 1"
  for:
  - justification
  - action
  - admin
- id: "usdc-held"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e"]
  is: 20000000
  says: "the bridge holds 20 USDC"
  for:
  - what
  - evidence-3
  - whose
- id: "usdc-locked"
  call: "0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e"
  fn: "lockedBalanceOf(address)(uint256)"
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: 20000000
  says: "all 20 USDC are locked deposits of users"
  for:
  - evidence-3
  - whose
- id: "usdt-held"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e"]
  is: 20000000
  says: "the bridge holds 20 USDT"
  for:
  - what
  - evidence-3
  - whose
- id: "usdt-locked"
  call: "0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e"
  fn: "lockedBalanceOf(address)(uint256)"
  args: ["0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: 20000000
  says: "all 20 USDT are locked deposits of users"
  for:
  - evidence-3
  - whose
- id: "setter"
  source: "0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554"
  file: "contracts/utils/Permissions.sol"
  lines: [182, 200]
  has: "_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);"
  says: "updateExecutors installs a new set only with the current executors' threshold signatures"
  for:
  - notes
- id: "open-submit"
  source: "0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554"
  file: "contracts/Tunnel/LockContract.sol"
  lines: [158, 158]
  has: "function executeUnlock(bytes32 reqId, bytes32[] memory r, bytes32[] memory yParityAndS, address[] memory executors, uint256 exeIndex) external {"
  says: "executeUnlock does not restrict who submits the signatures"
  for:
  - evidence-1
- id: "upgrade"
  source: "0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554"
  file: "contracts/Tunnel/TunnelContract.sol"
  line: 29
  has: "function upgradeTunnel(uint64 version) public onlyProxy onlyAdmin {"
  says: "the admin can upgrade the bridge"
  for:
  - justification
  - action
- id: "upgrade-path"
  source: "0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554"
  file: "contracts/Tunnel/TunnelContract.sol"
  lines: [29, 31]
  has: "UUPSUpgradeable.upgradeToAndCall(newImplementation, \"\");"
  says: "upgradeTunnel upgrades to the implementation the hub returns for a version"
  for:
  - notes
- id: "unlock-bound"
  source: "0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554"
  file: "contracts/Tunnel/LockContract.sol"
  line: 152
  has: "$.lockedBalanceOf[tokenAddr] -= amount;"
  says: "a proposed unlock spends the token's locked balance, so releases stop at what users locked"
  for:
  - notes
- id: "proposer0"
  call: "0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e"
  fn: "proposerOfIndex(uint256)(address)"
  args: [0]
  is: "0x666d6b8a44d226150ca9058beebafe0e3ac065a2"
  says: "the bridge's one listed proposer"
  for:
  - notes
- id: "one-proposer"
  call: "0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e"
  fn: "proposerOfIndex(uint256)(address)"
  args: [1]
  reverts: true
  says: "there is no second proposer"
  for:
  - notes
- id: "proposer-key"
  code: "0x666d6b8a44d226150ca9058beebafe0e3ac065a2"
  is: delegation
  says: "the proposer is a key account with an EIP-7702 delegation, so its key still signs"
  for:
  - notes
- id: "admin-key"
  code: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  is: empty
  says: "the admin is a key account"
  for:
  - notes
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: executeUnlock needs 3 of 4 ecrecover'd executors (Permissions.sol:254-279, SigVerifier.sol:19) on a proposed unlock bounded by lockedBalanceOf; the admin upgrades via upgradeTunnel"
  claims: "40293e27fca328e048928618bece38987905a3062cc8cb7cc57515dc66d79810"
related:
- tunnelcontract-0d9fa5e2-rotate-signer-before-migrating
---

## What happens

This bridge holds USDC and USDT users locked for another chain. It releases them when three of its four executors sign with ECDSA, whoever submits the signatures. A quantum attacker who derives three keys can sign releases of the tokens.

## Evidence

- [The bridge](https://etherscan.io/address/0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554#code) recovers each executor's signature with ecrecover and needs as many as the threshold.
- The active set has [four executors](https://etherscan.io/address/0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e) and a threshold of three.
- It holds [20 USDC and 20 USDT](https://etherscan.io/address/0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e), all users' deposits.

## Reviewer notes

### Mechanism

executeUnlock (LockContract.sol 158) calls _checkMultiSignatures: threshold three of four in set 0, ecrecover per signature (SigVerifier.sol 19). A release must be proposed first, by the hub or a listed proposer. The admin, itself an executor, can call upgradeTunnel to a version the hub registered. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 897 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify for 0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e: verified, name DelayedERC1967Proxy
- Sourcify for 0x6a65ef9d38fa1f85135883bb3c0cdf06b4ad2554: verified, name TunnelContract
- value at block 26,700,000: 0.00 ETH + 2 priced tokens = $40
- Ruled out: a second executor set: none exists.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on executeUnlock at the block: a request proposed by the hub or the one proposer (a key account), set 0 active with no next set, three distinct executors' signatures; a proposal spends lockedBalanceOf, so releases stop at the locked 20 USDC and 20 USDT. No pause exists. The path is live.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: upgradeable settled (TunnelContract is the most derived; upgradeToAndCall is disabled and upgradeTunnel, the admin's, installs the version the hub returns); proposer and guards read; MEDIUM kept (step 3: an upgrade through the hub).
