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
  usd: 540
  whose: users
  basis: escrow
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
- id: delegate-code
  code: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
  is: contract
  says: "the delegate and owner is a contract, a Safe"
  for:
  - justification
  - action
  - notes
- id: delegate-version
  call: "0xe22a17f54546e5742deca509cdfa6df55a9a2131"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the delegate is a Safe of version 1.4.1"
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
- id: escrow-start
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xca11bde05977b3631167028862be2a173976ca11"]
  is: 0
  says: "Multicall3 holds no USDC before the run"
  for:
  - notes
- id: escrow-run
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000b17ee7d061e076ff1ad6bd2141888cfb39c0ccdc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a4ae8340c4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000002036faf500000000000000000000000000000000000000000000001d4c95bb4e1398500000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000ca11bde05977b3631167028862be2a173976ca1100000000000000000000000000000000000000000000000000000000"
  override: {"0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc": {"stateDiff": {"0x09bb13f746f5cac32a44cd096f88ed5e68e3b41b6597ae92a22b1bf5cc8a7770": "0x00000000000000000000000000000000000000000000001d4c95bb4e13985000"}}}
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000002036faf5"
  says: "given 540.47 USDT+, Multicall3 redeems them and then holds 540,474,101 units, 540.47 USDC, taken from lent collateral"
  for:
  - whose
  - what
  - notes
- id: escrow-control
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000b17ee7d061e076ff1ad6bd2141888cfb39c0ccdc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a4ae8340c4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000002036faf500000000000000000000000000000000000000000000001d4c95bb4e1398500000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000ca11bde05977b3631167028862be2a173976ca1100000000000000000000000000000000000000000000000000000000"
  reverts: true
  says: "the same run without that balance reverts, so the release turns on the minted amount alone"
  for:
  - notes
- id: peers-set
  logs: "0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"
  topic: "0x238399d427b947898edb290f5ff0f9109849b1c3ba196a42e35f00c50a54b98b"
  from: 25402101
  count: 1
  has: "00000000000000000000000000000000000000000000000000000000000075e8000000000000000000000000ee1f83e766235db707ab7658b3e232e9f6baf959"
  says: "one PeerSet from creation to the block, for eid 30184, so no other source chain has a peer"
  for:
  - evidence-2
  - notes
- id: collateral-in
  source: "0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"
  file: "OverlayerTether.sol"
  lines: [8443, 8449]
  has: "token.safeTransferFrom(msg.sender, recipient_, amount_);"
  says: "the collateral is taken from whoever mints"
  for: [whose, notes]
- id: mint-pays-in
  source: "0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc"
  file: "OverlayerTether.sol"
  lines: [8323, 8328]
  has: "_transferCollateral( order_.collateralAmount, order_.collateral, address(this) );"
  says: "a mint pays its collateral into this contract"
  for: [whose, notes]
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
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All three asks met: the delegate Safe (1.4.1, 4 of 6, six live key owners, nonce 20) is read; escrow 540 USDC is shown by escrow-run and its control; the only PeerSet is eid 30184. MEDIUM holds."
  claims: "12253830e4c8a0b085f6fbc77fbd1a187fc033e0b733293ceef4e6e72f8c40d5"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: collateral-in (8443-8449) and mint-pays-in (8323-8328) pass and show mint pulls the minter's USDC into the contract, so the users' basis is now backed by a check; value and run unchanged."
  claims: "db97bab44d2f30d464d34cfc7c418acf97826577c0575bf476fb4490364e7507"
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

- Whose money: the token holders'. A forged mint is redeemed for USDC out of the collateral that backs every holder's USDT+ (`r1`, `escrow-run`), and they paid that collateral in when they minted (`mint-pays-in`, `collateral-in`).
- eth_getCode at block 26,588,000: 24,325 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() at block 26,588,000: 0xe22a17f54546e5742deca509cdfa6df55a9a2131, also the endpoint delegate: a Safe 1.4.1 needing 4 of 6 owners, each with no code and a nonce of at least 1; the Safe's nonce() is 20
- peers: the only PeerSet from creation (block 25,402,101) to the block sets eid 30184, so its config is the only receive path
- Sourcify/Blockscout for 0xb17ee7d061e076ff1ad6bd2141888cfb39c0ccdc: verified, name OverlayerTether
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0 held; value.usd is basis escrow, the 540.47 USDC that a forged mint of the 540.47 USDT+ bridged out releases from the backing contract's lent collateral (`escrow-run`)
- The backing contract 0xb8ea72da holds 0 USDT, USDC, aUSDT, aUSDC, DAI and WETH itself at the block, and the token holds no USDC, but a redemption of all 540.47 USDT+ passes (`redeem-full`): the backing contract withdraws collateral it has lent out. Where it lends was not read in full; its code is unverified. The mint itself is capped at totalBridgedOut (540.47 by the block) because _credit decrements it under checked arithmetic and reverts below zero.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #404; proposed MEDIUM.
- 2026-12-09: redeem path and value basis added for issue #404 (lead, 2026-12-09: minting shares counts as a release).
- 2026-12-09: the backing contract read at the block as holding none of the six collateral tokens; the mint cap confirmed by checked arithmetic; confirmed.
- 2026-12-29: corrected for #6419: a redemption run shows a forged amount redeems in full from lent collateral, not for nothing; back to candidate until a reader checks the change.
- 2026-12-29: for the census's reading on #6425: delegate Safe checks, value as escrow (540 USDC released by a forged mint, by a run), and every PeerSet read.
- 2026-12-31: whose money it is, in one line with its check (#209).
