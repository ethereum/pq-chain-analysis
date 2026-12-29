---
id: overlayertether-bfae8c85-dvn-share-mint
format: 2
title: "Overlayer T+ mints on forgeable DVN signatures once tokens are bridged out"
status: confirmed
severity: MEDIUM
justification: "A forged delivery mints T+ up to what is bridged out, none yet; the delegate can switch DVNs."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26733000
contract:
  address: "0xbfae8c8500cd35b652373a3ad5baa0d604a05a29"
  name: "OverlayerTether"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbfae8c8500cd35b652373a3ad5baa0d604a05a29#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
value:
  usd: 1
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
  source: "0xbfae8c8500cd35b652373a3ad5baa0d604a05a29"
  file: "OverlayerTether.sol"
  line: 8506
  has: "totalBridgedOut -= amountReceivedLD;"
  says: "on the hub, a delivered mint is subtracted from what was bridged out"
  for:
  - what
  - evidence-1
- id: c2
  source: "0xbfae8c8500cd35b652373a3ad5baa0d604a05a29"
  file: "OverlayerTether.sol"
  line: 3334
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints T+"
  for:
  - what
  - evidence-1
- id: arith
  source: "0xbfae8c8500cd35b652373a3ad5baa0d604a05a29"
  file: "OverlayerTether.sol"
  line: 9
  has: "pragma solidity >=0.8.0;"
  says: "checked arithmetic, so the totalBridgedOut decrement reverts below zero and caps a mint at what was bridged out"
  for:
  - what
  - justification
  - notes
- id: c3
  call: "0xbfae8c8500cd35b652373a3ad5baa0d604a05a29"
  fn: "hubChainId()(uint256)"
  is: 1
  says: "Ethereum is the hub"
  for:
  - what
- id: c4
  call: "0xbfae8c8500cd35b652373a3ad5baa0d604a05a29"
  fn: "totalBridgedOut()(uint256)"
  is: 0
  says: "nothing is bridged out, so a forged delivery reverts at the block"
  for:
  - what
  - evidence-1
- id: peer
  call: "0xbfae8c8500cd35b652373a3ad5baa0d604a05a29"
  fn: "peers(uint32)(bytes32)"
  args: [30416]
  is: "0x000000000000000000000000ec71db1f6eb1d8184534cde41e5a14e246ace57a"
  says: "a peer is set for eid 30416, so deliveries from it are accepted"
  for:
  - what
  - notes
- id: c5
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xbfae8c8500cd35b652373a3ad5baa0d604a05a29", 30416]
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
  args: ["0xbfae8c8500cd35b652373a3ad5baa0d604a05a29"]
  is: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
  says: "the endpoint delegate that can change the OApp's config"
  for:
  - justification
  - action
- id: delegate-code
  code: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
  is: contract
  says: "the delegate and owner is a contract, a Safe"
  for:
  - justification
  - action
  - notes
- id: delegate-threshold
  call: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the delegate Safe needs 4 signatures"
  for:
  - justification
  - action
  - notes
- id: delegate-owners
  call: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
  fn: "getOwners()(address[])"
  is: ["0xdbc4416553e88ec4cb48695dcfcf522a7f50eaf0", "0xac79642574de85dfc953a1cca774dd35f618095c", "0x7b6a51cb3663b7cce6c075e8979f5ade78609bdc", "0xe96e0e27e24a16776b31c7cb3d05affe7f95f059", "0xaa8a0c8b3edd3f3764f7c7064748706b0f145357", "0xc5f68d5e02e4d5cdffa7118e06d1dca099796c4d"]
  says: "of 6 owners"
  for:
  - justification
  - action
  - notes
- id: delegate-nonce
  call: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
  fn: "nonce()(uint256)"
  is: 20
  says: "the delegate Safe has executed 20 transactions, so it acts"
  for:
  - justification
  - action
  - notes
- id: delegate-owner-1-key
  code: "0xdbc4416553e88ec4cb48695dcfcf522a7f50eaf0"
  is: empty
  says: "a delegate Safe owner with no code, so one ECDSA key"
  for:
  - justification
  - action
  - notes
- id: delegate-owner-1-live
  nonce: "0xdbc4416553e88ec4cb48695dcfcf522a7f50eaf0"
  min: 1
  says: "that owner has sent transactions, so its key is live"
  for:
  - justification
  - action
  - notes
- id: delegate-owner-2-key
  code: "0xac79642574de85dfc953a1cca774dd35f618095c"
  is: empty
  says: "a delegate Safe owner with no code, so one ECDSA key"
  for:
  - justification
  - action
  - notes
