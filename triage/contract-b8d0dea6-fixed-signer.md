---
id: contract-b8d0dea6-fixed-signer
format: 2
title: Players cannot join this game once its invite keys take real code
status: candidate
severity: INFORMATIONAL
justification: Works until an invite key's account takes real code; the keys are fixed and players cannot make them vouch.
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
  upgradeable:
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
action: Deploy a game whose signing keys a function can replace, before any invite key's account takes real code.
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
reviews: []
related: []
---

## What happens

This USDC game lets a player in only with a message signed by one of a set of keys stored at deployment, each usable once. No function writes that set again. If a key's account takes real code, its signature fails: players send the call and cannot make the key vouch, and nothing replaces it.

## Evidence

- [The signed function](https://etherscan.io/address/0xb8d0dea6079ab0646be6293fcb820740bc19424b#code) requires the recovered signer to be in the key set at slot 9; no function writes that mapping and there is no proxy.
- A [signed call](https://etherscan.io/tx/0x4f3ccbfebc771f977a654c9fdea0ad67554884036623c928741f40d72545a412) was sent by a player and recovered to another key.
- The [game](https://etherscan.io/address/0xb8d0dea6079ab0646be6293fcb820740bc19424b) holds 710.034686 USDC at the block.

## Reviewer notes

### Mechanism

The signed function recovers the signer, requires its bit in the slot-9 mapping and an unused bit in the slot-10 mapping, sets the slot-10 bit and registers the caller for a 30-minute session. The runtime writes slots 0 to 6 and other mappings, never slot 9, so only the constructor set the keys. A constant admin is compared with the caller in the owner functions. Players send the call; they lose entry when a key does not vouch, and cannot make it vouch: third-party.

### Checks

- eth_getCode at block 26,680,000: 20,813 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0xb8d0dea6079ab0646be6293fcb820740bc19424b: not verified
- value at block 26,680,000: 0.00 ETH + 1 priced token = $710

- The slot-9 lookup follows the recovery (the bytecode check); the admin is a constant compared with the caller.
- Ruled out: ERC-1271 (no 1626ba7e); a writer of slot 9 (none among the runtime's SSTORE sites, listed for the 19 KB code).

### Questions

- Whether players hold the invite keys themselves, which would make each its holder's own credential, and how many unused keys remain: the constructor arguments were not read.
- Copies of this code are in the census; they go to tools/copies.py once this entry is confirmed.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the bytecode and the state at the block; filed on the lead's ruling there that the game's server keys gate players third-party, whose money it is aside.
