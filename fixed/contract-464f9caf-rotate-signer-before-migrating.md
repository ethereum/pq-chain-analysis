---
id: contract-464f9caf-rotate-signer-before-migrating
format: 2
title: Prize ticket signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Tickets stop paying only if the signer moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  code: bytecode
  code_url: https://etherscan.io/address/0x464f9caf42f5ab295c46f74bf6666b7381c8a60b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7245273488c0be09755b24ada3450e79420ddbdb'
value:
  usd: 342
  whose: operator
  basis: held
activity:
  txs_90d: 238
impact: liveness
action: Call setSigner with a new key before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  has: 60015afa15610782
  says: the code calls the ecrecover precompile (address 1) with all remaining gas and reverts if the call fails
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  has: 6004546001600160a01b0390811691160361250657
  says: the recovered address is compared with the address in storage slot 4 and the ticket is refused when they
    differ
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  fn: signer()(address)
  is: '0xf6c03082a485f52093abc297fc59c63e0adaefdc'
  says: the stored signer is one key
  for:
  - what
- id: signer-code
  code: '0xf6c03082a485f52093abc297fc59c63e0adaefdc'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: no-1271
  bytecode: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  has: 1626ba7e
  absent: true
  says: the contract never asks a signer through ERC-1271
  for:
  - what
- id: setter
  bytecode: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  has: 6001600160601b0360a01b6004541617600455
  says: setSigner writes the new signer into storage slot 4
  for:
  - action
  - justification
- id: owner-can-set
  call: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  fn: setSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x7245273488c0be09755b24ada3450e79420ddbdb'
  is: ''
  says: the owner can call setSigner at the block
  for:
  - action
  - justification
- id: owner
  call: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  fn: owner()(address)
  is: '0x7245273488c0be09755b24ada3450e79420ddbdb'
  says: the owner at the block
  for:
  - action
- id: owner-live
  nonce: '0x7245273488c0be09755b24ada3450e79420ddbdb'
  min: 119
  says: the owner is an account that has sent transactions
  for:
  - action
- id: withdraw-owner
  call: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  fn: withdraw(address,uint256)()
  args:
  - '0x7245273488c0be09755b24ada3450e79420ddbdb'
  - 1000
  from: '0x7245273488c0be09755b24ada3450e79420ddbdb'
  is: ''
  says: the owner can withdraw the contract's ETH
  for:
  - whose
- id: withdraw-other
  call: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  fn: withdraw(address,uint256)()
  args:
  - '0x7245273488c0be09755b24ada3450e79420ddbdb'
  - 1000
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: no one else can withdraw it
  for:
  - whose
- id: maxprize
  call: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  fn: maxPrize()(uint256)
  is: '1000000000000000'
  says: a prize is at most 0.001 ETH
  for:
  - what
- id: unpaused
  call: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: claim-tx
  tx: '0x1f8b2f388b227f680ef2447f8b0e1054740b3945430ed7b0ea269b795c5b1f2d'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: a real batch of prize claims through the router succeeded at block 26,421,427
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-464f9caf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified prize-ticket game: a ticket pays only if its ECDSA signature recovers the signer in
    slot 4, which the live owner replaces with setSigner. PQ-17, INFORMATIONAL (re-rated from LOW), candidate on
    bytecode. A failing EIP-8151 replay comes from the sender''s tight gas limit on the router, a separate issue.
    Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode recovers via 0x01 and compares with slot 4 (signer, no code); owner-only setSigner callable by live owner; claim tx 0x1f8b2f38 succeeded and the contract emitted its claim event."
  claims: "041c4ebca4704c0545992d574859dca9794e1c81156fa0bb479a7b66470b4978"
related: []
---

## What happens

This game contract pays small ETH prizes on tickets and is in use. It accepts a ticket only if its ECDSA signature recovers the one signer key kept in storage. If that signer's account takes real code, no ticket is accepted; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x464f9caf42f5ab295c46f74bf6666b7381c8a60b#code) recovers the ticket signature and requires it to match the stored signer.
- A [prize claim](https://etherscan.io/tx/0x1f8b2f388b227f680ef2447f8b0e1054740b3945430ed7b0ea269b795c5b1f2d) from a player went through the game's router and succeeded.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. The ticket path (entered by the router, slot 7, or by the ticket's own player) hashes the ticket, splits the 65-byte signature and calls the ecrecover precompile with all remaining gas (OpenZeppelin tryRecover: a zero result reverts). At 0x2283 it loads slot 4 (signer(), 0xf6c0...efdc) and reverts unless the recovered address equals it. It then marks the ticket paid, adds to the day's spent amount against the daily cap (slot 9, 150 USD), emits the claim event and sends the ETH prize (maxPrize 0.001 ETH). setSigner (0x6c19e783) is owner-only (slot 0, OwnableUnauthorizedAccount otherwise), rejects zero and writes slot 4, emitting SignerSet. The owner 0x7245...dbdb is an EOA with 119 transactions. The signer account has no code and has never sent a transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the code, and the only test after the recovery is the comparison with slot 4.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all gas (PUSH1 0x01 GAS STATICCALL).
- Ruled out: a closed path: paused() is false at the block, leftToday() is above zero, and the router sent claims until block 26,438,906.
- Ruled out: a separate rated issue: the replay of 0x09d457fefc2a259ea47f2c0fbaa9e105c879de6342fea7731b484e7ae8ead2d1 reverts under EIP-8151 alone because its sender's gas limit (58,965) is tight; that transaction calls the router 0xc67de4cbe5e470a0a94a94da3810ccb692148651, so a sender-gas-limits card belongs to the router, not here.
- Ruled out: the replay of 0x1f8b2f38... with code at the signer: it does not revert but loses its effect; it is not cited because the router transaction bundles other steps.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