- id: delegate-owner-2-live
  nonce: "0xac79642574de85dfc953a1cca774dd35f618095c"
  min: 1
  says: "that owner has sent transactions, so its key is live"
  for:
  - justification
  - action
  - notes
- id: delegate-owner-3-key
  code: "0x7b6a51cb3663b7cce6c075e8979f5ade78609bdc"
  is: empty
  says: "a delegate Safe owner with no code, so one ECDSA key"
  for:
  - justification
  - action
  - notes
- id: delegate-owner-3-live
  nonce: "0x7b6a51cb3663b7cce6c075e8979f5ade78609bdc"
  min: 1
  says: "that owner has sent transactions, so its key is live"
  for:
  - justification
  - action
  - notes
- id: delegate-owner-4-key
  code: "0xe96e0e27e24a16776b31c7cb3d05affe7f95f059"
  is: empty
  says: "a delegate Safe owner with no code, so one ECDSA key"
  for:
  - justification
  - action
  - notes
- id: delegate-owner-4-live
  nonce: "0xe96e0e27e24a16776b31c7cb3d05affe7f95f059"
  min: 1
  says: "that owner has sent transactions, so its key is live"
  for:
  - justification
  - action
  - notes
- id: delegate-owner-5-key
  code: "0xaa8a0c8b3edd3f3764f7c7064748706b0f145357"
  is: empty
  says: "a delegate Safe owner with no code, so one ECDSA key"
  for:
  - justification
  - action
  - notes
- id: delegate-owner-5-live
  nonce: "0xaa8a0c8b3edd3f3764f7c7064748706b0f145357"
  min: 1
  says: "that owner has sent transactions, so its key is live"
  for:
  - justification
  - action
  - notes
- id: delegate-owner-6-key
  code: "0xc5f68d5e02e4d5cdffa7118e06d1dca099796c4d"
  is: empty
  says: "a delegate Safe owner with no code, so one ECDSA key"
  for:
  - justification
  - action
  - notes
- id: delegate-owner-6-live
  nonce: "0xc5f68d5e02e4d5cdffa7118e06d1dca099796c4d"
  min: 1
  says: "that owner has sent transactions, so its key is live"
  for:
  - justification
  - action
  - notes
- id: r1
  source: "0xbfae8c8500cd35b652373a3ad5baa0d604a05a29"
  file: "OverlayerTether.sol"
  line: 8637
  has: "function redeem("
  says: "a holder may redeem T+ for collateral"
  for:
  - what
  - evidence-1
- id: r2
  source: "0xbfae8c8500cd35b652373a3ad5baa0d604a05a29"
  file: "OverlayerTether.sol"
  line: 8412
  has: "IOverlayerWrapBacking(approvedCollateralSpender).withdraw("
  says: "redemption draws collateral from the backing contract when the hub holds too little"
  for:
  - what
  - notes
- id: r3
  call: "0xbfae8c8500cd35b652373a3ad5baa0d604a05a29"
  fn: "getSpender()(address)"
  is: "0xea667a15298a0444596e6cc47fb83f4cf4a8c29f"
  says: "the backing contract is 0xea667a15"
  for:
  - what
  - notes
- id: coll
  call: "0xbfae8c8500cd35b652373a3ad5baa0d604a05a29"
  fn: "collateral()(address,uint256)"
  is: ["0xdac17f958d2ee523a2206206994597c13d831ec7", 6]
  says: "the collateral is USDT, 6 decimals"
  for:
  - what
  - notes
- id: acoll
  call: "0xbfae8c8500cd35b652373a3ad5baa0d604a05a29"
  fn: "aCollateral()(address,uint256)"
  is: ["0x23878914efe38d27c4d67ab83ed1b93a74d4086a", 6]
  says: "its Aave receipt is aEthUSDT"
  for:
  - notes
- id: hub-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbfae8c8500cd35b652373a3ad5baa0d604a05a29"]
  is: 1067919
  says: "the hub holds 1.07 USDT"
  for:
  - what
  - whose
  - notes
- id: backing-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xea667a15298a0444596e6cc47fb83f4cf4a8c29f"]
  is: 0
  says: "the backing contract holds no USDT"
  for:
  - what
  - justification
  - notes
- id: backing-ausdt
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: "balanceOf(address)(uint256)"
  args: ["0xea667a15298a0444596e6cc47fb83f4cf4a8c29f"]
  is: 0
  says: "the backing contract holds no aEthUSDT"
  for:
  - what
  - justification
  - notes
- id: backing-code
  code: "0xea667a15298a0444596e6cc47fb83f4cf4a8c29f"
  is: contract
  bytes: 21397
  says: "the backing contract is deployed, 21,397 bytes"
  for:
  - notes
