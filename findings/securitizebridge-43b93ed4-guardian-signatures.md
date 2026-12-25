---
id: securitizebridge-43b93ed4-guardian-signatures
format: 2
title: "Securitize bridge mints ACRED on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures mint any amount of ACRED; the owner can upgrade, the guardians can change keys."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x43b93ed4c13fdb342d17ccbca67f1cc765947845"
  name: "SecuritizeBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x43b93ed4c13fdb342d17ccbca67f1cc765947845#code
  proxy_of: "0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x59c1eacec450c57dcb9b8725d0f96635c2b676ee"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Prepare an upgrade to a post-quantum check, and pause it until Wormhole's guardians hold post-quantum keys."
evidence_level: source
checks:
- id: "core"
  call: "0x43b93ed4c13fdb342d17ccbca67f1cc765947845"
  fn: "wormholeCore()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "verify"
  source: "0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e"
  file: "contracts/bridge/SecuritizeBridge.sol"
  line: 330
  has: "(IWormhole.VM memory vm, bool valid, ) = _wormholeCore.parseAndVerifyVM(_encodedVM);"
  says: "the bridge has the core bridge verify the message"
  for: [what, evidence-1, justification]
- id: "mint"
  source: "0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e"
  file: "contracts/bridge/SecuritizeBridge.sol"
  line: 397
  has: "_dsToken.issueTokens(destinationWallet, value);"
  says: "the tokens go to the wallet named in the message"
  for: [what, evidence-1, justification]
- id: "symbol"
  call: "0x17418038ecf73ba4026c4f428547bf099706f27b"
  fn: "symbol()(string)"
  is: "ACRED"
  says: "the bridge issues ACRED"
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
- id: "do-upgrade"
  call: "0x43b93ed4c13fdb342d17ccbca67f1cc765947845"
  data: "0x4f1ef2860000000000000000000000006e4887c9c62fd11c7baf083884ad1885cf4f7c7e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x59c1eacec450c57dcb9b8725d0f96635c2b676ee"
  is: "0x"
  says: "an upgrade passes when 0x59c1…76ee calls it"
  for: [justification, action, notes, upgradeable]
- id: "do-upgrade-other"
  call: "0x43b93ed4c13fdb342d17ccbca67f1cc765947845"
  data: "0x4f1ef2860000000000000000000000006e4887c9c62fd11c7baf083884ad1885cf4f7c7e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes, upgradeable]
- id: "upgrade-owner"
  call: "0x43b93ed4c13fdb342d17ccbca67f1cc765947845"
  data: "0x4f1ef2860000000000000000000000006e4887c9c62fd11c7baf083884ad1885cf4f7c7e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x59c1eacec450c57dcb9b8725d0f96635c2b676ee"
  is: "0x"
  says: "upgradeToAndCall passes when the bridge's owner sends it"
  for: [upgradeable]
- id: "emitter"
  call: "0x43b93ed4c13fdb342d17ccbca67f1cc765947845"
  fn: "emitterAddresses(uint16)(bytes32)"
  args: ["5"]
  is: "0x0000000000000000000000006af53990f053fd3fc818db67ae5b4064e3b7539e"
  says: "the bridge accepts messages from its registered Polygon peer"
  for: [what, notes]
- id: "pause-ok"
  call: "0x43b93ed4c13fdb342d17ccbca67f1cc765947845"
  data: "0x8456cb59"
  from: "0x59c1eacec450c57dcb9b8725d0f96635c2b676ee"
  is: "0x"
  says: "the owner's pause call passes"
  for: [action, notes]
- id: "pause-no"
  call: "0x43b93ed4c13fdb342d17ccbca67f1cc765947845"
  data: "0x8456cb59"
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "0x118cdaa7"
  says: "another account's pause reverts with OwnableUnauthorizedAccount"
  for: [notes]
- id: "upgrade-other"
  call: "0x43b93ed4c13fdb342d17ccbca67f1cc765947845"
  data: "0x4f1ef2860000000000000000000000006e4887c9c62fd11c7baf083884ad1885cf4f7c7e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7"
  says: "upgradeToAndCall reverts with OwnableUnauthorizedAccount for anyone else"
  for: [upgradeable]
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
  note: "tools/verify_card.py, another model, from --prepare: the verified source shows executeVAAv1 issuing the message's amount with no cap to the wallet it names, the registered emitter peer is read on chain, and only the owner's pause and upgrade calls pass"
  claims: "ef0620fadcd2c0de3edc8aa3d655b74c1351595a79a7da15ba146b59133d54af"
related:
- wormhole-98f3c9e6-guardian-signatures
- securitizebridge-43b93ed4-rotate-signer-before-migrating
---

## What happens

This bridge mints ACRED, a tokenized fund share, when a Wormhole message says it left another chain. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can register its own wallet and mint any amount to it.

## Evidence

- [executeVAAv1](https://etherscan.io/address/0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e#code) has Wormhole's core bridge verify a message, then issues ACRED to the wallet the message names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

executeVAAv1 calls wormholeCore.parseAndVerifyVM, requires the registered emitter (the Polygon peer is configured), registers the wallet with the token's registry when the message says so, and calls issueTokens with the message's amount and no cap. The core bridge's address is written only by the initializer, so no call switches the consumer to another verifier. The owner can pause the bridge (one pause call, which stops the service but changes no check) and upgrade it; only the owner's pause and upgrade calls pass. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation plus the owner's upgrade, several parties acting; no consumer-side change removes the check.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x59c1eacec450c57dcb9b8725d0f96635c2b676ee
- Sourcify for 0x43b93ed4c13fdb342d17ccbca67f1cc765947845: verified, name ERC1967Proxy
- Sourcify for 0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e: verified, name SecuritizeBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an amount cap: the message sets the amount.
- Ruled out: a balance-move simulation of the mint: the mint's registry side (updateInvestor or the destination wallet's whitelist) reverts for a message a simulation crafts, so the mint claim rests on the verified source (issueTokens with the message's amount and no cap) beside the registered emitter peer.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the registered emitter peer, the owner's pause gate and the upgrade gate read at the block; MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation plus the owner's upgrade).
