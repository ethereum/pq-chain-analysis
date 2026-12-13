---
id: contract-656b9c47-drand-bls-randomness
format: 2
title: A work-log game stores rounds of the drand BLS randomness beacon
status: confirmed
severity: MEDIUM
justification: Its rounds rest on drand's BLS12-381 key; the fix is an upgrade through the proxy's fixed admin contract.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x656b9c47e896a4b615b6a766e317fa72c6396b10"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x656b9c47e896a4b615b6a766e317fa72c6396b10#code
  proxy_of: "0x91908af72b307f191d4f24f58bd18dd8b6f07ef1"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade through the proxy's fixed admin so a deal can use a round posted early, before drand's key is forgeable.
evidence_level: bytecode
checks:
- id: pairing
  bytecode: "0x91908af72b307f191d4f24f58bd18dd8b6f07ef1"
  has: 600f5afa
  says: the implementation calls the BLS12-381 pairing-check precompile (address 0x0f)
  for:
  - what
  - evidence-1
  - justification
- id: map
  bytecode: "0x91908af72b307f191d4f24f58bd18dd8b6f07ef1"
  has: 60105afa
  says: the implementation calls the BLS12-381 map-to-curve precompile (address 0x10)
  for:
  - what
  - evidence-1
- id: pubkey
  call: "0x656b9c47e896a4b615b6a766e317fa72c6396b10"
  fn: drandPublicKey()(bytes)
  is: "0x000000000000000000000000000000000d1fec758c921cc22b0e17e63aaf4bcb5ed66304de9cf809bd274ca73bab4af5a6e9c76a4bc09e76eae8991ef5ece45a0000000000000000000000000000000003cf0f2896adee7eb8b5f01fcad3912212c437e0073e911fb90022d3e760183c8c4b450b6a0a6c3ac6a5776a2d106451000000000000000000000000000000000e5db2b6bfbb01c867749cadffca88b36c24f3012ba09fc4d3022c5c37dce0f977d3adb5d183c7477c442b1f045152730000000000000000000000000000000001a714f2edb74119a2f2b0d5a7c75ba902d163700a61bc224ededd8e63aef7be1aaf8e93d7a9718b047ccddb3eb5d68b"
  says: the contract holds a 256-byte BLS12-381 public key
  for:
  - what
  - evidence-2
- id: drand-constants
  call: "0x656b9c47e896a4b615b6a766e317fa72c6396b10"
  fn: roundAt(uint256)(uint256)
  args:
  - 1796760000
  is: 34652212
  says: the contract's round math matches drand's quicknet genesis (1,692,803,367) and 3-second period
  for:
  - what
  - evidence-2
- id: caller-live
  call: "0x656b9c47e896a4b615b6a766e317fa72c6396b10"
  fn: runs()(address)
  is: "0xc6af36bc9750c630f290736a9359409e36821276"
  says: the proxy is wired and in active use
  for:
  - what
  - evidence-2
- id: no-round-revert
  bytecode: "0x91908af72b307f191d4f24f58bd18dd8b6f07ef1"
  has: 576f726b4c6f673a206e6f20726f756e6420
  says: "the code carries the 'WorkLog: no round' revert its randomness getter reaches outside the 300-second posting window"
  for:
  - what
  - evidence-3
- id: deal-reads-getter
  bytecode: "0xfeebe98cd2655b61f3584b59847b4cf33d4712e1"
  has: 266ea8f5
  says: the deployment's dealing contract calls this work-log's randomness getter (selector 0x266ea8f5), reached from its deal function 0x10a38918
  for:
  - what
  - evidence-3
- id: wired-dealing
  logs: "0x93b48d3299e5484fc5f73950dfeac25eeed0cbfe"
  topic: "0x4f0536e46f75607f316b25bdea12a5cef428c87091783e88f2b9b5f1191bb842"
  from: 26581900
  to: 26582100
  has: 23fc7923000000000000000000000000656b9c47e896a4b615b6a766e317fa72c6396b10
  says: the deployment's setup wired DineDealing (0xffd19816) with this work log as the first argument of its wire call
  for:
  - what
  - evidence-3
