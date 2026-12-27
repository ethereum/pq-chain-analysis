---
id: contract-ca90b5c5-fixed-signer
format: 2
title: Players cannot take a game prize once its server key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the prize path dies once the fixed server key's account takes real code; the admin takes the pot back without it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0xca90b5c5d7d766c9d593f673a6863e5583417d19"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xca90b5c5d7d766c9d593f673a6863e5583417d19#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Pay out every won prize, or deploy a game whose server key a function can replace, before that key's account takes real code.
evidence_level: bytecode
checks:
- id: play-fn
  bytecode: "0xca90b5c5d7d766c9d593f673a6863e5583417d19"
  has: 630b337e55
  says: the dispatcher has the player's signed function 0x0b337e55
  for:
  - what
- id: signer-in-code
  bytecode: "0xca90b5c5d7d766c9d593f673a6863e5583417d19"
  has: 610bd69184336113a2565b6001600160a01b037f00000000000000000000000063c64ac987b937a3143777596da5a1003dff7b5681169116
  says: the recovered address is compared with a server key written into the runtime code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: signer-code
  code: "0x63c64ac987b937a3143777596da5a1003dff7b56"
  is: empty
  says: the server key's account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: "0x63c64ac987b937a3143777596da5a1003dff7b56"
  is: 0
  says: the server key has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: admin
  bytecode: "0xca90b5c5d7d766c9d593f673a6863e5583417d19"
  has: 7f0000000000000000000000003d5ca9afb232493fc1e97daf4328857062b0133e6001600160a01b031633
  says: a constant admin is checked against the caller in the funding and withdrawal functions
  for:
  - whose
  - notes
- id: pot
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0xca90b5c5d7d766c9d593f673a6863e5583417d19"
  is: "3813528"
  says: the game holds this much USDC
  for:
  - evidence-3
  - whose
- id: flags
  storage: "0xca90b5c5d7d766c9d593f673a6863e5583417d19"
  slot: "0x6"
  is: "0x0000000000000000000000000000000000000000000000000000000000010000"
  says: the game's flags at the block, funded and not yet claimed
  for:
  - evidence-3
  - notes
- id: no1271
  bytecode: "0xca90b5c5d7d766c9d593f673a6863e5583417d19"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: play
  tx: "0xfa3bea1bea2a5edc1897fc1d2d65773d7781aeb71ab40776bb0baf65a2c43638"
  to: "0xca90b5c5d7d766c9d593f673a6863e5583417d19"
  ok: true
  says: a player, not the server key, sent a signed call
  for:
  - what
- id: real-call
  call: "0xca90b5c5d7d766c9d593f673a6863e5583417d19"
  data: '0x0b337e5500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004100174ec3444785ede0783cdca90b3294f68b5d93a3c2e54a60e12c2a24e66aad550a687973672e5a0dcde562dccfb6a93edcbe2f797e1b0783fcc85c47aaf0041b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xd9470a1b286348c41a0e658e2a9d45984caf83ad'
  at: 25905606
  is: '0x'
  says: the real signed call passes in the block before it was sent
  for:
  - what
- id: changed-signature
  call: "0xca90b5c5d7d766c9d593f673a6863e5583417d19"
  data: '0x0b337e5500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004100171ec3444785ede0783cdca90b3294f68b5d93a3c2e54a60e12c2a24e66aad550a687973672e5a0dcde562dccfb6a93edcbe2f797e1b0783fcc85c47aaf0041b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xd9470a1b286348c41a0e658e2a9d45984caf83ad'
  at: 25905606
  reverts_with: '0x2e1018c0'
  says: the same call with one digit of the signature changed is refused
  for:
  - what
  - evidence-1
  - justification
- id: admin-withdraw
  call: "0xca90b5c5d7d766c9d593f673a6863e5583417d19"
  data: '0xc5772bf2'
  from: '0x3d5ca9afb232493fc1e97daf4328857062b0133e'
  is: '0x'
  says: the admin's withdrawal takes no signature and passes from the admin at the block
  for:
  - justification
  - what
  - notes
