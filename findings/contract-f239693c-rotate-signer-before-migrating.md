---
id: contract-f239693c-rotate-signer-before-migrating
format: 2
title: CCTP rebalancer stops if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, USDC on its way here is stuck, unless its application upgrades it before."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xf239693c484559d35253b7e552616bfc95f86e57'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/e61f4ff45c486879b7fe897b02c72cd1a3d3439688951ad9c069e42a5762a443.sol
  proxy_of: '0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0xf552fcb753250825f377ccbe31ad4d03f94fd485'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: "Have the application upgrade the verifier before seven guardians' accounts take real code: the upgrade needs their signatures too."
evidence_level: bytecode
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42, Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2928c-d8d3-756a-8dd2-ccfc38726bc7, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the receive path 0x496d76ff has no caller check and verifies through the stored core; no setter selector; the tool reads the application as admin"
  claims: "da3a73c68bee282977eac15ceaf7ae0a182217be45df9f77d3fa2acc54600b6d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: the protocol's USDC on its way is stuck; only the application's upgrade, made before seven guardians migrate, prevents it. The checks were re-read at the card's block."
  claims: "15099c63a4b35e091b7b74d0003e50c28ef6d73e5d503d5b4eb15a5fd463a16a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH: corrected on reading: the upgrade needs a guardian-signed message from the application too (upgrade-action, app-elsewhere), so only before seven migrate. It is still an update by its own team. Checks re-ran."
  claims: "cb7ee57fec5d03f071721c3b32915309e7437a6c023568ca03ff191716215316"
related: []
unfixed: third-party
checks:
- id: upgrade-code
  bytecode: '0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5'
  has: 4f1ef286
  says: the implementation has an upgradeToAndCall function
  for:
  - action
  - upgradeable
- id: app
  call: '0xf239693c484559d35253b7e552616bfc95f86e57'
  fn: getApplicationContract()(bytes32)
  is: '0x763426b936521499173dc0b9f552fcb753250825f377ccbe31ad4d03f94fd485'
  says: the application that can upgrade the rebalancer
  for:
  - action
  - admin
- id: version
  call: '0xf239693c484559d35253b7e552616bfc95f86e57'
  fn: UPGRADE_INTERFACE_VERSION()(string)
  is: 5.0.0
  says: the rebalancer is a UUPS implementation
  for:
  - upgradeable
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf239693c484559d35253b7e552616bfc95f86e57'
  is: '360363'
  says: the rebalancer holds about 0.36 USDC at the block
  for:
  - evidence-2
  - whose
- id: tx
  tx: '0x613b3e70b717471927c72dd7e52b268b63fee920a5cacaf023e05d3cc5e7e979'
  to: '0xf239693c484559d35253b7e552616bfc95f86e57'
  ok: true
  says: a real transaction processed a message through the rebalancer before the block
  for:
  - what
  - evidence-3
- id: no-setter
  selector: '0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5'
  fn: setWormhole(address)
  absent: true
  says: there is no Wormhole setter
  for:
  - justification
- id: no-setter2
  selector: '0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5'
  fn: setWormholeAddress(address)
  absent: true
  says: there is no Wormhole address setter
  for:
  - justification
- id: no-setter3
  selector: '0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5'
  fn: setApplicationContract(address)
  absent: true
  says: there is no application setter
  for:
  - justification
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the Wormhole core recovers each guardian signature with ecrecover
  for:
  - what
  - justification
  - evidence-1
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: 19 guardians need 13 signatures
  for:
  - what
  - justification
  - evidence-1
- id: upgrade-action
  bytecode: '0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5'
  has: '0x616374696f6e54797065206973206e6f742075706772616465'
  says: 'upgradeToAndCall reads a verified message and checks its action: "actionType is not upgrade"'
  for: [what, justification, action, notes]
- id: upgrade-emitter
  bytecode: '0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5'
  has: '0x496e76616c696420456d6974746572204164647265737321'
  says: 'and refuses a message from another sender than the application: "Invalid Emitter Address!"'
  for: [what, justification, action, notes]
- id: app-elsewhere
  code: '0xf552fcb753250825f377ccbe31ad4d03f94fd485'
  is: empty
  says: the application is not on Ethereum, so it can only act here by a message
  for: [what, justification, notes]
---

## What happens

This rebalancer processes CCTP rebalance messages only after the Wormhole core verifies them. Relayers submit guardian signatures, so a guardian with real code cannot vouch and processing stops. Only its application can upgrade it, by a message the guardians sign, so before they migrate.

## Evidence

- [Decompiled code](https://github.com/ethereum/pq-chain-analysis/blob/main/code/e61f4ff45c486879b7fe897b02c72cd1a3d3439688951ad9c069e42a5762a443.sol) shows the verifier call.
- [Application](https://etherscan.io/address/0xF552FcB753250825F377cCBE31AD4D03F94FD485) can upgrade it; a real transaction used it before the block.
- The rebalancer holds about 0.36 USDC; [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover.

## Reviewer notes

### Mechanism

The decompiled receive path calls the address stored as the Wormhole core with parseAndVerifyVM, checks the emitter and marks the message processed before rebalancing CCTP USDC. The core address is in storage and has no setter in the implementation. upgradeToAndCall is the only way to change the logic. It takes a Wormhole message from the application returned by getApplicationContract, which is on another chain, so it needs 13 guardian signatures too. Under EIP-8151 a guardian with real code stops counting, so once seven have migrated, neither processing nor the upgrade can pass.

### Checks

- Decompiled runtime code: code/e61f4ff45c486879b7fe897b02c72cd1a3d3439688951ad9c069e42a5762a443.sol; upgradeToAndCall selector 0x4f1ef286 present.
- getApplicationContract() = 0xF552FcB753250825F377cCBE31AD4D03F94FD485; UPGRADE_INTERFACE_VERSION() = 5.0.0 at block 26,660,000.
- USDC balance at block 26,660,000: 360,363 raw (about 0.36 USDC); example transaction 0x613b3e70b717471927c72dd7e52b268b63fee920a5cacaf023e05d3cc5e7e979.
- No setWormhole, setWormholeAddress or setApplicationContract selector in the implementation.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: corrected on task #3951: the example transaction is before the block, not at it.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): the protocol's USDC on its way is stuck; only the application's upgrade, made before seven guardians migrate, prevents it.
