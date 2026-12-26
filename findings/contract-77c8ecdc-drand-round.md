---
id: contract-77c8ecdc-drand-round
format: 2
title: Unverified draw picks winners from a drand round a key holder foresees
status: confirmed
severity: CRITICAL
justification: Whoever recovers drand's key knows every round before the draw and can hold the winning slot; nothing here can
  change.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xa5a327221d70daf6b00ccc94c09d0c359da11e5a08e75995a1b1552aeade4636.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x111b15200390ab8744bf7d398e0689bcff9b2b9f"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: Withdraw the pool and stop opening draws; a new draw whose randomness is not drand's key is the only fix.
evidence_level: bytecode
checks:
- id: m-600f6001
  bytecode: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  has: 600f6001600160a01b
  says: the code calls the BLS12-381 pairing precompile 0x0f
  for: [what, evidence-1]
- id: m-60106001
  bytecode: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  has: 60106001600160a01b
  says: and the map-to-G1 precompile 0x10
  for: [what, evidence-1]
- id: m-424c535f
  bytecode: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  has: 424c535f534947
  says: the code carries the BLS signature domain tag ("BLS_SIG")
  for: [what, evidence-1]
- id: m-5f584d44
  bytecode: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  has: 5f584d443a534841
  says: and its hash-to-curve suite ("_XMD:SHA")
  for: [what, evidence-1]
- id: owner
  call: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  fn: owner()(address)
  is: "0x111b15200390ab8744bf7d398e0689bcff9b2b9f"
  says: the contract's owner
  for: [notes]
- id: no-proxy
  storage: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [notes]
- id: mod-total
  bytecode: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  has: 5f61167a8285856121dd565b90505f600d548261168b9190612f6056
  says: the settle calls its round-check helper, then takes the checked value modulo totalTickets (storage slot 0x0d) to fix the draw
  for: [what, evidence-1, justification]
- id: prize-paid
  bytecode: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  has: fcf35a3fc019052976cdcd0cd1a67217972ee331e0b9bf6a37f2fddfa276a014
  says: the settle emits PrizePaid(uint256,address,uint256) for the slot it drew
  for: [what, evidence-1, evidence-2]
- id: total-tickets
  call: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  fn: totalTickets()(uint256)
  is: 0
  says: the divisor in that modulo is totalTickets (0 at the block, no tickets registered)
  for: [what, evidence-1]
- id: ticket-size
  call: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  fn: ticketSize()(uint256)
  is: 10000000000000000000000
  says: a ticket is 10^22 token units, the weight sync gives each slot
  for: [what, evidence-1]
- id: beacon-delay
  call: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  fn: beaconDelay()(uint256)
  is: 120
  says: openDraw fixes a quicknet round 120 seconds in the future
  for: [what, evidence-1]
- id: draw-ready
  call: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  fn: drawReady()(uint256)
  is: 0
  says: no draw is open at the block
  for: [notes]
- id: slot-count
  call: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  fn: slotCount()(uint256)
  is: 0
  says: no slot is registered at the block
  for: [notes]
- id: prize-pool
  call: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  fn: prizePool()(uint256)
  is: 0
  says: the prize pool holds nothing at the block
  for: [notes]
- id: bounty
  call: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  fn: settlementBounty()(uint256)
  is: 20000000000000
  says: the settler's bounty is 0.00002 ETH
  for: [notes]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"]
  is: 0
  says: the draw holds no ETH at the block
  for: [notes]
- id: impl-slot
  storage: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [what, justification, evidence-3]
- id: admin-slot
  storage: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [what, justification, evidence-3]
- id: beacon-slot
  storage: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [what, justification, evidence-3]
- id: eip1822-slot
  storage: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [what, justification, evidence-3]
- id: zos-impl
  storage: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [what, justification, evidence-3]
- id: zos-admin
  storage: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [what, justification, evidence-3]
- id: no-upgrade
  selector: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for: [action, justification, evidence-3]
- id: no-upgrade-call
  selector: "0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: there is no upgrading proxy entry point
  for: [action, justification, evidence-3]
