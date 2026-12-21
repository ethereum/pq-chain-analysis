---
id: contract-00f2b67b-sender-gas-limits
format: 2
title: Engine batches sent with gas limits estimated before EIP-8151 run out of gas
status: candidate
severity: LOW
justification: Batches with tight limits estimated before activation run out of gas; a new estimate carries the
  cost.
category: breaks-at-activation
pattern: PQ-18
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
action: Have engine key 0x32552b430ad057cfb36e3aa0400e703fca747d87 re-estimate each batch after EIP-8151 activates;
  no figure without a replay.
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
  - notes
- id: engine-wl
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 5b600061288a836000610b7956
  says: the engine routine returns false unless the engine argument holds the type-0 whitelist flag
  for:
  - notes
- id: engine-eq
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 6129568285613a25565b6001600160a01b031614
  says: the engine routine then compares the recovered address with the engine argument
  for:
  - evidence-1
  - what
- id: rec-gas
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 915160019260a0808401939192601f1981019281900390910190855afa
  says: the recovery is a STATICCALL to address 1 given all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: wl-engine
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e000000000000000000000000032552b430ad057cfb36e3aa0400e703fca747d870000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x32552b43...7d87 holds the engine (type 0) whitelist flag
  for:
  - action
  - what
- id: code-engine
  code: '0x32552b430ad057cfb36e3aa0400e703fca747d87'
  is: empty
  says: the engine key has no code at the block
  for:
  - action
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
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  is: '163227242380000000000'
  says: this address holds 163.22724238 ETH
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  is: '98522747238'
  says: this address holds 98,522.747238 USDC
  for:
  - notes
- id: deposit-user
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 46756e6374696f6e206d7573742062652063616c6c65642062792075736572206465706f736974696e672066756e6473
  says: deposits must be sent by the depositing user
  for:
  - whose
- id: exit-start
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x5b3a48bb0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a plain address can start a withdrawal for itself with no signature
  for:
  - whose
- id: exit-finish
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x929a0be600000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Not enough blocks have passed since withdrawal initiation
  says: the payout waits for blocks after the start, and asks for no signature
  for:
  - whose
- id: batch-user
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 610d378a868361299056
  says: each batch record is checked against its user's signature (routine 0x2990)
  for:
  - evidence-1
  - what
- id: user-rec
  bytecode: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  has: 6001600160a01b038b169260019260a080820193601f1981019281900390910190855afa
  says: the user check is a STATICCALL to address 1 given all remaining gas
  for:
  - evidence-1
  - what
- id: tx-batch2
  tx: '0xa4119dba3bd00c3b630c3ca4d7c8ee56e80b872c9b8621d13fcb8da849d369c3'
  to: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  ok: true
  says: a second real batch sent to this address succeeded
  for:
  - notes
- id: tx-batch3
  tx: '0x71b6cc0d4f1100ab60cfdff87c83046d56547ff515beabdb57d4c3acf109bc00'
  to: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  ok: true
  says: a third real batch sent to this address succeeded
  for:
  - notes
- id: tx-user
  tx: '0x4b331cfbfa804f6a60563678343c5782d950521d08fd041c90130ec264c450b0'
  to: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  ok: true
  says: a user's signed withdrawal start sent to this address succeeded
  for:
  - notes
- id: r-today
  replay: '0x16bc085d435fefd4634f33a7262285295d69dc81e2c0e60fe81a5e21a96621a9'
  run: today
  ok: true
  says: replayed today the batch reproduces its receipt (84,739 gas)
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x16bc085d435fefd4634f33a7262285295d69dc81e2c0e60fe81a5e21a96621a9'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 85,658 limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wl-3255
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e000000000000000000000000032552b430ad057cfb36e3aa0400e703fca747d870000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x32552b43 holds the type-0 engine flag
  for:
  - what
- id: wl-c64b
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e0000000000000000000000000c64bc0fc0a24de08b17cc697c7405bb13e35e66d0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xc64bc0fc also holds the type-0 engine flag
  for:
  - what
- id: wl-cd5b
  call: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  data: '0x1d8794e0000000000000000000000000cd5bacac0e86f529b2aa44b446aa7ea85a1fc30b0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xcd5bacac also holds the type-0 engine flag
  for:
  - what
- id: nonce-3255
  nonce: '0x32552b430ad057cfb36e3aa0400e703fca747d87'
  is: 63
  says: the tight-limit engine key has sent 63 transactions in all
  for:
  - what
- id: nonce-c64b
  nonce: '0xc64bc0fc0a24de08b17cc697c7405bb13e35e66d'
  min: 11114
  says: engine key 0xc64bc0fc has sent over 11,000 transactions
  for:
  - what
- id: nonce-cd5b
  nonce: '0xcd5bacac0e86f529b2aa44b446aa7ea85a1fc30b'
  min: 11953
  says: engine key 0xcd5bacac has sent over 11,900 transactions
  for:
  - what