- id: wired-runs
  logs: "0x93b48d3299e5484fc5f73950dfeac25eeed0cbfe"
  topic: "0x4f0536e46f75607f316b25bdea12a5cef428c87091783e88f2b9b5f1191bb842"
  from: 26581900
  to: 26582100
  has: 1a4b6b48000000000000000000000000656b9c47e896a4b615b6a766e317fa72c6396b10
  says: the same setup wired DineRuns (0xc6af36bc) with this work log as the first argument of its wire call
  for:
  - what
  - evidence-3
  - notes
- id: no-caller-on-post
  bytecode: "0x91908af72b307f191d4f24f58bd18dd8b6f07ef1"
  has: 19123a0c
  says: "the code carries the postBeacon selector (0x19123a0c); no other suite contract's code does, so its posters are off-chain"
  for:
  - what
  - notes
- id: purse-game-only
  bytecode: "0x2938eba93a29f44f8b28a91a176407f02d0104da"
  has: 50757273653a206e6f74207468652067616d65
  says: "the fight purse settles a fight only for the fight game ('Purse: not the game')"
  for:
  - what
  - evidence-3
- id: game-settles-purse
  bytecode: "0x89d53cc04e8c55c80dd65af26c2229e2516b14fc"
  has: d92313eb
  says: the fight game's code calls the purse's fight-settle function (selector 0xd92313eb)
  for:
  - what
  - evidence-3
- id: purse-moves-dine
  bytecode: "0x2938eba93a29f44f8b28a91a176407f02d0104da"
  has: a9059cbb
  says: the purse's code transfers the payout token, the fight's pay-out with the rest to the value store's vault
  for:
  - what
  - evidence-3
- id: admin-eoa
  code: "0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c"
  is: contract
  says: the proxy admin is a contract (a factory/admin controller)
  for:
  - notes
- id: admin-fixed
  bytecode: "0x656b9c47e896a4b615b6a766e317fa72c6396b10"
  has: 7f00000000000000000000000042166ee1e6bf0e65fe47a0cff1c330d07c1b740c
  says: the proxy's code fixes its admin contract 0x42166ee1, the only address it lets upgrade it
  for:
  - justification
  - action
  - notes
- id: upgrade-only
  bytecode: "0x656b9c47e896a4b615b6a766e317fa72c6396b10"
  has: 63278f794360e11b
  says: the admin path accepts upgradeToAndCall
  for:
  - justification
  - action
- id: name
  bytecode: "0x91908af72b307f191d4f24f58bd18dd8b6f07ef1"
  has: 44696e65576f726b4c6f67
  says: the implementation names itself DineWorkLog (its EIP-712 domain name)
  for:
  - notes
- id: repair-owner
  storage: "0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c"
  slot: "0x0"
  is: "0x000000000000000000000000594aa03b18762051377f78cdb173b3fc3f95caac"
  says: the admin contract's owner is 0x594aa03b
  for:
  - notes
- id: repair-owner-key
  code: "0x594aa03b18762051377f78cdb173b3fc3f95caac"
  is: empty
  says: that owner is a key
  for:
  - notes
- id: repair-owner-nonce
  nonce: "0x594aa03b18762051377f78cdb173b3fc3f95caac"
  is: 0
  says: that key has not yet sent a transaction
  for:
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a25e73-e6f5-77ac-8777-939d973e31fb, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pairing, map, pubkey and drand-constants show a quicknet drand check; admin-fixed and repair-owner the upgrade path; the payout question stays open"
  claims: "2bc1e7f502d905d8135ad8e35a86fc1852b3cfad5d05c39d545ba01d107f5425"
- who: "casparschwa:T-01a26020-6207-7277-babc-141d8406a69a, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pairing, map, pubkey and drand-constants show a quicknet drand check read by live sibling games; the seat and draw question stays open"
  claims: "89e30e84c475940b20938b5bbcbe7510fe8f897b8557a5d6337300f3dfea18d8"
- who: "skylenet:T-01a2615d-1d3d-75a3-b7a2-a89f9d953dae, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the deal's reverting round read is settled by the getter's 'WorkLog: no round' revert plus postBeacon's unposted-round rule, and the purse pays the fight's stored payee, not a seat"
  claims: "2a1d272395d71af99bcd7f98c4eda57023e7c624ac0e8759cf8cdfb2bff1b9aa"
