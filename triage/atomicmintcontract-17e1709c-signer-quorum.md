---
id: atomicmintcontract-17e1709c-signer-quorum
format: 2
title: "Merlin BTC bridge mints on two of three executors' forgeable signatures"
status: candidate
severity: MEDIUM
justification: "Two forged keys mint Merlin BTC with nothing behind it; the bridge's admin can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x17e1709cdc1f253013a1b8b75b75fa00efa7cce2"
  name: "AtomicMintContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x17e1709cdc1f253013a1b8b75b75fa00efa7cce2#code
  proxy_of: "0x4fa09f02d5da21b53c32fa6172c099d5d25ac822"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
value:
  usd: 78
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum executor signatures before it mints."
evidence_level: source
checks:
- id: "mint"
  source: "0x4fa09f02d5da21b53c32fa6172c099d5d25ac822"
  file: "contracts/mint/AtomicMintContract.sol"
  lines: [68, 90]
  has: "_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);"
  says: "executeMint checks the executors' signatures before it mints"
  for:
  - what
  - evidence-1
- id: "ecdsa"
  source: "0x4fa09f02d5da21b53c32fa6172c099d5d25ac822"
  file: "contracts/Permissions.sol"
  line: 300
  has: "require(signer == ecrecover(digest, v, r, s), \"Invalid signature\");"
  says: "each signature is recovered with ecrecover and must equal the executor named for it"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "member"
  source: "0x4fa09f02d5da21b53c32fa6172c099d5d25ac822"
  file: "contracts/Permissions.sol"
  line: 290
  has: "require(isExecutor, \"Non-executor\");"
  says: "every signing address must be in the stored executor set"
  for:
  - what
  - evidence-1
- id: "thr"
  call: "0x17e1709cdc1f253013a1b8b75b75fa00efa7cce2"
  fn: "exeThresholdForIndex(uint256)(uint256)"
  args: [0]
  is: 2
  says: "the stored threshold is two signatures"
  for:
  - what
  - evidence-1
  - justification
- id: "execs"
  call: "0x17e1709cdc1f253013a1b8b75b75fa00efa7cce2"
  fn: "getActiveExecutors()(address[],uint256,uint256,uint256)"
  is: [["0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c", "0x4d9eb5be0ae58d5a6c32a816702d89af8ae7a096", "0xb16c8fbf12a56b391dd248543affc0ca0c02c3a5"], 2, 1, 0]
  says: "three executors are stored with a threshold of two, active since the value 1 that only initialization writes"
  for:
  - what
  - evidence-1
- id: "rotate"
  source: "0x4fa09f02d5da21b53c32fa6172c099d5d25ac822"
  file: "contracts/Permissions.sol"
  lines: [180, 196]
  has: "function updateExecutors("
  says: "updateExecutors installs a new executor set approved by the current executors' signatures, effective 1.5 to 5 days later"
  for:
  - notes
- id: "upgrade"
  source: "0x4fa09f02d5da21b53c32fa6172c099d5d25ac822"
  file: "contracts/mint/AtomicMintContract.sol"
  line: 27
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyAdmin {}"
  says: "only the admin can authorize an implementation upgrade"
  for:
  - evidence-3
  - justification
  - action
- id: "admin"
  call: "0x17e1709cdc1f253013a1b8b75b75fa00efa7cce2"
  fn: "getAdmin()(address)"
  is: "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
  says: "the admin that can upgrade the contract"
  for:
  - evidence-3
  - justification
  - admin
- id: "nonext"
  call: "0x17e1709cdc1f253013a1b8b75b75fa00efa7cce2"
  fn: "exeActiveSinceForIndex(uint256)(uint256)"
  args: [1]
  reverts: true
  says: "no second executor set exists, so no rotation is pending"
  for:
  - notes
- id: "tokenreg"
  call: "0x17e1709cdc1f253013a1b8b75b75fa00efa7cce2"
  fn: "getSupportedTokens()(address[],uint8[],uint8[])"
  is: [["0x2f913c820ed3beb3a67391a6eff64e70c4b20b19"], [64], [18]]
  says: "the bridge has one registered token, 0x2f913c82, with 18 decimals"
  for:
  - what
- id: "tokenname"
  call: "0x2f913c820ed3beb3a67391a6eff64e70c4b20b19"
  fn: "name()(string)"
  is: "Merlin BTC"
  says: "the registered token's name is Merlin BTC"
  for:
  - what
- id: "exetx"
  tx: "0x069bb561f3a3505e34e492cbb120ef94d7511df06e29679ceb8b85db7b54bced"
  to: "0x17e1709cdc1f253013a1b8b75b75fa00efa7cce2"
  ok: true
  says: "a real execution of this contract succeeded"
  for:
  - evidence-2
- id: "channel"
  source: "0x4fa09f02d5da21b53c32fa6172c099d5d25ac822"
  file: "contracts/ReqHelpers.sol"
  line: 43
  has: "string constant BRIDGE_CHANNEL = \"Merlin mBTC Bridge\";"
  says: "the verified source names the bridge channel Merlin mBTC Bridge"
  for:
  - notes
- id: "open-submit"
  source: "0x4fa09f02d5da21b53c32fa6172c099d5d25ac822"
  file: "contracts/mint/AtomicMintContract.sol"
  lines: [68, 68]
  has: "function executeMint(bytes32 reqId, bytes32[] memory r, bytes32[] memory yParityAndS, address[] memory executors, uint256 exeIndex) external {"
  says: "executeMint has no caller check"
  for:
  - evidence-1
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- atomicmintcontract-17e1709c-rotate-signer-before-migrating
---

## What happens

This bridge mints Merlin BTC on Ethereum when two of its three executors sign with ECDSA. A quantum attacker who derives two of those keys can approve mints that nobody paid for on the other chain, at the cost of the token's holders.

## Evidence

- [The bridge](https://etherscan.io/address/0x4fa09f02d5da21b53c32fa6172c099d5d25ac822#code) recovers each executor's signature with ecrecover and needs two of three; anyone can submit them.
- [An execution](https://etherscan.io/tx/0x069bb561f3a3505e34e492cbb120ef94d7511df06e29679ceb8b85db7b54bced) on those signatures succeeded.
- The [admin](https://etherscan.io/address/0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1), one account, can upgrade the bridge.

## Reviewer notes

### Mechanism

executeMint (AtomicMintContract 68-90) calls _checkMultiSignatures: threshold two of three in set 0, ecrecover per signature. A mint must be proposed first, by a listed proposer whose ordinary account key the same attacker derives. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 92 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x4fa09f02d5da21b53c32fa6172c099d5d25ac822
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify for 0x17e1709cdc1f253013a1b8b75b75fa00efa7cce2: verified, name ERC1967Proxy
- Sourcify for 0x4fa09f02d5da21b53c32fa6172c099d5d25ac822: verified, name AtomicMintContract
- value at block 26,700,000: 0.05 ETH + 0 priced tokens = $78
- Ruled out: a second executor set: none exists.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

### Questions

- Is the implementation 0x4fa09f02d5da21b53c32fa6172c099d5d25ac822 upgradeable? The tool did not follow its upgrade path (cannot tell which _authorizeUpgrade is the most derived); upgradeable says yes until a person reads it.
