---
id: burnminttokenpool-99bb52aa-ccip-commit-signers
format: 2
title: "An unused xSolvBTC CCIP pool keeps its right to mint"
status: confirmed
severity: LOW
justification: "It serves no chain and nothing routes to it; only CCIP's and Solv's own administrations could open it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x99bb52aaf045f63f74d0a3fbe6cf3e7b23aed212"
  name: "BurnMintTokenPool"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x99bb52aaf045f63f74d0a3fbe6cf3e7b23aed212#code
  proxy_of:
  copies: 14
  family: '0x1b9d1dddc8b8abf33070418ec9ce507baddc2d6af502ad2f3fbadb037b0404de'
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
action: "Take back this pool's minter role on xSolvBTC; the current xSolvBTC pool serves its chains."
evidence_level: executed
checks:
- id: token
  call: "0x99bb52aaf045f63f74d0a3fbe6cf3e7b23aed212"
  fn: "getToken()(address)"
  is: "0xd9d920aa40f578ab794426f5c90f6c731d159def"
  says: "the pool's token is xSolvBTC"
  for: [what]
- id: symbol
  call: "0xd9d920aa40f578ab794426f5c90f6c731d159def"
  fn: "symbol()(string)"
  is: "xSolvBTC"
  says: "that token's symbol"
  for: [what]
- id: balance
  call: "0xd9d920aa40f578ab794426f5c90f6c731d159def"
  fn: "balanceOf(address)(uint256)"
  args: ["0x99bb52aaf045f63f74d0a3fbe6cf3e7b23aed212"]
  is: 0
  says: "the pool holds no xSolvBTC"
  for: [what, notes]
- id: owner
  call: "0x99bb52aaf045f63f74d0a3fbe6cf3e7b23aed212"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's timelock 0x44835bbb owns the pool"
  for: [notes, admin]
- id: registry
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xd9d920aa40f578ab794426f5c90f6c731d159def"]
  is: "0x779a9dc99636053de16f7c357376935cef4afff7"
  says: "CCIP's token registry names 0x779a9dc9 as the xSolvBTC pool, not this one"
  for: [what, notes]
- id: router
  call: "0x99bb52aaf045f63f74d0a3fbe6cf3e7b23aed212"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool asks 0x80226fc0 which off-ramps may call it"
  for: [what, notes]
- id: version
  call: "0x99bb52aaf045f63f74d0a3fbe6cf3e7b23aed212"
  fn: "typeAndVersion()(string)"
  is: "BurnMintTokenPool 1.5.1"
  says: "the pool's version, which names it BurnMintTokenPool"
  for: [what, notes, name]
- id: may-mint
  call: "0xd9d920aa40f578ab794426f5c90f6c731d159def"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x21c4541be81880876bb5b786c07d484291318693feeeefe46b97010f158e9044", "0x99bb52aaf045f63f74d0a3fbe6cf3e7b23aed212"]
  is: true
  says: "the pool still holds xSolvBTC's minter role"
  for: [what, evidence-1, action]
- id: no-chains
  call: "0x99bb52aaf045f63f74d0a3fbe6cf3e7b23aed212"
  fn: "getSupportedChains()(uint64[])"
  is: []
  says: "the pool supports no chain"
  for: [what, evidence-1, justification]
- id: old-1
  call: "0xdf85c8381954694e74abd07488f452b4c2cddfb3"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0xd9d920aa40f578ab794426f5c90f6c731d159def"]
  is: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  says: "the v1.2 off-ramp 0xdf85c838 names 0x80cc1041 for xSolvBTC, not this pool"
  for: [what, evidence-2]
- id: old-2
  call: "0xefc4a18af59398ff23bfe7325f2401ad44286f4d"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0xd9d920aa40f578ab794426f5c90f6c731d159def"]
  is: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  says: "the v1.2 off-ramp 0xefc4a18a names 0x80cc1041 for xSolvBTC, not this pool"
  for: [what, evidence-2]
