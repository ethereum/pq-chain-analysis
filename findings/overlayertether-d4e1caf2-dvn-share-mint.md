---
id: overlayertether-d4e1caf2-dvn-share-mint
format: 2
title: "Overlayer G+ hub mints on forgeable DVN signatures, capped by outflow"
status: confirmed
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
evidence_level: executed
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
- id: forged-all
  call: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000076d00000000000000000000000002d4ed1202514c226f87304a5bcb771261481f73a0000000000000000000000000000000000000000000000000000000000000001010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000099999999999999999999999999999999999999990000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000002800000000000000000000000099999999999999999999999999999999999999990000000006185b530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  is: "0x"
  says: "called as the LayerZero endpoint, a delivery of all 102.259539 G+ to a fresh address passes"
  for: [what, evidence-1, justification, notes]
- id: forged-more
  call: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000076d00000000000000000000000002d4ed1202514c226f87304a5bcb771261481f73a0000000000000000000000000000000000000000000000000000000000000001010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000099999999999999999999999999999999999999990000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000002800000000000000000000000099999999999999999999999999999999999999990000000006185b540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  reverts_with: "arithmetic underflow"
  says: "a delivery of the smallest unit more reverts: the bridged-out amount is the cap"
  for: [what, evidence-1, justification, notes]
- id: deliver-others
  call: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000076d00000000000000000000000002d4ed1202514c226f87304a5bcb771261481f73a0000000000000000000000000000000000000000000000000000000000000001010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000099999999999999999999999999999999999999990000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000002800000000000000000000000099999999999999999999999999999999999999990000000006185b530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: True
  says: "a delivery from anyone but the endpoint is refused"
  for: [what, notes]
- id: redeem-forged
  call: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  data: "0xae8340c400000000000000000000000099999999999999999999999999999999999999990000000000000000000000009999999999999999999999999999999999999999000000000000000000000000e343167631d89b6ffc58b88d6b7fb0228795491d0000000000000000000000000000000000000000000000000000000006185b530000000000000000000000000000000000000000000000058b22dced1e343000"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1": {"stateDiff": {"0x59150d42864a83efb6c5ff6c907f83f5a83816885f064edb3dac17c423cae03c": "0x0000000000000000000000000000000000000000000000058b22dced1e343000"}}}
  is: "0x"
  says: "a fresh account given those 102.259539 G+ in storage redeems them all for USDG"
  for: [what, evidence-1, justification, notes]
- id: redeem-deep
  call: "0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1"
  data: "0xae8340c400000000000000000000000099999999999999999999999999999999999999990000000000000000000000009999999999999999999999999999999999999999000000000000000000000000e343167631d89b6ffc58b88d6b7fb0228795491d000000000000000000000000000000000000000000000000000000104aba0233000000000000000000000000000000000000000000000ed140f5369947023000"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1": {"stateDiff": {"0x59150d42864a83efb6c5ff6c907f83f5a83816885f064edb3dac17c423cae03c": "0x00000000000000000000000000000000000000000000152d02c7e14af6800000"}}}
  is: "0x"
  says: "with more G+, 69,973 USDG can be redeemed: the backing contract draws on collateral it has lent out"
  for: [notes]
- id: dvn-a
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "this required DVN needs two signatures"
  for: [what, evidence-2, notes]
- id: dvn-a-ecdsa
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 91
  has: "ECDSA.tryRecover(messageDigest, signature)"
  says: "and recovers each one with ECDSA"
  for: [what, evidence-2, notes]
- id: dvn-b
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "this required DVN needs two signatures"
  for: [what, evidence-2, notes]
- id: dvn-b-ecdsa
  source: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 91
  has: "ECDSA.tryRecover(messageDigest, signature)"
  says: "and recovers each one with ECDSA"
  for: [what, evidence-2, notes]
- id: switch-delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d4e1caf200b29585aadc9af39c16d57c8c82ebf1000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076d00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
  is: "0x"
  says: "the delegate's call that names another verifier set for this route is accepted"
  for: [justification, action, notes]
