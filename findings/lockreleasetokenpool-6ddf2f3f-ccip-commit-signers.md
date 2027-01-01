---
id: lockreleasetokenpool-6ddf2f3f-ccip-commit-signers
format: 2
title: "CCIP's old DEXTF pool releases DEXTF on quantum-forgeable signatures"
status: confirmed
severity: LOW
justification: "Six forged signer keys and a sender take the 1,100 DEXTF it holds; CCIP can drop this replaced pool with one setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2#code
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
action: "Take this pool off the two old off-ramps' lists and move its DEXTF out; the current DEXTF pool serves the same chains."
evidence_level: executed
checks:
- id: pays
  source: "0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2"
  file: "src/v0.8/ccip/pools/LockReleaseTokenPool.sol"
  line: 87
  has: 'getToken().safeTransfer(receiver, amount);'
  says: "releaseOrMint sends the message's amount of the tokens it holds to its receiver"
  for: [what, evidence-1]
- id: offramp-only
  source: "0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2"
  file: "src/v0.8/ccip/pools/TokenPool.sol"
  line: 267
  has: 'if (!s_router.isOffRamp(remoteChainSelector, msg.sender)) revert CallerIsNotARampOnRouter(msg.sender);'
  says: "only an off-ramp the pool's router lists for that source chain may call it"
  for: [what, evidence-1]
- id: token
  call: "0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2"
  fn: "getToken()(address)"
  is: "0x5f64ab1544d28732f0a24f4713c2c8ec0da089f0"
  says: "the pool's token is DEXTF"
  for: [what]
- id: symbol
  call: "0x5f64ab1544d28732f0a24f4713c2c8ec0da089f0"
  fn: "symbol()(string)"
  is: "DEXTF"
  says: "that token's symbol"
  for: [what]
- id: balance
  call: "0x5f64ab1544d28732f0a24f4713c2c8ec0da089f0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2"]
  is: 1100155102959395165112
  says: "the pool holds 1,100 DEXTF"
  for: [what, notes]
- id: owner
  call: "0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's timelock 0x44835bbb owns the pool"
  for: [notes, admin]
- id: registry
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x5f64ab1544d28732f0a24f4713c2c8ec0da089f0"]
  is: "0x40fa6991cdbd66e91a25a2875d4d6fb1af88cd91"
  says: "CCIP's token registry names 0x40fa6991 as the DEXTF pool, not this one"
  for: [what, notes]
- id: router
  call: "0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2"
  fn: "getRouter()(address)"
  is: "0x9e72f972880e3595620c259c1d0c7afe1f8c75a0"
  says: "the pool asks 0x9e72f972 which off-ramps may call it"
  for: [what, notes]
- id: names-1
  call: "0x0af338f0e314c7551bce0ef516d46d855b0ee395"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0x5f64ab1544d28732f0a24f4713c2c8ec0da089f0"]
  is: "0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2"
  says: "the v1.2 off-ramp 0x0af338f0, for messages from Polygon, names this pool for DEXTF"
  for: [what, evidence-2, notes]
