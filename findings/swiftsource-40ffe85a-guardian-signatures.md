---
id: swiftsource-40ffe85a-guardian-signatures
format: 2
title: Mayan Swift releases deposits on forgeable Wormhole guardian signatures
status: confirmed
severity: CRITICAL
justification: "Forged guardian signatures release every open deposit; Mayan can pause new orders, but can't change the check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x40ffe85a28dc9993541449464d7529a922142960"
  name: "SwiftSource"
  project: mayan
  label:
  code: verified
  code_url: https://etherscan.io/address/0x40ffe85a28dc9993541449464d7529a922142960#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 19404
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Pause new orders, and move to a contract that checks post-quantum signatures."
evidence_level: source
checks:
- id: unlock
  source: "0x40ffe85a28dc9993541449464d7529a922142960"
  file: src/swift/SwiftSource.sol
  line: 339
  has: "function unlockSingle(bytes memory encodedVm) nonReentrant public {"
  says: a solver unlocks an order's deposit with a Wormhole VAA
  for: [what, evidence-1]
- id: vaa
  source: "0x40ffe85a28dc9993541449464d7529a922142960"
  file: src/swift/SwiftSource.sol
  line: 340
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVm);"
  says: the source contract has Wormhole verify the VAA's signatures
  for: [what, evidence-1, justification]
- id: pay
  source: "0x40ffe85a28dc9993541449464d7529a922142960"
  file: src/swift/SwiftSource.sol
  line: 247
  has: "IERC20(tokenIn).safeTransfer(receiver, deNormalizeAmount(netAmount, decimals));"
  says: unlockOrder pays the deposit to the receiver named in the VAA
  for: [what, evidence-1, justification, whose]
- id: emitter
  source: "0x40ffe85a28dc9993541449464d7529a922142960"
  file: src/swift/SwiftSource.sol
  line: 353
  has: "if (vm.emitterAddress != emitters[order.destChainId]) {"
  says: the VAA must come from the destination chain's Swift contract
  for: [what]
- id: wormhole
  call: "0x40ffe85a28dc9993541449464d7529a922142960"
  fn: wormhole()(address)
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: the source contract's verifier is Wormhole
  for: [what, evidence-2]
- id: quorum
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: contracts/Messages.sol
  line: 54
  has: "if (vm.signatures.length < quorum(guardianSet.keys.length)){"
  says: Wormhole requires a quorum of guardian signatures
  for: [what, evidence-2, justification]
- id: ecdsa
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: contracts/Messages.sol
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: each guardian signature is recovered with ECDSA
  for: [what, evidence-2, justification]
- id: gset
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 7
  says: the current guardian set is 7
  for: [what]
- id: gsetchange
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: contracts/Governance.sol
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: Wormhole's guardian set changes by a governance VAA
  for: [action, notes]
- id: gsetcurrent
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: contracts/Governance.sol
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: only the current guardian set signs governance VAAs
  for: [notes]
- id: gsetnow
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: contracts/Governance.sol
  line: 111
  has: "updateGuardianSetIndex(upgrade.newGuardianSetIndex);"
  says: a new guardian set takes effect with no delay
  for: [notes]
- id: rescueguard
  source: "0x40ffe85a28dc9993541449464d7529a922142960"
  file: src/swift/SwiftSource.sol
  line: 385
  has: "if (msg.sender != guardian) {"
  says: the rescue path runs only for the guardian
  for: [notes]
- id: rescueout
  source: "0x40ffe85a28dc9993541449464d7529a922142960"
  file: src/swift/SwiftSource.sol
  line: 418
  has: "IERC20(rescueMsg.token).safeTransfer(rescueVault, amount);"
  says: a rescue VAA moves any token the payload names to the fixed rescue vault
  for: [notes]
- id: refundverifier
  source: "0x40ffe85a28dc9993541449464d7529a922142960"
  file: src/swift/SwiftSource.sol
  line: 449
  has: "refundVerifier = IWormhole(payload.verifier);"
  says: the guardian's only verifier setter aims at the refund path, not unlocks
  for: [evidence-3, notes]
