---
id: sotokenbridge-1af9d26f-guardian-signatures
format: 2
title: "Solana token bridge mints on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures mint any amount; the owner can pause the bridge and drop its tokens."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d"
  name: "SOTokenBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8d7efffc797aa721c52e783485dc04e2d08246f7"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Pause the bridge or remove its tokens with setToken until Wormhole's guardians sign with post-quantum keys."
evidence_level: source
checks:
- id: "core"
  call: "0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "verify"
  source: "0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d"
  file: "contracts/SOTokenBridge.sol"
  line: 164
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVAA);"
  says: "the bridge has the core bridge verify the message"
  for: [what, evidence-1, justification]
- id: "mint"
  source: "0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d"
  file: "contracts/SOTokenBridge.sol"
  line: 187
  has: "ISOToken(token).bridgeMint(to, uint256(amount));"
  says: "the tokens go to the recipient named in the message"
  for: [what, evidence-1, justification]
- id: "real-tx"
  tx: "0xa8034120e1161496ee8b7189fb90c826c51e08ec84412a9f1ec84a393d7e684b"
  to: "0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d"
  ok: true
  says: "a real guardian-signed message minted tokens"
  for: [evidence-1, notes]
- id: "core-impl"
  storage: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  says: "the core bridge runs implementation 0x3c3d457f"
  for: [evidence-2, notes]
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core bridge recovers each guardian signature with ecrecover"
  for: [what, evidence-2, justification]
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: 13
  says: "a message needs 13 of 19 guardian signatures"
  for: [what, evidence-2]
- id: "set-now"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: 8
  says: "guardian set 8 is current at the block"
  for: [evidence-3, notes]
- id: "set-before"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  at: 26600000
  is: 7
  says: "set 7 was current 100,000 blocks earlier, so the guardians still sign and replace their set"
  for: [evidence-3, justification]
- id: "rotate"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set is installed by a governance message"
  for: [evidence-3, justification, action]
- id: "current-only"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "only the current guardian set signs that message"
  for: [evidence-3, notes]
- id: "pause"
  call: "0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d"
  data: "0x8456cb59"
  from: "0x8d7efffc797aa721c52e783485dc04e2d08246f7"
  is: "0x"
  says: "the owner can pause the bridge"
  for: [justification, action]
- id: "pause-other"
  call: "0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d"
  data: "0x8456cb59"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "nobody else can"
  for: [justification, action]
- id: "owner"
  call: "0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d"
  fn: "owner()(address)"
  is: "0x8d7efffc797aa721c52e783485dc04e2d08246f7"
  says: "the bridge owner"
  for: [admin]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the release or pricing path is source or decompile checked, the consumer has no switch away from the core verifier, and the rating case under the ruling on live signers is stated with the card's checks"
  claims: "091b33d0ac956e08a263b95f1d9602c1366d81c9ddf3e92c9c89adcd1e14140f"
related:
- wormhole-98f3c9e6-guardian-signatures
- sotokenbridge-1af9d26f-rotate-signer-before-migrating
---

## What happens

This bridge mints its tokens here when a Wormhole message says they left Solana. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can mint any amount to itself.

## Evidence

- [bridgeIn](https://etherscan.io/address/0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d#code) has Wormhole's core bridge verify a message, then mints the token to the recipient the message names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

bridgeIn calls wormhole.parseAndVerifyVM, requires the Solana emitter and calls bridgeMint with the amount in the message. The core bridge's address is fixed at construction. The owner pauses, sets the emitter and sets which token an ID stands for. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). The core bridge's address is fixed at construction, so no call switches the consumer to another verifier. The owner's pause stops the bridge but changes no check. Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation, several parties acting; by the ruling on live signers, the signers are Wormhole's guardians, whose governance can change both the keys and, through the core, the verification.

### Checks

- eth_getCode at block 26,700,000: 9,180 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x8d7efffc797aa721c52e783485dc04e2d08246f7
- Etherscan for 0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d: verified, name SOTokenBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a cap on the amount: the message sets it.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; MEDIUM kept (exposure rubric, step 3).
