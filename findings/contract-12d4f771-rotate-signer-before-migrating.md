---
id: contract-12d4f771-rotate-signer-before-migrating
format: 2
title: "NeoX bridge users' funds lock if two of four executors take real code"
status: confirmed
severity: HIGH
justification: "If two executors take real code, users' releases stop; only the live admin's upgrade prevents a lock."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3'
  code: bytecode
  code_url: https://etherscan.io/address/0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3#code
  proxy_of: '0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Rotate any executor key with updateExecutors before its account takes real code, or upgrade the code."
evidence_level: bytecode
checks:
- id: name
  call: '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3'
  fn: getTunnelName()(string)
  is: NeoX Bridge
  says: the tunnel's name is NeoX Bridge
  for:
  - what
- id: lockmode
  call: '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3'
  fn: IS_LOCK_MODE()(bool)
  is: true
  says: the tunnel runs in lock mode
  for:
  - what
- id: execs
  call: '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3'
  fn: getActiveExecutors()(address[],uint256,uint256,uint256)
  is:
  - - '0x4BD2Cd70e77cd71fD79a4d0C5a63D88bA4Fc2675'
    - '0xB4DAa52e4074931c4F297A5aB65a31f2678386BB'
    - '0x0014Eb4Ac6Dd1473b258d088E6EF214b2BCdc53C'
    - '0x9E498DD03c5E984C105E83221AA911DEC4844dB5'
  - 3
  - 1
  - 0
  says: four stored executors, threshold 3, active since 1, index 0
  for:
  - evidence-1
  - justification
  - what
- id: admin
  call: '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3'
  fn: getAdmin()(address)
  is: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  says: the admin is one of the four executors
  for:
  - action
  - admin
  - evidence-3
  - what
- id: threshold
  call: '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3'
  fn: updateExecutors(address[],uint256,uint256,bytes32[],bytes32[],address[],uint256)()
  args:
  - - '0x00000000000000000000000000000000000000aa'
  - 1
  - 1795142279
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0x4BD2Cd70e77cd71fD79a4d0C5a63D88bA4Fc2675'
    - '0xB4DAa52e4074931c4F297A5aB65a31f2678386BB'
  - 0
  reverts_with: '0xafb75758'
  says: two executors are below the threshold (EThreshold)
  for:
  - what
- id: rotate
  call: '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3'
  fn: updateExecutors(address[],uint256,uint256,bytes32[],bytes32[],address[],uint256)()
  args:
  - - '0x00000000000000000000000000000000000000aa'
  - 1
  - 1795142279
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0x4BD2Cd70e77cd71fD79a4d0C5a63D88bA4Fc2675'
    - '0xB4DAa52e4074931c4F297A5aB65a31f2678386BB'
    - '0x0014Eb4Ac6Dd1473b258d088E6EF214b2BCdc53C'
  - 0
  reverts_with: '0x82d4ed4e'
  says: three current executors pass the threshold and membership checks, then fail the signature check (EInvalidSignature)
  for:
  - action
  - justification
  - what
- id: nonexec
  call: '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3'
  fn: updateExecutors(address[],uint256,uint256,bytes32[],bytes32[],address[],uint256)()
  args:
  - - '0x00000000000000000000000000000000000000aa'
  - 1
  - 1795142279
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0x4BD2Cd70e77cd71fD79a4d0C5a63D88bA4Fc2675'
    - '0xB4DAa52e4074931c4F297A5aB65a31f2678386BB'
    - '0x00000000000000000000000000000000000000bb'
  - 0
  reverts_with: '0x3f7d305c'
  says: an address outside the stored set is rejected (ENotExecutor)
  for:
  - notes
- id: execlock
  call: '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3'
  fn: executeLock(bytes32,bytes32[],bytes32[],address[],uint256)()
  args:
  - '0x000000000000010100000000000f424000000000000000000000000000000000'
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0x4BD2Cd70e77cd71fD79a4d0C5a63D88bA4Fc2675'
    - '0xB4DAa52e4074931c4F297A5aB65a31f2678386BB'
    - '0x0014Eb4Ac6Dd1473b258d088E6EF214b2BCdc53C'
  - 0
  override:
    '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3':
      stateDiff:
        '0x26b3d0b6509dbb55d20f53d16f7d826b9df624d40eb7597ee606093939d2c95d': '0x00000000000000000000000000000000000000000000000000000000000000aa'
  reverts_with: '0x82d4ed4e'
  says: executeLock with a proposed request reaches the executor signature check and reverts EInvalidSignature
  for:
  - evidence-1
  - what
- id: execunlock
  call: '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3'
  fn: executeUnlock(bytes32,bytes32[],bytes32[],address[],uint256)()
  args:
  - '0x000000000000020100000000000f424000000000000000000000000000000000'
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0x4BD2Cd70e77cd71fD79a4d0C5a63D88bA4Fc2675'
    - '0xB4DAa52e4074931c4F297A5aB65a31f2678386BB'
    - '0x0014Eb4Ac6Dd1473b258d088E6EF214b2BCdc53C'
  - 0
  override:
    '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3':
      stateDiff:
        '0xc48151296565b7862b988c0989a8dcd55a703ec6de57e6e19f3cb2219b8687f1': '0x00000000000000000000000000000000000000000000000000000000000000aa'
  reverts_with: '0x82d4ed4e'
  says: executeUnlock with a proposed request reaches the executor signature check and reverts EInvalidSignature
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae'
  has: 838052039060015afa
  says: the implementation calls address 1 with STATICCALL (the ecrecover precompile)
  for:
  - evidence-2
  - what
