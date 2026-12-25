---
id: atomicmintcontract-c9cf7250-signer-quorum
format: 2
title: "pumpBTC bridge mints on two of three executors' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys mint pumpBTC with nothing behind it; the bridge's admin can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc9cf72500da54368bd82eb4d81a2d050792c7ed7"
  name: "AtomicMintContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc9cf72500da54368bd82eb4d81a2d050792c7ed7#code
  proxy_of: "0x90a9c0a1545dcc585c94d602ac64ed378f7d0170"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 421
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum executor signatures before it mints."
evidence_level: source
checks:
- id: "recover"
  source: "0x90a9c0a1545dcc585c94d602ac64ed378f7d0170"
  file: "contracts/Permissions.sol"
  line: 300
  has: "require(signer == ecrecover(digest, v, r, s), \"Invalid signature\");"
  says: "each executor signature is recovered with ecrecover and must equal the named executor"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "member"
  source: "0x90a9c0a1545dcc585c94d602ac64ed378f7d0170"
  file: "contracts/Permissions.sol"
  line: 290
  has: "require(isExecutor, \"Non-executor\");"
  says: "each named signer must be in the stored executor set"
  for:
  - what
  - evidence-1
- id: "threshold"
  source: "0x90a9c0a1545dcc585c94d602ac64ed378f7d0170"
  file: "contracts/Permissions.sol"
  line: 265
  has: "require(executors.length >= $._exeThresholdForIndex[exeIndex], \"Does not meet threshold\");"
  says: "at least the stored threshold of executors must sign"
  for:
  - what
  - evidence-1
- id: "mintsig"
  source: "0x90a9c0a1545dcc585c94d602ac64ed378f7d0170"
  file: "contracts/mint/AtomicMintContract.sol"
  line: 73
  has: "_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);"
  says: "executeMint checks the executors' signatures before minting"
  for:
  - what
  - evidence-1
- id: "upgrade"
  source: "0x90a9c0a1545dcc585c94d602ac64ed378f7d0170"
  file: "contracts/mint/AtomicMintContract.sol"
  line: 27
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyAdmin {}"
  says: "the admin can upgrade the contract"
  for:
  - evidence-3
  - justification
  - action
- id: "admin"
  call: "0xc9cf72500da54368bd82eb4d81a2d050792c7ed7"
  fn: "getAdmin()(address)"
  is: "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
  says: "the admin that can upgrade"
  for:
  - evidence-3
  - justification
  - admin
- id: "set"
  call: "0xc9cf72500da54368bd82eb4d81a2d050792c7ed7"
  fn: "executorsForIndex(uint256)(address[])"
  args: [0]
  is: ["0x62fe55a5a59a0382aa16388077105771bd327a68", "0x48c2c935363339dabb53a14f9626a8426e1ac162", "0x9dbc04ade3be3aefdb4aecdb451942e41ae841a2"]
  says: "the executor set holds three addresses"
  for:
  - what
  - evidence-1
- id: "threshold0"
  call: "0xc9cf72500da54368bd82eb4d81a2d050792c7ed7"
  fn: "exeThresholdForIndex(uint256)(uint256)"
  args: [0]
  is: 2
  says: "two executors must sign"
  for:
  - what
  - evidence-1
  - justification
- id: "nopending"
  call: "0xc9cf72500da54368bd82eb4d81a2d050792c7ed7"
  fn: "exeActiveSinceForIndex(uint256)(uint256)"
  args: [1]
  reverts: true
  says: "no second executor set exists, so none is pending"
  for:
  - notes
- id: "token"
  call: "0xc9cf72500da54368bd82eb4d81a2d050792c7ed7"
  fn: "tokenForIndex(uint8)(address)"
  args: [193]
  is: "0xf469fbd2abcd6b9de8e169d128226c0fc90a012e"
  says: "the bridge's token at index 193 is pumpBTC"
  for:
  - what
  - evidence-2
- id: "tokenname"
  call: "0xf469fbd2abcd6b9de8e169d128226c0fc90a012e"
  fn: "symbol()(string)"
  is: "pumpBTC"
  says: "that token's symbol is pumpBTC"
  for:
  - evidence-2
- id: "bridge-mints"
  call: "0xf469fbd2abcd6b9de8e169d128226c0fc90a012e"
  data: "0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc9cf72500da54368bd82eb4d81a2d050792c7ed7"
  is: "0x"
  says: "pumpBTC accepts a mint called by the bridge"
  for:
  - what
  - evidence-2
- id: "other-cannot-mint"
  call: "0xf469fbd2abcd6b9de8e169d128226c0fc90a012e"
  data: "0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "PumpToken: not the minter"
  says: "another caller cannot mint pumpBTC"
  for:
  - evidence-2