sources:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the settle's only modulo takes the checked round value by totalTickets and the same call pays PrizePaid; the six proxy slots are empty and nothing upgrades it"
  claims: "f50121a8309eccd29f2439929b45f10a710948bf64e3d55115d68e4964aedfe8"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the settle's only modulo takes the checked round value by totalTickets and the same call pays PrizePaid; the six proxy slots are empty and nothing upgrades it"
  claims: "37523578c0b52f53b67a88302a57dcfe8efa5ef5585dd9c9c539f67a46249a6c"
related: []
---

## What happens

This unverified contract draws the winning slot of each round from a drand quicknet round it checks with a BLS12-381
pairing, and pays the prize pool to that slot's holder. Whoever recovers drand's key knows every round's value in
advance and can hold the slot that will be drawn.

## Evidence

- Its [bytecode](https://etherscan.io/address/0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4#code) checks the round with a BLS12-381 pairing (a STATICCALL to precompile 0x0f) and takes the checked value modulo totalTickets to fix the draw.
- The same [call](https://etherscan.io/address/0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4#code) pays the draw: its PrizePaid(uint256,address,uint256) event carries the winning slot and the amount.
- Its [six proxy slots](https://etherscan.io/address/0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4#code) are empty and it has no upgrade function, so the round check and the draw code cannot be changed.

## Reviewer notes

### Mechanism

register, registerSelf and sync give an address slots weighted by its token balance divided by ticketSize (10^22), and
fundPool adds ETH to prizePool. openDraw closes entries (drawReady = 1, register and sync revert after it), fixes
targetRound = (now + beaconDelay - 1692803367) / 3 + 1, a quicknet round 120 s ahead, and sets pendingPrize. settle
(0xd65de322) requires drawReady = 1 and block.timestamp >= 3 * (targetRound - 1) + 1692803367, checks the caller's
round signature with a BLS12-381 pairing (STATICCALL to 0x0f; map-to-G1 0x10), and then computes the draw index as the
checked value modulo totalTickets (the only modulo in the runtime, at 0x1687) and pays: PrizePaid(drawId, winner,
amount) and BountyPaid to the settler, with PrizeForfeited if the drawn slot is excluded. The draw is safe only while
nobody knows a round early: a holder of drand's key computes every future round, knows which slot the modulo selects,
and can register or sync the winning slot weight before openDraw (or front-run the openDraw with registrations, since
register is open until drawReady is set). The owner 0x111b1520 can withdrawUnallocated, cancelStuckDraw,
setExcluded, registerMany, syncMany and transferOwnership; none of them changes the round, the key or the code, there
is no upgrade function and the six proxy slots are empty. The contract is dormant (totalTickets 0, slotCount 0,
prizePool 0, drawReady 0, one call ever) and holds nothing, which changes neither the finding nor its rating.

### Checks

- Block 26,588,000: the pairing and map-to-G1 call sites at 0x24a8 and 0x268d, the settle's only modulo at 0x1687, the
  PrizePaid topic in the code, and the views (totalTickets 0, ticketSize 10^22, beaconDelay 120, settlementBounty
  2e13, drawReady 0, slotCount 0, prizePool 0, owner 0x111b1520).
- The six proxy slots are empty and upgradeTo/upgradeToAndCall are absent; the heimdall 0.9.2 decompile is under code/.
- Activity from XATU traces of the 90 days to the block: one call ever, none in the window.

### History

- 2026-12-09: filed from issue #383 (beacon contracts #365 left out) by parithosh:01a257ba-645f.
- 2026-12-10: question answered at block 26,588,000: the settle takes the checked round value modulo totalTickets and pays PrizePaid to the drawn slot, so a key holder's foresight wins the pool; the six slots are empty and nothing upgrades it. Worded to classical computing and confirmed CRITICAL.
- 2026-12-09: re-read at block 26,588,000: register and sync revert once drawReady is set, openDraw is permissionless and fixes a future quicknet round from the code's genesis and 3-second period, and the settle call needs only a valid round signature; the owner can withdraw unallocated funds, cancel a stuck draw and transfer ownership, not change the round. Rating still depends on the selection code, so it stays a candidate.