- id: msg-lock
  bytecode: '0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae'
  has: 5369676e20746f20657865637574652061206c6f636b2d6d696e743a0a
  says: the implementation holds the lock-mint signing message
  for:
  - evidence-2
- id: msg-unlock
  bytecode: '0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae'
  has: 5369676e20746f20657865637574652061206275726e2d756e6c6f636b3a0a
  says: the implementation holds the burn-unlock signing message
  for:
  - notes
- id: msg-update
  bytecode: '0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae'
  has: 5369676e20746f20757064617465206578656375746f727320746f3a0a
  says: the implementation holds the update-executors signing message
  for:
  - evidence-2
- id: sel-lock
  selector: '0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae'
  fn: executeLock(bytes32,bytes32[],bytes32[],address[],uint256)
  says: executeLock is present in the implementation
  for:
  - notes
- id: sel-unlock
  selector: '0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae'
  fn: executeUnlock(bytes32,bytes32[],bytes32[],address[],uint256)
  says: executeUnlock is present in the implementation
  for:
  - notes
- id: sel-update
  selector: '0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae'
  fn: updateExecutors(address[],uint256,uint256,bytes32[],bytes32[],address[],uint256)
  says: updateExecutors is present in the implementation
  for:
  - notes
- id: sel-upgrade
  selector: '0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae'
  fn: upgradeToAndCall(address,bytes)
  says: upgradeToAndCall is present in the implementation
  for:
  - notes
- id: sel-upgrade-tunnel
  selector: '0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae'
  fn: upgradeTunnel(uint64)
  says: upgradeTunnel is present in the implementation
  for:
  - notes
- id: detached
  call: '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3'
  fn: detached()(bool)
  is: true
  says: the tunnel is detached at the block
  for:
  - evidence-3
  - what
- id: detach-off
  storage: '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3'
  slot: '0x0'
  at: 26053946
  is: '0x0'
  says: the detached flag was clear at block 26,053,946
  for:
  - notes
- id: detach-on
  storage: '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3'
  slot: '0x0'
  at: 26053947
  is: '0x1'
  says: the detached flag was set at block 26,053,947
  for:
  - notes
- id: upgrade
  call: '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae'
  - 0x
  from: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  reverts: false
  says: the admin can call upgradeToAndCall at the block
  is: null
  for:
  - action
  - evidence-3
  - justification
  - what
- id: upgrade-gate
  call: '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3'
  fn: upgradeTunnel(uint64)()
  args:
  - 20260925
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0x03033192'
  says: upgradeTunnel is admin-gated (EOnlyAdmin)
  for:
  - notes
- id: hubver
  call: '0x690357e684f7661911ced0f857a5920e983853ab'
  fn: currentTBMVersion()(uint64)
  is: 20250620
  says: the hub's current TunnelBoringMachine version is 20250620
  for:
  - notes
- id: hubfail
  call: '0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3'
  fn: upgradeTunnel(uint64)()
  args:
  - 20250620
  from: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  reverts_with: '0x1eeef681'
  says: the hub upgrade path reverts EDeploy at the block
  for:
  - notes
- id: exec0-code
  code: '0x4bd2cd70e77cd71fd79a4d0c5a63d88ba4fc2675'
  is: empty
  says: executor 0x4BD2Cd70e77cd71fD79a4d0C5a63D88bA4Fc2675 has no code
  for:
  - notes
- id: exec0-nonce
  nonce: '0x4bd2cd70e77cd71fd79a4d0c5a63d88ba4fc2675'
  is: 98
  says: executor 0x4BD2Cd70e77cd71fD79a4d0C5a63D88bA4Fc2675 nonce is 98
  for:
  - notes
- id: exec1-code
  code: '0xb4daa52e4074931c4f297a5ab65a31f2678386bb'
  is: empty
  says: executor 0xB4DAa52e4074931c4F297A5aB65a31f2678386BB has no code
  for:
  - notes
- id: exec1-nonce
  nonce: '0xb4daa52e4074931c4f297a5ab65a31f2678386bb'
  is: 0
  says: executor 0xB4DAa52e4074931c4F297A5aB65a31f2678386BB nonce is 0
  for:
  - notes
- id: exec2-code
  code: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  is: empty
  says: executor 0x0014Eb4Ac6Dd1473b258d088E6EF214b2BCdc53C has no code
  for:
  - notes
- id: exec2-nonce
  nonce: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  is: 882
  says: executor 0x0014Eb4Ac6Dd1473b258d088E6EF214b2BCdc53C nonce is 882
  for:
  - notes
