---
id: nodemanager-349405b8-rotate-signer-before-migrating
format: 2
title: ClayStack node manager oracles must be replaced before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an oracle moves to real code; the timelock role can swap that oracle's key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x349405b80c8bafd74da9d4308f3c7b60b4bf10e5'
  name: NodeManager
  project: claystack
  code: verified
  code_url: https://etherscan.io/address/0xdcf7dbe6865e52409a0fa2b4b23433db2af3646f#code
  proxy_of: '0xdcf7dbe6865e52409a0fa2b4b23433db2af3646f'
  copies: 2
  family: 5fe8fa9c342281571bcb6f5c2f65db3d
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace an oracle key with setOracleWhitelist before that oracle's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdcf7dbe6865e52409a0fa2b4b23433db2af3646f'
  file: NodeManager.sol
  line: 4075
  has: address signer = _signedHash.recover(_signature);
  says: each report signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: whitelist
  source: '0xdcf7dbe6865e52409a0fa2b4b23433db2af3646f'
  file: NodeManager.sol
  line: 4078
  has: if (!oracleWhitelist[signer]) return false;
  says: a recovered address counts only if it is on the stored oracle whitelist
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0xdcf7dbe6865e52409a0fa2b4b23433db2af3646f'
  file: NodeManager.sol
  line: 3947
  has: require(_signatures.length >= oracleQuorum, "Invalid signatures length");
  says: a report needs at least the quorum of signatures
  for:
  - what
