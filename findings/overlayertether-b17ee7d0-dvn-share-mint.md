---
id: overlayertether-b17ee7d0-dvn-share-mint
format: 2
title: "Overlayer USDT+ hub mints on forgeable DVN signatures, capped by outflow"
status: candidate
severity: MEDIUM
justification: "A forged delivery mints USDT+ up to what was bridged out; the delegate can switch DVNs."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"
  name: "OverlayerTether"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
value:
  usd: 0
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
  source: "0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"
  file: "OverlayerTether.sol"
  line: 8506
  has: "totalBridgedOut -= amountReceivedLD;"
  says: "on the hub, a delivered mint is subtracted from what was bridged out"
  for:
  - what
  - evidence-1
- id: c2
  source: "0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"
  file: "OverlayerTether.sol"
  line: 3334
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints USDT+"
  for:
  - what
  - evidence-1
- id: c3
  call: "0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"
  fn: "hubChainId()(uint256)"
  is: 1
  says: "Ethereum is the hub"
  for:
  - what
- id: c4
  call: "0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"
  fn: "totalBridgedOut()(uint256)"
  is: 540474101000000000000
  says: "540 USDT+ are bridged out"
  for:
  - what
  - evidence-1
- id: c5
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the receive library for eid 30184"
  for:
  - evidence-2
  - notes
- id: c6
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000b17ee7d061e076ff1ad6bd2141888cfb39c0ccdc00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the ULN config for eid 30184 needs 2 required DVNs and no optional ones"
  for:
  - what
  - justification
- id: c7
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"]
  is: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
  says: "the endpoint delegate that can change the OApp's config"
  for:
  - justification
  - action
- id: r1
  source: "0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"
  file: "OverlayerTether.sol"
  line: 8637
  has: "function redeem("
  says: "any holder may redeem USDT+ for collateral"
  for:
  - what
  - evidence-1
- id: r2
  source: "0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"
  file: "OverlayerTether.sol"
  line: 8412
  has: "IOverlayerWrapBacking(approvedCollateralSpender).withdraw("
  says: "redemption draws collateral from the backing contract when the hub holds too little"
  for:
  - what
  - notes
- id: r3
  call: "0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"
  fn: "getSpender()(address)"
  is: "0xb8ea72da327dd398c4d0b050562a93539730c79c"
  says: "the backing contract is 0xb8ea72da"
  for:
  - what
  - notes
- id: backing-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb8ea72da327dd398c4d0b050562a93539730c79c"]
  is: 0
  says: "the backing contract holds no USDT"
  for:
  - what
  - justification
  - notes
- id: backing-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb8ea72da327dd398c4d0b050562a93539730c79c"]
  is: 0
  says: "the backing contract holds no USDC"
  for:
  - what
  - justification
  - notes
- id: backing-ausdt
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb8ea72da327dd398c4d0b050562a93539730c79c"]
  is: 0
  says: "the backing contract holds no aUSDT"
  for:
  - what
  - justification
  - notes
- id: backing-ausdc
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb8ea72da327dd398c4d0b050562a93539730c79c"]
  is: 0
  says: "the backing contract holds no aUSDC"
  for:
  - what
  - justification
  - notes
- id: backing-dai
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb8ea72da327dd398c4d0b050562a93539730c79c"]
  is: 0
  says: "the backing contract holds no DAI"
  for:
  - what
  - justification
  - notes
- id: backing-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb8ea72da327dd398c4d0b050562a93539730c79c"]
  is: 0
  says: "the backing contract holds no WETH"
  for:
  - what
  - justification
  - notes
- id: backing-code
  code: "0xb8ea72da327dd398c4d0b050562a93539730c79c"
  is: contract
  bytes: 21397
  says: "the backing contract is deployed, 21,397 bytes, unverified"
  for:
  - notes
- id: arith
  source: "0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"
  file: "OverlayerTether.sol"
  line: 9
  has: "pragma solidity >=0.8.0;"
  says: "checked arithmetic, so the totalBridgedOut decrement reverts below zero and caps a mint at what was bridged out"
  for:
  - what
  - justification
  - notes
- id: coll
  call: "0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"
  fn: "collateral()(address,uint256)"
  is: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", 6]
  says: "the collateral is USDC, 6 decimals"
  for:
  - what
  - notes
- id: hub-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"]
  is: 0
  says: "the token itself holds no USDC"
  for:
  - notes
