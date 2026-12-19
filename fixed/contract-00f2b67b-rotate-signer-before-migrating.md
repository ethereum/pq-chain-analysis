---
id: contract-00f2b67b-rotate-signer-before-migrating
format: 2
title: Exchange vault's matching-engine key must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the engine key's account takes real code; the live owner can whitelist a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  code: decompiled
  code_url: code/0x33b834d06753656fa4f131e9dd0b11e49908c5a7ef45a49ac894836304220c46.sol
  copies: 2
  family: d17fa1b5532ecc5cfa75b5f16398977f
  upgradeable: 'no'
  admin: '0x23e8bbeef63328620d9029d97cc12d306713d666'
value:
  usd: 431402
  whose: users
  basis: held
activity:
  txs_90d: 911
impact: liveness
action: Whitelist a new engine key with 0x79a9ce36 and remove the old one with 0xc23c033c before the engine account
  takes real code.
evidence_level: bytecode
checks:
- id: batch-engine
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 5b610cac600084848461287d56
  says: the batch function 0x2091d079 first calls the engine-signature routine with type 0
  for:
  - evidence-1
  - what
- id: batch-revert
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 6143ca60219139
  says: a false answer reverts with the 33-byte text at 0x43ca, 'Invalid matching engine signature'
  for:
  - evidence-1
- id: engine-wl
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 5b600061288a836000610b7956
  says: the engine routine returns false unless the engine argument holds the type-0 whitelist flag
  for:
  - evidence-1
  - what
- id: engine-eq
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 6129568285613a25565b6001600160a01b031614
  says: the engine routine then compares the recovered address with the engine argument
  for:
  - evidence-1
  - justification
  - what
- id: rec-gas
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 915160019260a0808401939192601f1981019281900390910190855afa
  says: the recovery is a STATICCALL to address 1 given all remaining gas
  for:
  - notes
- id: dw-engine
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 5b61307161306a8285613a25565b6000610b7956
  says: deposits and signed withdrawals require the second signature to recover to a whitelisted engine
  for:
  - evidence-1
  - what
- id: order-engine
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 5b6000613b7c846000610b7956
  says: orders require the engine argument to be whitelisted
  for:
  - evidence-1
  - what
- id: order-eq
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 5b9050856001600160a01b0316613c658286613a25565b6001600160a01b0316148015613c955750846001600160a01b0316613c8a8285613a25565b6001600160a01b0316145b
  says: orders require both signatures to recover to the user and the engine
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: wl-engine
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e000000000000000000000000032552b430ad057cfb36e3aa0400e703fca747d870000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x32552b43...7d87 holds the engine (type 0) whitelist flag
  for:
  - evidence-2
- id: wl-zero
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the zero address, what a recovery returns for an account with real code, is not a whitelisted engine
  for:
  - what
- id: code-engine
  code: '0x32552b430ad057cfb36e3aa0400e703fca747d87'
  is: empty
  says: the engine key has no code at the block
  for:
  - evidence-2
- id: nonce-engine
  nonce: '0x32552b430ad057cfb36e3aa0400e703fca747d87'
  is: 63
  says: the engine key has nonce 63
  for:
  - notes
- id: tx-batch
  tx: '0x16bc085d435fefd4634f33a7262285295d69dc81e2c0e60fe81a5e21a96621a9'
  to: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  ok: true
  says: a real batch sent to this address succeeded
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  is: '163227242380000000000'
  says: this address holds 163.22724238 ETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  is: '98522747238'
  says: this address holds 98,522.747238 USDC
  for:
  - what
- id: deposit-user
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 46756e6374696f6e206d7573742062652063616c6c65642062792075736572206465706f736974696e672066756e6473
  says: deposits must be sent by the depositing user
  for:
  - what
  - whose
- id: exit-start
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x5b3a48bb0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a plain address can start a withdrawal for itself with no signature
  for:
  - what
  - whose
- id: exit-start-other
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x5b3a48bb0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: Address does not match sender
  says: only the user itself can start it
  for:
  - what
- id: exit-finish
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x929a0be600000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Not enough blocks have passed since withdrawal initiation
  says: the payout waits for blocks after the start, and asks for no signature
  for:
  - what
  - whose
- id: delay
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x4dbda955'
  is: '0x00000000000000000000000000000000000000000000000000000000000086a0'
  says: the withdrawal delay is 34,464 blocks
  for:
  - what
- id: slot0
  storage: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  slot: '0x0'
  is: '0x00000000000000001a86a00023e8bbeef63328620d9029d97cc12d306713d666'
  says: slot 0 holds the owner 0x23e8...d666, the 34,464-block delay and an unset lock flag
  for:
  - notes
- id: owner
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  fn: owner()(address)
  args: []
  is: '0x23e8bbeef63328620d9029d97cc12d306713d666'
  says: the owner is 0x23e8bbeef63328620d9029d97cc12d306713d666
  for:
  - action
  - what
