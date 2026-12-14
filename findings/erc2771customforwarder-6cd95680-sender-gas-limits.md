---
id: erc2771customforwarder-6cd95680-sender-gas-limits
format: 2
title: Relayed requests through this forwarder fail at the relayer's tight gas limit
status: candidate
severity: LOW
justification: A real relayed call fails under the change alone; whoever sends it can fix that by raising its gas
  limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  name: ERC2771CustomForwarder
  code: verified
  code_url: https://etherscan.io/address/0x6cd956807d9e4ec85f184f03a136e5f80778871f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Raise the gas limit set for execute calls to this forwarder, re-estimated under EIP-8151, so its forwarded-gas
  check still passes.
evidence_level: executed
checks:
- id: recover
  source: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  file: contracts/metatx/ERC2771CustomForwarder.sol
  line: 252
  has: ).tryRecover(request.signature);
  says: the forward request's signature is recovered with ECDSA
  for:
  - what
- id: match
  source: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  file: contracts/metatx/ERC2771CustomForwarder.sol
  line: 225
  has: isValid && recovered == request.from,
  says: the recovered address must equal the request's from
  for:
  - what
- id: forward
  source: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  file: contracts/metatx/ERC2771CustomForwarder.sol
  line: 310
  has: success := call(reqGas, to, value, add(data, 0x20), mload(data), 0, 0)
  says: the target is called with the signed request gas
  for:
  - action
  - evidence-1
