---
id: contract-8e0bd1fc-fixed-signer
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
  address: "0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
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
  bytecode: "0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5"
  has: 63f0fea651
  says: the dispatcher has the player's signed function 0xf0fea651
  for:
  - what
- id: key-set
  bytecode: "0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5"
  has: 93613edd565b6001600160a01b0382165f8181526009602052604090205460ff161561343c575f52600a60205260ff60405f
  says: the recovered address must be marked in the mapping at slot 9, the stored key set
  for:
  - what
  - evidence-1
  - justification
  - action
- id: admin
  bytecode: "0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5"
  has: f579a21c77499e454c83b07202ad73023fc891926001600160a01b03163303610a4757
  says: a constant admin is compared with the caller in the owner functions
  for:
  - whose
  - notes
- id: pot
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5"
  is: "0"
  says: the game holds this much USDC
  for:
  - evidence-3
  - whose
- id: no1271
  bytecode: "0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: play
  tx: "0x608e715d9f7b941f02d550e34c18e74c91536a5f7ac2b7a6a2a7f63dde950c3a"
  to: "0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5"
  ok: true
  says: a player sent a signed call recovered to a key other than its own address
  for:
  - what
  - evidence-2
- id: sample-key
  storage: "0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5"
  slot: "0x7d17d0cbbaba32f2a5bb8e6aa96cbb64a42929688f4c2b3c6902461387b7fc46"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the sample's recovered key 0xe6b4cf39a8021e80d6a45f0f0a7775ac0bbccce9 is in the slot-9 set
  for:
  - notes
- id: sample-used
  storage: "0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5"
  slot: "0xcd1556c202df3c8a0dac1fa3050c54b86c19526ac18516095ecb1a1e2c2bb5aa"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: and it is marked used in the slot-10 mapping
  for:
  - notes
- id: set-key
  call: "0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5"
  data: '0xf0fea651000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000dcb4d00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000041d81bd0805a12b4eb6b134a0843b819e387239f3cd8be1347696e2ac22dcdc2645749bb09b3cd18ffe1602c5080f8bf4782f469c32526e14458bae9f8e706bebd1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  at: 26638213
  override:
    '0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5':
      stateDiff:
        '0x9547d66e81e0673b948514bb528e78d6f60c4ebc65be9aa8eaf76f0fde119cba': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x'
  says: a join signed by a test key passes when that key is marked in the slot-9 set
  for:
  - what
  - evidence-1
  - justification
- id: unset-key
  call: "0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5"
  data: '0xf0fea651000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000dcb4d00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000041d81bd0805a12b4eb6b134a0843b819e387239f3cd8be1347696e2ac22dcdc2645749bb09b3cd18ffe1602c5080f8bf4782f469c32526e14458bae9f8e706bebd1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  at: 26638213
  reverts_with: '0x7ab9fa8d'
  says: the same join is refused when the key is not in the set
  for:
  - what
  - evidence-1
  - justification
- id: ended
  call: "0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5"
  data: '0xf0fea651000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000dcb4d00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000041d81bd0805a12b4eb6b134a0843b819e387239f3cd8be1347696e2ac22dcdc2645749bb09b3cd18ffe1602c5080f8bf4782f469c32526e14458bae9f8e706bebd1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: '0xd5ef09ba'
  says: at the block a join is refused because the game has ended
  for:
  - evidence-3
  - notes
- id: one-recovery-play
  tx: "0xd3f66b56fc6bd3cd6106b914399f64e0482ba20054fde048052830a61aefc533"
  to: "0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5"
  ok: true
  says: a player who had joined played and was paid, sending a proof and no signature
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Joins need a key set at deployment and nothing replaces it. A test key passes only when it is in the set. A real play after the join paid without a signature. Players put no money in, so nobody else loses: INFORMATIONAL."
  claims: "db7deb04d55d2c64b9daf9873500a4a207b053b313411576d76569ccedb73e25"
related: []
---

## What happens

This USDC game lets a player in only with a message signed by one of a set of keys stored at deployment, each usable once. No function writes that set again. If a key's account takes real code, its signature fails unless that account vouches in the player's own call, and nothing replaces the key.

## Evidence

- [The signed function](https://etherscan.io/address/0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5#code) requires the recovered signer to be in the key set at slot 9; no function writes that mapping and there is no proxy.
- A [signed call](https://etherscan.io/tx/0x608e715d9f7b941f02d550e34c18e74c91536a5f7ac2b7a6a2a7f63dde950c3a) was sent by a player and recovered to another key.
- The [game](https://etherscan.io/address/0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5) holds no USDC at the block: its admin ended it. The admin can fund and reopen it.

## Reviewer notes

### Mechanism

The signed function recovers the signer, requires its bit in the slot-9 mapping and an unused bit in the slot-10 mapping, sets the slot-10 bit and registers the caller for a 30-minute session. The runtime writes slots 0 to 6 and other mappings, never slot 9, so only the constructor set the keys. A constant admin is compared with the caller in the owner functions. Players send the call and lose entry when a key does not vouch; no direct call replaces a key: third-party.

The game is closed at the block: after two joins the admin ended it and took the rest of the pot, and a join is refused before any signature check. The admin can fund it again (0xcab22861), which opens it with the same key set, three of the five keys unused. So it is dormant, not retired.

### Checks

- eth_getCode at block 26,680,000: 19,711 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x8e0bd1fcfd05729e5ef527d1a65b17b0091560c5: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- The slot-9 lookup follows the recovery (the bytecode check); the admin is a constant compared with the caller.
- Ruled out: ERC-1271 (no 1626ba7e); a writer of slot 9 (none among the runtime's SSTORE sites, listed for the 19 KB code).
- Not shown by the chain: who holds the five keys. Each game of this operator got new keys, each good for one join, so they may be invite codes given to players. A player who holds its own key could make it vouch. The game doesn't require that, so the card counts the key as someone else's.
- Who else loses (the owner's rule of 2026-12-25): nobody. The code's one transferFrom is in the admin's funding function, so players put no money in. The one ecrecover call is at the join; a real play after it (0xd3f66b56) was stepped through and paid the player with no recovery. So a session already open isn't affected, and the admin can take the pot back. INFORMATIONAL stays.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the bytecode and the state at the block; filed on the lead's ruling there that the game's server keys gate players third-party, whose money it is aside.
- 2026-12-23: read for task #4723. Joins were run with a test key in and out of the key set; the state at the block is added. Kept a candidate: who holds the keys is open.
- 2026-12-25: #5322: confirmed. INFORMATIONAL kept under the owner's rule of the same day: only the refused join is lost.