- id: store-1
  call: "0x0af338f0e314c7551bce0ef516d46d855b0ee395"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address))"
  is: ["0xd37a60e8c36e802d2e1a6321832ee85556beeb76", 5009297550715157269, 4051577828743386545, "0xfd77c53aa4ef0e3c01f5ac012bf7cc7a3ecf5168", "0x0000000000000000000000000000000000000000", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "that off-ramp takes its message roots from commit store 0xd37a60e8"
  for: [what, evidence-3, notes]
- id: store-live-1
  call: "0xd37a60e8c36e802d2e1a6321832ee85556beeb76"
  fn: "isUnpausedAndARMHealthy()(bool)"
  is: true
  says: "that store still accepts reports"
  for: [what, evidence-3, notes]
- id: store-f-1
  storage: "0xd37a60e8c36e802d2e1a6321832ee85556beeb76"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "its config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-3, justification]
- id: listed-1
  call: "0x9e72f972880e3595620c259c1d0c7afe1f8c75a0"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["4051577828743386545", "0x0af338f0e314c7551bce0ef516d46d855b0ee395"]
  is: true
  says: "the pool's router lists that off-ramp for Polygon"
  for: [what, notes]
- id: source-token-1
  call: "0x0af338f0e314c7551bce0ef516d46d855b0ee395"
  fn: "getPoolBySourceToken(address)(address)"
  args: ["0x5c5c6d078a6458179a2e4837db25da4a9330ecd4"]
  is: "0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2"
  says: "a message carrying 0x5c5c6d07, DEXTF on Polygon, reaches this pool"
  for: [notes]
- id: pays-1
  call: "0x0af338f0e314c7551bce0ef516d46d855b0ee395"
  data: "0xf52121a5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000383a1891ae1915b100000000000000000000000000000000000000000000000000000000c0ffee01000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002200101010101010101010101010101010101010101010101010101010101010101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000005c5c6d078a6458179a2e4837db25da4a9330ecd400000000000000000000000000000000000000000000003ba3b81545200c53b8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0af338f0e314c7551bce0ef516d46d855b0ee395"
  is: "0x"
  says: "calling itself as for a committed message, the Polygon off-ramp has this pool release all 1,100 DEXTF to an account of the message"
  for: [what, evidence-2, justification, notes]
- id: drop-1
  call: "0x0af338f0e314c7551bce0ef516d46d855b0ee395"
  data: "0x3a87ac53000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000005c5c6d078a6458179a2e4837db25da4a9330ecd40000000000000000000000006ddf2f3f93688dfc9d37df7078982ce8e6494db20000000000000000000000000000000000000000000000000000000000000000"
  from: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  is: "0x"
  says: "CCIP's timelock can take this pool off that off-ramp's list with one call"
  for: [justification, action, notes]
- id: current-1
  call: "0x40fa6991cdbd66e91a25a2875d4d6fb1af88cd91"
  fn: "isSupportedChain(uint64)(bool)"
  args: ["4051577828743386545"]
  is: true
  says: "the current DEXTF pool 0x40fa6991 also serves Polygon"
  for: [justification, action, notes]
- id: limit-1
  call: "0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2"
  fn: "getCurrentInboundRateLimiterState(uint64)((uint128,uint32,bool,uint128,uint128))"
  args: ["4051577828743386545"]
  is: [500000000000000000000000, 1798577879, true, 500000000000000000000000, 138880000000000000000]
  says: "the inbound limit from Polygon: 500,000 DEXTF at once"
  for: [notes]
- id: names-2
  call: "0x569940e02d4425eac61a7601632ec00d69f75c17"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0x5f64ab1544d28732f0a24f4713c2c8ec0da089f0"]
  is: "0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2"
  says: "the v1.2 off-ramp 0x569940e0, for messages from Avalanche, names this pool for DEXTF"
  for: [what, evidence-2, notes]
- id: store-2
  call: "0x569940e02d4425eac61a7601632ec00d69f75c17"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address))"
  is: ["0x2aa101bf99caef7fc1355d4c493a1fe187a007ce", 5009297550715157269, 6433500567565415381, "0xd0701fcc7818c31935331b02eb21e91ec71a1704", "0x0000000000000000000000000000000000000000", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "that off-ramp takes its message roots from commit store 0x2aa101bf"
  for: [what, evidence-3, notes]
- id: store-live-2
  call: "0x2aa101bf99caef7fc1355d4c493a1fe187a007ce"
  fn: "isUnpausedAndARMHealthy()(bool)"
  is: true
  says: "that store still accepts reports"
  for: [what, evidence-3, notes]
- id: store-f-2
  storage: "0x2aa101bf99caef7fc1355d4c493a1fe187a007ce"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "its config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-3, justification]
- id: listed-2
  call: "0x9e72f972880e3595620c259c1d0c7afe1f8c75a0"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["6433500567565415381", "0x569940e02d4425eac61a7601632ec00d69f75c17"]
  is: true
  says: "the pool's router lists that off-ramp for Avalanche"
  for: [what, notes]
- id: source-token-2
  call: "0x569940e02d4425eac61a7601632ec00d69f75c17"
  fn: "getPoolBySourceToken(address)(address)"
  args: ["0x4816b2157203d8d4c53918e8d4076adfe9e2fe22"]
  is: "0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2"
  says: "a message carrying 0x4816b215, DEXTF on Avalanche, reaches this pool"
  for: [notes]
- id: pays-2
  call: "0x569940e02d4425eac61a7601632ec00d69f75c17"
  data: "0xf52121a5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000594862ae1802b3d500000000000000000000000000000000000000000000000000000000c0ffee01000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002200101010101010101010101010101010101010101010101010101010101010101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000004816b2157203d8d4c53918e8d4076adfe9e2fe2200000000000000000000000000000000000000000000003ba3b81545200c53b8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x569940e02d4425eac61a7601632ec00d69f75c17"
  is: "0x"
  says: "the Avalanche off-ramp does the same for all 1,100 DEXTF"
  for: [what, evidence-2, justification, notes]
- id: drop-2
  call: "0x569940e02d4425eac61a7601632ec00d69f75c17"
  data: "0x3a87ac53000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000004816b2157203d8d4c53918e8d4076adfe9e2fe220000000000000000000000006ddf2f3f93688dfc9d37df7078982ce8e6494db20000000000000000000000000000000000000000000000000000000000000000"
  from: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  is: "0x"
  says: "CCIP's timelock can take this pool off that off-ramp's list with one call"
  for: [justification, action, notes]
- id: current-2
  call: "0x40fa6991cdbd66e91a25a2875d4d6fb1af88cd91"
  fn: "isSupportedChain(uint64)(bool)"
  args: ["6433500567565415381"]
  is: true
  says: "the current DEXTF pool 0x40fa6991 also serves Avalanche"
  for: [justification, action, notes]
- id: limit-2
  call: "0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2"
  fn: "getCurrentInboundRateLimiterState(uint64)((uint128,uint32,bool,uint128,uint128))"
  args: ["6433500567565415381"]
  is: [500000000000000000000000, 1798577879, true, 500000000000000000000000, 138880000000000000000]
  says: "the inbound limit from Avalanche: 500,000 DEXTF at once"
  for: [notes]
- id: recover
  source: "0xd37a60e8c36e802d2e1a6321832ee85556beeb76"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 253
  has: 'address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);'
  says: "the v1.2 commit store recovers each commit signature with ECDSA"
  for: [what, evidence-3, justification]
- id: quorum
  source: "0xd37a60e8c36e802d2e1a6321832ee85556beeb76"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  lines: [219, 225]
  has: 'if (rs.length != expectedNumSignatures) revert WrongNumberOfSignatures();'
  says: "a commit report needs F+1 signatures"
  for: [what, justification]
- id: v12-own-list
  source: "0x0af338f0e314c7551bce0ef516d46d855b0ee395"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  lines: [527, 530]
  has: '(bool success, address pool) = s_poolsByDestToken.tryGet(address(destToken));'
  says: "the v1.2 off-ramp looks the pool up in its own token list"
  for: [what, notes]
- id: set-rebalancer
  file: "src/v0.8/ccip/pools/LockReleaseTokenPool.sol"
  line: 112
  has: 'function setRebalancer(address rebalancer) external onlyOwner {'
  says: "the owner names the account that may take the pool's tokens out"
  for: [action, notes]
  source: "0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2"
- id: withdraw
  file: "src/v0.8/ccip/pools/LockReleaseTokenPool.sol"
  line: 146
  has: 'function withdrawLiquidity(uint256 amount) external {'
  says: "that account withdraws them"
  for: [action, notes]
  source: "0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2"
- id: no-rebalancer
  call: "0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2"
  fn: "getRebalancer()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the pool names no rebalancer today"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: both old off-ramps have it release all 1,100 DEXTF; the current pool serves Polygon and Avalanche, and the timelock drops this one with one call each: LOW."
  claims: "6ed3dd48791667e2bb3aa6f2669e829c412321438e45784fe902fd6d00bd35a0"
related: [commitstore-2aa101bf-ocr-don-ecdsa-signers, commitstore-d37a60e8-ocr-don-ecdsa-signers]
---

## What happens

This older pool holds 1,100 DEXTF and releases them when a CCIP message says so. Two old off-ramps, for Polygon and Avalanche, still name it and take a message once 6 of 16 signers sign its commit report with ECDSA. A quantum attacker who derives those keys takes all of it.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2#code) sends DEXTF to a message's receiver for a listed off-ramp; CCIP's [registry](https://etherscan.io/address/0xb22764f98dd05c789929716d677382df22c05cb6#code) names 0x40fa6991 for DEXTF.
- The old off-ramps [0x0af338f0](https://etherscan.io/address/0x0af338f0e314c7551bce0ef516d46d855b0ee395#code) and [0x569940e0](https://etherscan.io/address/0x569940e02d4425eac61a7601632ec00d69f75c17#code) name this pool for DEXTF; in simulation each releases all of it.
- Their commit stores [0xd37a60e8](https://etherscan.io/address/0xd37a60e8c36e802d2e1a6321832ee85556beeb76#code) and [0x2aa101bf](https://etherscan.io/address/0x2aa101bf99caef7fc1355d4c493a1fe187a007ce#code) still accept reports and recover each signature with ECDSA.

## Reviewer notes

### Mechanism

releaseOrMint runs when the router the pool trusts, 0x9e72f972 (a 1.5.0 pool and proxy), lists the calling off-ramp for the source chain, and transfers DEXTF to the receiver. The v1.2 off-ramps for Polygon and Avalanche keep their own token lists, which still name this pool, and execute a message once its root is in their commit store, which takes a report on 6 of 16 ECDSA signatures and a listed sender.

Who can change it: CCIP's timelock 0x44835bbb owns the pool and both off-ramps. One applyPoolUpdates call on each takes the pool off its list (simulated), and the registry's current pool 0x40fa6991 serves both chains. The owner can name a rebalancer that takes the 1,100 DEXTF out.

Rating: one known operator changes a setting, and that strands nobody: LOW.

### Checks

- eth_getCode at block 26,738,500: 13,907 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0x6ddf2f3f93688dfc9d37df7078982ce8e6494db2: verified, name LockReleaseTokenPool
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- DEXTF is not among the priced tokens, so `value.usd` is 0 although the pool holds 1,100 DEXTF.
- The pool names no rebalancer today, so its DEXTF stays until the owner names one.
- The off-ramps' simulated calls are `executeSingleMessage` sent by the off-ramp itself, the step that follows a committed root; forging the commit report itself was not run.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found from parithosh's list of old pools that v1.2 off-ramps still name (#6611, comment 8219654383); judgment and checks written.
- 2026-12-31: confirmed by a second reader, outside its finder's sessions (#7094).
