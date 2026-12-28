---
id: contract-f239693c-guardian-signatures
format: 2
title: "Bridge rebalancer pays ETH out on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures pay out what it holds at the time; its own team's message can upgrade the check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf239693c484559d35253b7e552616bfc95f86e57"
  name:
  project:
  label:
  code: decompiled
  code_url: code/e61f4ff45c486879b7fe897b02c72cd1a3d3439688951ad9c069e42a5762a443.sol
  proxy_of: "0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf552fcb753250825f377ccbe31ad4d03f94fd485"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade it to a post-quantum check by a message from its application contract, and keep little here until then."
evidence_level: source
checks:
- id: "calls-core"
  bytecode: "0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5"
  has: "0x607ec5ef"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, evidence-1, justification]
- id: "core-real"
  tx: "0x613b3e70b717471927c72dd7e52b268b63fee920a5cacaf023e05d3cc5e7e979"
  to: "0xf239693c484559d35253b7e552616bfc95f86e57"
  ok: true
  says: "a guardian-signed message was accepted and 1.119 ETH went out"
  for: [what, evidence-1]
- id: "receiveencodedmsg-fn"
  selector: "0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5"
  fn: "receiveEncodedMsg(bytes)"
  says: "anyone may submit a message"
  for: [evidence-1, notes]
- id: "unwrap"
  selector: "0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5"
  fn: "withdraw(uint256)"
  says: "the code unwraps WETH"
  for: [notes]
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
- id: "upgrade-code"
  bytecode: "0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5"
  has: "4f1ef286"
  says: "the implementation has an upgradeToAndCall function"
  for: [upgradeable, evidence-3, justification, action]
- id: "app"
  call: "0xf239693c484559d35253b7e552616bfc95f86e57"
  fn: "getApplicationContract()(bytes32)"
  is: "0x763426b936521499173dc0b9f552fcb753250825f377ccbe31ad4d03f94fd485"
  says: "the application that can upgrade the rebalancer"
  for: [admin, evidence-3, justification, action]
- id: "version"
  call: "0xf239693c484559d35253b7e552616bfc95f86e57"
  fn: "UPGRADE_INTERFACE_VERSION()(string)"
  is: "5.0.0"
  says: "the rebalancer is a UUPS implementation"
  for: [upgradeable]
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf239693c484559d35253b7e552616bfc95f86e57"]
  is: "360363"
  says: "the rebalancer holds about 0.36 USDC at the block"
  for: [whose]
- id: "upgrade-emitter"
  bytecode: "0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5"
  has: "0x496e76616c696420456d6974746572204164647265737321"
  says: "the code refuses a message from another emitter: \"Invalid Emitter Address!\""
  for: [evidence-3, notes]
- id: "upgrade-action"
  bytecode: "0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5"
  has: "0x616374696f6e54797065206973206e6f742075706772616465"
  says: "the code checks that the message asks for an upgrade: \"actionType is not upgrade\""
  for: [evidence-3, justification, notes]
- id: "app-code"
  code: "0xf552fcb753250825f377ccbe31ad4d03f94fd485"
  is: "empty"
  says: "the application contract is not on Ethereum"
  for: [notes]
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
  claims: "ac36e995e0d5dab77d23df47c38b626d272c232c7bde5fce39011e253c2ba5af"
- who: "skylenet:T-01a2adcf-94dd-72d5-8900-c1788eb7eab9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy implementation's upgradeToAndCall takes a guardian-signed message from the application contract with action upgrade, so the team can replace the check; the app lives on another chain."
  claims: "7270cd77476492e6e206f18fea715744780b146ad1fb332bc36cfca4bedb480c"
related:
- wormhole-98f3c9e6-guardian-signatures
- contract-f239693c-rotate-signer-before-migrating
---

## What happens

This rebalancer unwraps WETH it holds and pays it out when a Wormhole message from its other chains says so. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can make it pay out what it holds.

## Evidence

- [receiveEncodedMsg](code/e61f4ff45c486879b7fe897b02c72cd1a3d3439688951ad9c069e42a5762a443.sol) has Wormhole's core bridge verify a message, then pays WETH out as ETH, as in this [transaction](https://etherscan.io/tx/0x613b3e70b717471927c72dd7e52b268b63fee920a5cacaf023e05d3cc5e7e979).
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- Its [application contract](code/e61f4ff45c486879b7fe897b02c72cd1a3d3439688951ad9c069e42a5762a443.sol) on another chain can upgrade it: upgradeToAndCall takes a guardian-signed message from that contract with the action "upgrade".

## Reviewer notes

### Mechanism

Decompiled code. receiveEncodedMsg calls the core bridge's parseAndVerifyVM, unwraps WETH from its balance and sends the ETH on; in the transaction cited it sent 1.119 ETH. The core bridge's address has no setter. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover.

### Checks

- eth_getCode at block 26,700,000: 143 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xf239693c484559d35253b7e552616bfc95f86e57: not verified
- Sourcify and Etherscan for 0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Ruled out: a standing balance at risk: money passes through between messages.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: its team can. upgradeToAndCall takes the new implementation and a message, checks that Wormhole's core bridge verified it, that it comes from the application contract stored at setup and that its action is "upgrade". The application address has no code on Ethereum, so it lives on another chain; whether its owner can still send that message was not read. So MEDIUM under R1/R2 (the owner, 2026-12-25).

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; MEDIUM kept (exposure rubric, step 3).
- 2026-12-25: #5330: MEDIUM kept under R1/R2 (the owner, 2026-12-25), on its team's own message, no longer on the Wormhole guardians.
