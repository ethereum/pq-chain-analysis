---
id: mpsfactory-eae6cfa1-guardian-signatures
format: 2
title: "Mayan deposit wallets obey forgeable Wormhole guardian signatures"
status: confirmed
severity: CRITICAL
justification: "Forged guardian signatures empty every deposit wallet; the factory has no owner and its verifier never changes."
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
action: "Hand out no more deposit addresses of this factory, and move to one that checks post-quantum signatures."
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
- id: "immutable"
  source: "0xeae6cfa1bf950a50b10ca7d20b882a21cfa21777"
  file: "src/MPSFactory.sol"
  line: 17
  has: "address public immutable wormhole;"
  says: "the core bridge address is fixed at construction"
  for: [action, evidence-3, justification, notes]
- id: "gov-actions"
  source: "0xeae6cfa1bf950a50b10ca7d20b882a21cfa21777"
  file: "src/MPSFactory.sol"
  lines: [25, 27]
  has: "uint8 constant ACTION_SET_PROTOCOL_VERIFIER = 2;"
  says: "governance messages can only name a protocol verifier or add or remove a relayer"
  for: [evidence-3, notes]
- id: "gov-other"
  source: "0xeae6cfa1bf950a50b10ca7d20b882a21cfa21777"
  file: "src/MPSFactory.sol"
  line: 107
  has: "revert(\"UNKNOWN_ACTION\");"
  says: "any other governance action is refused"
  for: [evidence-3, notes]
- id: "no-owner"
  selector: "0xeae6cfa1bf950a50b10ca7d20b882a21cfa21777"
  fn: "owner()"
  absent: true
  says: "the factory has no owner function"
  for: [action, justification, notes]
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
- who: "skylenet:T-01a2adcf-94dd-72d5-8900-c1788eb7eab9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified factory fixes the Wormhole core at construction with no owner; a verified governance message adds relayers and rescueRefund pays a wallet's tokens to the address the message names."
  claims: "e78f6d7e23cbd939810357d4c8668eec80e716d236b5ecfae9451e9c570bddf7"
related:
- wormhole-98f3c9e6-guardian-signatures
- mpsfactory-eae6cfa1-rotate-signer-before-migrating
---

## What happens

This factory makes deposit wallets, and a Wormhole message can name the relayers and refunds those wallets obey. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can name itself a relayer and refund every wallet's deposit to itself.

## Evidence

- [executeGovernance and rescueRefund](https://etherscan.io/address/0xeae6cfa1bf950a50b10ca7d20b882a21cfa21777#code) have Wormhole's core bridge verify a message; rescueRefund then pays a wallet's tokens to the address the message names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The factory's Wormhole address is [fixed at construction](https://etherscan.io/address/0xeae6cfa1bf950a50b10ca7d20b882a21cfa21777#code); its three governance actions name relayers and protocol verifiers, and none changes that address.

## Reviewer notes

### Mechanism

executeGovernance on the factory adds a relayer on a verified message from the refund emitter, whoever sends it. rescueRefund on a wallet needs a relayer as sender and a message from the same emitter, and pays any token and amount to the refund address in the message. Both messages can be forged. The core bridge's address and the emitter are set at construction, the factory has no owner, and the wallets are clones of a fixed implementation. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover.

### Checks

- eth_getCode at block 26,700,000: 8,592 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xeae6cfa1bf950a50b10ca7d20b882a21cfa21777: verified, name MPSFactory
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the relayer check stopping a forger: a forged message adds a relayer.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: the factory has no owner. Its governance messages can only set a protocol verifier, or add or remove a relayer; none changes the core bridge that refunds and governance rely on, and that address is immutable. No wallet function pays its depositor without a relayer. Wormhole's guardians can change their keys and upgrade the core bridge by messages they sign, which would end the forgery (see the core bridge's card). They're outside this contract's administration, so under R1/R2 (the owner, 2026-12-25) that doesn't lower the rating.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; severity kept.
- 2026-12-25: #5330: MEDIUM to CRITICAL under R1/R2 (the owner, 2026-12-25): nothing on this contract's own side can change the check, and the Wormhole guardians' keys are no longer counted as its fix.