- id: code-owner
  code: '0x23e8bbeef63328620d9029d97cc12d306713d666'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: nonce-owner
  nonce: '0x23e8bbeef63328620d9029d97cc12d306713d666'
  is: 53
  says: the owner has nonce 53, a live key
  for:
  - justification
- id: own-gate
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 5b611df7611fc556
  says: 0x79a9ce36 first calls the owner check
  for:
  - what
- id: isowner
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 5b6000546001600160a01b0316331490
  says: the owner check compares slot 0's address with the caller
  for:
  - what
- id: add-engine
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 5b611e4181600061361356
  says: 0x79a9ce36 then sets the type-0 (engine) whitelist flag for its argument
  for:
  - what
- id: set-owner
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x79a9ce360000000000000000000000001111111111111111111111111111111111111111'
  from: '0x23e8bbeef63328620d9029d97cc12d306713d666'
  is: 0x
  says: the owner can whitelist a new engine key
  for:
  - action
  - justification
  - what
- id: set-other
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x79a9ce360000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: no other address can
  for:
  - notes
- id: remove-owner
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0xc23c033c00000000000000000000000032552b430ad057cfb36e3aa0400e703fca747d87'
  from: '0x23e8bbeef63328620d9029d97cc12d306713d666'
  is: 0x
  says: the owner can remove the current engine key
  for:
  - action
- id: wl-adds
  logs: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  topic: '0x86185c63d21a208b65358328f7182bc77aafd60929c0897348857bc710eca2d2'
  from: 8382143
  to: 26438999
  count: 22
  says: 22 whitelist additions since deployment
  for:
  - what
- id: wl-rms
  logs: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  topic: '0xd09f686f0004011c426dd8e783304238db2b407d25f0cbcabd206d671dcfc6f3'
  from: 8382143
  to: 26438999
  count: 10
  says: 10 whitelist removals since deployment
  for:
  - what
- id: wl1-cfd614
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e0000000000000000000000000cfd614dab37def530b2614082f57aab0353acb380000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: engine key 0xcfd614da... is whitelisted
  for:
  - what
- id: nc-cfd614
  code: '0xcfd614dab37def530b2614082f57aab0353acb38'
  is: empty
  says: engine key 0xcfd614da... has no code
  for:
  - what
- id: wl1-c64bc0
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e0000000000000000000000000c64bc0fc0a24de08b17cc697c7405bb13e35e66d0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: engine key 0xc64bc0fc... is whitelisted
  for:
  - what
- id: nc-c64bc0
  code: '0xc64bc0fc0a24de08b17cc697c7405bb13e35e66d'
  is: empty
  says: engine key 0xc64bc0fc... has no code
  for:
  - what
- id: wl1-1b8459
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e00000000000000000000000001b8459a4af511be7a742267a83b3a73a6af5461e0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: engine key 0x1b8459a4... is whitelisted
  for:
  - what
- id: nc-1b8459
  code: '0x1b8459a4af511be7a742267a83b3a73a6af5461e'
  is: empty
  says: engine key 0x1b8459a4... has no code
  for:
  - what
- id: wl1-7fab4c
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e00000000000000000000000007fab4cb3d917719284f9e715a9c6b6fa1fba217f0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: engine key 0x7fab4cb3... is whitelisted
  for:
  - what
- id: nc-7fab4c
  code: '0x7fab4cb3d917719284f9e715a9c6b6fa1fba217f'
  is: empty
  says: engine key 0x7fab4cb3... has no code
  for:
  - what
- id: wl1-22c186
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e000000000000000000000000022c186afa06c94e55e486ff3b89bd41b12f509690000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: engine key 0x22c186af... is whitelisted
  for:
  - what
- id: nc-22c186
  code: '0x22c186afa06c94e55e486ff3b89bd41b12f50969'
  is: empty
  says: engine key 0x22c186af... has no code
  for:
  - what
- id: wl1-cd5bac
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e0000000000000000000000000cd5bacac0e86f529b2aa44b446aa7ea85a1fc30b0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: engine key 0xcd5bacac... is whitelisted
  for:
  - what
- id: nc-cd5bac
  code: '0xcd5bacac0e86f529b2aa44b446aa7ea85a1fc30b'
  is: empty
  says: engine key 0xcd5bacac... has no code
  for:
  - what
- id: wl1-2989b8
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e00000000000000000000000002989b8c71e62dd3b842d19cbaaf35958f450d4820000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: engine key 0x2989b8c7... is whitelisted
  for:
  - what
- id: nc-2989b8
  code: '0x2989b8c71e62dd3b842d19cbaaf35958f450d482'
  is: empty
  says: engine key 0x2989b8c7... has no code
  for:
  - what
- id: wl1-79d115
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e000000000000000000000000079d1158d543ecdc9e91bad53c1499d107aa6c6e40000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: engine key 0x79d1158d... is whitelisted
  for:
  - what
- id: nc-79d115
  code: '0x79d1158d543ecdc9e91bad53c1499d107aa6c6e4'
  is: empty
  says: engine key 0x79d1158d... has no code
  for:
  - what