- id: tx-c64b
  tx: '0x06175631607e581152b834159cb6cf4a2e2809dc516f2b01089f78f1f7cb395d'
  to: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  ok: true
  says: a batch sent by 0xc64bc0fc with a 200,000 limit (70,827 used) succeeded
  for:
  - what
- id: tx-cd5b
  tx: '0xeaac3f40ca00da8c71263778975c9720908852c0fab89491b9bd6f1b84e85bd9'
  to: '0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'
  ok: true
  says: a batch sent by 0xcd5bacac with a 200,000 limit (89,833 used) succeeded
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
- who: r-00f2b67b-gas, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 / action / how bad: three keys hold the type-0 engine flag at the block, not one. 0xc64bc0fc…
    (nonce 11,114) and 0xcd5bacac… (nonce 11,953) send nearly all batches (about 880 batch events in 90 days, 646
    of them in blocks 26,241,000-26,242,999), each with a fixed 200,000 gas limit against 70-106k used. Those batches
    do not run out under EIP-8151. Only 0x32552b43 (nonce 63) sends with about a 1% margin. The card should say:
    ''One of three matching-engine keys (0x32552b43…) sends batches wit (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified exchange contract (bytecode evidence, candidate; users'' deposits ~$431k). Batches recover
    the engine''s and each user''s signature with ecrecover given all gas. LOW PQ-18, impact liveness: replay of
    batch 0x16bc...a9 (sent by engine key 0x3255...7d87, limit 85,658, used 84,739) runs out of gas under EIP-8151
    at its limit. Refuter disagreed on breadth; the reader corrected: of the 11 whitelisted engine keys, 0xc64b...
    and 0xcd5b... send nearly all batches with a fixed 200,000 limit that leaves room, and only 0x3255... sends
    ~1% above use, estimating each batch, so only its batches estimated before activation fail; what-1, what-2,
    action (addressed to 0x3255...) and ruled_out now say so, with the refuter''s checks. No more-gas replay exists,
    so no figure. Resubmitted ACCEPTED.'
related: []
---

## What happens

Whitelisted engine keys send batches here; each recovers the engine's and each user's signature with ecrecover given all gas. Under EIP-8151 a batch from key 0x3255…7d87, sent 1% above its use, runs out of gas; the main senders' 200,000 limits leave room.

## Evidence

- [Runtime code](https://etherscan.io/address/0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237#code) recovers the engine's and each user's signature with ecrecover given all remaining gas.
- [A real batch](https://etherscan.io/tx/0x16bc085d435fefd4634f33a7262285295d69dc81e2c0e60fe81a5e21a96621a9) fails replayed under EIP-8151 at its sender's gas limit.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. Batch 0x2091d079 (pc 0xc9f) checks the engine signature (0x287d: engine whitelisted, ecrecover via 0x3a25 must equal it), then each 99-byte record's user signature (0x2990/0x2a3a); both recoveries are STATICCALLs to address 1 given all gas (GAS at 0x2a9d and 0x3a8e), and the batch calls no other contract. Engine 0x32552b430ad057cfb36e3aa0400e703fca747d87 (whitelisted, no code, has nonce 63) sent the three batches in blocks 26,410,434-26,410,466, each with one record (two recoveries): 0x16bc...a9 limit 85,658, used 84,739 (919 spare); 0xa411...c3 88,988/88,056 (932); 0x71b6...00 97,288/96,323 (965). Replay of 0x16bc (dossier): today reproduces the receipt; under EIP-8151 it runs out of gas at 85,658. The dossier has no run with more gas, so passing with more gas rests on the code forwarding all gas. The limits sit about 1% above the gas each batch used, so the engine estimates per batch; only batches estimated before activation and mined after fail.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A gas amount fixed in the code: both recoveries forward all remaining gas (GAS before STATICCALL).
- Ruled out: A bundled step checking the same signer: 0x16bc...a9 calls only 0x2091d079 on this address, which calls no other contract; its receipt logs only from this address.
- Ruled out: Batches 0xa411...c3 and 0x71b6...00 have the same tight margins but no replay in the dossier; not cited.
- Ruled out: User transaction 0x4b331cfb...b0 (the old card's, a signed withdrawal start, limit 94,916, used 89,146) has no replay in the dossier; not cited.
- Ruled out: A lasting stop: the engine's limits track the gas each batch used, so estimates made after activation include the new price.
- Ruled out: The engine key's migration notice is the separate rotate-signer-before-migrating card for this address, not folded here.
- Ruled out: breadth (refuter, reader's correction): of the whitelisted engine keys, 0xc64b... and 0xcd5b... send nearly all batches with a fixed 200,000 limit (70,827-106,250 used); only 0x3255...7d87 sends ~1% above use, estimating each batch, so only its batches estimated before activation fail.

### Questions

- Replay 0x16bc085d435fefd4634f33a7262285295d69dc81e2c0e60fe81a5e21a96621a9 with run eip8151_more_gas: the dossier has only today and eip8151, so the gas this batch needs under EIP-8151 is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