- id: "open-submit"
  source: "0x90a9c0a1545dcc585c94d602ac64ed378f7d0170"
  file: "contracts/mint/AtomicMintContract.sol"
  lines: [68, 68]
  has: "function executeMint(bytes32 reqId, bytes32[] memory r, bytes32[] memory yParityAndS, address[] memory executors, uint256 exeIndex) external {"
  says: "executeMint does not restrict who submits the signatures"
  for:
  - evidence-1
- id: "rotate"
  source: "0x90a9c0a1545dcc585c94d602ac64ed378f7d0170"
  file: "contracts/Permissions.sol"
  lines: [180, 196]
  has: "_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);"
  says: "updateExecutors installs a new executor set approved by the current executors' signatures"
  for:
  - notes
- id: "proposer"
  call: "0xc9cf72500da54368bd82eb4d81a2d050792c7ed7"
  fn: "proposerOfIndex(uint256)(address)"
  args: [0]
  is: "0x666d6b8a44d226150ca9058beebafe0e3ac065a2"
  says: "the bridge lists one proposer, who must propose a mint before it executes"
  for:
  - notes
- id: "one-proposer"
  call: "0xc9cf72500da54368bd82eb4d81a2d050792c7ed7"
  fn: "proposerOfIndex(uint256)(address)"
  args: [1]
  reverts: true
  says: "there is no second proposer"
  for:
  - notes
- id: "proposer-key"
  code: "0x666d6b8a44d226150ca9058beebafe0e3ac065a2"
  is: delegation
  says: "the proposer is a key account with an EIP-7702 delegation, so its ECDSA key still signs"
  for:
  - notes
- id: "proposer-sent"
  nonce: "0x666d6b8a44d226150ca9058beebafe0e3ac065a2"
  min: 1000
  says: "the proposer's key has sent transactions, so its public key is on chain"
  for:
  - notes
- id: "eth-in"
  source: "0x90a9c0a1545dcc585c94d602ac64ed378f7d0170"
  file: "contracts/mint/AtomicMintContract.sol"
  line: 106
  has: "function proposeBurn(bytes32 reqId) payable external toChainOnly(reqId) {"
  says: "burn proposals may carry ETH, which the contract keeps"
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: executeMint needs 2 of 3 ecrecover'd executor signatures (Permissions.sol:265-300); the set, threshold, proposer and pumpBTC's minter role read as stated"
  claims: "9b2571ee9d4858631e48e521c3de54ee11dcb3bf8e6e229ecb02cb79bc20622b"
related:
- atomicmintcontract-c9cf7250-rotate-signer-before-migrating
---

## What happens

This bridge mints pumpBTC on Ethereum when two of its three executors sign with ECDSA. A quantum attacker who derives two of those keys can approve mints that nobody paid for on the other chain, at the cost of pumpBTC's holders.

## Evidence

- [The bridge](https://etherscan.io/address/0x90a9c0a1545dcc585c94d602ac64ed378f7d0170#code) recovers each executor's signature with ecrecover and needs two; it does not restrict who submits them.
- [pumpBTC](https://etherscan.io/address/0xf469fbd2abcd6b9de8e169d128226c0fc90a012e) accepts mints from this bridge and refuses a caller it does not list as a minter.
- The [admin](https://etherscan.io/address/0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1), one account, can upgrade the bridge.

## Reviewer notes

### Mechanism

executeMint calls _checkMultiSignatures: threshold two of three executors in set 0, ecrecover per signature. A mint must be proposed first, by a listed proposer whose ordinary account key the same attacker derives. updateExecutors installs a new set on the current executors' signatures. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 92 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x90a9c0a1545dcc585c94d602ac64ed378f7d0170
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0x90a9c0a1545dcc585c94d602ac64ed378f7d0170 can upgrade: _authorizeUpgrade in AtomicMintContract does not always revert
- Sourcify for 0xc9cf72500da54368bd82eb4d81a2d050792c7ed7: verified, name ERC1967Proxy
- Sourcify for 0x90a9c0a1545dcc585c94d602ac64ed378f7d0170: verified, name AtomicMintContract
- value at block 26,700,000: 0.27 ETH + 0 priced tokens = $421
- Ruled out: a second executor set: none is pending.
- Guards on executeMint at the block: set 0 active with no next set, threshold two, one proposer (a key account with a 7702 delegation and over 1,000 transactions), token 193 mints for the bridge. No pause or cap exists. The path is live.
- whose: the 0.27 ETH came in with payable burn proposals. No function pays ETH out; only an upgrade by the admin reaches it, so it is the operator's.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: proposer, guards and whose checked; MEDIUM kept (exposure rubric, step 3: the admin's upgrade).
