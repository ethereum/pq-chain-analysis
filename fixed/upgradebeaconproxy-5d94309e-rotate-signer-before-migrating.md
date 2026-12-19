---
id: upgradebeaconproxy-5d94309e-rotate-signer-before-migrating
format: 2
title: 'Bridge replica: replace the updater before its account takes real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the updater moves its account to real code, and governance can replace the updater
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  name: UpgradeBeaconProxy
  code: verified
  code_url: https://etherscan.io/address/0x7f221a1850c12b57fed1f0831dd25399a13b68c2#code
  proxy_of: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3009c99d370b780304d2098196f1ebf779a4777a'
value:
  usd: 305
  basis: held
activity: {}
impact: liveness
action: Replace the updater with setUpdater, through a governance call, before the updater's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  file: packages/contracts-core/contracts/NomadBase.sol
  line: 135
  has: return (ECDSA.recover(_digest, _signature) == updater);
  says: the signature is recovered with ECDSA and must equal the stored updater
  for:
  - evidence-1
  - justification
  - what
- id: update
  source: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  file: packages/contracts-core/contracts/Replica.sol
  lines:
  - 136
  - 141
  has: _isUpdaterSignature(_oldRoot, _newRoot, _signature),
  says: update requires the updater's signature on the old and new root
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: updater
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  fn: updater()(address)
  is: '0x5067c8a9cbf708f885195aa318f8d7a3f2f5d112'
  says: the stored updater at the block
  for:
  - action
  - evidence-3
  - what
- id: updater-code
  code: '0x5067c8a9cbf708f885195aa318f8d7a3f2f5d112'
  is: empty
  says: 'the updater''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
