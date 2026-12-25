---
id: contract-b8d0dea6-fixed-signer
format: 2
title: Players cannot join this game once its signing keys take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signing key's account takes real code; the keys are fixed, and the game asks nobody to vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0xb8d0dea6079ab0646be6293fcb820740bc19424b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb8d0dea6079ab0646be6293fcb820740bc19424b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 710
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Deploy a game whose signing keys a function can replace, before any signing key's account takes real code.
evidence_level: bytecode
checks:
- id: play-fn
  bytecode: "0xb8d0dea6079ab0646be6293fcb820740bc19424b"
  has: 63e27b0e87
  says: the dispatcher has the player's signed function 0xe27b0e87
  for:
  - what
- id: key-set
  bytecode: "0xb8d0dea6079ab0646be6293fcb820740bc19424b"
  has: 6001600160a01b0381165f9081526009602052604090206119789061089d905b5460ff1690565b611afd57
  says: the recovered address must be marked in the mapping at slot 9, the stored key set
  for:
  - what
  - evidence-1
  - justification
  - action
- id: admin
  bytecode: "0xb8d0dea6079ab0646be6293fcb820740bc19424b"
  has: 7f0000000000000000000000008b2fe6db50556ebe072e811e4b05330b5fc4f5ee6001600160a01b031633
  says: a constant admin is compared with the caller in the owner functions
  for:
  - whose
  - notes
- id: pot
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0xb8d0dea6079ab0646be6293fcb820740bc19424b"
  is: "710034686"
  says: the game holds this much USDC
  for:
  - evidence-3
  - whose
- id: no1271
  bytecode: "0xb8d0dea6079ab0646be6293fcb820740bc19424b"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: play
  tx: "0x4f3ccbfebc771f977a654c9fdea0ad67554884036623c928741f40d72545a412"
  to: "0xb8d0dea6079ab0646be6293fcb820740bc19424b"
  ok: true
  says: a player sent a signed call recovered to a key other than its own address
  for:
  - what
  - evidence-2
- id: set-key
  call: "0xb8d0dea6079ab0646be6293fcb820740bc19424b"
  data: '0xe27b0e8700000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000501c9b000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000013000000000000000000000000000000000000000000000000000000000000004128654475adb765d603e5f8e8a8c75444ac813bcfcdf00cde8315a854921459c9269e72782e8edefc136f0c4acda299e617603139d1a1f3185d84561da3fae7401c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  at: 26680000
  override:
    '0xb8d0dea6079ab0646be6293fcb820740bc19424b':
      stateDiff:
        '0x9547d66e81e0673b948514bb528e78d6f60c4ebc65be9aa8eaf76f0fde119cba': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x'
  says: a join signed by a test key passes when that key is marked in the slot-9 set
  for:
  - what
  - evidence-1
  - justification
- id: unset-key
  call: "0xb8d0dea6079ab0646be6293fcb820740bc19424b"
  data: '0xe27b0e8700000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000501c9b000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000013000000000000000000000000000000000000000000000000000000000000004128654475adb765d603e5f8e8a8c75444ac813bcfcdf00cde8315a854921459c9269e72782e8edefc136f0c4acda299e617603139d1a1f3185d84561da3fae7401c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  at: 26680000
  reverts_with: '0x7ab9fa8d'
  says: the same join is refused when the key is not in the set
  for:
  - what
  - evidence-1
  - justification
- id: no-upgrade
  selector: "0xb8d0dea6079ab0646be6293fcb820740bc19424b"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: no upgrade function in the runtime code
  for:
  - upgradeable
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-e907-7568-ab1b-066251840959"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Joins need a key set at deployment and nothing replaces it. A test key passes only when it is in the set. Only the join recovers a signature, and only the admin funds the pot, so nobody else loses: INFORMATIONAL."
  claims: "27aaea66c29c7b85bb36b498a501463236559cf022d978f435d40a721f4c02b8"
related: []
---

## What happens

This USDC game lets a player in only with a message signed by one of a set of keys stored at deployment, each usable once. No function writes that set again. If a key's account takes real code, its signature fails unless that account vouches in the player's own call, and nothing replaces the key.

## Evidence

- [The signed function](https://etherscan.io/address/0xb8d0dea6079ab0646be6293fcb820740bc19424b#code) requires the recovered signer to be in the key set at slot 9; no function writes that mapping and there is no proxy.
- A [signed call](https://etherscan.io/tx/0x4f3ccbfebc771f977a654c9fdea0ad67554884036623c928741f40d72545a412) was sent by a player and recovered to another key.
- The [game](https://etherscan.io/address/0xb8d0dea6079ab0646be6293fcb820740bc19424b) holds 710.034686 USDC at the block.

## Reviewer notes

### Mechanism

The signed function recovers the signer, requires its bit in the slot-9 mapping and an unused bit in the slot-10 mapping, sets the slot-10 bit and registers the caller for a 30-minute session. The runtime writes slots 0 to 6 and other mappings, never slot 9, so only the constructor set the keys. A constant admin is compared with the caller in the owner functions. Players send the call and lose entry when a key does not vouch; no direct call replaces a key: third-party.

The game is open at the block: nineteen of the twenty keys are unused, and a join by a new player passes when its signature is by a key in the set. A join pays the player the amount named in the signed message (5.250203 USDC in the one so far).

### Checks

- eth_getCode at block 26,680,000: 20,813 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL in the code itself (the byte the tool saw is in a data table after the code); no upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0xb8d0dea6079ab0646be6293fcb820740bc19424b: not verified
- value at block 26,680,000: 0.00 ETH + 1 priced token = $710
- The slot-9 lookup follows the recovery (the bytecode check); the admin is a constant compared with the caller.
- Ruled out: ERC-1271 (no 1626ba7e); a writer of slot 9 (none among the runtime's SSTORE sites, listed for the 19 KB code).
- Not shown by the chain: who holds the twenty keys. Each game of this operator got new keys, each good for one join, so they may be invite codes given to players. A player who holds its own key could make it vouch. The game doesn't require that, so the card counts the key as someone else's.
- Who else loses (the owner's rule of 2026-12-25): nobody. The code's one transferFrom is in the admin's funding function, so players put no money in. The one ecrecover call is at the join; the play function takes numbers and no signature. So a session already open isn't affected, and the admin can take the pot back. INFORMATIONAL stays.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the bytecode and the state at the block; filed on the lead's ruling there that the game's server keys gate players third-party, whose money it is aside.
- 2026-12-23: read for task #4723. Joins were run with a test key in and out of the key set; the state at the block is added. Kept a candidate: who holds the keys is open.
- 2026-12-25: #5322: confirmed. INFORMATIONAL kept under the owner's rule of the same day: only the refused join is lost.
