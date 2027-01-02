---
id: lockreleasetokenpool-b8545362-ccip-commit-signers
format: 2
title: "Forged CCIP messages release the TRUF this old pool locks"
status: confirmed
severity: MEDIUM
justification: "Six forged signer keys and a sender release locked TRUF; it is TRUF's only CCIP pool, so the fix is a new one."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xb854536206eb6c1013b1642b576196e5ef19d7ba"
  name: "LockReleaseTokenPool"
  project: chainlink
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb854536206eb6c1013b1642b576196e5ef19d7ba#code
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
action: "Move TRUF's bridge to a pool that checks post-quantum signatures, once CCIP offers one, then retire this pool."
evidence_level: executed
checks:
- id: pays
  source: "0xb854536206eb6c1013b1642b576196e5ef19d7ba"
  file: "src/v0.8/ccip/pools/LockReleaseTokenPool.sol"
  line: 87
  has: 'getToken().safeTransfer(receiver, amount);'
  says: "releaseOrMint sends the message's amount of the tokens it holds to its receiver"
  for: [what, evidence-1]
- id: offramp-only
  source: "0xb854536206eb6c1013b1642b576196e5ef19d7ba"
  file: "src/v0.8/ccip/pools/TokenPool.sol"
  line: 267
  has: 'if (!s_router.isOffRamp(remoteChainSelector, msg.sender)) revert CallerIsNotARampOnRouter(msg.sender);'
  says: "only an off-ramp the pool's router lists for that source chain may call it"
  for: [what, evidence-1]
- id: token
  call: "0xb854536206eb6c1013b1642b576196e5ef19d7ba"
  fn: "getToken()(address)"
  is: "0x38c2a4a7330b22788374b8ff70bba513c8d848ca"
  says: "the pool's token is TRUF"
  for: [what]
- id: symbol
  call: "0x38c2a4a7330b22788374b8ff70bba513c8d848ca"
  fn: "symbol()(string)"
  is: "TRUF"
  says: "that token's symbol"
  for: [what]
- id: balance
  call: "0x38c2a4a7330b22788374b8ff70bba513c8d848ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb854536206eb6c1013b1642b576196e5ef19d7ba"]
  is: 17844288223114923980016622
  says: "the pool holds 17,844,288 TRUF"
  for: [what, notes]
- id: owner
  call: "0xb854536206eb6c1013b1642b576196e5ef19d7ba"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's timelock 0x44835bbb owns the pool"
  for: [notes, admin]
- id: registry
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x38c2a4a7330b22788374b8ff70bba513c8d848ca"]
  is: "0x0000000000000000000000000000000000000000"
  says: "CCIP's token registry names no pool for TRUF, so this is TRUF's only CCIP pool here"
  for: [what, notes]
- id: router
  call: "0xb854536206eb6c1013b1642b576196e5ef19d7ba"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool asks 0x80226fc0 which off-ramps may call it"
  for: [what, notes]
- id: names-1
  call: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0x38c2a4a7330b22788374b8ff70bba513c8d848ca"]
  is: "0xb854536206eb6c1013b1642b576196e5ef19d7ba"
  says: "the v1.2 off-ramp 0xefc4a18a, for messages from Arbitrum, names this pool for TRUF"
  for: [what, evidence-2, notes]
- id: store-1
  call: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address))"
  is: ["0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749", 5009297550715157269, 4949039107694359620, "0xce11020d56e5fdbfe46d9fc3021641ffbbb5adee", "0x0000000000000000000000000000000000000000", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "that off-ramp takes its message roots from commit store 0x9b2eed6a"
  for: [what, evidence-3, notes]
- id: store-live-1
  call: "0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749"
  fn: "isUnpausedAndARMHealthy()(bool)"
  is: true
  says: "that store still accepts reports"
  for: [what, evidence-3, notes]
- id: store-f-1
  storage: "0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "its config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-3, justification]
- id: listed-1
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["4949039107694359620", "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"]
  is: true
  says: "the pool's router lists that off-ramp for Arbitrum"
  for: [what, notes]
- id: source-token-1
  call: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  fn: "getPoolBySourceToken(address)(address)"
  args: ["0xb59c8912c83157a955f9d715e556257f432c35d7"]
  is: "0xb854536206eb6c1013b1642b576196e5ef19d7ba"
  says: "a message carrying 0xb59c8912, TRUF on Arbitrum, reaches this pool"
  for: [notes]
