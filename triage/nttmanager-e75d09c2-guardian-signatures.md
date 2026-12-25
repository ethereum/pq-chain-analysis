---
id: nttmanager-e75d09c2-guardian-signatures
format: 2
title: "WUD bridge releases locked tokens on forgeable Wormhole signatures"
status: candidate
severity: CRITICAL
justification: "Forged messages release locked WUD; the owner is the dead address, so nobody can change the check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe75d09c28a2198770576df3163f3627874cfefe5"
  name: "NttManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe75d09c28a2198770576df3163f3627874cfefe5#code
  proxy_of: "0x6e07d5b42aa8f0e04c09a8f35e31dbf7b230ed0d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x000000000000000000000000000000000000dead"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move holders to a bridge with post-quantum checks: this manager's owner is the dead address and cannot change it."
evidence_level: source
checks:
- id: "transceivers"
  call: "0xe75d09c28a2198770576df3163f3627874cfefe5"
  fn: "getTransceivers()(address[])"
  is: ["0x98d9be78b34e11a3a1535410066e2576bcd15526"]
  says: "the manager trusts only this transceiver"
  for: [what, evidence-1]
- id: "threshold"
  call: "0xe75d09c28a2198770576df3163f3627874cfefe5"
  fn: "getThreshold()(uint8)"
  is: 1
  says: "one transceiver's approval is enough"
  for: [what, evidence-1, justification]
- id: "t-core"
  call: "0x98d9be78b34e11a3a1535410066e2576bcd15526"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the Wormhole transceiver's verifier is the core bridge"
  for: [what, evidence-1]
- id: "mode"
  call: "0xe75d09c28a2198770576df3163f3627874cfefe5"
  fn: "getMode()(uint8)"
  is: 0
  says: "the manager pays out tokens it has locked"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x5fdcd48f09fb67de3d202cd854b372aec1100ed5"
  fn: "symbol()(string)"
  is: "WUD"
  says: "the token is WUD"
  for: [what, evidence-1]
- id: "approved"
  source: "0x6e07d5b42aa8f0e04c09a8f35e31dbf7b230ed0d"
  file: "src/NttManager/ManagerBase.sol"
  line: 170
  has: "if (!isMessageApproved(digest)) {"
  says: "a transfer runs only once enough transceivers approved it"
  for: [evidence-1, notes]
- id: "pay"
  source: "0x6e07d5b42aa8f0e04c09a8f35e31dbf7b230ed0d"
  file: "src/NttManager/NttManager.sol"
  line: 662
  has: "IERC20(token).safeTransfer(recipient, untrimmedAmount);"
  says: "the token goes to the recipient named in the message"
  for: [what, evidence-1, justification]
- id: "t-verify"
  source: "0x413f524dc8e3c794c545a58a60614b1026695151"
  file: "src/Transceiver/WormholeTransceiver/WormholeTransceiver.sol"
  line: 148
  has: "wormhole.parseAndVerifyVM(encodedMessage);"
  says: "the transceiver has the core bridge verify each message"
  for: [what, evidence-1]
- id: "owner-dead"
  call: "0xe75d09c28a2198770576df3163f3627874cfefe5"
  fn: "owner()(address)"
  is: "0x000000000000000000000000000000000000dead"
  says: "the owner is the dead address, so nobody can upgrade or reconfigure the manager"
  for: [justification, action, admin, notes, evidence-3]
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
  for: [notes]
- id: "set-before"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  at: 26600000
  is: 7
  says: "set 7 was current 100,000 blocks earlier, so the guardians still sign and replace their set"
  for: [notes]
- id: "rotate"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set is installed by a governance message"
  for: [notes]
- id: "current-only"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "only the current guardian set signs that message"
  for: [notes]
- id: "upgrade"
  source: "0x6e07d5b42aa8f0e04c09a8f35e31dbf7b230ed0d"
  file: "src/NttManager/ManagerBase.sol"
  line: 331
  has: "function upgrade("
  says: "the owner can upgrade the manager"
  for: [upgradeable, admin]
- id: "owner"
  call: "0xe75d09c28a2198770576df3163f3627874cfefe5"
  fn: "owner()(address)"
  is: "0x000000000000000000000000000000000000dead"
  says: "the manager owner is this address"
  for: [admin]
- id: "t-owner-1"
  call: "0x98d9be78b34e11a3a1535410066e2576bcd15526"
  fn: "owner()(address)"
  is: "0x000000000000000000000000000000000000dead"
  says: "the transceiver's owner is the dead address too"
  for: [evidence-3, justification, notes, action]
- id: "dead-code"
  code: "0x000000000000000000000000000000000000dead"
  is: "empty"
  says: "the dead address has no code"
  for: [notes, justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- wormhole-98f3c9e6-guardian-signatures
- nttmanager-e75d09c2-rotate-signer-before-migrating
---

## What happens

This manager locks WUD for other chains and pays it out when a transfer message arrives. Its only transceiver asks Wormhole's core bridge, which accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 keys can take the WUD this manager has locked.

## Evidence

- [The manager](https://etherscan.io/address/0x6e07d5b42aa8f0e04c09a8f35e31dbf7b230ed0d#code) pays out WUD to the recipient in a message once its Wormhole transceiver has approved it.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The [manager](https://etherscan.io/address/0xe75d09c28a2198770576df3163f3627874cfefe5#code) and its [transceiver](https://etherscan.io/address/0x98d9be78b34e11a3a1535410066e2576bcd15526#code) can be upgraded only by their owner, which is the dead address.

## Reviewer notes

### Mechanism

The transceiver's receiveMessage calls the core bridge's parseAndVerifyVM and hands the payload to the manager, which counts the approval. executeMsg then pays the token to the recipient in the payload. Transfers above the inbound rate limit are queued and can be completed later, so the limit delays a theft. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover.

### Checks

- eth_getCode at block 26,700,000: 209 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x6e07d5b42aa8f0e04c09a8f35e31dbf7b230ed0d
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0xe75d09c28a2198770576df3163f3627874cfefe5: verified, name ERC1967Proxy
- Sourcify for 0x6e07d5b42aa8f0e04c09a8f35e31dbf7b230ed0d: verified, name NttManager
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the rate limit stopping a theft: queued transfers complete after a delay.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: only the owner can upgrade the manager, replace a transceiver or upgrade it. The owner of the manager and of the transceiver is the dead address, which has no code. So nobody can change the check. Wormhole's guardians can change their keys and upgrade the core bridge by messages they sign, which would end the forgery (see the core bridge's card). They're outside this contract's administration, so under R1/R2 (the owner, 2026-12-25) that doesn't lower the rating.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: #5330: MEDIUM to CRITICAL under R1/R2 (the owner, 2026-12-25): nothing on this contract's own side can change the check, and the Wormhole guardians' keys are no longer counted as its fix.
