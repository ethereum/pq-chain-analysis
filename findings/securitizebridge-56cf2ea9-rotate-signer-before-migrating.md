---
id: securitizebridge-56cf2ea9-rotate-signer-before-migrating
format: 2
title: Securitize bridge releases stop if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, users' transfers here are stuck unless the live admin upgrades it."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x56cf2ea9a980e55b197703219bffbbb8206527fe'
  name: SecuritizeBridge
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x56cf2ea9a980e55b197703219bffbbb8206527fe#code
  proxy_of: '0x9552c512f60f5b2b1535ef79a1f28bcbbbcd3587'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Upgrade to a post-quantum verifier before guardians migrate; only an upgrade can change the Wormhole core.
evidence_level: source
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
  note: "tools/verify_card.py, another model, from --prepare: executeVAAv1 has no caller check (SecuritizeBridge.sol:391) and is live, paused() false; wormholeCore is set only in initialize; the owner's upgrade is named"
  claims: "514c04e943d97a182459432c4d0763509ffd66be227c60a600b82c90161398ac"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users whose transfer is on its way lose; only the live admin's upgrade prevents it. The checks were re-read at the card's block."
  claims: "53754dbc562c71c344dca1d0b4d2518418341ac684da6df7147612519df6f835"
related: []
unfixed: third-party
checks:
- id: init
  source: '0x9552c512f60f5b2b1535ef79a1f28bcbbbcd3587'
  file: project/contracts/bridge/SecuritizeBridge.sol
  line: 192
  has: wormholeCore = IWormhole(_wormholeCore);
  says: the Wormhole core is written only in initialize
  for:
  - what
  - evidence-1
  - justification
  - evidence-2
- id: verify
  source: '0x9552c512f60f5b2b1535ef79a1f28bcbbbcd3587'
  file: project/contracts/bridge/SecuritizeBridge.sol
  line: 393
  has: (IWormhole.VM memory vm, bool valid, ) = _wormholeCore.parseAndVerifyVM(_encodedVM);
  says: processing a message requires a valid Wormhole message
  for:
  - what
  - evidence-1
- id: upgrade
  source: '0x9552c512f60f5b2b1535ef79a1f28bcbbbcd3587'
  file: project/contracts/utils/BaseContract.sol
  line: 38
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner can upgrade the implementation
  for:
  - action
  - upgradeable
  - evidence-2
- id: owner
  call: '0x56cf2ea9a980e55b197703219bffbbb8206527fe'
  fn: owner()(address)
  is: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  says: the owner that can upgrade
  for:
  - action
  - admin
- id: core
  call: '0x56cf2ea9a980e55b197703219bffbbb8206527fe'
  fn: wormholeCore()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the bridge verifies with Wormhole core
  for:
  - what
  - evidence-1
- id: token
  call: '0x56cf2ea9a980e55b197703219bffbbb8206527fe'
  fn: dsToken()(address)
  is: '0x6a9da2d710bb9b700acde7cb81f10f1ff8c89041'
  says: the bridged DSToken
  for:
  - what
  - evidence-2
- id: no-setter
  selector: '0x9552c512f60f5b2b1535ef79a1f28bcbbbcd3587'
  fn: setWormholeCore(address)
  absent: true
  says: there is no Wormhole core setter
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
  - evidence-3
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
  - evidence-3
- id: not-paused
  call: '0x56cf2ea9a980e55b197703219bffbbb8206527fe'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block, so executeVAAv1 runs
  for:
  - notes
---

## What happens

This bridge processes cross-chain DSToken transfers only after the Wormhole core verifies a message. Relayers submit guardian signatures, so a guardian with real code cannot vouch and processing stops. The Wormhole core is written only in initialize; only an upgrade can change it.

## Evidence

- [SecuritizeBridge](https://etherscan.io/address/0x9552c512f60f5b2b1535ef79a1f28bcbbbcd3587#code) processes messages only after the Wormhole core verifies them.
- The Wormhole core is written only in [initialize](https://etherscan.io/address/0x9552c512f60f5b2b1535ef79a1f28bcbbbcd3587#code), and only the owner can upgrade the implementation.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover; 13 of 19 guardians form a quorum.

## Reviewer notes

### Mechanism

processVAA calls wormholeCore.parseAndVerifyVM and checks the emitter before releasing or minting DSTokens. wormholeCore is set in initialize and has no setter. The owner can upgrade the UUPS implementation, which is the only path to a new verifier. Under EIP-8151 a guardian with real code stops counting, so message processing reverts until an upgrade.

### Checks

- processVAA: parseAndVerifyVM at project/contracts/bridge/SecuritizeBridge.sol line 393; wormholeCore set in initialize at line 192.
- _authorizeUpgrade is onlyOwner at project/contracts/utils/BaseContract.sol line 38; no setWormholeCore selector.
- owner() at block 26,660,000: 0xe01605f6b6dc593b7d2917f4a0940db2a625b09e; dsToken 0x6a9da2d710bb9b700acde7cb81f10f1ff8c89041.
- paused() is false at block 26,660,000: executeVAAv1, which is whenNotPaused, is live.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users whose transfer is on its way lose; only the live admin's upgrade prevents it.