- id: pays-1
  call: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  data: "0xf52121a5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000044ae84d8e9a3744400000000000000000000000000000000000000000000000000000000c0ffee01000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000220010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b59c8912c83157a955f9d715e556257f432c35d7000000000000000000000000000000000000000000000a968163f0a57b400000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  is: "0x"
  says: "calling itself, as it does for a committed message, the Arbitrum off-ramp has this pool release 50,000 TRUF to an account the message names"
  for: [what, evidence-2, justification, notes]
- id: limit-1
  call: "0xb854536206eb6c1013b1642b576196e5ef19d7ba"
  fn: "getCurrentInboundRateLimiterState(uint64)((uint128,uint32,bool,uint128,uint128))"
  args: ["4949039107694359620"]
  is: [50000000000000000000000, 1798577879, true, 50000000000000000000000, 16700000000000000000]
  says: "the inbound limit from Arbitrum: 50,000 TRUF at once, refilling 16.7 TRUF a second"
  for: [notes]
- id: names-2
  call: "0xdf85c8381954694e74abd07488f452b4c2cddfb3"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0x38c2a4a7330b22788374b8ff70bba513c8d848ca"]
  is: "0xb854536206eb6c1013b1642b576196e5ef19d7ba"
  says: "the v1.2 off-ramp 0xdf85c838, for messages from Base, names this pool for TRUF"
  for: [what, evidence-2, notes]