- id: wl1-cfc856
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e0000000000000000000000000cfc856136a58d4354bd181183de2a98153ee34160000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: engine key 0xcfc85613... is whitelisted
  for:
  - what
- id: nc-cfc856
  code: '0xcfc856136a58d4354bd181183de2a98153ee3416'
  is: empty
  says: engine key 0xcfc85613... has no code
  for:
  - what
- id: wl1-621446
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e000000000000000000000000062144641c9431dde1f73dfdbb616191e4fb4b4170000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: engine key 0x62144641... is whitelisted
  for:
  - what
- id: nc-621446
  code: '0x62144641c9431dde1f73dfdbb616191e4fb4b417'
  is: empty
  says: engine key 0x62144641... has no code
  for:
  - what
- id: wl1-32552b
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e000000000000000000000000032552b430ad057cfb36e3aa0400e703fca747d870000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: engine key 0x32552b43... is whitelisted
  for:
  - what
- id: nc-32552b
  code: '0x32552b430ad057cfb36e3aa0400e703fca747d87'
  is: empty
  says: engine key 0x32552b43... has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-00f2b67b-rot, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified exchange contract (bytecode evidence, candidate; 163.23 ETH, 98,522.75 USDC and another
    token: users'' deposits). Batches, orders, deposits and signed withdrawals need an ECDSA signature recovering
    to a key with the engine flag (getter 0x1d8794e0(key, 0)); recovery output is cleared first, so a key with code
    recovers as 0, which is not whitelisted; no ERC-1271. Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice, impact
    liveness: the owner 0x23e8...d666 (EOA, nonce 53) whitelists (0x79a9ce36) and removes (0xc23c033c) engine keys.
    Users can exit without a signature after a 34,464-block delay. Reader correction: answered the author''s question
    by scanning both bytecode-derived topics from deployment: 22 additions, 10 removals; the getter returns 1 for
    11 keys, none with code; cited as logs, call and code checks (question removed). Refuter agreed with no objection.'
related: []
---

## What happens

It holds user deposits. Deposits, signed withdrawals, orders and batches need an ECDSA signature from one of 11 engine keys the owner whitelists. If a key's account takes real code its signatures fail until the owner whitelists another; none has code now. Users can exit by a delayed withdrawal.

## Evidence

- [Runtime code](https://etherscan.io/address/0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237#code) takes batches, orders, deposits and signed withdrawals only if a signature recovers to a whitelisted key.
- [A real batch](https://etherscan.io/tx/0x16bc085d435fefd4634f33a7262285295d69dc81e2c0e60fe81a5e21a96621a9) succeeded; engine key 0x32552b43…7d87 is whitelisted and has no code.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. Whitelist flags: mapping slot 2 (bit 0 engine), read by 0x1d8794e0. Batch 0x2091d079 (pc 0xc9f) calls 0x287d with type 0: false unless the engine argument is whitelisted, else ecrecover (0x3a25, STATICCALL to address 1, all gas) of the prefixed hash must equal it; false reverts 'Invalid matching engine signature'. Each 99-byte record also needs its user's signature (0x2990). Deposit 0xc0a0dce3 and signed withdrawal 0x35107cd7 require caller == user and call 0x2fdb: one signature must recover to the user, the other to a whitelisted engine. Order 0x390dcbf7 calls 0x3b6f via 0x320f: engine whitelisted, both signatures recover to user and engine. Owner-only 0x79a9ce36 (owner check 0x1fc5) sets the engine flag (0x3613, type 0); 0xc23c033c clears it. Exit without signatures: 0x5b3a48bb(user), sent by the user, records the block; 0x929a0be6(user, asset), sent by the user, pays out after the slot-0 delay, ETH by a 2,300-gas transfer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 route: the code holds neither 0x1626ba7e nor 0x20c13b0b; each engine check compares an ecrecover result.
- Ruled out: A direct path: batch and order have no caller check; deposit and signed withdrawal check the caller and still need the engine signature.
- Ruled out: A lock of user funds: 0x5b3a48bb, then 0x929a0be6 after 34,464 blocks, let a user withdraw from its own address with no signature.
- Ruled out: A dead owner: 0x23e8...d666 has no code and has nonce 53; 0x79a9ce36 succeeds from it and reverts from another address.
- Ruled out: A gas failure folded in: batch 0x16bc085d...a9 runs out of gas replayed under EIP-8151 at its sender's limit; that is this address's sender-gas-limits row.
- Ruled out: The old LOW rating: the engine holder must move its own account to real code first, so this is a migration notice.
- Ruled out: Users' own signatures (deposits, withdrawals, orders, batch records) are not this card; users keep the delayed exit.
- Ruled out: reader: the open question on whitelisted keys is answered by the reader's scan of both bytecode-derived topics from deployment (8,382,143): 22 additions and 10 removals; the getter 0x1d8794e0(key, 0) returns 1 for 11 keys at the block, none of which has code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