- id: guardian
  call: "0x40ffe85a28dc9993541449464d7529a922142960"
  fn: guardian()(address)
  is: "0xb4cdc16e6afcca48b6fade7302b6590c664dca5a"
  says: the guardian that can pause and rescue is 0xb4cdc16e
  for: [evidence-3, notes]
- id: guardiancode
  code: "0xb4cdc16e6afcca48b6fade7302b6590c664dca5a"
  is: empty
  says: the guardian is a plain account
  for: [notes]
- id: guardiannonce
  nonce: "0xb4cdc16e6afcca48b6fade7302b6590c664dca5a"
  min: 1
  says: the guardian has signed transactions, so its key is on chain
  for: [notes]
- id: emitter1
  call: "0x40ffe85a28dc9993541449464d7529a922142960"
  fn: emitters(uint16)(bytes32)
  args: [1]
  is: "0xffcec24e0f2cdeade143c339b81a2e8861c0bffcb7e46dfb705e28d6dff9d8cf"
  says: a rescue VAA must come from Mayan's emitter on chain 1
  for: [notes]
- id: pausedcall
  call: "0x40ffe85a28dc9993541449464d7529a922142960"
  fn: paused()(bool)
  is: false
  says: order creation is not paused at the block
  for: [what, notes]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x40ffe85a28dc9993541449464d7529a922142960"]
  is: 110000000000000
  says: the contract's ETH balance at the block
  for: [notes]
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x40ffe85a28dc9993541449464d7529a922142960"]
  is: 10554288436
  says: the contract's USDC balance at the block
  for: [notes]
- id: weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0x40ffe85a28dc9993541449464d7529a922142960"]
  is: 3066112639683128158
  says: the contract's WETH balance at the block
  for: [notes]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x40ffe85a28dc9993541449464d7529a922142960"]
  is: 4523203557
  says: the contract's USDT balance at the block
  for: [notes]
- id: project
  source: "0x40ffe85a28dc9993541449464d7529a922142960"
  file: src/swift/SwiftSource.sol
  line: 67
  has: 'keccak256("Mayan Swift"),'
  says: the contract's EIP-712 domain names Mayan Swift
  for: [project]
- id: pause-ok
  call: "0x40ffe85a28dc9993541449464d7529a922142960"
  data: "0xbedb86fb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xb4cdc16e6afcca48b6fade7302b6590c664dca5a"
  is: "0x"
  says: "Mayan's guardian account can pause with setPause(true)"
  for: [justification, action, notes]
- id: pause-no
  call: "0x40ffe85a28dc9993541449464d7529a922142960"
  data: "0xbedb86fb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000001234"
  reverts: true
  says: "another account cannot pause"
  for: [notes]
- id: re-1
  source: "0x40ffe85a28dc9993541449464d7529a922142960"
  file: src/swift/SwiftSource.sol
  line: 30
  has: "IWormhole public immutable wormhole;"
  says: "the verifier of unlocks is fixed in the code"
  for: [evidence-3, justification, notes]
- id: re-2
  source: "0x40ffe85a28dc9993541449464d7529a922142960"
  file: src/swift/SwiftSource.sol
  line: 79
  has: "if (paused) {"
  says: "a pause is checked when an order is created"
  for: [justification, notes]
- id: re-3
  source: "0x40ffe85a28dc9993541449464d7529a922142960"
  file: src/swift/SwiftSource.sol
  line: 253
  has: "function refundOrder(bytes memory encodedVm, bool fast) nonReentrant() public {"
  says: "a refund needs a signed message as well"
  for: [justification, notes]
