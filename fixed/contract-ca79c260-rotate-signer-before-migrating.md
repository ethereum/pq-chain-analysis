---
id: contract-ca79c260-rotate-signer-before-migrating
format: 2
title: Heartbeat contract stops if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can rotate the signer first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xca79c2600079f555d7b02808b14a341f14714454"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xca79c2600079f555d7b02808b14a341f14714454#code
  proxy_of: "0x5e461f1045e9023871abda40c8243631a1ef6f6b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Rotate the heartbeat signer with the owner's setter before the current signer's account takes real code.
evidence_level: trace
checks:
- id: impl-slot
  storage: '0xca79c2600079f555d7b02808b14a341f14714454'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005e461f1045e9023871abda40c8243631a1ef6f6b'
  says: the contract's EIP-1967 slot names the logic 0x5e461f10
  for:
  - what
- id: signer
  call: '0xca79c2600079f555d7b02808b14a341f14714454'
  data: '0xe9e974b8'
  is: '0x0000000000000000000000001d77d1461c642829ddb058747848e840f275d2bf'
  says: the contract stores one heartbeat signer, 0x1d77...d2bf
  for:
  - what
  - evidence-1
- id: signer-code
  code: '0x1d77d1461c642829ddb058747848e840f275d2bf'
  is: empty
  says: the signer is a plain account today
  for:
  - justification
- id: beat-tx
  tx: '0xbdaaf2d20b97b75e345b2443a405402b38a0bafdb9eb75f44086a896797d7d75'
  to: '0xca79c2600079f555d7b02808b14a341f14714454'
  ok: true
  says: a heartbeat through 0xb1d7d0f1 succeeded; its trace recovers 0x1d77...d2bf with ecrecover
  for:
  - what
  - evidence-1
- id: last-beat
  call: '0xca79c2600079f555d7b02808b14a341f14714454'
  fn: lastHeartbeatBlock()(uint64)
  is: 26589507
  says: the last heartbeat landed 493 blocks before the block
  for:
  - what
  - notes
- id: upgrade-owner
  call: '0xca79c2600079f555d7b02808b14a341f14714454'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x5e461f1045e9023871abda40c8243631a1ef6f6b'
  - 0x
  from: '0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28'
  is: []
  says: the owner can upgrade the logic
  for:
  - evidence-2
- id: owner
  call: '0xca79c2600079f555d7b02808b14a341f14714454'
  fn: owner()(address)
  is: '0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28'
  says: the owner is 0x6a9c...ff28
  for:
  - evidence-2
  - evidence-3
  - justification
  - action
- id: list-impl-1-no-ref
  bytecode: '0x2270a342162a2c1a186eb6e5e67d6a67d1500c35'
  has: ca79c2600079f555d7b02808b14a341f14714454
  absent: true
  says: the first registered address's implementation never embeds the heartbeat contract's address
  for:
  - notes
- id: list-impl-2-no-ref
  bytecode: '0x950032a28cc5d62be16d1b114dcd791b0f100055'
  has: ca79c2600079f555d7b02808b14a341f14714454
  absent: true
  says: the second registered address's implementation never embeds the heartbeat contract's address
  for:
  - notes
- id: setter-in-logic
  bytecode: '0x5e461f1045e9023871abda40c8243631a1ef6f6b'
  has: 631b4e39d2
  says: the heartbeat logic dispatches selector 0x1b4e39d2, the signer setter
  for:
  - what
  - justification
  - action
  - notes
- id: setter-only-owner
  call: '0xca79c2600079f555d7b02808b14a341f14714454'
  data: '0x1b4e39d200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000002'
  says: the signer setter refuses any caller but the owner (OwnableUnauthorizedAccount)
  for:
  - justification
  - action
  - notes
- id: signer-set
  logs: '0xca79c2600079f555d7b02808b14a341f14714454'
  topic: '0xc038cee1773c393028578837ebb8ab1a0447a2e8c716ff30794dd3dcc7864298'
  from: 26551009
  count: 1
  has: 0000000000000000000000001d77d1461c642829ddb058747848e840f275d2bf
  says: since its deployment the signer was set once, to 0x1d77...d2bf
  for:
  - evidence-3
  - notes
- id: signer-set-tx
  tx: '0x6a70d78d8d02c448c1fa62b96a3a2aa4a08a27b48012169ec79928f9c6c5ce9f'
  to: '0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28'
  ok: true
  says: the owner's Safe sent the transaction that set the signer
  for:
  - evidence-3
- id: version
  call: '0xca79c2600079f555d7b02808b14a341f14714454'
  fn: version()(uint256)
  is: 1
  says: the signer version is 1 after one rotation
  for:
  - notes
- id: beats
  logs: '0xca79c2600079f555d7b02808b14a341f14714454'
  topic: '0xdbd1add9b8c3b00f7ead19659b7d54c6e2bcf748697bb685fdcdf41bc482b0ac'
  from: 26551009
  count: 11
  says: eleven heartbeats were recorded since deployment
  for:
  - notes
- id: reader-1-no-getter
  selector: '0x950032a28cc5d62be16d1b114dcd791b0f100055'
  fn: lastHeartbeatBlock()
  absent: true
  says: the first signer user's logic does not call lastHeartbeatBlock
  for:
  - what
  - notes
