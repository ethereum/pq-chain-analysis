---
id: contract-12d4f771-signer-quorum
format: 2
title: "NeoX bridge tunnel unlocks tokens on three executors' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Three forged executor keys unlock the tokens held; the tunnel's admin can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3#code
  proxy_of: "0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the tunnel to check post-quantum executor signatures."
evidence_level: bytecode
checks:
- id: "execs"
  call: "0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3"
  fn: "getActiveExecutors()(address[],uint256,uint256,uint256)"
  is: [["0x4BD2Cd70e77cd71fD79a4d0C5a63D88bA4Fc2675", "0xB4DAa52e4074931c4F297A5aB65a31f2678386BB", "0x0014Eb4Ac6Dd1473b258d088E6EF214b2BCdc53C", "0x9E498DD03c5E984C105E83221AA911DEC4844dB5"], 3, 1, 0]
  says: "four stored executors, threshold 3, active since 1, index 0"
  for:
  - evidence-1
  - what
- id: "ecdsa"
  bytecode: "0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae"
  has: "838052039060015afa"
  says: "the implementation calls address 1 with STATICCALL (the ecrecover precompile)"
  for:
  - evidence-2
  - what
- id: "msg-lock"
  bytecode: "0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae"
  has: "5369676e20746f20657865637574652061206c6f636b2d6d696e743a0a"
  says: "the implementation holds the lock-mint signing message"
  for:
  - evidence-2
- id: "msg-update"
  bytecode: "0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae"
  has: "5369676e20746f20757064617465206578656375746f727320746f3a0a"
  says: "the implementation holds the update-executors signing message"
  for:
  - evidence-2
- id: "lockmode"
  call: "0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3"
  fn: "IS_LOCK_MODE()(bool)"
  is: true
  says: "the tunnel runs in lock mode"
  for:
  - what
- id: "admin"
  call: "0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3"
  fn: "getAdmin()(address)"
  is: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  says: "the admin is one of the four executors"
  for:
  - justification
  - action
  - admin
- id: "name"
  call: "0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3"
  fn: "getTunnelName()(string)"
  is: "NeoX Bridge"
  says: "the tunnel's name is NeoX Bridge"
  for:
  - notes
  - justification
  - what
- id: "execunlock"
  call: "0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3"
  fn: "executeUnlock(bytes32,bytes32[],bytes32[],address[],uint256)()"
  args: ["0x000000000000020100000000000f424000000000000000000000000000000000", ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000"], ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000"], ["0x4BD2Cd70e77cd71fD79a4d0C5a63D88bA4Fc2675", "0xB4DAa52e4074931c4F297A5aB65a31f2678386BB", "0x0014Eb4Ac6Dd1473b258d088E6EF214b2BCdc53C"], 0]
  override:
    "0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3":
      stateDiff:
        "0xc48151296565b7862b988c0989a8dcd55a703ec6de57e6e19f3cb2219b8687f1": "0x00000000000000000000000000000000000000000000000000000000000000aa"
  reverts_with: "0x82d4ed4e"
  says: "executeUnlock with a proposed request reaches the executor signature check and reverts EInvalidSignature"
  for:
  - notes
  - justification
  - what
- id: "detached"
  call: "0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3"
  fn: "detached()(bool)"
  is: true
  says: "the tunnel is detached at the block"
  for:
  - notes
  - justification
  - what
- id: "upgrade"
  call: "0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3"
  fn: "upgradeToAndCall(address,bytes)()"
  args: ["0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae", "0x"]
  from: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  reverts: false
  says: "the admin can call upgradeToAndCall at the block"
  is: "None"
  for:
  - notes
  - justification
  - what
- id: "exec0-code"
  code: "0x4bd2cd70e77cd71fd79a4d0c5a63d88ba4fc2675"
  is: "empty"
  says: "executor 0x4BD2Cd70e77cd71fD79a4d0C5a63D88bA4Fc2675 has no code"
  for:
  - notes
  - justification
  - what
