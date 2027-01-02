---
id: burnminttokenpool-ba0e1c1f-ccip-commit-signers
format: 2
title: "Forged CCIP messages mint SolvBTC.TRADING through its old pool"
status: confirmed
severity: MEDIUM
justification: "Six forged signer keys and a sender mint 500 at a time; the token's admin can move the mint right to a safer bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3"
  name: "BurnMintTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Give the mint right to a bridge contract that checks post-quantum signatures, point the other chains at it, then revoke this one."
evidence_level: executed
checks:
- id: give-right
  call: "0x325dc9ebcec31940c658acaca45f8293418d811e"
  data: "0x2f2ff15d21c4541be81880876bb5b786c07d484291318693feeeefe46b97010f158e90440000000000000000000000001111111111111111111111111111111111111111"
  from: "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"
  is: "0x"
  says: "the token's admin may give the mint right to another contract"
  for: [justification, action, notes]
- id: take-right
  call: "0x325dc9ebcec31940c658acaca45f8293418d811e"
  data: "0xd547741f21c4541be81880876bb5b786c07d484291318693feeeefe46b97010f158e9044000000000000000000000000ba0e1c1f702d7ec44a555759517bdbe9f7c824c3"
  from: "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"
  is: "0x"
  says: "and may take it from this pool"
  for: [justification, action, notes]
- id: give-right-other
  call: "0x325dc9ebcec31940c658acaca45f8293418d811e"
  data: "0x2f2ff15d21c4541be81880876bb5b786c07d484291318693feeeefe46b97010f158e90440000000000000000000000001111111111111111111111111111111111111111"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "anyone else is refused"
  for: [notes]
- id: other-chains
  ref: https://github.com/ethereum/pq-chain-analysis/blob/6a31d2ca3be444fb1f0c39dff51b3589ea855673/shared-infrastructure/other-chains.md
  says: "who owns the pools and tokens on the other chains, read once on 2027-01-02"
  for: [notes]
- id: pays
  source: "0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3"
  file: "src/v0.8/ccip/pools/BurnMintTokenPoolAbstract.sol"
  line: 52
  has: 'IBurnMintERC20(address(i_token)).mint(receiver, amount);'
  says: "releaseOrMint mints the message's amount to its receiver"
  for: [what, evidence-1]
- id: offramp-only
  source: "0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3"
  file: "src/v0.8/ccip/pools/TokenPool.sol"
  line: 267
  has: 'if (!s_router.isOffRamp(remoteChainSelector, msg.sender)) revert CallerIsNotARampOnRouter(msg.sender);'
  says: "only an off-ramp the pool's router lists for that source chain may call it"
  for: [what, evidence-1]
- id: token
  call: "0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3"
  fn: "getToken()(address)"
  is: "0x325dc9ebcec31940c658acaca45f8293418d811e"
  says: "the pool's token is SolvBTC.TRADING"
  for: [what]
- id: symbol
  call: "0x325dc9ebcec31940c658acaca45f8293418d811e"
  fn: "symbol()(string)"
  is: "SolvBTC.TRADING"
  says: "that token's symbol"
  for: [what]
- id: balance
  call: "0x325dc9ebcec31940c658acaca45f8293418d811e"
  fn: "balanceOf(address)(uint256)"
  args: ["0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3"]
  is: 0
  says: "the pool holds no SolvBTC.TRADING; a message mints new ones"
  for: [what, notes]
- id: owner
  call: "0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's timelock 0x44835bbb owns the pool"
  for: [notes, admin]
- id: registry
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x325dc9ebcec31940c658acaca45f8293418d811e"]
  is: "0x0000000000000000000000000000000000000000"
  says: "CCIP's token registry names no pool for SolvBTC.TRADING, so this is its only CCIP pool here"
  for: [what, notes]
- id: router
  call: "0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3"
  fn: "getRouter()(address)"
  is: "0xea5fd78ae34ea863877df79768e14ec47286ada1"
  says: "the pool asks 0xea5fd78a which off-ramps may call it"
  for: [what, notes]
- id: names-1
  call: "0x7afe7088aff57173565f4b034167643aa8b9171c"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0x325dc9ebcec31940c658acaca45f8293418d811e"]
  is: "0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3"
  says: "the v1.2 off-ramp 0x7afe7088, for messages from BNB Chain, names this pool for SolvBTC.TRADING"
  for: [what, evidence-2, notes]