- id: switch-others
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d4e1caf200b29585aadc9af39c16d57c8c82ebf1000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076d00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: True
  says: "the same call from any other account is refused"
  for: [justification, action, notes]
- id: delegate-threshold
  call: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the delegate is a Safe that needs 4 of 6 owners"
  for: [justification, action, notes]
- id: delegate-owners
  call: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
  fn: "getOwners()(address[])"
  is: ["0xdbc4416553e88ec4cb48695dcfcf522a7f50eaf0", "0xac79642574de85dfc953a1cca774dd35f618095c", "0x7b6a51cb3663b7cce6c075e8979f5ade78609bdc", "0xe96e0e27e24a16776b31c7cb3d05affe7f95f059", "0xaa8a0c8b3edd3f3764f7c7064748706b0f145357", "0xc5f68d5e02e4d5cdffa7118e06d1dca099796c4d"]
  says: "its owners"
  for: [justification, notes]
- id: sibling-owner
  call: "0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"
  fn: "owner()(address)"
  is: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
  says: "the sibling token has the same owner"
  for: [notes]
- id: sibling-delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"]
  is: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
  says: "and the same endpoint delegate"
  for: [notes]
sources:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: forged-all/forged-more runs cap the mint at totalBridgedOut (line 8506), redeem-forged redeems all 102.26 for USDG, c6 shows two required ECDSA DVNs, switch-delegate shows the Safe can reset them"
  claims: "bfc31181f7cc6a2010b792377973dd1b58a498121e3342d536f02b0a0d6f812c"
related:
- overlayertether-b17ee7d0-dvn-share-mint
---

## What happens

This Overlayer G+ token mints when LayerZero delivers a transfer from its other chain, up to the 102.26 G+ bridged out. Any holder may redeem G+ for USDG collateral. Someone who forges the ECDSA signatures of the two required DVNs could mint that amount and redeem it in full.

## Evidence

- In a run at the block, [the token](https://etherscan.io/address/0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1#code) accepts a delivery of 102.26 G+, refuses the smallest unit more, and redeems the 102.26 for USDG.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs two DVNs for messages from eid 30416, and each takes two ECDSA signatures.

## Reviewer notes

### Mechanism

The same OverlayerTether code as overlayertether-b17ee7d0-dvn-share-mint, with the same owner and endpoint delegate. _credit (lines 8499-8508) calls the OFT _credit, which mints (line 3334), and on the hub chain subtracts the amount from totalBridgedOut (line 8506) under checked arithmetic, so a mint above it reverts. A holder redeems G+ for USDG through redeem (lines 8637-8660), which needs the caller as benefactor and, when the token holds too little, withdraws from the backing contract 0x3d406208 (line 8412). The latest send went to eid 30416, which has a peer; there ReceiveUln302 requires DVNs 0x38027580 and 0x589dedbd and no optional ones, and the delegate 0xe22a17f5, a Safe of 4 of 6 owners, can change that config. Rated MEDIUM (exposure rubric, step 3, a setting with nothing to switch to): the delegate switches verifiers by one setting once a post-quantum verifier exists.

### Checks

- eth_getCode at block 26,733,000: 24,325 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,733,000: 0xe22a17f54546e5742deca509cdfa6df55a9a2131
- Sourcify for 0xd4e1caf200b29585aadc9af39c16d57c8c82ebf1: verified, name OverlayerTether
- value at block 26,733,000: 0.00 ETH + 1 priced token = $10
- the backing contract 0x3d406208 holds no USDG and no aEthUSDG itself, but it has collateral lent out and withdraws it for a redemption (`redeem-deep`), so the whole forged amount redeems. Its code is unverified; where it lends was not read in full
- deployer 0xabe9a7c88107c55283a211b847f747e26edc09ed; found by listing the creations of the deployer of overlayertether-b17ee7d0 (#6288)
- Ruled out: a delivery that passes without the DVNs' signatures.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26733000.
- 2026-12-29: confirmed for #6419, with corrections: the first text said a forged G+ redeems for at most the 9.65 USDG the token holds. In a run, all 102.26 redeem, because the backing contract withdraws collateral it has lent out.