- id: store-2
  call: "0xdf85c8381954694e74abd07488f452b4c2cddfb3"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address))"
  is: ["0x8dc27d621c41a32140e22e2a4daf1259639bae04", 5009297550715157269, 15971525489660198786, "0xdea286dc0e01cb4755650a6cf8d1076b454ea1cb", "0x0000000000000000000000000000000000000000", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "that off-ramp takes its message roots from commit store 0x8dc27d62"
  for: [what, evidence-3, notes]
- id: store-live-2
  call: "0x8dc27d621c41a32140e22e2a4daf1259639bae04"
  fn: "isUnpausedAndARMHealthy()(bool)"
  is: true
  says: "that store still accepts reports"
  for: [what, evidence-3, notes]
- id: store-f-2
  storage: "0x8dc27d621c41a32140e22e2a4daf1259639bae04"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "its config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-3, justification]
- id: listed-2
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["15971525489660198786", "0xdf85c8381954694e74abd07488f452b4c2cddfb3"]
  is: true
  says: "the pool's router lists that off-ramp for Base"
  for: [what, notes]
- id: source-token-2
  call: "0xdf85c8381954694e74abd07488f452b4c2cddfb3"
  fn: "getPoolBySourceToken(address)(address)"
  args: ["0xb59c8912c83157a955f9d715e556257f432c35d7"]
  is: "0xb854536206eb6c1013b1642b576196e5ef19d7ba"
  says: "a message carrying 0xb59c8912, TRUF on Base, reaches this pool"
  for: [notes]
- id: pays-2
  call: "0xdf85c8381954694e74abd07488f452b4c2cddfb3"
  data: "0xf52121a5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000dda641cfe44aff8200000000000000000000000000000000000000000000000000000000c0ffee01000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000220010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b59c8912c83157a955f9d715e556257f432c35d7000000000000000000000000000000000000000000000a968163f0a57b400000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0xdf85c8381954694e74abd07488f452b4c2cddfb3"
  is: "0x"
  says: "the Base off-ramp does the same for 50,000 TRUF"
  for: [what, evidence-2, justification, notes]
- id: limit-2
  call: "0xb854536206eb6c1013b1642b576196e5ef19d7ba"
  fn: "getCurrentInboundRateLimiterState(uint64)((uint128,uint32,bool,uint128,uint128))"
  args: ["15971525489660198786"]
  is: [50000000000000000000000, 1798577879, true, 50000000000000000000000, 16700000000000000000]
  says: "the inbound limit from Base: 50,000 TRUF at once, refilling 16.7 TRUF a second"
  for: [notes]
- id: recover
  source: "0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 253
  has: 'address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);'
  says: "the v1.2 commit store recovers each commit signature with ECDSA"
  for: [what, evidence-3, justification]
- id: quorum
  source: "0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  lines: [219, 225]
  has: 'if (rs.length != expectedNumSignatures) revert WrongNumberOfSignatures();'
  says: "a commit report needs F+1 signatures"
  for: [what, justification]
- id: v12-own-list
  source: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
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
  source: "0xb854536206eb6c1013b1642b576196e5ef19d7ba"
- id: withdraw
  file: "src/v0.8/ccip/pools/LockReleaseTokenPool.sol"
  line: 146
  has: 'function withdrawLiquidity(uint256 amount) external {'
  says: "that account withdraws them"
  for: [action, notes]
  source: "0xb854536206eb6c1013b1642b576196e5ef19d7ba"
- id: router-owner
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's router belongs to the same timelock as the pool"
  for: [project, notes]
- id: pool-type
  call: "0xb854536206eb6c1013b1642b576196e5ef19d7ba"
  fn: "typeAndVersion()(string)"
  is: "LockReleaseTokenPool 1.4.0"
  says: "the contract calls itself a CCIP pool of version 1.4.0"
  for: [project]
- id: no-rebalancer
  call: "0xb854536206eb6c1013b1642b576196e5ef19d7ba"
  fn: "getRebalancer()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no account is named that may take the pool's tokens out"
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
  note: "tools/verify_card.py, another model, from --prepare: both old off-ramps have it release 50,000 TRUF, the limit; it holds 17.8 million and is TRUF's only pool, so dropping it closes the route: MEDIUM."
  claims: "53ca6e525ca0cb036a796cc0e66e28e436d551336836a7e9685fd40484fb03ef"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner and CCIP router share timelock 0x44835bbb (calls pass); getRebalancer is zero; the verified 1.4.0 source gates withdrawals to an owner-named rebalancer; rating, value and pattern unchanged."
  claims: "62277f365ef90504cb9313d1469cabc46732cba5d279093cb561ddd243167609"
related: [commitstore-8dc27d62-ocr-don-ecdsa-signers, commitstore-9b2eed6a-ocr-don-ecdsa-signers]
---

## What happens

This pool locks 17.8 million TRUF and releases them when a CCIP message from Base or Arbitrum says so. Two old off-ramps still name it and take a message once 6 of 16 signers sign its commit report with ECDSA. A quantum attacker who derives those keys drains it, 50,000 TRUF at a time.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xb854536206eb6c1013b1642b576196e5ef19d7ba#code) sends the message's amount of TRUF to its receiver when an off-ramp its router lists calls it.
- The old off-ramps [0xefc4a18a](https://etherscan.io/address/0xefc4a18af59398ff23bfe7325f2401ad44286f4d#code) and [0xdf85c838](https://etherscan.io/address/0xdf85c8381954694e74abd07488f452b4c2cddfb3#code) name this pool for TRUF; in simulation each releases 50,000 TRUF.
- Their commit stores [0x9b2eed6a](https://etherscan.io/address/0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749#code) and [0x8dc27d62](https://etherscan.io/address/0x8dc27d621c41a32140e22e2a4daf1259639bae04#code) still accept reports and recover each signature with ECDSA.

## Reviewer notes

### Mechanism

releaseOrMint runs when the router the pool trusts, 0x80226fc0, lists the calling off-ramp for the source chain; it takes the amount from the inbound limit and transfers TRUF to the receiver. The v1.2 off-ramps for Arbitrum and Base keep their own token lists, which still name this pool, and execute a message once its root is in their commit store, which takes a report on 6 of 16 ECDSA signatures and a listed sender. CCIP's token registry names no pool for TRUF.

Who can change it: CCIP's timelock 0x44835bbb owns the pool and both off-ramps. Taking the pool off their lists ends the forgery but also closes TRUF's only CCIP route and leaves the locked TRUF behind, so it is not counted as a fix.

Rating: the fix is a new pool with a post-quantum check, once one exists, that TRUF's bridge moves to: MEDIUM.

Who can change it: the timelock 0x44835bbb, which owns the pool and runs CCIP for Chainlink. It is the contract's own administration, so the fix is its to make: MEDIUM. TRUF's own team can't take the tokens out: besides a delivered message, only the rebalancer can withdraw them, and only the owner names one. None is named (no-rebalancer).

### Checks

- eth_getCode at block 26,738,500: 13,907 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0xb854536206eb6c1013b1642b576196e5ef19d7ba: verified, name LockReleaseTokenPool
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- TRUF is not among the priced tokens, so `value.usd` is 0 although the pool holds 17.8 million TRUF.
- The inbound limit on each of the two chains is 50,000 TRUF at once, refilling 16.7 TRUF a second, so a forger drains the pool over days, not in one message.
- The off-ramps' simulated calls are `executeSingleMessage` sent by the off-ramp itself, the step that follows a committed root; forging the commit report itself was not run.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found from parithosh's list of old pools that v1.2 off-ramps still name (#6611, comment 8219654383); judgment and checks written.
- 2026-12-31: confirmed by a second reader, outside its finder's sessions (#7094).
- 2027-01-02: #7479: the card names CCIP's timelock as the pool's own administration, and who can take the tokens out. MEDIUM stays (the census).
