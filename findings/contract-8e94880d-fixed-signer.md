---
id: contract-8e94880d-fixed-signer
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
  address: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5#code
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
  bytecode: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  has: 6339f584cd
  says: the dispatcher has the player's signed function 0x39f584cd
  for:
  - what
- id: signer-in-code
  bytecode: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  has: 612ba1565b6001600160a01b037f000000000000000000000000406100cf2bbf8dda19487adf67fb653edb28f4ec81169116036110fc57
  says: the recovered address is compared with a server key written into the runtime code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: signer-code
  code: "0x406100cf2bbf8dda19487adf67fb653edb28f4ec"
  is: empty
  says: the server key's account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: "0x406100cf2bbf8dda19487adf67fb653edb28f4ec"
  is: 0
  says: the server key has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: admin
  bytecode: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  has: 0f5a5994774544504d2dba88870a20d8cd37d21d6001600160a01b03163303610e1757
  says: a constant admin is checked against the caller in the funding and withdrawal functions
  for:
  - whose
  - notes
- id: pot
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  is: "3618363"
  says: the game holds this much USDC
  for:
  - evidence-3
  - whose
- id: flags
  storage: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  slot: "0x6"
  is: "0x0000000000000000000000000000000000000000000000000001000000000001"
  says: the game's flags at the block, funded and not yet claimed
  for:
  - evidence-3
  - notes
- id: no1271
  bytecode: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: play
  tx: "0xc1120ab91fa1661c136220beffe3a9fd5c71d1f4cf72b9db81d72c7a35cdfde2"
  to: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  ok: true
  says: a player, not the server key, sent a signed call
  for:
  - what
- id: real-call
  call: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  data: '0x39f584cd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000415407a5d799920a07698bcbbf76fc2d2348a07c03946574a4e4105ee907d7a90d0cfbab17dfcaadd8a43c0e779e58cce6441ebea55ed0391e8e24778b68bf74271b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xeb9946ae4fb4bab5a38c276e875dfc1fedfbf546'
  at: 25850640
  is: '0x'
  says: the real signed call passes in the block before it was sent
  for:
  - what
- id: changed-signature
  call: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  data: '0x39f584cd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041540715d799920a07698bcbbf76fc2d2348a07c03946574a4e4105ee907d7a90d0cfbab17dfcaadd8a43c0e779e58cce6441ebea55ed0391e8e24778b68bf74271b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xeb9946ae4fb4bab5a38c276e875dfc1fedfbf546'
  at: 25850640
  reverts_with: '0x2e1018c0'
  says: the same call with one digit of the signature changed is refused
  for:
  - what
  - evidence-1
  - justification
- id: admin-withdraw
  call: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  data: '0x5f1f1fb7'
  from: '0x0f5a5994774544504d2dba88870a20d8cd37d21d'
  is: '0x'
  says: the admin's withdrawal takes no signature and passes from the admin at the block
  for:
  - justification
  - what
  - notes
- id: withdraw-refused
  call: "0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5"
  data: '0x5f1f1fb7'
  from: '0xeb9946ae4fb4bab5a38c276e875dfc1fedfbf546'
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
  note: "tools/verify_card.py, another model, from --prepare: The server key is a constant and no admin function changes it. Entry and prize both need its signature, which the player sends and can't make vouch."
  claims: "d3e0299190b4aeecb0b51b0141b9014e24c0d9fbb0b520032082f1471f02929a"
- who: "siriusthemaster:reader-5393, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at the card block; per the owner's census session ruling of 2026-12-26 on #5393, the admin takes its own pot back without the key, so INFORMATIONAL with impact liveness (R4)."
  claims: "35b9e82cd5b8fbe51499b069166f746a3d3f5e099992017ca020982af4589d65"
related: []
---

## What happens

This single-pot USDC game lets a player enter a round for its prize only with a message signed by one server key, written into its code. If that key's account takes real code, the signed call fails: players send it and cannot make the key vouch. The admin funds the pot and can take it back.

## Evidence

- [The signed function](https://etherscan.io/address/0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5#code) compares the recovered signer with a constant server key; there is no setter and no proxy.
- The [server key](https://etherscan.io/address/0x406100cf2bbf8dda19487adf67fb653edb28f4ec) has no code and has never sent a transaction.
- The [game](https://etherscan.io/address/0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5) holds 3.618363 USDC, funded and not yet claimed at the block.

## Reviewer notes

### Mechanism

The signed function (0x39f584cd) checks the game's flags in slot 6 (funded, not paused by the admin, not yet claimed) and a cap, recovers the signer of a message bound to the caller and requires it to equal the server key, an immutable pushed from the code. A constant admin is compared with the caller in the owner functions; in this family's decompile they fund the pot by transferFrom, withdraw it to the admin or pause it, and none takes an address, so none replaces the key. Players send the call and lose their prize when the key does not vouch; they cannot make it vouch: third-party. The pot is the operator's money (the lead's ruling on #4674).

### Checks

- eth_getCode at block 26,680,000: 13,758 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x8e94880dfab2883d8ccd09b18e4a368c3e2351c5: not verified
- value at block 26,680,000: 0.00 ETH + 1 priced token = $4

- The server key is compared right after the recovery (the bytecode check); the admin is a constant compared with the caller.
- Ruled out: ERC-1271 (no 1626ba7e); a setter (no admin function takes an address).
- Run at the block with a test key in place of the server key: the call passes for a new player although the last session's deadline has passed, and asks USDC to send that player the signed amount, up to 367,698 units in one call. With the server key in place the test signature is refused.
- The signed call starts a session for its sender and pays the signed amount. 0xdd87d51f then pays the rest of the pot, and only to the session player, with a zero-knowledge proof; so without the signature a player gets neither.
- The admin can take the pot back, pause and refill by direct calls; none of them changes the server key. Run at the block, its withdrawal (0x5f1f1fb7) takes no argument and moves all 3,618,363 USDC units to the admin; from a player it is refused.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the bytecode and the state at the block; filed on the lead's ruling there that a player's prize gated by the fixed server key is third-party, whose money it is aside.
- 2026-12-23: confirmed for task #4723. The open questions are answered by runs at the block: an old session does not block a new player, and the call pays the signed amount to its sender.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others lose funds, with no update path.
- 2026-12-26: CRITICAL to INFORMATIONAL, impact funds-loss to liveness: R4's "the affected function dies but nothing is locked", since the admin takes its own pot back without the key (the owner's census session, 2026-12-26).