- id: "exec0-nonce"
  nonce: "0x4bd2cd70e77cd71fd79a4d0c5a63d88ba4fc2675"
  says: "executor 0x4BD2Cd70e77cd71fD79a4d0C5a63D88bA4Fc2675 nonce is 98"
  for:
  - notes
  - justification
  - what
  min: 98
- id: "exec1-code"
  code: "0xb4daa52e4074931c4f297a5ab65a31f2678386bb"
  is: "empty"
  says: "executor 0xB4DAa52e4074931c4F297A5aB65a31f2678386BB has no code"
  for:
  - notes
  - justification
  - what
- id: "exec2-code"
  code: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  is: "empty"
  says: "executor 0x0014Eb4Ac6Dd1473b258d088E6EF214b2BCdc53C has no code"
  for:
  - notes
  - justification
  - what
- id: "exec2-nonce"
  nonce: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  says: "executor 0x0014Eb4Ac6Dd1473b258d088E6EF214b2BCdc53C nonce is 882"
  for:
  - notes
  - justification
  - what
  min: 882
- id: "exec3-code"
  code: "0x9e498dd03c5e984c105e83221aa911dec4844db5"
  is: "empty"
  says: "executor 0x9E498DD03c5E984C105E83221AA911DEC4844dB5 has no code"
  for:
  - notes
  - justification
  - what
- id: "exec3-nonce"
  nonce: "0x9e498dd03c5e984c105e83221aa911dec4844db5"
  says: "executor 0x9E498DD03c5E984C105E83221AA911DEC4844dB5 nonce is 43"
  for:
  - notes
  - justification
  - what
  min: 43
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode read: four executor keys, threshold 3, unlock reaches their check; detached and admin upgrade succeeds, question answered; MEDIUM per step 3."
  claims: "9013dec441ad3bcea9153f2c3580322dc69d0f0e086e8e3633288009c05a2e28"
related:
- contract-12d4f771-rotate-signer-before-migrating
---

## What happens

This NeoX bridge tunnel locks and unlocks tokens when three of its four executors have signed with ECDSA. A quantum attacker who derives three keys can unlock what the tunnel holds and choose the next executors.

## Evidence

- [Address](https://etherscan.io/address/0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3) reports four executors, threshold 3; executeLock and executeUnlock, with a proposed request, revert EInvalidSignature on three zero signatures.
- [Implementation](https://etherscan.io/address/0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae#code) is unverified; its code calls ecrecover and carries the lock-mint and update-executors signing messages.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to 0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae; the running implementation is unverified (20,111 bytes) and newer than the verified source. getActiveExecutors returns four EOA executors (0x4BD2Cd70..., 0xB4DAa52e..., 0x0014Eb4A..., 0x9E498DD0...) with threshold 3, activeSince 1, index 0; getAdmin returns 0x0014Eb4A..., one of them. executeLock/executeUnlock build an EIP-191 digest and call _checkMultiSignatures: _checkExecutorsForIndex (threshold, active window, unique members of the stored set), then __checkSignature per executor: staticcall to address 1 (ecrecover) compared with the executor; mismatch reverts EInvalidSignature 0x82d4ed4e. updateExecutors builds its own digest and calls the same check, so three of the four current executors can replace the set. upgradeTunnel is onlyProxy and onlyAdmin and calls hub 0x690357e6...; the hub's currentTBMVersion is 20250620 and that call reverts EDeploy 0x1eeef681. upgradeToAndCall is onlyAdmin and requires the detached flag (slot 0 = 1 since block 26,053,947); it succeeds from the admin. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the admin. The implementation is upgradeable: the tunnel is detached at the block, and upgradeToAndCall from the admin, a live key account that is also an executor, succeeds. All four executors are key accounts without code; an unlock with a proposed request reaches their signature check.

### Checks

- eth_getCode at block 26,700,000: 897 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify for 0x12d4f7718df67ddb7fad57c1e5166d3cdfc0d3a3: verified, name DelayedERC1967Proxy
- Sourcify and Etherscan for 0x6379cf5bb3979e0a3ffac86cf4656d67c63e98ae: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the executors, the threshold, the detached flag and the admin's upgrade read at the block; the question on the upgrade path answered; MEDIUM kept (exposure rubric, step 3: an upgrade by the admin).