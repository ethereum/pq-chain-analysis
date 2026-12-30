---
id: contract-ac10e713-drand-round
format: 2
title: Puzzle pot game builds its boards from drand rounds a key holder foresees
status: candidate
severity: MEDIUM
justification: A drand key holder knows each board up to a week early and can solve it first, taking the slot that claims the pot.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  name: SieveBook
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xac10e7132e2fb3e72751873d760f3bed4ddc56b3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
  last: 2026-11-01
impact: funds-loss
action: Play a game whose draw nobody can foresee, or replace this beacon; the pot's entries cannot be withdrawn and the game cannot change.
evidence_level: bytecode
checks:
- id: m-693cdb92
  bytecode: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  has: 693cdb922c25202a6e0c5e80c98ce7b0f40671bd
  says: the code calls the unverified drand checker 0x693c...71bd
  for: [what, evidence-1]
- id: m-600f5afa
  bytecode: "0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd"
  has: 600f5afa
  says: that checker calls the BLS12-381 pairing precompile
  for: [what, evidence-1]
- id: hook-read
  call: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  fn: HOOK()(address)
  is: "0xd010deed88bb9d2717e26ff1e979d3ccc4d0a0cc"
  says: the pot's hook, whose potCum the game reads
  for: [notes, evidence-2]
- id: no-proxy
  storage: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [notes]
- id: round-now
  call: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  fn: "roundNow()(uint256)"
  is: 34653363
  says: "the round it reads is quicknet's (genesis 1,692,803,367, period 3s): the view returns that round at the block"
  for: [what]
