---
id: lockreleasetokenpool-d1b3015c-ccip-commit-signers
format: 2
title: "Forged CCIP messages release BYTES from an old Polygon pool"
status: confirmed
severity: MEDIUM
justification: "Forged signer keys take what it holds; the current pool does not serve Polygon, so dropping this one is no fix."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xd1b3015cefcac84db3efcbb18fbdd50ba5af49de"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd1b3015cefcac84db3efcbb18fbdd50ba5af49de#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x03173e114410dd522ed3b8263f56693796fed8f2"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Serve Polygon from a pool that checks post-quantum signatures, once CCIP offers one, then take this pool off the old off-ramp."
evidence_level: executed
checks:
- id: pays
  source: "0xd1b3015cefcac84db3efcbb18fbdd50ba5af49de"
  file: "src/v0.8/ccip/pools/LockReleaseTokenPool.sol"
  line: 87
  has: 'getToken().safeTransfer(receiver, amount);'
  says: "releaseOrMint sends the message's amount of the tokens it holds to its receiver"
  for: [what, evidence-1]
- id: offramp-only
  source: "0xd1b3015cefcac84db3efcbb18fbdd50ba5af49de"
  file: "src/v0.8/ccip/pools/TokenPool.sol"
  line: 267
  has: 'if (!s_router.isOffRamp(remoteChainSelector, msg.sender)) revert CallerIsNotARampOnRouter(msg.sender);'
  says: "only an off-ramp the pool's router lists for that source chain may call it"
  for: [what, evidence-1]
- id: token
  call: "0xd1b3015cefcac84db3efcbb18fbdd50ba5af49de"
  fn: "getToken()(address)"
  is: "0xa19f5264f7d7be11c451c093d8f92592820bea86"
  says: "the pool's token is BYTES"
  for: [what]
- id: symbol
  call: "0xa19f5264f7d7be11c451c093d8f92592820bea86"
  fn: "symbol()(string)"
  is: "BYTES"
  says: "that token's symbol"
  for: [what]
- id: balance
  call: "0xa19f5264f7d7be11c451c093d8f92592820bea86"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd1b3015cefcac84db3efcbb18fbdd50ba5af49de"]
  is: 1010515274510841408
  says: "the pool holds 1.01 BYTES"
  for: [what, notes]
- id: owner
  call: "0xd1b3015cefcac84db3efcbb18fbdd50ba5af49de"
  fn: "owner()(address)"
  is: "0x03173e114410dd522ed3b8263f56693796fed8f2"
  says: "the pool's owner is 0x03173e11"
  for: [notes, admin]
- id: registry
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xa19f5264f7d7be11c451c093d8f92592820bea86"]
  is: "0x0ef01909c4aa5403654452729149f0db8c7be1e1"
  says: "CCIP's token registry names 0x0ef01909 as the BYTES pool, not this one"
  for: [what, notes]
- id: router
  call: "0xd1b3015cefcac84db3efcbb18fbdd50ba5af49de"
  fn: "getRouter()(address)"
  is: "0x2ccd6b51e7bea429ba0d4c526c60c4f71852b0f6"
  says: "the pool asks 0x2ccd6b51 which off-ramps may call it"
  for: [what, notes]
- id: names-1
  call: "0x0af338f0e314c7551bce0ef516d46d855b0ee395"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0xa19f5264f7d7be11c451c093d8f92592820bea86"]
  is: "0xd1b3015cefcac84db3efcbb18fbdd50ba5af49de"
  says: "the v1.2 off-ramp 0x0af338f0, for messages from Polygon, names this pool for BYTES"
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
  call: "0x2ccd6b51e7bea429ba0d4c526c60c4f71852b0f6"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["4051577828743386545", "0x0af338f0e314c7551bce0ef516d46d855b0ee395"]
  is: true
  says: "the pool's router lists that off-ramp for Polygon"
  for: [what, notes]
- id: source-token-1
  call: "0x0af338f0e314c7551bce0ef516d46d855b0ee395"
  fn: "getPoolBySourceToken(address)(address)"
  args: ["0x13af0fe9eb35e91758b467f95cbc78e16fdd8b6b"]
  is: "0xd1b3015cefcac84db3efcbb18fbdd50ba5af49de"
  says: "a message carrying 0x13af0fe9, BYTES on Polygon, reaches this pool"
  for: [notes]
- id: pays-1
  call: "0x0af338f0e314c7551bce0ef516d46d855b0ee395"
  data: "0xf52121a5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000383a1891ae1915b100000000000000000000000000000000000000000000000000000000c0ffee01000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000022001010101010101010101010101010101010101010101010101010101010101010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000013af0fe9eb35e91758b467f95cbc78e16fdd8b6b0000000000000000000000000000000000000000000000000e061249c9533640000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0af338f0e314c7551bce0ef516d46d855b0ee395"
  is: "0x"
  says: "calling itself as for a committed message, the Polygon off-ramp has this pool release all 1.01 BYTES to an account of the message"
  for: [what, evidence-2, justification, notes]