related:
- contract-de9220f2-drand-bls-work-log
---

## What happens

The game's deal reads its drand round here to shuffle tickets into seats, and the seats bracket fights whose purse pays the winner. A quantum key holder can only post a future round early, and that deal then reverts for good: the getter takes only a round posted within 300 seconds of the time.

## Evidence

- [The implementation](https://etherscan.io/address/0x91908af72b307f191d4f24f58bd18dd8b6f07ef1#code) calls the BLS12-381 map-to-curve and pairing-check precompiles (addresses 0x10 and 0x0f).
- [The proxy](https://etherscan.io/address/0x656b9c47e896a4b615b6a766e317fa72c6396b10#readProxyContract) holds a 256-byte BLS12-381 public key whose round arithmetic matches drand's quicknet chain parameters, and is wired to a live companion contract (`runs()`).
- [The deployment's setup](https://etherscan.io/address/0x93b48d3299e5484fc5f73950dfeac25eeed0cbfe#code) wired this work log into DineDealing's deal and DineRuns' posting, and the fight game settles fights into a purse that pays DINE.

## Reviewer notes

### Mechanism

Decompiled (heimdall 0.9.2; no verified source). One EIP-1967 proxy of the live "Dine" deployment (setup 0x93b48d32, 18 parts locked at block 26,582,046). Its implementation is a WorkLog: postBeacon(uint64,bytes) takes only an unposted round with a valid BLS signature against the stored key, and stores sha256(signature) and the time. No suite contract's code carries the postBeacon selector, so the rounds are posted from off-chain.

The randomness getter for a time t (selector 0x266ea8f5) reverts "WorkLog: no round" unless the round was posted within 300 seconds of t (disassembly). DineDealing's deal function 0x10a38918 static-calls that getter and shuffles tickets into seats; DineBrainCheck ("not a drawn ticket"), DineHourPost, the deal storage 0x691b9247 and DineFloor also hold the work-log's address.

The dealt seats bracket FightGame's fights: the game settles a fight into FightPurse (selector 0xd92313eb, rejected for anyone but the game), which stores the fight's payee, pays the pot in DINE and sweeps the rest into DineValueStore's vault. No payee or amount is a function of a seat or a draw: the fight's outcome picks the payee, and DineToken mints on a fixed schedule.

### Checks

- Header facts at block 26,590,000.
- Read from the disassembly (unverified): the getter's 300-second comparison and revert; the deal's static call to selector 0x266ea8f5; postBeacon's unposted-round requirement.
- Wiring read from DineSetup 0x93b48d32's wire-event logs (blocks 26,581,932 to 26,582,046): DineDealing and DineRuns are wired to this proxy; DineContest and DineSwitchBack got the pooled-deposits game 0x5cedc19a, not this work log.
- Ruled out over every suite contract's code references: no payment's payee or amount is a function of a dealt seat or draw. FightPurse pays the fight's stored payee; DineFloor only refunds order makers their own escrowed DINE; DineValueStore pays callers' amounts gated by run-over flags; DineToken mints on a fixed schedule; the ETH in the suite moves as 0.005 ETH bonds and deposits through DineHourPost, DinePayBook and the record book, all from and back to the operator 0x92165c0D (XATU to block 26,600,041).
- No round had been posted to this work log by the block.
- Who runs it: not established; "Dine" names its contracts and token, not a team.

### History

- 2026-12-10: checked by casparschwa (#1217, #1048): the round deals seats and draws, and a forged round cannot pick an outcome, only be known early; whether any payment depends on them was not established. Stayed a candidate.
- 2026-12-09: reported by CPerezz:01a257fe. Its implementation was created at block 26,581,708, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-10: answered and confirmed by skylenet:T-01a2615d-1d3d-75a3-b7a2-a89f9d953dae, Z.ai GLM (#1387): no payment depends on a dealt seat or draw; the exposure is the deal's reverting read after an early-posted round. MEDIUM, liveness.