- id: reader-2-no-getter
  selector: '0x2270a342162a2c1a186eb6e5e67d6a67d1500c35'
  fn: lastHeartbeatBlock()
  absent: true
  says: the second signer user's logic does not call lastHeartbeatBlock
  for:
  - what
  - notes
- id: reader-3-no-getter
  selector: '0x822173eceba495036a9a6ec54e63999c79a7e746'
  fn: lastHeartbeatBlock()
  absent: true
  says: the third signer user's logic does not call lastHeartbeatBlock
  for:
  - what
  - notes
- id: reader-1-no-time
  bytecode: '0x950032a28cc5d62be16d1b114dcd791b0f100055'
  has: 63d866435f
  absent: true
  says: the first signer user's logic does not push the heartbeat-time getter 0xd866435f
  for:
  - what
  - notes
- id: reader-2-no-time
  bytecode: '0x2270a342162a2c1a186eb6e5e67d6a67d1500c35'
  has: 63d866435f
  absent: true
  says: the second signer user's logic does not push the heartbeat-time getter 0xd866435f
  for:
  - what
  - notes
- id: reader-3-no-time
  bytecode: '0x822173eceba495036a9a6ec54e63999c79a7e746'
  has: 63d866435f
  absent: true
  says: the third signer user's logic does not push the heartbeat-time getter 0xd866435f
  for:
  - what
  - notes
- id: reader-1-signer
  bytecode: '0x950032a28cc5d62be16d1b114dcd791b0f100055'
  has: 63e9e974b8
  says: the first signer user's logic calls the signer getter 0xe9e974b8
  for:
  - what
  - notes
- id: reader-2-signer
  bytecode: '0x2270a342162a2c1a186eb6e5e67d6a67d1500c35'
  has: 63e9e974b8
  says: the second signer user's logic calls the signer getter 0xe9e974b8
  for:
  - what
  - notes
- id: reader-3-signer
  bytecode: '0x822173eceba495036a9a6ec54e63999c79a7e746'
  has: 63e9e974b8
  says: the third signer user's logic calls the signer getter 0xe9e974b8
  for:
  - what
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Heartbeat replay succeeds but reverts 0x1164832a once the stored signer slot is changed, so it recovers 0x1d77\u2026d2bf; owner-only setter 0x1b4e39d2 and owner upgrade checked"
  claims: "1dcc7f616e42a1e70976c701b0097fd3a18e042d55500cbaf8fe312bf520838a"
related: []
---

## What happens

This contract records a heartbeat that one stored signer key signs with ECDSA. If that signer's account takes real
code, heartbeats stop until the owner sets another signer. Nothing on chain reads the heartbeat; the contracts that
use this signer check their own signatures against it.

## Evidence

- A [heartbeat](https://etherscan.io/tx/0xbdaaf2d20b97b75e345b2443a405402b38a0bafdb9eb75f44086a896797d7d75) recovers the stored signer 0x1d77...d2bf with ecrecover.
- The owner 0x6a9c...ff28 can upgrade the [contract](https://etherscan.io/address/0xca79c2600079f555d7b02808b14a341f14714454#code).
- The owner [set the signer](https://etherscan.io/tx/0x6a70d78d8d02c448c1fa62b96a3a2aa4a08a27b48012169ec79928f9c6c5ce9f) to 0x1d77...d2bf through its signer setter.

## Reviewer notes

### Mechanism

The address is a UUPS proxy for unverified logic 0x5e461f10. Selector 0xb1d7d0f1 (block number, timestamp,
signature) recovers a signer with ecrecover, compares it with the signer behind getter 0xe9e974b8 and writes
lastHeartbeatBlock. The owner manages a list of two addresses (0x617838de adds, 0x3542f65a removes) and can
upgrade. Selector 0x1b4e39d2 (address, bytes32, bytes32, bytes, bytes, bytes) is the signer setter: onlyOwner
(reverts 0x118cdaa7 for anyone else), it writes the signer that 0xe9e974b8 returns, increments version() and emits
topic 0xc038cee1; it was used once, at block 26,556,789, to set 0x1d77...d2bf. Under EIP-8151 a signer whose account
has real code is not recovered; the owner can rotate the signer first.

### Checks

- eth_getCode at block 26,590,000: 163 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x5e461f1045e9023871abda40c8243631a1ef6f6b
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28
- Sourcify/Blockscout for 0xca79c2600079f555d7b02808b14a341f14714454: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x5e461f1045e9023871abda40c8243631a1ef6f6b: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: holds nothing; signer has no code; keeper 0x7dc4...f468 (nonce 49) sent six heartbeats in the last 20,000 blocks.
- Read from the callTracer trace of 0xbdaaf2d2 and the decompiled logic; the decompiled code is not added under code/.
- Heartbeat readers: the logics of the two listed addresses (0xfa67abfd: 0x950032a2; 0x6274fe2b: 0x2270a342) and of 0x314ee4d3 (0x822173ec) call the signer getter 0xe9e974b8 but contain neither lastHeartbeatBlock() (0x25fd7ced) nor the heartbeat-time getter 0xd866435f; no reader of the heartbeat was found. Eleven heartbeat logs since deployment (block 26,551,009); one signer change; version() is 1.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode and a trace (task #558, row 108).
- 2026-12-10: read the registered list (getter 0xd049bb53) and both implementations; no static reader of the heartbeat; question narrowed. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-10: second reading (#1133): nothing on chain reads the heartbeat; the owner's signer setter found; action changed to rotating the signer.
