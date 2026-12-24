---
id: upgradebeaconproxy-5d94309e-signer-key
format: 2
title: "Nomad bridge replica accepts roots on one updater's ECDSA key"
status: candidate
severity: MEDIUM
justification: "One forged key installs a false message root; governance, in recovery mode, can replace the updater or the code."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5d94309e5a0090b165fa4181519701637b6daeba"
  name: "UpgradeBeaconProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5d94309e5a0090b165fa4181519701637b6daeba#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x3009c99d370b780304d2098196f1ebf779a4777a"
value:
  usd: 305
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the replica to check a post-quantum updater signature, or retire it."
evidence_level: source
checks:
- id: "recover"
  source: "0x7f221a1850c12b57fed1f0831dd25399a13b68c2"
  file: "packages/contracts-core/contracts/NomadBase.sol"
  line: 135
  has: "return (ECDSA.recover(_digest, _signature) == updater);"
  says: "the signature is recovered with ECDSA and must equal the stored updater"
  for:
  - what
  - evidence-1
- id: "update"
  source: "0x7f221a1850c12b57fed1f0831dd25399a13b68c2"
  file: "packages/contracts-core/contracts/Replica.sol"
  lines: [136, 141]
  has: "_isUpdaterSignature(_oldRoot, _newRoot, _signature),"
  says: "update requires the updater's signature on the old and new root"
  for:
  - what
  - evidence-1
- id: "updater"
  call: "0x5d94309e5a0090b165fa4181519701637b6daeba"
  fn: "updater()(address)"
  is: "0x5067c8a9cbf708f885195aa318f8d7a3f2f5d112"
  says: "the stored updater at the block"
  for:
  - what
- id: "setter"
  source: "0x7f221a1850c12b57fed1f0831dd25399a13b68c2"
  file: "packages/contracts-core/contracts/Replica.sol"
  line: 233
  has: "function setUpdater(address _updater) external onlyOwner {"
  says: "the owner can replace the updater"
  for:
  - evidence-2
- id: "owner"
  call: "0x5d94309e5a0090b165fa4181519701637b6daeba"
  fn: "owner()(address)"
  is: "0x3009c99d370b780304d2098196f1ebf779a4777a"
  says: "the owner is the governance router"
  for:
  - evidence-2
  - justification
  - action
  - notes
- id: "ctrl-owner"
  call: "0xdb378579c2af11817eea21474a39f95b5b9dfd7e"
  fn: "owner()(address)"
  is: "0x3009c99d370b780304d2098196f1ebf779a4777a"
  says: "the governance router owns the beacon controller"
  for:
  - justification
  - action
- id: "ctrl-upgrade"
  source: "0xdb378579c2af11817eea21474a39f95b5b9dfd7e"
  file: "contracts/upgrade/UpgradeBeaconController.sol"
  lines: [31, 33]
  has: "onlyOwner"
  says: "the controller's owner upgrades a beacon"
  for:
  - justification
  - action
- id: "beacon-ctrl"
  bytecode: "0x0876dfe4acae0e1c0a43302716483f5752298b71"
  has: "db378579c2af11817eea21474a39f95b5b9dfd7e"
  says: "the beacon's code holds its controller, the one caller that can change the implementation"
  for:
  - notes
- id: "beacon-impl"
  call: "0x0876dfe4acae0e1c0a43302716483f5752298b71"
  data: "0x00000000"
  is: "0x0000000000000000000000007f221a1850c12b57fed1f0831dd25399a13b68c2"
  says: "the beacon returns the Replica implementation"
  for:
  - notes
- id: "inrec"
  call: "0x3009c99d370b780304d2098196f1ebf779a4777a"
  fn: "inRecovery()(bool)"
  is: "true"
  says: "the governance router is in recovery mode at the block"
  for:
  - justification
- id: "recman"
  call: "0x3009c99d370b780304d2098196f1ebf779a4777a"
  fn: "recoveryManager()(address)"
  is: "0xda2f881f7f4e9d2b9559f97c7670472a85c1986a"
  says: "the recovery manager that runs governance in recovery mode"
  for:
  - notes
- id: "committed"
  call: "0x5d94309e5a0090b165fa4181519701637b6daeba"
  fn: "committedRoot()(bytes32)"
  is: "0x6706f6fb4f4da6755e46fbc2a042b85d6f228003df828733f542eee6cf121eb1"
  says: "the committed root at the block"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- upgradebeaconproxy-5d94309e-rotate-signer-before-migrating
---

## What happens

This Nomad contract holds the message root of another chain and accepts a new one when its stored updater has signed it with ECDSA. A quantum attacker who derives that key can install a false root and prove messages that were never sent.

## Evidence

- [update](https://etherscan.io/address/0x7f221a1850c12b57fed1f0831dd25399a13b68c2#code) recovers the signer with ECDSA and requires the stored updater.
- The [owner](https://etherscan.io/address/0x3009c99d370b780304d2098196f1ebf779a4777a), Nomad's governance router, can replace the updater.

## Reviewer notes

### Mechanism

Replica.update (Replica.sol, lines 130 to 149) requires the old root to be the committed one and the updater's signature over both (NomadBase.sol, line 135), then makes the new root usable after a waiting time. Messages proven against it are carried out. The last update was in January 2023; no switch stops the next one. The owner is the governance router, which its recovery manager runs; it also owns the beacon controller that can change the code. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by governance.

### Checks

- eth_getCode at block 26,700,000: 439 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x3009c99d370b780304d2098196f1ebf779a4777a
- Sourcify for 0x5d94309e5a0090b165fa4181519701637b6daeba: verified, name UpgradeBeaconProxy
- value at block 26,700,000: 0.00 ETH + 2 priced tokens = $305
- Ruled out: a way to pass the check without the keys.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