- id: lib
  source: '0xdcf7dbe6865e52409a0fa2b4b23433db2af3646f'
  file: NodeManager.sol
  line: 1530
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) {
  says: the recovery is a pure ECDSA function with no call to the signer
  for:
  - what
- id: setter
  source: '0xdcf7dbe6865e52409a0fa2b4b23433db2af3646f'
  file: NodeManager.sol
  lines:
  - 4215
  - 4219
  has: oracleWhitelist[_list[i]] = _flag;
  says: setOracleWhitelist, gated by TIMELOCK_ROLE, adds or removes oracles
  for:
  - action
  - evidence-2
  - justification
- id: team
  source: '0xdcf7dbe6865e52409a0fa2b4b23433db2af3646f'
  file: NodeManager.sol
  line: 3646
  has: ClayStack's default list of access-control roles.
  says: the verified source names ClayStack as its team
  for:
  - project
- id: nonce
  call: '0x349405b80c8bafd74da9d4308f3c7b60b4bf10e5'
  fn: validatorNonce()(uint256)
  args: []
  is: '108'
  says: 108 validators were registered
  for:
  - what
- id: exited
  call: '0x349405b80c8bafd74da9d4308f3c7b60b4bf10e5'
  fn: exitedValidators()(uint256)
  args: []
  is: '108'
  says: all 108 have exited
  for:
  - what
- id: active
  call: '0x349405b80c8bafd74da9d4308f3c7b60b4bf10e5'
  fn: activeValidators()(uint256)
  args: []
  is: '0'
  says: no validator is active
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x349405b80c8bafd74da9d4308f3c7b60b4bf10e5'
  is: '0'
  says: the node manager holds no ETH
  for:
  - what
- id: readline
  source: '0xdcf7dbe6865e52409a0fa2b4b23433db2af3646f'
  file: NodeManager.sol
  line: 4024
  has: if (clayMain.withdrawalsDisabled() != _withdrawalsDisabled) {
  says: every report reads withdrawalsDisabled from ClayMain
  for:
  - what
- id: readfails
  call: '0x331312dabaf3d69138c047aac278c9f9e0e8fff8'
  fn: withdrawalsDisabled()(bool)
  args: []
  from: '0x349405b80c8bafd74da9d4308f3c7b60b4bf10e5'
  reverts: true
  says: the read reverts when this contract makes it
  for:
  - what
- id: readabsent
  selector: '0x568aa6c21ccf558c47f2a01b60cc6d549ced2f59'
  fn: withdrawalsDisabled()
  absent: true
  says: ClayMain's current implementation has no withdrawalsDisabled function
  for:
  - what
- id: claymain
  call: '0x349405b80c8bafd74da9d4308f3c7b60b4bf10e5'
  fn: clayMain()(address)
  args: []
  is: '0x331312DAbaf3d69138c047AaC278c9f9e0E8FFf8'
  says: the node manager reports to ClayMain at 0x3313…fff8
  for:
  - what
- id: implslot
  storage: '0x331312dabaf3d69138c047aac278c9f9e0e8fff8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000568aa6c21ccf558c47f2a01b60cc6d549ced2f59'
  says: ClayMain runs implementation 0x568a…2f59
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
- who: r-349405b8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (oracle whitelist and timelock role holders not established): ClayStack
    NodeManager reports need whitelisted oracle signatures; timelock can setOracleWhitelist. Idle. LOW -> INFORMATIONAL.
    Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "a74db851dde9134a097b900ac235faacdc0c9f728e4db45185034507363c15a5"
related: []
---

## What happens

It takes a staking report only when whitelisted oracles sign it with ECDSA. An oracle whose account moves to real code stops counting; an EIP-7702 delegation still works. It is idle: its 108 validators have exited and it holds no ETH. Its main contract no longer answers a read each report makes.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xdcf7dbe6865e52409a0fa2b4b23433db2af3646f#code) recovers each report signature with ECDSA and accepts it only from a whitelisted oracle.
- [setOracleWhitelist](https://etherscan.io/address/0xdcf7dbe6865e52409a0fa2b4b23433db2af3646f#code) adds or removes oracle addresses; only holders of the timelock role may call it.

## Reviewer notes

### Mechanism

The proxy runs NodeManager. oracleReport (whenNotPaused; paused() is false) requires at least oracleQuorum signatures (1 at the block), hashes the report as an eth_signed message and calls _validateSignature for each: ECDSAUpgradeable.recover, then the signer must be in oracleWhitelist and must not have voted for this report block. _oracleReport then updates validator counts and rewards, reads clayMain.withdrawalsDisabled() (line 4024), pays node operator fees and sends any ETH to ClayMain. setOracleWhitelist (TIMELOCK_ROLE via the RoleManager at 0xa360690676d2ad036b1426496afe53ae46f3cef3) changes the whitelist; setClayMain and upgradeTo (TIMELOCK_UPGRADES_ROLE) can replace the ClayMain target or the code. At the block: validatorNonce 108, exitedValidators 108, activeValidators 0, oracleReportBlock 20,037,866, ETH 0. ClayMain 0x331312dabaf3d69138c047aac278c9f9e0e8fff8 points at implementation 0x568aa6c21ccf558c47f2a01b60cc6d549ced2f59, whose code lacks the withdrawalsDisabled selector, and the read reverts when this contract makes it, so no report can complete until a role holder repoints ClayMain or upgrades.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for oracles with code: the ECDSA library recovers only (lines 1530 on), and _validateSignature asks nothing else (lines 4070-4089).
- Ruled out: a direct path without a signature: oracleReport is the only function that sets the report, and it always checks signatures.
- Ruled out: path closed for good: the report path is blocked at the block by ClayMain's missing read, but setClayMain and upgradeTo can reopen it, and who holds those roles is not established.
- Ruled out: a rated issue: the recovery forwards all gas and nothing breaks unless an oracle moves to real code.

### Questions

- Which addresses are on oracleWhitelist at block 26,438,999 (LogSetOracleWhitelist events of this address), and are any of them already contracts?
- Which accounts hold TIMELOCK_ROLE and TIMELOCK_UPGRADES_ROLE in the RoleManager 0xa360690676d2ad036b1426496afe53ae46f3cef3, and are they live? Without that, nobody is shown able to replace a key or reopen the report path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