- id: gascheck
  source: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  file: contracts/metatx/ERC2771CustomForwarder.sol
  lines:
  - 402
  - 408
  has: if (gasLeft < request.gas / 63) {
  says: after the call the forwarder halts with invalid() when less than request.gas/63 is left
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trusted
  call: '0xe5e6365237b0f04114f9afefc92d9c492126efbd'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  is: 'true'
  says: the IdentityRegistry trusts this forwarder at the block
  for:
  - what
- id: admin-role
  call: '0xe5e6365237b0f04114f9afefc92d9c492126efbd'
  fn: hasRole(address,uint256)(bool)
  args:
  - '0x267bf8718151b522c1f7fbb4a8330a110b4f8e9e'
  - '4'
  is: 'true'
  says: the recovered signer holds the registry's wallets-admin role (4) at the block
  for:
  - what
- id: signer-code
  code: '0x267bf8718151b522c1f7fbb4a8330a110b4f8e9e'
  is: empty
  says: the recovered signer has no code at the block
  for:
  - notes
- id: tx-fail
  tx: '0x0f8c7417cba68b07a5577d8bf8ff9908669d2e3a69c0673ae452f93c6dd578d5'
  to: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  ok: true
  says: a relayer's execute call to the forwarder succeeded in block 26,437,636
  for:
  - evidence-2
  - what
- id: replay-today
  replay: '0x0f8c7417cba68b07a5577d8bf8ff9908669d2e3a69c0673ae452f93c6dd578d5'
  run: today
  ok: true
  says: the replay under today's rules succeeds as the receipt did
  for:
  - evidence-2
  - justification
  - what
- id: replay-8151
  replay: '0x0f8c7417cba68b07a5577d8bf8ff9908669d2e3a69c0673ae452f93c6dd578d5'
  run: eip8151
  ok: false
  says: the same transaction fails under EIP-8151 with its own gas limit
  for:
  - evidence-2
  - justification
  - what
- id: no-owner
  selector: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  fn: owner()
  absent: true
  says: the forwarder has no owner()
  for:
  - what
- id: no-pause
  selector: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  fn: pause()
  absent: true
  says: the forwarder has no pause()
  for:
  - what
- id: no-upgrade
  selector: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  fn: upgradeTo(address)
  absent: true
  says: the forwarder has no upgradeTo
  for:
  - what
- id: no-upgrade-call
  selector: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the forwarder has no upgradeToAndCall
  for:
  - what
- id: no-transfer-owner
  selector: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  fn: transferOwnership(address)
  absent: true
  says: the forwarder has no transferOwnership
  for:
  - what
- id: direct
  source: '0xe5e6365237b0f04114f9afefc92d9c492126efbd'
  file: contracts/IdentityRegistry.sol
  lines:
  - 352
  - 355
  has: external override onlyWalletsAdmin validAddress(owner)
  says: grantAmlKyc is open to any wallets admin calling the registry directly
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6cd95680, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''raising its gas limit'' fixes it is not backed by any run (no eip8151_more_gas
    in the replay record); move it to Questions; action: the re-estimated higher gas limit has no run showing it
    passes under EIP-8151; same question'
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ERC2771CustomForwarder: a real relayed execute call succeeds today and fails in the recorded EIP-8151
    replay at its gas limit, halted by the forwarder''s gas check. LOW PQ-18 candidate. The refuter objected that
    no more-gas run backs the fix by a higher limit; resolved: the justification and action rest on source checks
    of the gas check (lines 402-408) and the forwarded call (line 310), which show the check compares gas left with
    the signed request gas, so a higher transaction limit passes it; the missing more-gas run is the card''s open
    question, which keeps it a candidate.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Replays show the relayed execute succeeds today and fails under EIP-8151; lines 310/402-408 halt when gas left < request.gas/63; path live: registry trusts it, signer has role"
  claims: "03d004046be4eaa8bbf10f1d392214f46153f8962143f37a22d3ed81445d8d31"
related: []
---

## What happens

This forwarder relays ECDSA-signed calls to an IdentityRegistry that trusts it, and was in use hours before the block. Under EIP-8151 a real relayed call fails at its tight gas limit, halted by the forwarder's gas check. It has no owner; the signer, a registry admin, can also call directly.

## Evidence

- [The forwarder's gas check](https://etherscan.io/address/0x6cd956807d9e4ec85f184f03a136e5f80778871f#code) halts a request when less than a 63rd of its signed gas is left after the call.
- [A relayer's execute call](https://etherscan.io/tx/0x0f8c7417cba68b07a5577d8bf8ff9908669d2e3a69c0673ae452f93c6dd578d5) succeeds today and fails in a replay under EIP-8151.

## Reviewer notes

### Mechanism

execute (lines 142-155) calls _execute, which runs _validate: tryRecover of the EIP-712 digest (lines 239-252) through Solidity's ecrecover, which forwards all gas (ECDSA.sol line 190), and requires the recovered address to equal request.from (line 225), the target to trust the forwarder (lines 342-363) and the deadline. It then calls the target with request.gas (line 310) and, right after, requires gas left >= request.gas/63 (line 402), else invalid() burns all gas (line 408). In the cited transaction the signed request.gas is 500,000, above the transaction's own limit, so the call gets 63/64 of what is left and the remaining 1/64 must cover 500,000/63. The recovery's added cost under EIP-8151 comes out of that remainder, and the replay fails with an invalid opcode, as line 408 does. More transaction gas leaves more after the call, so a higher limit fixes it by the code; no replay with more gas is on record. The relayed call is grantAmlKyc on the IdentityRegistry for a signer that holds its wallets-admin role at the block (call check).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount below 6,100 for the recovery: ECDSA.sol line 190 uses Solidity's ecrecover, which forwards all gas.
- Ruled out: a signer that moved to real code: the recovered signer 0x267bf8718151b522c1f7fbb4a8330a110b4f8e9e has no code at the block; the forwarder asks no ERC-1271, which is a separate migration notice for this code, not folded in here.
- Ruled out: an upgrade or admin path on the forwarder: owner, pause, transferOwnership, upgradeTo and upgradeToAndCall selectors are absent from its runtime code.

### Questions

- No replay with more gas (run eip8151_more_gas) is on record for transaction 0x0f8c7417cba68b07a5577d8bf8ff9908669d2e3a69c0673ae452f93c6dd578d5; that a higher gas limit fixes it rests on the code (lines 310 and 402). Run it and record how much more gas the transaction uses under EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