- id: setter
  source: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  file: packages/contracts-core/contracts/Replica.sol
  line: 233
  has: function setUpdater(address _updater) external onlyOwner {
  says: the owner can replace the updater
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setconf
  source: '0x7f221a1850c12b57fed1f0831dd25399a13b68c2'
  file: packages/contracts-core/contracts/Replica.sol
  lines:
  - 244
  - 250
  has: confirmAt[_root] = _confirmAt;
  says: the owner can set any root's confirmation time without a signature
  for:
  - evidence-2
  - what
- id: owner
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  fn: owner()(address)
  is: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  says: the owner is the governance router
  for:
  - action
  - evidence-2
  - justification
  - what
- id: inrec
  call: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  fn: inRecovery()(bool)
  is: 'true'
  says: the governance router is in recovery mode at the block
  for:
  - evidence-2
  - justification
  - what
- id: recman
  call: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  fn: recoveryManager()(address)
  is: '0xda2f881f7f4e9d2b9559f97c7670472a85c1986a'
  says: the recovery manager that runs governance in recovery mode
  for:
  - evidence-2
  - justification
- id: gov-mod
  source: '0xe9f0a0a787ceea82f1c8fe7a783826ebd181e707'
  file: packages/contracts-core/contracts/governance/GovernanceRouter.sol
  lines:
  - 168
  - 178
  has: msg.sender == recoveryManager || msg.sender == address(this),
  says: in recovery mode the recovery manager may call governance functions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gov-exec
  source: '0xe9f0a0a787ceea82f1c8fe7a783826ebd181e707'
  file: packages/contracts-core/contracts/governance/GovernanceRouter.sol
  lines:
  - 250
  - 273
  has: _callLocal(_localCalls[i]);
  says: executeGovernanceActions makes local calls from the router, the replica's owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: beacon-in-proxy
  bytecode: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  has: 0876dfe4acae0e1c0a43302716483f5752298b71
  says: the proxy's code holds its upgrade beacon
  for:
  - proxy_of
  - upgradeable
- id: beacon-impl
  call: '0x0876dfe4acae0e1c0a43302716483f5752298b71'
  data: '0x00000000'
  is: '0x0000000000000000000000007f221a1850c12b57fed1f0831dd25399a13b68c2'
  says: the beacon returns the Replica implementation
  for:
  - proxy_of
- id: beacon-ctrl
  bytecode: '0x0876dfe4acae0e1c0a43302716483f5752298b71'
  has: db378579c2af11817eea21474a39f95b5b9dfd7e
  says: the beacon's code holds its controller, the one caller that can change the implementation
  for:
  - upgradeable
- id: ctrl-upgrade
  source: '0xdb378579c2af11817eea21474a39f95b5b9dfd7e'
  file: contracts/upgrade/UpgradeBeaconController.sol
  lines:
  - 31
  - 33
  has: onlyOwner
  says: the controller's owner upgrades a beacon
  for:
  - upgradeable
- id: ctrl-owner
  call: '0xdb378579c2af11817eea21474a39f95b5b9dfd7e'
  fn: owner()(address)
  is: '0x3009c99d370b780304d2098196f1ebf779a4777a'
  says: the governance router owns the beacon controller
  for:
  - upgradeable
- id: committed
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  fn: committedRoot()(bytes32)
  is: '0x6706f6fb4f4da6755e46fbc2a042b85d6f228003df828733f542eee6cf121eb1'
  says: the committed root at the block
  for:
  - what
- id: confirm-committed
  call: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  fn: confirmAt(bytes32)(uint256)
  args:
  - '0x6706f6fb4f4da6755e46fbc2a042b85d6f228003df828733f542eee6cf121eb1'
  is: '1674255491'
  says: the committed root became confirmable on 2023-01-20
  for:
  - what
- id: last-update
  logs: '0x5d94309e5a0090b165fa4181519701637b6daeba'
  topic: '0x608828ad904a0c9250c09004ba7226efb08f35a5c815bb3f76b5a8a271cd08b2'
  from: 16450900
  to: 16451100
  topics:
  - null
  - null
  - '0x6706f6fb4f4da6755e46fbc2a042b85d6f228003df828733f542eee6cf121eb1'
  count: 1
  says: the Update that set the current committed root was at block 16,450,999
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
- who: r-5d94309e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: activity: the card must state the dormancy: the last signed update was at block 16,450,999 (2023-01-20)
    and the committed root has not changed since; a live governance could restart it, so it stays a notice that
    says so (the card was edited after this answer)'
- who: reader-109, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Nomad-style bridge Replica (beacon proxy): update accepts a new root only with the stored updater''s
    ECDSA signature, an account without code; PQ-17 migration notice, INFORMATIONAL, fixed by governance (in recovery
    mode, a 2-of-3 Safe) replacing the updater. Correction on the refuter''s objection: the card now says the path
    is dormant, since the committed root is the one signed at block 16,450,999 (January 2023), backed by the refuter''s
    committedRoot, confirmAt and Update-log checks; the author''s question on the last update is answered, and the
    one on whose the held DAI and FRAX are stays open.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: update requires ECDSA.recover == stored updater (NomadBase.sol:135, no 1271 selector); setUpdater is onlyOwner and the owner router is in recovery, run by its manager."
  claims: "20b81c117bf7c08f67c6461cee6825359a1894dca667b76656593843b0fc289c"
related: []
---

## What happens

This bridge replica accepts a new message root only when its stored updater signs it with ECDSA. It is dormant: its committed root was signed in January 2023. If the updater takes real code, updates fail. Governance, in recovery mode, can replace the updater or confirm a root unsigned.

## Evidence

- [update](https://etherscan.io/address/0x7f221a1850c12b57fed1f0831dd25399a13b68c2#code) recovers the signer with ECDSA and requires the stored updater; the code has no ERC-1271 path.
- [setUpdater](https://etherscan.io/address/0x7f221a1850c12b57fed1f0831dd25399a13b68c2#code) and setConfirmation are owner-only; the owner is the governance router, run by its recovery manager.
- The updater at the block is [0x5067…d112](https://etherscan.io/address/0x5067c8a9cbf708f885195aa318f8d7a3f2f5d112), an account without code.

## Reviewer notes

### Mechanism

The address is an UpgradeBeaconProxy whose immutable beacon 0x0876dfe4acae0e1c0a43302716483f5752298b71 returns the Replica implementation 0x7f221a1850c12b57fed1f0831dd25399a13b68c2. Replica.update (Replica.sol lines 130-149) requires _oldRoot == committedRoot and _isUpdaterSignature (NomadBase.sol line 135), which compares ECDSA.recover of the signed digest with the stored updater (0x5067c8a9cbf708f885195aa318f8d7a3f2f5d112, no code, nonce 0). The new root becomes confirmable after optimisticSeconds (1,800) and messages proven against it are processed. setUpdater (line 233) and setConfirmation (lines 244-252) are onlyOwner; owner() is the GovernanceRouter proxy 0x3009c99d370b780304d2098196f1ebf779a4777a, whose inRecovery() is true (recoveryActiveAt 1668451007, 2022-11-14), so its recovery manager, the 2-of-3 Safe 0xda2f881f7f4e9d2b9559f97c7670472a85c1986a, can executeGovernanceActions with local calls (GovernanceRouter.sol lines 168-180, 250-273). The same router owns the UpgradeBeaconController 0xdb378579c2af11817eea21474a39f95b5b9dfd7e, the only caller the beacon lets upgrade. The XAppConnectionManager 0xfe8874778f946ac2990a29eba3cfd50760593b2f enrolls this address as the replica of domain 1635148152 at the block. The committed root at the block is the one an Update event set at block 16,450,999 (confirmable from 2023-01-20); an update replaces the committed root, so none has run since, and the signed path is dormant until the updater signs again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an updater with code: neither isValidSignature selector is in the implementation's code, and _isUpdaterSignature has no code branch.
- Ruled out: an unused implementation: this address is a proxy with its own state (updater, committedRoot, state() = 1) and the connection manager 0xfe8874778f946ac2990a29eba3cfd50760593b2f maps domain 1635148152 to it.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas; no replay is on record for this address.
- Ruled out: a fault usable today from the tokens it holds (144 DAI, 162.6 FRAX): the implementation's code has no transfer selector, so no function of the replica moves them; only an upgrade could.

### Questions

- Whose are the 144 DAI and 162.6 FRAX this address holds at the block? Only the Transfer logs into it show who sent them; the replica is not built to hold tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