- id: withdraw-refused
  call: "0xca90b5c5d7d766c9d593f673a6863e5583417d19"
  data: '0xc5772bf2'
  from: '0xd9470a1b286348c41a0e658e2a9d45984caf83ad'
  reverts_with: '0x618bbdd5'
  says: the same call from a player is refused
  for:
  - justification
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
  who: "skylenet:T-01a2a021-e907-7568-ab1b-066251840959, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The server key is a constant and no admin function changes it. A claim signed by another key is refused, and only this call pays a player, who sends it and can't make the key vouch."
  claims: "ca467f7a0532a18587189c3e1bfc88d00eb3fa41549d9218973c239dda0ad347"
- who: "siriusthemaster:reader-5393, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at the card block; per the owner's census session ruling of 2026-12-26 on #5393, the admin takes its own pot back without the key, so INFORMATIONAL with impact liveness (R4)."
  claims: "ccebac5d6829664ff92e2c88b7b0f1a5432dd8c37576c5c07d83fd046690412f"
related: []
---

## What happens

This single-pot USDC game lets a player claim its prize only with a message signed by one server key, written into its code. If that key's account takes real code, the signed call fails: players send it and cannot make the key vouch. The admin funds the pot and can take it back.

## Evidence

- [The signed function](https://etherscan.io/address/0xca90b5c5d7d766c9d593f673a6863e5583417d19#code) compares the recovered signer with a constant server key; there is no setter and no proxy.
- The [server key](https://etherscan.io/address/0x63c64ac987b937a3143777596da5a1003dff7b56) has no code and has never sent a transaction.
- The [game](https://etherscan.io/address/0xca90b5c5d7d766c9d593f673a6863e5583417d19) holds 3.813528 USDC, funded and not yet claimed at the block.

## Reviewer notes

### Mechanism

The signed function (0x0b337e55) checks the game's flags in slot 6 (funded, not paused by the admin, not yet claimed) and a cap, recovers the signer of a message bound to the caller and requires it to equal the server key, an immutable pushed from the code. A constant admin is compared with the caller in the owner functions; in this family's decompile they fund the pot by transferFrom, withdraw it to the admin or pause it, and none takes an address, so none replaces the key. Players send the call and lose their prize when the key does not vouch; they cannot make it vouch: third-party. The pot is the operator's money (the lead's ruling on #4674).

### Checks

- eth_getCode at block 26,680,000: 11,033 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0xca90b5c5d7d766c9d593f673a6863e5583417d19: not verified
- value at block 26,680,000: 0.00 ETH + 1 priced token = $4

- The server key is compared right after the recovery (the bytecode check); the admin is a constant compared with the caller.
- Ruled out: ERC-1271 (no 1626ba7e); a setter (no admin function takes an address).
- Run at the block with a test key in place of the server key: the call passes for a new player although the last session's deadline has passed, and asks USDC to send that player the signed amount, up to 1,562,964 units in one call. With the server key in place the test signature is refused.
- The signed call with an amount of 0 starts a five-minute session; with an amount above 0 it pays that amount and marks the prize taken. No other function pays a player.
- The admin can take the pot back, pause and refill by direct calls; none of them changes the server key. Run at the block, its withdrawal (0xc5772bf2) takes no argument and moves all 3,813,528 USDC units to the admin; from a player it is refused.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the bytecode and the state at the block; filed on the lead's ruling there that a player's prize gated by the fixed server key is third-party, whose money it is aside.
- 2026-12-23: confirmed for task #4723. The open questions are answered by runs at the block: an old session does not block a new player, and the call pays the signed amount to its sender.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others lose funds, with no update path.
- 2026-12-26: CRITICAL to INFORMATIONAL, impact funds-loss to liveness: R4's "the affected function dies but nothing is locked", since the admin takes its own pot back without the key (the owner's census session, 2026-12-26).