- id: store-1
  call: "0x7afe7088aff57173565f4b034167643aa8b9171c"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address))"
  is: ["0x87c55d48df6ef7b08153ab079e76bfecbb793d75", 5009297550715157269, 11344663589394136015, "0x0bf40b034872d0b364f3dcec04c7434a4da1c8d9", "0x0000000000000000000000000000000000000000", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "that off-ramp takes its message roots from commit store 0x87c55d48"
  for: [what, evidence-3, notes]
- id: store-live-1
  call: "0x87c55d48df6ef7b08153ab079e76bfecbb793d75"
  fn: "isUnpausedAndARMHealthy()(bool)"
  is: true
  says: "that store still accepts reports"
  for: [what, evidence-3, notes]
- id: store-f-1
  storage: "0x87c55d48df6ef7b08153ab079e76bfecbb793d75"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "its config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-3, justification]
- id: listed-1
  call: "0xea5fd78ae34ea863877df79768e14ec47286ada1"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["11344663589394136015", "0x7afe7088aff57173565f4b034167643aa8b9171c"]
  is: true
  says: "the pool's router lists that off-ramp for BNB Chain"
  for: [what, notes]
- id: source-token-1
  call: "0x7afe7088aff57173565f4b034167643aa8b9171c"
  fn: "getPoolBySourceToken(address)(address)"
  args: ["0x53e63a31fd1077f949204b94f431bcab98f72bce"]
  is: "0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3"
  says: "a message carrying 0x53e63a31, SolvBTC.TRADING on BNB Chain, reaches this pool"
  for: [notes]
- id: pays-1
  call: "0x7afe7088aff57173565f4b034167643aa8b9171c"
  data: "0xf52121a5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000000000000000000000000000009d70576d8e253bcf00000000000000000000000000000000000000000000000000000000c0ffee01000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000022001010101010101010101010101010101010101010101010101010101010101010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000053e63a31fd1077f949204b94f431bcab98f72bce00000000000000000000000000000000000000000000001b1ae4d6e2ef500000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7afe7088aff57173565f4b034167643aa8b9171c"
  is: "0x"
  says: "calling itself as for a committed message, the BNB Chain off-ramp has this pool mint 500 SolvBTC.TRADING to an account of the message"
  for: [what, evidence-2, justification, notes]
- id: limit-1
  call: "0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3"
  fn: "getCurrentInboundRateLimiterState(uint64)((uint128,uint32,bool,uint128,uint128))"
  args: ["11344663589394136015"]
  is: [500000000000000000000, 1798577879, true, 500000000000000000000, 23140000000000000]
  says: "the inbound limit from BNB Chain: 500 SolvBTC.TRADING at once, refilling 0.02314 a second"
  for: [notes]
- id: names-2
  call: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0x325dc9ebcec31940c658acaca45f8293418d811e"]
  is: "0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3"
  says: "the v1.2 off-ramp 0xefc4a18a, for messages from Arbitrum, names this pool for SolvBTC.TRADING"
  for: [what, evidence-2, notes]
- id: store-2
  call: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address))"
  is: ["0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749", 5009297550715157269, 4949039107694359620, "0xce11020d56e5fdbfe46d9fc3021641ffbbb5adee", "0x0000000000000000000000000000000000000000", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "that off-ramp takes its message roots from commit store 0x9b2eed6a"
  for: [what, evidence-3, notes]
- id: store-live-2
  call: "0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749"
  fn: "isUnpausedAndARMHealthy()(bool)"
  is: true
  says: "that store still accepts reports"
  for: [what, evidence-3, notes]
- id: store-f-2
  storage: "0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "its config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-3, justification]
- id: listed-2
  call: "0xea5fd78ae34ea863877df79768e14ec47286ada1"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["4949039107694359620", "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"]
  is: true
  says: "the pool's router lists that off-ramp for Arbitrum"
  for: [what, notes]
- id: source-token-2
  call: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  fn: "getPoolBySourceToken(address)(address)"
  args: ["0xafafd68afe3fe65d376eec9eab1802616cfaccb8"]
  is: "0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3"
  says: "a message carrying 0xafafd68a, SolvBTC.TRADING on Arbitrum, reaches this pool"
  for: [notes]
- id: pays-2
  call: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  data: "0xf52121a5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000044ae84d8e9a3744400000000000000000000000000000000000000000000000000000000c0ffee01000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000220010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000afafd68afe3fe65d376eec9eab1802616cfaccb800000000000000000000000000000000000000000000001b1ae4d6e2ef500000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  is: "0x"
  says: "the Arbitrum off-ramp does the same for 500 SolvBTC.TRADING"
  for: [what, evidence-2, justification, notes]
- id: limit-2
  call: "0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3"
  fn: "getCurrentInboundRateLimiterState(uint64)((uint128,uint32,bool,uint128,uint128))"
  args: ["4949039107694359620"]
  is: [500000000000000000000, 1798577879, true, 500000000000000000000, 23140000000000000]
  says: "the inbound limit from Arbitrum: 500 SolvBTC.TRADING at once, refilling 0.02314 a second"
  for: [notes]
- id: recover
  source: "0x87c55d48df6ef7b08153ab079e76bfecbb793d75"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 253
  has: 'address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);'
  says: "the v1.2 commit store recovers each commit signature with ECDSA"
  for: [what, evidence-3, justification, action]
- id: quorum
  source: "0x87c55d48df6ef7b08153ab079e76bfecbb793d75"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  lines: [219, 225]
  has: 'if (rs.length != expectedNumSignatures) revert WrongNumberOfSignatures();'
  says: "a commit report needs F+1 signatures"
  for: [what, justification]