sources:
- who: "skylenet:T-01a264d9-1e30-73d0-84a1-31f282f0f959"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlockSingle verifies with the hardcoded Wormhole (vaa, wormhole) and is live at the block (pausedcall); only Wormhole governance re-keys the guardian set (gsetchange, gsetnow)"
  claims: "f5c47dea798245179a1d373cff94974dccc9bf131c969901668c8632edbef5fd"
related: []
---

## What happens

SwiftSource holds users' deposits for cross-chain orders. A solver is paid when a Wormhole VAA says the order was filled on the destination chain, and Wormhole accepts the VAA on a quorum of guardian signatures. A quantum computer that forges that quorum releases every open order's deposit.

## Evidence

- [SwiftSource](https://etherscan.io/address/0x40ffe85a28dc9993541449464d7529a922142960#code) pays an order's deposit to the receiver named in a Wormhole VAA in `unlockSingle`.
- [Wormhole](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b#code) accepts the VAA on a quorum of guardian signatures, each recovered with ECDSA.
- The [source contract](https://etherscan.io/address/0x40ffe85a28dc9993541449464d7529a922142960#code) is not upgradeable and its unlock verifier is the immutable Wormhole address, which its guardian cannot re-key.

## Reviewer notes

### Mechanism

`unlockSingle` (line 339) calls `wormhole.parseAndVerifyVM` (line 340), checks the VAA comes from the order's destination chain and emitter (lines 350-355), then `unlockOrder` marks the order unlocked and transfers the deposit to `unlockMsg.unlockReceiver` (line 247). Wormhole's `parseAndVerifyVM` requires a guardian quorum (Messages.sol line 54) and recovers each signature with `ecrecover` (line 93). A forged quorum therefore unlocks any open order to a chosen receiver. The source contract is not upgradeable; the only verifier a key holder can change is the refund path's (`setRefundVerifier`, line 449), so unlocks keep the hardcoded Wormhole verifier.

The guardian (0xb4cdc16e, a plain account) can pause order creation, set the fee manager, add emitters, rotate itself and set that refund verifier; its outflow for deposits is `rescue` (line 384), which with a Wormhole VAA from Mayan's chain-1 emitter (line 399) moves any token the payload names to the fixed `rescueVault` (line 418). `paused` (line 79) gates only order creation, not `unlockSingle`, so the deposit path is live; it was false at the block. Wormhole's guardian set changes itself by a governance VAA signed by the current set only (Governance.sol lines 79, 198) and takes effect with no delay (line 111).

Who can fix it: nobody on this contract's side. Mayan's guardian account can pause, but a pause stops new orders only. An open order leaves only on a message the guardians sign, for a refund as for an unlock, so users can't take their deposits out without the forgeable keys. Wormhole's guardians could replace their keys or upgrade the core bridge by messages they sign. That could be done, but they are outside this contract's administration, so it doesn't lower the rating.

### Checks

- Read at block 26,590,000: 22,153 bytes, not a proxy, no upgrade path, guardian 0xb4cdc16e, value 0 ETH + 3 priced tokens ($19,404); Wormhole is the proxy at 0x98f3…, impl 0x3c3d…, guardian set 7.
- Holdings at the block per #1764: 0.00011 ETH, 10,554.29 USDC, 3.0661 WETH and 4,523.20 USDT (the `eth`, `usdc`, `weth` and `usdt` checks); the remaining tokens Blockscout lists are unpriced and not counted.
- The Wormhole card `wormhole-98f3c9e6-guardian-signatures` covers the verifier; this one covers the deposits, which are users' (`pay`).

### History

- 2026-12-11: filed from the discover task #1883.
- 2026-12-11: confirmed for #1925 by parithosh:T-01a25b38-d1bd-7413-be3c-64a7cbdef0e9 (Zhipu GLM): read the rescue path, the guardian's account and nonce, the Wormhole governance path and the holdings at the block; status set to confirmed.
- 2027-01-02: #7479: MEDIUM to CRITICAL, step 3: a change of Wormhole's guardians is an act of shared infrastructure, not a fix, as on Mayan's other order contracts (the census).