- id: exec3-code
  code: '0x9e498dd03c5e984c105e83221aa911dec4844db5'
  is: empty
  says: executor 0x9E498DD03c5E984C105E83221AA911DEC4844dB5 has no code
  for:
  - notes
- id: exec3-nonce
  nonce: '0x9e498dd03c5e984c105e83221aa911dec4844db5'
  is: 43
  says: executor 0x9E498DD03c5E984C105E83221AA911DEC4844dB5 nonce is 43
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-12d4f771, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: NeoX Bridge lock tunnel proxy (897 bytes, EIP-1967 implementation 0x6379cf5b unverified, 20,111
    bytes; admin 0x0014eb4a..., one of the executors): executeLock and executeUnlock are open to any caller and
    require ECDSA signatures of 3 of 4 stored executors (set index 0, threshold 3; all four are EOAs); an executor
    whose account takes real code stops counting and the submitter cannot make it vouch, so users'' lock and unlock
    requests carrying its signature fail. updateExecutors replaces the whole set on 3 current executor signatures,
    and the admin can call upgradeToAndCall (detached is true, slot 0 = 1 since block 26,053,947); upgradeTunnel
    through the hub reverts EDeploy because the hub version is 20250620. Moved from signer-upgrade-only to rotate-signer-before-migrating,
    PQ-17 INFORMATIONAL, impact liveness, unfixed: third-party; candidate (bytecode evidence; implementation unverified).
    Refuter agreed with no objection; no correction by the reader. Card checked and accepted.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 37 checks hold at block 26,438,999: the proxy reports four executors (threshold 3), executeLock/executeUnlock revert EInvalidSignature, and the admin can upgradeToAndCall with detached set."
  claims: "d311ffcd085367353f115bed7f89c168f2fdb10fc3fcd873014a91145898ea1b"
- who: "skylenet:T-01a2bf16-6f09-7421-9abd-d8b79264237a, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 4 executors/threshold 3, admin upgrade, detached flag and signature checks match."
  claims: "48522b169465932dbc9640c26280f5df4df9d9a51a8bfcb2a34b0fa9dd3f14b3"
---

## What happens

NeoX Bridge's lock tunnel holds what users send and releases it on three of four executors' signatures. If two take real code, releases stop, and so does the change of executors, which needs the same three. Users can't make an executor vouch. Only the admin's upgrade can still help.

## Evidence

- [Address](https://etherscan.io/address/0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3) reports four executors, threshold 3; executeLock and executeUnlock, with a proposed request, revert EInvalidSignature on three zero signatures.
- [Implementation](https://etherscan.io/address/0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae#code) is unverified; its code calls ecrecover and carries the lock-mint and update-executors signing messages.
- [getAdmin](https://etherscan.io/address/0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3) returns one of the executors; the tunnel is detached, so the admin can call upgradeToAndCall.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to 0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae; the running implementation is unverified (20,111 bytes) and newer than the verified source. getActiveExecutors returns four EOA executors (0x4BD2Cd70..., 0xB4DAa52e..., 0x0014Eb4A..., 0x9E498DD0...) with threshold 3, activeSince 1, index 0; getAdmin returns 0x0014Eb4A..., one of them. executeLock/executeUnlock build an EIP-191 digest and call _checkMultiSignatures: _checkExecutorsForIndex (threshold, active window, unique members of the stored set), then __checkSignature per executor: staticcall to address 1 (ecrecover) compared with the executor; mismatch reverts EInvalidSignature 0x82d4ed4e. updateExecutors builds its own digest and calls the same check, so three of the four current executors can replace the set. upgradeTunnel is onlyProxy and onlyAdmin and calls hub 0x690357e6...; the hub's currentTBMVersion is 20250620 and that call reverts EDeploy 0x1eeef681. upgradeToAndCall is onlyAdmin and requires the detached flag (slot 0 = 1 since block 26,053,947); it succeeds from the admin. The amended vouch does not help: users submit the signatures and cannot make an executor vouch.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH (#6011): users' locked funds come back only on the executors' signatures. The admin's upgrade succeeds from the admin (the tunnel is detached): an update path, not a way out users can take.

### Checks

- Ruled out: Not fixed in code: updateExecutors (0x9c20c97c) replaces the stored set when three of four current executors sign; with three executors and zero signatures it passes threshold and membership and reverts EInvalidSignature (0x82d4ed4e).
- Ruled out: Not closed: the four executors are EOAs (nonces 98, 0, 882, 43); the admin 0x0014eb4a... is one of them; executeLock/executeUnlock have no caller gate and reach the signature check.
- Ruled out: Detached: slot 0 = 1 at the block, 0 at block 26,053,946, 1 at 26,053,947; detached() returns true; the flag gates upgradeToAndCall (which requires it) and does not gate executeLock, executeUnlock or updateExecutors; upgradeToAndCall from the admin with the current implementation succeeds.
- Ruled out: Hub path: upgradeTunnel is admin-gated and calls hub 0x690357e6...; currentTBMVersion is 20250620 and upgradeTunnel(20250620) from the admin reverts EDeploy (0x1eeef681), so the working upgrade path is upgradeToAndCall.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
