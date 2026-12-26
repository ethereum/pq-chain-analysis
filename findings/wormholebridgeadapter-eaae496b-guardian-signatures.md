---
id: wormholebridgeadapter-eaae496b-guardian-signatures
format: 2
title: "M bridge adapter will pass forged Wormhole messages to the portal"
status: confirmed
severity: MEDIUM
justification: "Once connected, forged signatures release locked M; the admin can upgrade it, the guardians change keys."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xeaae496bcda93cccd3fd6ff6096347979e87b153"
  name: "WormholeBridgeAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeaae496bcda93cccd3fd6ff6096347979e87b153#code
  proxy_of: "0x69378b0461fd945a5ad105c2dbe45936f703e606"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf2f1acbe0ba726fee8d75f3e32900526874740bb"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the adapter to a post-quantum check, or connect it only after Wormhole's guardians change their keys."
evidence_level: source
checks:
- id: "core"
  call: "0xeaae496bcda93cccd3fd6ff6096347979e87b153"
  fn: "coreBridge()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the adapter's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "verify"
  source: "0x69378b0461fd945a5ad105c2dbe45936f703e606"
  file: "lib/m-portal-v2/evm/src/bridgeAdapters/wormhole/WormholeBridgeAdapter.sol"
  line: 136
  has: "(CoreBridgeVM memory vm, bool valid, string memory reason) = ICoreBridge(coreBridge).parseAndVerifyVM(encodedMessage);"
  says: "the adapter has the core bridge verify the message"
  for: [what, evidence-1, justification]
- id: "forward"
  source: "0x69378b0461fd945a5ad105c2dbe45936f703e606"
  file: "lib/m-portal-v2/evm/src/bridgeAdapters/wormhole/WormholeBridgeAdapter.sol"
  line: 156
  has: "IPortal(portal).receiveMessage(sourceChainId, vm.payload);"
  says: "a verified message goes to the portal"
  for: [what, evidence-1]
- id: "pay"
  source: "0xf1c63a35b68a5513b97e05fa2e111d7cc55beaee"
  file: "lib/m-portal-v2/evm/src/HubPortal.sol"
  line: 353
  has: "IERC20(mToken).transfer(recipient, amount);"
  says: "the portal pays M to the recipient named in a message"
  for: [what, evidence-1, justification]
- id: "not-yet"
  call: "0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd"
  fn: "supportedBridgeAdapter(uint32,address)(bool)"
  args: [8453, "0xeaae496bcda93cccd3fd6ff6096347979e87b153"]
  is: false
  says: "the portal does not accept this adapter yet, here for Base"
  for: [what, justification, notes]
- id: "peer-setter"
  source: "0x69378b0461fd945a5ad105c2dbe45936f703e606"
  file: "lib/m-portal-v2/evm/src/bridgeAdapters/wormhole/WormholeBridgeAdapter.sol"
  line: 164
  has: "function setSenderPeer(uint32 chainId, bytes32 senderPeer) external onlyRole(OPERATOR_ROLE) {"
  says: "the operator role connects a chain"
  for: [what, notes]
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
  call: "0xeaae496bcda93cccd3fd6ff6096347979e87b153"
  data: "0x4f1ef28600000000000000000000000069378b0461fd945a5ad105c2dbe45936f703e60600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf2f1acbe0ba726fee8d75f3e32900526874740bb"
  is: "0x"
  says: "an upgrade passes when 0xf2f1…40bb calls it"
  for: [justification, action, notes, upgradeable]
- id: "do-upgrade-other"
  call: "0xeaae496bcda93cccd3fd6ff6096347979e87b153"
  data: "0x4f1ef28600000000000000000000000069378b0461fd945a5ad105c2dbe45936f703e60600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes, upgradeable]
- id: "upgrade"
  source: "0x69378b0461fd945a5ad105c2dbe45936f703e606"
  file: "lib/m-portal-v2/evm/src/bridgeAdapters/BridgeAdapter.sol"
  line: 105
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) { }"
  says: "the implementation authorizes upgrades by the default admin role"
  for: [upgradeable, admin]
- id: "admin-role"
  call: "0xeaae496bcda93cccd3fd6ff6096347979e87b153"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xf2f1acbe0ba726fee8d75f3e32900526874740bb"]
  is: true
  says: "the default admin role is held by a live account"
  for: [upgradeable, admin]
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
  claims: "da34047cf558d9abaa0900a46096c89df2a41fcca5ca81fa1f9dd1ed2407e992"
related:
- wormhole-98f3c9e6-guardian-signatures
- wormholebridgeadapter-eaae496b-rotate-signer-before-migrating
---

## What happens

This adapter hands Wormhole messages to the portal that keeps M locked for other chains. The portal doesn't accept it yet. Once it does, a quantum attacker who derives 13 guardian keys can have the portal release locked M, because Wormhole relies on 13 of 19 ECDSA keys.

## Evidence

- [executeVAAv1](https://etherscan.io/address/0x69378b0461fd945a5ad105c2dbe45936f703e606#code) has Wormhole's core bridge verify a message; the [portal](https://etherscan.io/address/0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd) then transfers M to the recipient it names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

executeVAAv1 calls the core bridge's parseAndVerifyVM, checks the peer and calls receiveMessage on the portal 0xd925c84b, which accepts supported adapters only and pays M for a token transfer. No peer is set here and the portal supports no adapter at this address yet; the operator role sets both (setSenderPeer here, setSupportedBridgeAdapter on the portal). The portal held 156.3 million M at the block, behind other adapters. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation, several parties acting; the portal does not accept the adapter's messages yet, so the path is dormant at the block.

### Checks

- eth_getCode at block 26,700,000: 141 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x69378b0461fd945a5ad105c2dbe45936f703e606
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0x69378b0461fd945a5ad105c2dbe45936f703e606 can upgrade: _authorizeUpgrade in BridgeAdapter does not always revert
- Sourcify and Etherscan (a Similar Match only) for 0xeaae496bcda93cccd3fd6ff6096347979e87b153: not verified; Etherscan shows only a Similar Match of 0x408f6e7bde5634160fda61b945dc9f41b965e406, a lead
- Etherscan for 0x69378b0461fd945a5ad105c2dbe45936f703e606: verified, name WormholeBridgeAdapter
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a theft through this adapter today: it is not connected, so the message stops at the peer check.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; severity kept.