- id: v12-own-list
  source: "0x7afe7088aff57173565f4b034167643aa8b9171c"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  lines: [527, 530]
  has: '(bool success, address pool) = s_poolsByDestToken.tryGet(address(destToken));'
  says: "the v1.2 off-ramp looks the pool up in its own token list"
  for: [what, notes]
- id: supply
  call: "0x325dc9ebcec31940c658acaca45f8293418d811e"
  fn: "totalSupply()(uint256)"
  is: 50000000000000
  says: "0.00005 SolvBTC.TRADING exist here"
  for: [what, notes]
- id: admin-need
  call: "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "Solv's account 0x0c2bc4d2 is a Safe that needs three signatures"
  for: [notes, action]
- id: admin-owners
  call: "0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d"
  fn: "getOwners()(address[])"
  is: ["0x6f8d3549eaa993755a99536566a4849b78517969", "0x9a8542e1ccdc64a83356528c9739593c14b4e1ab", "0x81a3cb4fcaf11d55bd098175399df09fb7970501", "0x69638e337cdf22d68caf227a0ee72b6ed1d89caa", "0x7a11e44842f4a371d35b78f928e7a0dbd775ab76"]
  says: "of its five owners"
  for: [notes, action]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both old off-ramps have it mint 500 in a simulated delivery and a wei more is refused; their stores take reports on 6 of 16 ECDSA keys; it is the token's only pool, so the fix is a new one."
  claims: "eadb3e398556c79c325d476314f68648ae9d0e651b76ad40bb5ee2db97894556"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solv's admin Safe 0x0c2bc4d2 is 3 of 5 (admin-need, admin-owners ok); give-right and take-right pass, a stranger reverts; the move is named; other sides match the record; nothing else changed."
  claims: "bdfec46d9ecd1c515a0ec746028736ca03c26df5e358c6b763d8748667213dc3"
related: [commitstore-87c55d48-ocr-don-ecdsa-signers, commitstore-9b2eed6a-ocr-don-ecdsa-signers]
---

## What happens

This pool mints SolvBTC.TRADING when a CCIP message says so. Two old off-ramps, for BNB Chain and Arbitrum, still name it and take a message once 6 of 16 signers sign its commit report with ECDSA. A quantum attacker who derives those keys mints 500 at a time, where 0.00005 exist.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3#code) mints the message's amount to its receiver when an off-ramp its router lists calls it.
- The old off-ramps [0x7afe7088](https://etherscan.io/address/0x7afe7088aff57173565f4b034167643aa8b9171c#code) and [0xefc4a18a](https://etherscan.io/address/0xefc4a18af59398ff23bfe7325f2401ad44286f4d#code) name this pool; in simulation each mints 500.
- Their commit stores [0x87c55d48](https://etherscan.io/address/0x87c55d48df6ef7b08153ab079e76bfecbb793d75#code) and [0x9b2eed6a](https://etherscan.io/address/0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749#code) still accept reports and recover each signature with ECDSA.

## Reviewer notes

### Mechanism

releaseOrMint runs when the router the pool trusts, 0xea5fd78a (a 1.5.0 pool and proxy), lists the calling off-ramp for the source chain; it takes the amount from the inbound limit and mints. The v1.2 off-ramps for BNB Chain and Arbitrum keep their own token lists, which still name this pool, and execute a message once its root is in their commit store, which takes a report on 6 of 16 ECDSA signatures and a listed sender. CCIP's token registry names no pool for the token.

Who can change it: CCIP's timelock 0x44835bbb owns the pool and both off-ramps. Taking the pool off their lists ends the forgery but also closes the token's only CCIP route, and nothing read here shows that this strands nobody.

Who can fix it: SolvBTC.TRADING's admin, Solv's Safe 0x0c2bc4d2. It can move the mint right to a bridge with its own post-quantum check, by giving it to the new contract (give-right) and then taking it from this pool (take-right). Taking the right away alone is no fix: it strands the tokens on the other chains. Their sides, on BNB Chain and Arbitrum, can follow: CCIP's own accounts own the pools there, and the same Safe owns the token (other-chains). The pool's owner, CCIP's timelock 0x44835bbb, is a second party that can act. So MEDIUM holds.

### Checks

- eth_getCode at block 26,738,500: 11,543 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3: verified, name BurnMintTokenPool
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- The token's supply here is 0.00005; a forged message mints up to the inbound limit, 500 at once.
- The off-ramps' simulated calls are `executeSingleMessage` sent by the off-ramp itself, the step that follows a committed root; forging the commit report itself was not run.
- A simulated 500 plus one wei is refused by the inbound limit.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found from parithosh's list of old pools that v1.2 off-ramps still name (#6611, comment 8219654383); judgment and checks written.
- 2026-12-31: confirmed by a second reader, outside its finder's sessions (#7094).
- 2027-01-02: #7479: the card names the token's own admin and the move of the mint right as the fix. MEDIUM stays (the census).
- 2027-01-02: checks say what the account is that can make the move (#7479).