- id: seed-window
  bytecode: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  has: 6364ef5ba7018091116102ae57421015610bef57
  says: the seed setter requires timestamp < 1692803367 + 604800 + 3*(round-1) (and >= the round's time just above)
  for: [what, evidence-1]
- id: genesis-const
  bytecode: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  has: 6364e62127
  says: the round time is computed from drand quicknet's genesis 1692803367 with a 3-second step
  for: [what, evidence-1]
- id: hook-pot
  call: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  fn: HOOK()(address)
  is: "0xd010deed88bb9d2717e26ff1e979d3ccc4d0a0cc"
  says: the pot the game pays from is the hook's potCum
  for: [what]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"]
  is: 0
  says: the contract holds no ETH at the block
  for: [notes]
- id: impl-slot
  storage: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [notes]
- id: admin-slot
  storage: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [notes]
- id: beacon-slot
  storage: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [notes]
- id: eip1822-slot
  storage: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [notes]
- id: zos-impl
  storage: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [notes]
- id: zos-admin
  storage: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [notes]
- id: no-upgrade
  selector: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for: [notes, action]
- id: no-upgrade-call
  selector: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: there is no upgrading proxy entry point
  for: [notes, action]
- id: pin-future
  bytecode: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  has: 6364e621274210
  says: pin(uint64) compares the time with quicknet's genesis to require a round later than the current one
  for: [notes]
- id: open-after-arm
  bytecode: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  has: 6001541680156114fb574311156114ec57
  says: a board opens (0x87974332) only once armBlock (slot 1) is set and a later block has come
  for: [what, notes]
- id: commit-needs-board
  bytecode: "0xac10e7132e2fb3e72751873d760f3bed4ddc56b3"
  has: 60018060a01b0381600501541615610fb8576006015460401c60ff1661097e57
  says: commit(uint256,bytes32) reverts unless the width's board address is set and its closed flag is clear
  for: [what, notes]
- id: pot
  call: "0xd010deed88bb9d2717e26ff1e979d3ccc4d0a0cc"
  fn: potCum()(uint256)
  is: 1749502738055242
  says: the pot the game's claims pay from is 0.0017495 ETH at the block
  for: [justification, notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a25d98-0a5b-761d-b9cb-5dd34922ee52, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the drand checker's pairing, the pin, open-after-arm and commit-needs-board bytes are in the code at the block; the open question stays open"
  claims: "bdb640a22beab68872728fe4cd04f47c613798eec8941c35f3b80a8a2fe32421"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at block 26,588,000: the boards are built from the armed drand round, commits open only after the seed, the reveal must beat the slot holder by 2% within 300 blocks, and finalize and claim pay shares of the hook's pot (0.0017495 ETH). The question is answered in the text and the one that remains, whether a week's precompute always beats the 300-block window, is a compute claim no chain read settles, which is why the entry is a candidate and MEDIUM rather than CRITICAL."
  claims: "2936ca8ea3f24f5f2c419315dea9121c74841bce86e17bdfbfdde5c8aeb27b9f"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at block 26,588,000 and header matches newly verified SieveBook source (contract.name: SieveBook, contract.code: verified); boards derive from armed drand round, commits open after seed, reveal beats slot holder by 2% within 300 blocks, claims pay HOOK.potCum (0.0017495 ETH); candidate MEDIUM stands."
  claims: "51c4959e4ff60cf8ec8c11feb7b35c27d40b6e02fe68c3704c5f7d4662fb4c56"
related: []
---

## What happens

This game seeds its puzzle boards from a drand round, checked by a BLS12-381 pairing. Pinning names a round up to a week ahead; whoever holds drand's key knows its signature, so the seed and the boards, before they exist, and can solve them first.

## Evidence

- Its [bytecode](https://etherscan.io/address/0xac10e7132e2fb3e72751873d760f3bed4ddc56b3#code) calls the drand checker 0x693c...71bd, whose code runs the BLS12-381 pairing.
- The game reads its pot from a [hook](https://etherscan.io/address/0xd010deed88bb9d2717e26ff1e979d3ccc4d0a0cc) and pays claims (Claimed events in the decompile).

## Reviewer notes

### Mechanism

The hook pins a future quicknet round (pin, 0x765f1942: a round above the current one). arm(bytes) (0xb0fb5363, anyone) takes that round's signature from its time to a week later, checks it through 0x693c…71bd, stores keccak of it as the seed and records armBlock. A board of each width (0x40 to 0x400) opens (0x87974332) only after armBlock, and is built from the seed by rejection sampling and CREATE. commit(uint256,bytes32) (0xf2f03877, hook only) needs that board to exist and be open, so every commit follows the seed. 0xac0eb248 reveals a committed solution, scored by 0x0ff4fadd…5687; it must beat the holder of the current slot by 2% within 300 blocks. finalize and claim pay shares of HOOK.potCum to slot holders. No owner or upgrade path seen.

### Checks

- What a head start wins: the seed is the hash of the pinned round's signature and commits need an open board, so the edge is computing time, up to a week against 300 blocks. The reveal must beat the slot holder by 2%, and claims pay from HOOK.potCum (0.0017495 ETH at the block). How often a week's computing beats what others find isn't measured; the card says the holder can solve it first, no more.
- Six proxy slots and the upgrade selectors are empty or absent. roundNow() at the block is 34,653,363 (quicknet genesis 1,692,803,367, 3-second period); the seed setter's window is [genesis + 3*(round-1), +604800), so arm takes a round of the last week, and pin requires a round later than the current one.
- The boards are built from the armed seed only after armBlock, and commit needs an open board, so no commit precedes the seed.
- The hook's potCum is 0.0017495 ETH at the block and the game holds no ETH itself; the game's claims read the hook's pot.

### History

- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh; re-read at block 26,588,000, with the commit-to-seed order unestablished; candidate kept.
- 2026-12-10: re-read by casparschwa's agent: pin takes a future round, boards open only after arm, and commits need an open board, so the seed precedes every commit; the seed setter's window is the last week's rounds.
- 2026-12-11: for #1019 a non-Claude reader answered the question from the commit and payout code: the boards derive from the armed round, commits open only after the seed, a commit must beat the slot holder by 2% within 300 blocks, and finalize and claim pay shares of the hook's pot. A key holder has a week of precompute, not a choice of the draw; the most it wins is the pot. MEDIUM, not CRITICAL: taking it still needs the precomputed solution to beat every solution found in the 300-block window, which no chain read settles.
- 2026-12-29: the question is closed: the edge is computing time, and how often it wins isn't claimed (#6034).