- id: limit-1
  call: "0xd1b3015cefcac84db3efcbb18fbdd50ba5af49de"
  fn: "getCurrentInboundRateLimiterState(uint64)((uint128,uint32,bool,uint128,uint128))"
  args: ["4051577828743386545"]
  is: [100000000000000000000000, 1798577879, true, 100000000000000000000000, 2320000000000000000]
  says: "the inbound limit from Polygon: 100,000 BYTES at once"
  for: [notes]
- id: recover
  source: "0xd37a60e8c36e802d2e1a6321832ee85556beeb76"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 253
  has: 'address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);'
  says: "the v1.2 commit store recovers each commit signature with ECDSA"
  for: [what, evidence-3, justification, action]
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
- id: owner-key
  code: "0x03173e114410dd522ed3b8263f56693796fed8f2"
  is: "empty"
  says: "the pool's owner is a plain key"
  for: [notes]
- id: current-not-polygon
  call: "0x0ef01909c4aa5403654452729149f0db8c7be1e1"
  fn: "isSupportedChain(uint64)(bool)"
  args: ["4051577828743386545"]
  is: false
  says: "the current BYTES pool does not serve Polygon"
  for: [justification, notes]
- id: drop-1
  call: "0x0af338f0e314c7551bce0ef516d46d855b0ee395"
  data: "0x3a87ac53000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000013af0fe9eb35e91758b467f95cbc78e16fdd8b6b000000000000000000000000d1b3015cefcac84db3efcbb18fbdd50ba5af49de0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  is: "0x"
  says: "CCIP's timelock can take this pool off the Polygon off-ramp's list with one call"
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
  note: "tools/verify_card.py, another model, from --prepare: the old Polygon off-ramp has it release all 1.01 BYTES; the current pool doesn't serve Polygon and nothing shows that closing the route strands nobody: MEDIUM."
  claims: "a4a6a6f900fa60d5b45fde662662449b18d57b5dc608864115ddc682f9459a6c"
related: [commitstore-d37a60e8-ocr-don-ecdsa-signers]
---

## What happens

This older pool holds 1.01 BYTES and releases them when a CCIP message from Polygon says so. An old off-ramp still names it and takes a message once 6 of 16 signers sign its commit report with ECDSA. A quantum attacker who derives those keys takes all of it.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xd1b3015cefcac84db3efcbb18fbdd50ba5af49de#code) sends BYTES to a message's receiver for a listed off-ramp; CCIP's [registry](https://etherscan.io/address/0xb22764f98dd05c789929716d677382df22c05cb6#code) names 0x0ef01909 for BYTES.
- The old off-ramp [0x0af338f0](https://etherscan.io/address/0x0af338f0e314c7551bce0ef516d46d855b0ee395#code) names this pool for BYTES; in simulation it releases all of it.
- Its commit store [0xd37a60e8](https://etherscan.io/address/0xd37a60e8c36e802d2e1a6321832ee85556beeb76#code) still accepts reports and recovers each signature with ECDSA.

## Reviewer notes

### Mechanism

releaseOrMint runs when the router the pool trusts, 0x2ccd6b51, lists the calling off-ramp for Polygon, and transfers BYTES to the receiver. The v1.2 off-ramp for Polygon keeps its own token list, which still names this pool, and executes a message once its root is in its commit store, which takes a report on 6 of 16 ECDSA signatures and a listed sender.

Who can change it: the pool's owner 0x03173e11, a plain key, and CCIP's timelock 0x44835bbb, which owns the off-ramp and can take the pool off its list (simulated). The registry's current BYTES pool does not serve Polygon, so that closes BYTES's Polygon route, and nothing read here shows that this strands nobody.

Rating: the fix is a pool with a post-quantum check that serves Polygon, once one exists: MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 13,907 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x03173e114410dd522ed3b8263f56693796fed8f2
- Sourcify for 0xd1b3015cefcac84db3efcbb18fbdd50ba5af49de: verified, name LockReleaseTokenPool
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- BYTES is not among the priced tokens, so `value.usd` is 0 although the pool holds 1.01 BYTES.
- The off-ramp's simulated call is `executeSingleMessage` sent by the off-ramp itself, the step that follows a committed root; forging the commit report itself was not run.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found from parithosh's list of old pools that v1.2 off-ramps still name (#6611, comment 8219654383); judgment and checks written.
- 2026-12-31: confirmed by a second reader, outside its finder's sessions (#7094).
