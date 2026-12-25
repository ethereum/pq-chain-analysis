---
id: mpsfactory-eae6cfa1-guardian-signatures
format: 2
title: "Mayan deposit wallets obey forgeable Wormhole guardian signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures empty every deposit wallet; Wormhole's guardians can still change their keys."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xeae6cfa1bf950a50b10ca7d20b882a21cfa21777"
  name: "MPSFactory"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeae6cfa1bf950a50b10ca7d20b882a21cfa21777#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Stop handing out deposit addresses of this factory until Wormhole's guardians sign with post-quantum keys."
evidence_level: source
checks:
- id: "core"
  call: "0xeae6cfa1bf950a50b10ca7d20b882a21cfa21777"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "gov-verify"
  source: "0xeae6cfa1bf950a50b10ca7d20b882a21cfa21777"
  file: "src/MPSFactory.sol"
  line: 71
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = IWormhole(wormhole).parseAndVerifyVM(encodedVm);"
  says: "the factory has the core bridge verify a governance message"
  for: [what, evidence-1, justification]
- id: "add-relayer"
  source: "0xeae6cfa1bf950a50b10ca7d20b882a21cfa21777"
  file: "src/MPSFactory.sol"
  line: 97
  has: "isRelayer[relayer] = true;"
  says: "such a message adds a relayer"
  for: [what, evidence-1]
- id: "refund-verify"
  source: "0xeae6cfa1bf950a50b10ca7d20b882a21cfa21777"
  file: "src/MPSSmartWallet.sol"
  line: 207
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = IWormhole(wh).parseAndVerifyVM(encodedVm);"
  says: "a wallet has the core bridge verify a refund message"
  for: [what, evidence-1, justification]
- id: "refund-to"
  source: "0xeae6cfa1bf950a50b10ca7d20b882a21cfa21777"
  file: "src/MPSSmartWallet.sol"
  line: 221
  has: "address recipient = address(uint160(uint256(rescue.refundAddress)));"
  says: "the refund goes to the address in the message"
  for: [what, evidence-1]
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
  note: "tools/verify_card.py, another model, from --prepare: the relay or mint path is source or decompile checked, the consumer has no switch away from the core verifier, and the rating case under the ruling on live signers is stated with the card's checks"
  claims: "f921e0a943fdca3dc0cb8254f0435621d660d89c81bc1660f6f0725458c69cb3"
related:
- wormhole-98f3c9e6-guardian-signatures
- mpsfactory-eae6cfa1-rotate-signer-before-migrating
---

## What happens

This factory makes deposit wallets, and a Wormhole message can name the relayers and refunds those wallets obey. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can name itself a relayer and refund every wallet's deposit to itself.

## Evidence

- [executeGovernance and rescueRefund](https://etherscan.io/address/0xeae6cfa1bf950a50b10ca7d20b882a21cfa21777#code) have Wormhole's core bridge verify a message; rescueRefund then pays a wallet's tokens to the address the message names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

executeGovernance on the factory adds a relayer on a verified message from the refund emitter, whoever sends it. rescueRefund on a wallet needs a relayer as sender and a message from the same emitter, and pays any token and amount to the refund address in the message. Both messages can be forged. The core bridge's address and the emitter are set at construction, the factory has no owner, and the wallets are clones of a fixed implementation. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation, several parties acting; by the ruling on live signers, the signers are Wormhole's guardians, whose governance can change both the keys and, through the core, the verification.

### Checks

- eth_getCode at block 26,700,000: 8,592 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xeae6cfa1bf950a50b10ca7d20b882a21cfa21777: verified, name MPSFactory
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the relayer check stopping a forger: a forged message adds a relayer.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; severity kept.
