---
id: coogenesis-b0cdfdca-guardian-signatures
format: 2
title: "Coo Genesis NFTs mint free on forgeable Wormhole signatures"
status: confirmed
severity: LOW
justification: "Forged transfers win free NFTs; nothing already held can be taken, and the admin controls the draw."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb0cdfdcaae65cde48bf74b23c935a2cd91d6edf2"
  name: "CooGenesis"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb0cdfdcaae65cde48bf74b23c935a2cd91d6edf2#code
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
action: "Close the public mint for good, for example by setting its time window or its cap to zero."
evidence_level: source
checks:
- id: "verify"
  source: "0xb0cdfdcaae65cde48bf74b23c935a2cd91d6edf2"
  file: "CooGenesis.sol"
  line: 2361
  has: "(IWormhole.VM memory parsedVm, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVm);"
  says: "the mint has the core bridge verify the message"
  for: [what, evidence-1, justification]
- id: "mint"
  source: "0xb0cdfdcaae65cde48bf74b23c935a2cd91d6edf2"
  file: "CooGenesis.sol"
  line: 2424
  has: "_safeMint(to, current);"
  says: "the NFT goes to the transfer's recipient"
  for: [what, evidence-1, justification]
- id: "window"
  source: "0xb0cdfdcaae65cde48bf74b23c935a2cd91d6edf2"
  file: "CooGenesis.sol"
  line: 2366
  has: "bool currentTimeIsValid = parsedVm.timestamp >= startTime && parsedVm.timestamp < endTime;"
  says: "the message's own timestamp decides whether the sale is open"
  for: [what, notes]
- id: "real-tx"
  tx: "0xdf3875da46fba97e3199bdb27dddd4523f9befd7381999a0c7796d201c41b902"
  to: "0xb0cdfdcaae65cde48bf74b23c935a2cd91d6edf2"
  ok: true
  says: "a real mint on a guardian-signed transfer"
  for: [evidence-1, notes]
- id: "cap-setter"
  source: "0xb0cdfdcaae65cde48bf74b23c935a2cd91d6edf2"
  file: "CooGenesis.sol"
  line: 2440
  has: "function updatePublicMax(uint256 newPublicMax) external onlyRole(DEFAULT_ADMIN_ROLE) {"
  says: "the admin can raise the public cap"
  for: [action, notes]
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
  claims: "9d7253f0babb5285d0161680bdbe5ab856c351278726b580ba0821f6986b5971"
related:
- wormhole-98f3c9e6-guardian-signatures
- coogenesis-b0cdfdca-rotate-signer-before-migrating
---

## What happens

This NFT contract gives a free NFT for a Wormhole transfer whose hash wins its draw. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can make up winning transfers and mint the NFTs left for the public.

## Evidence

- [isMintingEligible](https://etherscan.io/address/0xb0cdfdcaae65cde48bf74b23c935a2cd91d6edf2#code) has Wormhole's core bridge verify the transfer, then mint gives the NFT to the transfer's recipient.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

mint calls isMintingEligible, which has the core bridge verify the message, requires its timestamp inside the sale window, a completed transfer in Wormhole's token or NFT bridge, and a hash that matches the draw. A forger writes the timestamp and completes its own transfer in the bridge. The public cap of this collection is used up at the block; updatePublicMax, the admin's setter, can raise it. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). Rated LOW (exposure rubric): only the NFTs left for the public mint, so nothing of a holder's can be taken.

### Checks

- eth_getCode at block 26,700,000: 12,636 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xb0cdfdcaae65cde48bf74b23c935a2cd91d6edf2: verified, name CooGenesis
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: NFTs already minted being taken: a mint only adds one.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; severity kept.
