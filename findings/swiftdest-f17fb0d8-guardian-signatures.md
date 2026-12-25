---
id: swiftdest-f17fb0d8-guardian-signatures
format: 2
title: "Mayan Swift orders can skip the auction on forged Wormhole signatures"
status: confirmed
severity: LOW
justification: "A forged result skips the auction, but orders still pay the user's minimum; one operator can set another verifier."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf17fb0d8e311fb2a0dbd85b73639b1018e954b6a"
  name: "SwiftDest"
  project:
  label:
  code: verified
  code_url: https://routescan.io/address/0xf17fb0d8e311fb2a0dbd85b73639b1018e954b6a#code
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
action: "Point the auction check at a verifier with post-quantum signatures by calling setAuctionConfig."
evidence_level: source
checks:
- id: "core"
  call: "0xf17fb0d8e311fb2a0dbd85b73639b1018e954b6a"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "verify-src"
  source: "0xf17fb0d8e311fb2a0dbd85b73639b1018e954b6a"
  file: "src/swift/SwiftDest.sol"
  line: 68
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = IWormhole(auctionVerifier).parseAndVerifyVM(encodedVm);"
  says: "fulfillOrder has the auction verifier check the message"
  for: [what, evidence-1]
- id: "minimum"
  source: "0xf17fb0d8e311fb2a0dbd85b73639b1018e954b6a"
  file: "src/swift/SwiftDest.sol"
  line: 313
  has: "if (normalizeAmount(fulfillAmount, decimals) < params.minAmountOut) {"
  says: "a fill below the order's minimum is refused"
  for: [what, justification, notes]
- id: "guardian"
  call: "0xf17fb0d8e311fb2a0dbd85b73639b1018e954b6a"
  fn: "guardian()(address)"
  is: "0x8007b920538e081a527996b90f28936dd8068004"
  says: "the operator who may switch the verifier"
  for: [justification, action, notes]
- id: "auction-verifier"
  call: "0xf17fb0d8e311fb2a0dbd85b73639b1018e954b6a"
  fn: "auctionVerifier()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the auction verifier is Wormhole's core bridge"
  for: [what, evidence-1, justification]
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
- id: "set-verifier"
  call: "0xf17fb0d8e311fb2a0dbd85b73639b1018e954b6a"
  data: "0x814aa669000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111"
  from: "0x8007b920538e081a527996b90f28936dd8068004"
  is: "0x"
  says: "the operator can name another auction verifier"
  for: [justification, action, notes]
- id: "set-verifier-other"
  call: "0xf17fb0d8e311fb2a0dbd85b73639b1018e954b6a"
  data: "0x814aa669000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "nobody else can"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ad97-d747-751d-b3b0-45b1b1aa2eb0, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fulfillOrder verifies through the core bridge and pays at least the order's minimum (SwiftDest.sol:68, 313); only guardian 0x8007b920 can repoint the verifier"
  claims: "cc2a451f036ba0f9eb528c3550d98774c3f6afc1a26bcfbe7275f4441ab4259f"
related:
- wormhole-98f3c9e6-guardian-signatures
- swiftdest-f17fb0d8-rotate-signer-before-migrating
---

## What happens

This contract lets a solver fill a swap order once a Wormhole message names it the auction's winner. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can name itself the winner and fill orders at the user's minimum.

## Evidence

- [fulfillOrder](https://routescan.io/address/0xf17fb0d8e311fb2a0dbd85b73639b1018e954b6a#code) takes the auction's winner and the promised amount from a message its auction verifier, Wormhole's core bridge, accepts.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

fulfillOrder asks auctionVerifier, which is Wormhole's core bridge here, to verify the auction's message. It reads the winner and the promised amount from it, takes the output tokens from the caller and pays the user. The caller must bring at least the order's own minimum, so a forged message costs users what the auction would have added. The message must come from the auction's emitter on Solana (chain 1) and name the order's hash, and the fill must land before the deadline; the message's own driver may fill at once, another account only inside the penalty window. rescue, which can move tokens out, runs only for the operator and pays a fixed vault. The operator (guardian) replaces the verifier by a direct call, setAuctionConfig: pointing the auction check at a verifier whose signatures cannot be forged is this contract's own fix, one deployment and one call away. The guardians' own move to post-quantum keys, checked by an upgraded core bridge, is not this contract's fix, and neither is the guardian's setPause, which writes a flag nothing reads. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs. Rated LOW (exposure rubric): a forged message only skips the auction and fills at the user's minimum, so nothing can be taken.

### Checks

- eth_getCode at block 26,700,000: 18,048 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Routescan for 0xf17fb0d8e311fb2a0dbd85b73639b1018e954b6a: verified, name SwiftDest
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a forged message taking tokens the contract holds: fulfillOrder pays only what the caller brings.
- Ruled out: pausing as a guard: setPause writes the paused flag and no function branches on it, so a pause stops nothing (whole source read).
- The operator read at the block: guardian() returns 0x8007b920538e081a527996b90f28936dd8068004, the account the verifier-switch checks send from.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for #5187; filed once the tools could read its source from Routescan (#5313).
- 2026-12-25: confirmed by a second reader: the fix named as this contract's own under the fix ruling of 2026-12-25, the minimum check added, severity kept.