- id: old-3
  call: "0x569940e02d4425eac61a7601632ec00d69f75c17"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0xd9d920aa40f578ab794426f5c90f6c731d159def"]
  is: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  says: "the v1.2 off-ramp 0x569940e0 names 0x80cc1041 for xSolvBTC, not this pool"
  for: [what, evidence-2]
- id: old-4
  call: "0x7afe7088aff57173565f4b034167643aa8b9171c"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0xd9d920aa40f578ab794426f5c90f6c731d159def"]
  is: "0x80cc104119901fd66088c9a8219e50d9547de2d4"
  says: "the v1.2 off-ramp 0x7afe7088 names 0x80cc1041 for xSolvBTC, not this pool"
  for: [what, evidence-2]
- id: current
  call: "0x779a9dc99636053de16f7c357376935cef4afff7"
  fn: "isSupportedChain(uint64)(bool)"
  args: ["15971525489660198786"]
  is: true
  says: "the current xSolvBTC pool serves Base"
  for: [action, notes]
- id: "registry-admin"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getTokenConfig(address)((address,address,address))"
  args: ["0xd9d920aa40f578ab794426f5c90f6c731d159def"]
  is: ["0x44835bbba9d40deda9b64858095ecfb2693c9449", "0x0000000000000000000000000000000000000000", "0x779a9dc99636053de16f7c357376935cef4afff7"]
  says: "the registry's administrator for xSolvBTC is CCIP's timelock, with no pending administrator, and its pool is 0x779a9dc9"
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
  note: "tools/verify_card.py, another model, from --prepare: no off-ramp reaches it: it lists no chain, and the registry and the old lists name other pools; only CCIP's timelock and Solv can change that, and it strands nobody: LOW."
  claims: "e5a53f1206287bcfa9b2fcb265e3e5c2eaea79fed76aca314c6aaeca64b88261"
related: []
---

## What happens

This pool still holds xSolvBTC's minter role, but it serves no chain, and neither CCIP's token registry nor any old off-ramp sends it messages. Only if CCIP's timelock and Solv routed messages to it again could forged CCIP signatures mint xSolvBTC through it.

## Evidence

- [xSolvBTC](https://etherscan.io/address/0xd9d920aa40f578ab794426f5c90f6c731d159def#code) still lets this pool mint, but the pool lists no chain it takes messages from.
- CCIP's [registry](https://etherscan.io/address/0xb22764f98dd05c789929716d677382df22c05cb6#code) names 0x779a9dc9 for xSolvBTC, and the four old off-ramps that name a pool for it name 0x80cc1041.

## Reviewer notes

### Mechanism

A 1.5.1 burn-and-mint pool mints for an off-ramp its router lists, for a chain it supports. This one supports none. The 1.5, 1.6 and 2.0 off-ramps ask the token registry, which names 0x779a9dc9; the v1.2 off-ramps that list xSolvBTC name 0x80cc1041. So no message reaches it today.

Who can change it: CCIP's timelock 0x44835bbb owns the pool and the old off-ramps; Solv's timelock 0xfd4b809a holds xSolvBTC's admin role and can take the minter role back.

Rating: every guard is shut, only the token's and CCIP's own administrations can open one, and keeping it shut strands nobody (the pool holds nothing): LOW.

### Checks

- eth_getCode at block 26,738,500: 17,051 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify and Etherscan for 0x99bb52aaf045f63f74d0a3fbe6cf3e7b23aed212: not verified; Routescan serves another address's source without saying so, a lead
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- No verified source, so no line of its own code is cited; its version answers 1.5.1, and the name is read from it.
- The registry's entry for xSolvBTC: administrator 0x44835bbb (CCIP's timelock), no pending administrator, pool 0x779a9dc9.
- Of the 13 v1.2 off-ramps, four name 0x80cc1041 for xSolvBTC and the other nine list no pool for it.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: xSolvBTC row of #6611's queue; judgment and checks written.
- 2026-12-31: the registry's administrator for xSolvBTC read and added, closing the card's question (#7094).
- 2026-12-31: confirmed by a second reader, outside its finder's sessions (#7094).
