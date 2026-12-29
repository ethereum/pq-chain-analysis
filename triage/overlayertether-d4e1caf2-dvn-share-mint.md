---
id: overlayertether-d4e1caf2-dvn-share-mint
format: 2
title: "Overlayer G+ hub mints on forgeable DVN signatures, capped by outflow"
status: candidate
severity: MEDIUM
justification: "A forged delivery mints G+ up to what was bridged out; the delegate can switch DVNs."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26733000
contract:
  address: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  name: "OverlayerTether"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
value:
  usd: 10
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist."
evidence_level: source
checks:
- id: c1
  source: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  file: "OverlayerTether.sol"
  line: 8506
  has: "totalBridgedOut -= amountReceivedLD;"
  says: "on the hub, a delivered mint is subtracted from what was bridged out"
  for:
  - what
  - evidence-1
- id: c2
  source: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  file: "OverlayerTether.sol"
  line: 3334
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints G+"
  for:
  - what
  - evidence-1
- id: arith
  source: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  file: "OverlayerTether.sol"
  line: 9
  has: "pragma solidity >=0.8.0;"
  says: "checked arithmetic, so the totalBridgedOut decrement reverts below zero and caps a mint at what was bridged out"
  for:
  - what
  - justification
  - notes
- id: c3
  call: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  fn: "hubChainId()(uint256)"
  is: 1
  says: "Ethereum is the hub"
  for:
  - what
- id: c4
  call: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  fn: "totalBridgedOut()(uint256)"
  is: 102259539000000000000
  says: "102.26 G+ are bridged out"
  for:
  - what
  - evidence-1
- id: sent
  logs: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  topic: "0x85496b760a4b7f8d66384b9df21b381f5d1b1e79f229a47aaf4c232edc2fe59a"
  from: 26657443
  to: 26657443
  count: 1
  says: "the latest send, to eid 30416"
  for:
  - notes
- id: peer
  call: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  fn: "peers(uint32)(bytes32)"
  args: [30416]
  is: "0x0000000000000000000000002d4ed1202514c226f87304a5bcb771261481f73a"
  says: "a peer is set for eid 30416, so deliveries from it are accepted"
  for:
  - what
  - notes
- id: c5
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1", 30416]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the receive library for eid 30416"
  for:
  - evidence-2
  - notes
- id: c6
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d4e1caf200b29585aadc9af39c16d57c8c82ebf100000000000000000000000000000000000000000000000000000000000076d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the ULN config for eid 30416 needs 2 required DVNs and no optional ones"
  for:
  - what
  - evidence-2
  - justification
- id: c7
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"]
  is: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
  says: "the endpoint delegate that can change the OApp's config"
  for:
  - justification
  - action
- id: r1
  source: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  file: "OverlayerTether.sol"
  line: 8637
  has: "function redeem("
  says: "a holder may redeem G+ for collateral"
  for:
  - what
  - evidence-1
- id: r2
  source: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  file: "OverlayerTether.sol"
  line: 8412
  has: "IOverlayerWrapBacking(approvedCollateralSpender).withdraw("
  says: "redemption draws collateral from the backing contract when the hub holds too little"
  for:
  - what
  - notes
- id: r3
  call: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  fn: "getSpender()(address)"
  is: "0x3d406208c192aeda4542a74dbfd2a99ddddd654a"
  says: "the backing contract is 0x3d406208"
  for:
  - what
  - notes
- id: coll
  call: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  fn: "collateral()(address,uint256)"
  is: ["0xe343167631d89b6ffc58b88d6b7fb0228795491d", 6]
  says: "the collateral is USDG, 6 decimals"
  for:
  - what
  - notes
- id: acoll
  call: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  fn: "aCollateral()(address,uint256)"
  is: ["0x7c0477d085ecb607cf8429f3ec91ae5e1e460f4f", 6]
  says: "its Aave receipt is aEthUSDG"
  for:
  - notes
- id: hub-usdg
  call: "0xe343167631d89b6ffc58b88d6b7fb0228795491d"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"]
  is: 9645356
  says: "the hub holds 9.65 USDG"
  for:
  - what
  - whose
  - notes
- id: backing-usdg
  call: "0xe343167631d89b6ffc58b88d6b7fb0228795491d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3d406208c192aeda4542a74dbfd2a99ddddd654a"]
  is: 0
  says: "the backing contract holds no USDG"
  for:
  - what
  - justification
  - notes
- id: backing-ausdg
  call: "0x7c0477d085ecb607cf8429f3ec91ae5e1e460f4f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3d406208c192aeda4542a74dbfd2a99ddddd654a"]
  is: 0
  says: "the backing contract holds no aEthUSDG"
  for:
  - what
  - justification
  - notes
- id: backing-code
  code: "0x3d406208c192aeda4542a74dbfd2a99ddddd654a"
  is: contract
  bytes: 21397
  says: "the backing contract is deployed, 21,397 bytes"
  for:
  - notes
sources:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related:
- overlayertether-b17ee7d0-dvn-share-mint
---

## What happens

This Overlayer G+ token mints when LayerZero delivers a transfer from its other chain, up to the 102.26 G+ bridged out. A holder may redeem it for the USDG collateral the token holds. A forged delivery from DVNs that check ECDSA keys could mint up to that amount and redeem it.

## Evidence

- [_credit](https://etherscan.io/address/0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1#code) mints up to totalBridgedOut (102.26 G+); redeem pays collateral, drawing on the backing contract when the token holds too little.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs for messages from eid 30416.

## Reviewer notes

### Mechanism

The same OverlayerTether code as overlayertether-b17ee7d0-dvn-share-mint, made by the same deployer, with the same owner and endpoint delegate. _credit (lines 8499-8508) calls the OFT _credit, which mints (line 3334), and on the hub chain subtracts the amount from totalBridgedOut (line 8506) under checked arithmetic, so a mint above it reverts. A holder redeems G+ for USDG through redeem (lines 8637-8660), which needs the caller as benefactor and, when the token holds too little, withdraws from the backing contract 0x3d406208 (line 8412). The latest send went to eid 30416, which has a peer; there ReceiveUln302 requires DVNs 0x38027580 and 0x589dedbd and no optional ones, and the delegate 0xe22a17f5 can change that config. Rated MEDIUM (exposure rubric, step 3, a setting with nothing to switch to): the delegate switches verifiers by one setting once a post-quantum verifier exists.

### Checks

- eth_getCode at block 26,733,000: 24,325 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,733,000: 0xe22a17f54546e5742deca509cdfa6df55a9a2131
- Sourcify for 0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1: verified, name OverlayerTether
- value at block 26,733,000: 0.00 ETH + 1 priced token = $10
- the backing contract 0x3d406208 holds no USDG and no aEthUSDG at the block, so a forged G+ redeems for at most the 9.65 USDG the token holds until it is funded
- deployer 0xabe9a7c88107c55283a211b847f747e26edc09ed; found by listing the creations of the deployer of overlayertether-b17ee7d0 (#6288)
- Ruled out: a delivery that passes without the DVNs' signatures.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26733000.
