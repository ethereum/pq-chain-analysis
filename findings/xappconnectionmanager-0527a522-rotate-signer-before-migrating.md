---
id: xappconnectionmanager-0527a522-rotate-signer-before-migrating
format: 2
title: Watchers must be replaced before they move their accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a watcher moves to real code; the owner can permit a new watcher key or unenroll replicas
  itself.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0527a522e186859dfdce6d62a2577e3dbbf8e8f3'
  name: XAppConnectionManager
  code: verified
  code_url: https://etherscan.io/address/0x0527a522e186859dfdce6d62a2577e3dbbf8e8f3#code
  copies: 12
  family: 5811e41594f7738b47a98f72d8bd609d
  upgradeable: 'no'
  admin: '0x507b0ced6a8f435866c5c578cc17c29e22307a0a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Give a new watcher key permission with setWatcherPermission before any watcher's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0527a522e186859dfdce6d62a2577e3dbbf8e8f3'
  file: contracts/XAppConnectionManager.sol
  line: 219
  has: return ECDSA.recover(_digest, _signature);
  says: the watcher is recovered from the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: perm
  source: '0x0527a522e186859dfdce6d62a2577e3dbbf8e8f3'
  file: contracts/XAppConnectionManager.sol
  lines:
  - 104
  - 106
  has: require(watcherPermissions[_watcher][_domain], "!valid watcher");
  says: the recovered watcher must hold permission for the domain before the replica is unenrolled
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0527a522e186859dfdce6d62a2577e3dbbf8e8f3'
  file: contracts/XAppConnectionManager.sol
  lines:
  - 148
  - 155
  has: watcherPermissions[_watcher][_domain] = _access;
  says: the owner sets or clears any watcher's permission
  for:
  - action
  - evidence-2
  - justification
- id: ownerunenroll
  source: '0x0527a522e186859dfdce6d62a2577e3dbbf8e8f3'
  file: contracts/XAppConnectionManager.sol
  line: 138
  has: function ownerUnenrollReplica(address _replica) external onlyOwner {
  says: the owner can unenroll a replica without a signature
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x0527a522e186859dfdce6d62a2577e3dbbf8e8f3'
  fn: owner()(address)
  is: '0x507b0ced6a8f435866c5c578cc17c29e22307a0a'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x507b0ced6a8f435866c5c578cc17c29e22307a0a'
  is: 116
  says: the owner has sent 116 transactions
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x507b0ced6a8f435866c5c578cc17c29e22307a0a'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: r-eth
  call: '0x0527a522e186859dfdce6d62a2577e3dbbf8e8f3'
  fn: domainToReplica(uint32)(address)
  args:
  - 6648936
  is: '0x0000000000000000000000000000000000000000'
  says: no replica is enrolled for domain 6648936
  for:
  - what
- id: r-celo
  call: '0x0527a522e186859dfdce6d62a2577e3dbbf8e8f3'
  fn: domainToReplica(uint32)(address)
  args:
  - 1667591279
  is: '0x0000000000000000000000000000000000000000'
  says: no replica is enrolled for domain 1667591279
  for:
  - what
- id: r-poly
  call: '0x0527a522e186859dfdce6d62a2577e3dbbf8e8f3'
  fn: domainToReplica(uint32)(address)
  args:
  - 1886350457
  is: '0x0000000000000000000000000000000000000000'
  says: no replica is enrolled for domain 1886350457
  for:
  - what
- id: r-avax
  call: '0x0527a522e186859dfdce6d62a2577e3dbbf8e8f3'
  fn: domainToReplica(uint32)(address)
  args:
  - 1635148152
  is: '0x0000000000000000000000000000000000000000'
  says: no replica is enrolled for domain 1635148152
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0527a522, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Nomad xAppConnectionManager: unenrollReplica recovers a watcher''s ECDSA signature and checks watcherPermissions
    (no ERC-1271); the live owner can permit a new watcher key or unenroll replicas directly. PQ-17, INFORMATIONAL,
    dormant: no replica is enrolled under the 17 domains read. Stays a candidate with the open question of which
    watchers hold permission. Kept; the refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unenrollReplica (XAppConnectionManager.sol:83-107) needs an ECDSA-recovered watcher with permission; owner-only setWatcherPermission (148-155) adds keys; empty replicas stated"
  claims: "3255b4b6bb3e1ff45134aadd0adbfe2d87793e8286069eb515f9c0bd00cf2394"
related: []
---

## What happens

This registry lets a permitted watcher unenroll a replica by an ECDSA signature. A watcher whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. The owner can still unenroll replicas directly. No replica is enrolled under the domains read at this block.

## Evidence

- [unenrollReplica](https://etherscan.io/address/0x0527a522e186859dfdce6d62a2577e3dbbf8e8f3#code) recovers the watcher with ECDSA and requires its permission for the domain.
- The [owner](https://etherscan.io/address/0x507b0ced6a8f435866c5c578cc17c29e22307a0a), an account that has sent 116 transactions, sets watcher permissions and can unenroll replicas.

## Reviewer notes

### Mechanism

unenrollReplica (XAppConnectionManager.sol, lines 83-107) takes the replica enrolled for the domain, checks the updater it names, recovers the watcher from the signature over (homeDomainHash, domain, updater) with OpenZeppelin ECDSA (line 219) and requires watcherPermissions[watcher][domain] (line 104) before removing the replica. setWatcherPermission (lines 148-155, onlyOwner) sets or clears a watcher's permission per domain; ownerUnenrollReplica (line 138) and ownerEnrollReplica (lines 122-132) let the owner do the same act without a signature. The owner is an account without code (nonce 116 at the block). At the block domainToReplica is empty for domains 6648936, 1667591279, 1886350457 and 1635148152 (the ASCII codes of eth, celo, poly, avax), so unenrollReplica reverts there today; the owner can enroll a replica again, so the path is idle, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for a watcher with code: the bundled OpenZeppelin ECDSA library only calls ecrecover, and unenrollReplica has no other branch.
- Ruled out: a closed path: domainToReplica is empty for the domains read, but the owner is an account without code that has sent transactions and can call ownerEnrollReplica.
- Ruled out: a rated issue: no fixed gas is given to the recovery (OpenZeppelin ECDSA uses the ecrecover builtin), and the watcher signature releases no funds another party relies on; the contract holds no ETH.
- Ruled out: the Home and Replica contracts in the same source bundle verify updater signatures, but they are other addresses; this card covers only the watcher check here.

### Questions

- Which watchers hold permission, and is any replica enrolled under a domain not read here? Only WatcherPermissionSet and ReplicaEnrolled logs of this address show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