- id: redeem-full
  call: "0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"
  data: "0xae8340c400000000000000000000000099999999999999999999999999999999999999990000000000000000000000009999999999999999999999999999999999999999000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000002036faf500000000000000000000000000000000000000000000001d4c95bb4e13985000"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc": {"stateDiff": {"0x59150d42864a83efb6c5ff6c907f83f5a83816885f064edb3dac17c423cae03c": "0x00000000000000000000000000000000000000000000001d4c95bb4e13985000"}}}
  is: "0x"
  says: "an account given the 540.47 USDT+ bridged out redeems them for 540.47 USDC, which the backing contract draws from lent collateral"
  for:
  - what
  - notes
- id: redeem-control
  call: "0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"
  data: "0xae8340c400000000000000000000000099999999999999999999999999999999999999990000000000000000000000009999999999999999999999999999999999999999000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000002036faf500000000000000000000000000000000000000000000001d4c95bb4e13985000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same redemption without that balance reverts, so the run turns on the balance alone"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25bf3-060b-7013-b9c9-10341d57cc08, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: c1-c4 settle the capped mint (totalBridgedOut 540.47, decremented on delivery); c5-c7 settle 2 required DVNs for eid 30184 and the delegate; r1-r3 settle redeem from backing 0xb8ea72da"
  claims: "ac1dd7a9cb515667530d6622da802f7a7a44de9fe516c5d148f75c184dbfe370"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Holds at block 26,588,000. _credit mints (line 3334) and on the hub subtracts the amount from totalBridgedOut (line 8506) under >=0.8.0 checked arithmetic, so a mint above the 540,474,101,000,000,000,000 bridged out reverts: the outflow caps it. The backing contract 0xb8ea72da holds none of USDT, USDC, aUSDT, aUSDC, DAI or WETH at the block, so redeem yields nothing until it is funded again, which the wording now says. The pathway from eid 30184 needs 2 required DVNs and delegate 0xe22a17f5 can change them, so MEDIUM (fix needs a post-quantum DVN and the delegate)."
  claims: "b806abbe8e1ae8c37522f5e9557025f6263b2af092f006553cc8e128fc30ce42"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
---

## What happens

This Overlayer USDT+ token mints when LayerZero delivers a transfer from Base, up to the 540 USDT+ bridged out, and a holder may redeem it for USDC drawn from lent collateral. A forged delivery from DVNs that check ECDSA keys could mint that amount and redeem it in full.

## Evidence

- [_credit](https://etherscan.io/address/0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc#code) mints up to totalBridgedOut (540 USDT+); redeem pays collateral from the backing contract.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs for messages from eid 30184.

## Reviewer notes

### Mechanism

OverlayerTether is an OFT over USDC collateral. _credit (lines 8499-8508) calls the OFT _credit, which mints (line 3334), and on the hub chain subtracts the amount from totalBridgedOut (line 8506), so a mint above it reverts. Any holder redeems USDT+ for collateral through redeem (lines 8637-8660), which needs the caller as benefactor and, when the hub holds too little, withdraws from the backing contract 0xb8ea72da (line 8412). For eid 30184, its busiest source over the 90 days to the block, ReceiveUln302 requires DVNs 0x38027580, 0x589dedbd and no optional ones; the endpoint delegate 0xe22a17f5 can change that config.

### Checks

- eth_getCode at block 26,588,000: 24,325 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xe22a17f54546e5742deca509cdfa6df55a9a2131
- Sourcify/Blockscout for 0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc: verified, name OverlayerTether
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- The backing contract 0xb8ea72da holds 0 USDT, USDC, aUSDT, aUSDC, DAI and WETH itself at the block, and the token holds no USDC, but a redemption of all 540.47 USDT+ passes (`redeem-full`): the backing contract withdraws collateral it has lent out. Where it lends was not read in full; its code is unverified. The mint itself is capped at totalBridgedOut (540.47 by the block) because _credit decrements it under checked arithmetic and reverts below zero.
- Found for issue #404 from XATU traces of lzReceive calls by EndpointV2, blocks 25,940,000 to 26,588,000.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #404; proposed MEDIUM.
- 2026-12-09: redeem path and value basis added for issue #404 (lead, 2026-12-09: minting shares counts as a release).
- 2026-12-09: the backing contract read at the block as holding none of the six collateral tokens; the mint cap confirmed by checked arithmetic; confirmed.
- 2026-12-29: corrected for #6419: a redemption run shows a forged amount redeems in full from lent collateral, not for nothing; back to candidate until a reader checks the change.