- id: redeem-full
  call: "0xbfae8c8500cd35b652373a3ad5baa0d604a05a29"
  data: "0xae8340c400000000000000000000000099999999999999999999999999999999999999990000000000000000000000009999999999999999999999999999999999999999000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000003030a4a200000000000000000000000000000000000000000000002bd41c8d834eb42000"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0xbfae8c8500cd35b652373a3ad5baa0d604a05a29": {"stateDiff": {"0x59150d42864a83efb6c5ff6c907f83f5a83816885f064edb3dac17c423cae03c": "0x00000000000000000000000000000000000000000000002bd41c8d834eb42000"}}}
  is: "0x"
  says: "an account given 808.49 T+ redeems them all for USDT, though the token holds 1.07; the backing contract draws on lent collateral"
  for:
  - what
  - notes
sources:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The delegate Safe is now read: code 171 bytes, threshold 4 of 6 owners, nonce 20, every owner code-free with sent transactions, so the Safe acts and the DVN switch is one known multisig's."
  claims: "dcd7d6c197db54976c6cbbe67c979fafce8e0718234309308b99abaa6c7ebb98"
related:
- overlayertether-b17ee7d0-dvn-share-mint
---

## What happens

This Overlayer T+ token mints when LayerZero delivers a transfer from its other chain, up to what is bridged out. Nothing is, so a forged delivery mints nothing until tokens are bridged out. Then forged signatures of its ECDSA DVNs could mint up to that amount and redeem it for USDT.

## Evidence

- [_credit](https://etherscan.io/address/0xbfae8c8500cd35b652373a3ad5baa0d604a05a29#code) mints up to totalBridgedOut, which is 0; redeem pays collateral, drawing on the backing contract when the token holds too little.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs for messages from eid 30416.

## Reviewer notes

### Mechanism

The same OverlayerTether code as overlayertether-b17ee7d0-dvn-share-mint, made by the same deployer, with the same owner and endpoint delegate (verified source identical to that of Overlayer G+ 0xd4e1caf2). _credit (lines 8499-8508) calls the OFT _credit, which mints (line 3334), and on the hub chain subtracts the amount from totalBridgedOut (line 8506) under checked arithmetic, so a mint above it reverts. A holder redeems T+ for USDT through redeem (lines 8637-8660), which needs the caller as benefactor and, when the token holds too little, withdraws from the backing contract 0xea667a15 (line 8412). totalBridgedOut is 0 and no OFTSent was logged in the 300,000 blocks to the block, so a forged delivery reverts until tokens are bridged out. Eid 30416 has a peer; there ReceiveUln302 requires DVNs 0x38027580 and 0x589dedbd and no optional ones, and the delegate 0xe22a17f5 can change that config. Rated MEDIUM (exposure rubric, step 3, a setting with nothing to switch to): the delegate switches verifiers by one setting once a post-quantum verifier exists.

### Checks

- eth_getCode at block 26,733,000: 24,325 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,733,000: 0xe22a17f54546e5742deca509cdfa6df55a9a2131, also the endpoint delegate: a Safe needing 4 of 6 owners, each with no code and a nonce of at least 1; the Safe's nonce() is 20
- Sourcify for 0xbfae8c8500cd35b652373a3ad5baa0d604a05a29: verified, name OverlayerTether
- value at block 26,733,000: 0.00 ETH + 1 priced token = $1
- the backing contract 0xea667a15 holds no USDT and no aEthUSDT itself, and the token holds 1.07 USDT, but a redemption of 808.49 T+, the whole supply, passes (`redeem-full`): the backing contract withdraws collateral it has lent out. Where it lends was not read in full; its code is unverified
- peers() read at the block for eids 30102, 30106, 30109, 30110, 30111, 30181, 30183, 30184, 30214, 30243, 30280, 30324, 30332, 30339, 30362, 30390 and 30416: only 30416 is set; no PeerSet in the 300,000 blocks after creation (block 25,402,212)
- deployer 0xabe9a7c88107c55283a211b847f747e26edc09ed; found by listing the creations of the deployer of overlayertether-b17ee7d0 (#6288); filed as a candidate whose condition is something bridged out, by the lead's ruling on #6288
- Ruled out: a delivery that passes without the DVNs' signatures.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26733000.
- 2026-12-29: judgment written for #6288; proposed MEDIUM, as a candidate whose condition is that tokens are bridged out.
- 2026-12-29: redemption run added (#6419): a forged amount redeems in full, drawing on lent collateral.
- 2026-12-29: checks on the delegate Safe added for the census's reading on #6458: 4 of 6 code-free owners, Safe nonce 20.
