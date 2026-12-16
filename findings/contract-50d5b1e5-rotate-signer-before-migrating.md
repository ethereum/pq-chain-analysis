---
id: contract-50d5b1e5-rotate-signer-before-migrating
format: 2
title: Signed payments stop if the signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: The owner installs a new signer in two steps and did in November 2026, so nothing breaks until the
  key takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  code: bytecode
  code_url: https://etherscan.io/address/0x50d5b1e5c50d68e7568badf588c4fb5cfa015314#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3f2263d8df6e1e6e2a418af0effb7e3db63db4be'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer key with proposeSigner and executeSigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: sel-signer
  selector: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  fn: signer()
  says: the code carries the signer() getter
  for:
  - evidence-3
- id: sel-propose
  selector: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  fn: proposeSigner(address)
  says: the code carries proposeSigner(address), the first rotation step
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sel-execute
  selector: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  fn: executeSigner()
  says: the code carries executeSigner(), the second rotation step
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: sel-pending
  selector: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  fn: pendingSigner()
  says: the code carries a pendingSigner() getter for a proposed key
  for:
  - notes
- id: signer-now
  call: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  fn: signer()(address)
  is: '0x8F53DDA7A5E89A358224Bb974b2c179953d97E9F'
  says: the signer stored at the block is 0x8F53DDA7A5E89A358224Bb974b2c179953d97E9F
  for:
  - action
  - what
- id: signer-code
  code: '0x8f53dda7a5e89a358224bb974b2c179953d97e9f'
  is: empty
  says: the stored signer is an account with no code at the block
  for:
  - what
- id: old-signer-slot
  storage: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  slot: 2
  at: 26321971
  is: '0x00000000337e5076fb32af17df779d693d17a12a660e9bf10000000000000000'
  says: before the rotation the signer field of slot 2 held 0x337e5076fb32af17df779d693d17a12a660e9bf1
  for:
  - notes
- id: signer-slot
  storage: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  slot: 2
  is: '0x000000008f53dda7a5e89a358224bb974b2c179953d97e9f0000000000000000'
  says: at the block the signer field of slot 2 holds 0x8f53dda7a5e89a358224bb974b2c179953d97e9f
  for:
  - evidence-1
- id: propose-tx
  tx: '0xe711050f124d29010af9abc39d1869d5eb5b9af5e51403da77483f50a41f51da'
  to: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  ok: true
  says: the owner's proposeSigner(0x8f53dda7...) call at block 26,322,016 succeeded
  for:
  - evidence-1
- id: execute-tx
  tx: '0xdb3667d0928a823145ea985bcc6b2d8c18a327c4bb013194cbf37c2e73091753'
  to: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  ok: true
  says: the owner's executeSigner() call at block 26,337,826 succeeded
  for:
  - evidence-1
  - justification
- id: order-ok
  call: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  data: '0x1bb99686000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000004fcfc3cb4037eb5637b7a03eb8ad799e152a55eb00000000000000000000000000000000000000000000000000000000000b71b000000000000000000000000000000000000000000000000000000000000124f8977fbd1ba434593f220e3544451ecdf3dc8015912bb2e41faab24de57f754a6c000000000000000000000000000000000000000000000000000000006ae7944e00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004176016cd3b4ade1a4e684a0d4730fb4405e4abe6bc6b065b851f6e9d421e30e1671ddb652947a334aca498549afa4875449dda04fcfd2c24d88c066be71d675861b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x12426b77FC96a5250f9A2d27dA3B26e826af5Dc0'
  at: 26321971
  is: '0x00000000000000000000000000000000000000000000000000000000000124f8'
  says: the payer's signed order executes at block 26,321,971 and returns the fee it pays
  for:
  - evidence-2
  - what
- id: order-rejected
  call: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  data: '0x1bb99686000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000004fcfc3cb4037eb5637b7a03eb8ad799e152a55eb00000000000000000000000000000000000000000000000000000000000b71b000000000000000000000000000000000000000000000000000000000000124f8977fbd1ba434593f220e3544451ecdf3dc8015912bb2e41faab24de57f754a6c000000000000000000000000000000000000000000000000000000006ae7944e00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004176016cd3b4ade1a4e684a0d4730fb4405e4abe6bc6b065b851f6e9d421e30e1671ddb652947a334aca498549afa4875449dda04fcfd2c24d88c066be71d675861b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x12426b77FC96a5250f9A2d27dA3B26e826af5Dc0'
  at: 26321971
  reverts_with: '0x2ce87eeb'
  override:
    '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000008f53dda7a5e89a358224bb974b2c179953d97e9f0000000000000000'
  says: the same order reverts with InvalidAuthorization (0x2ce87eeb) when only the signer in slot 2 is changed
  for:
  - evidence-2
  - what
- id: owner
  call: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  fn: owner()(address)
  is: '0x3f2263d8df6e1e6e2a418af0effb7e3db63db4be'
  says: the owner, who alone can propose and execute a signer, is 0x3f2263d8df6e1e6e2a418af0effb7e3db63db4be
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: pending
  call: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  fn: pendingSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no new signer is pending at the block
  for:
  - notes
- id: fee-transfer
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26321972
  to: 26321972
  topics:
  - '0x00000000000000000000000012426b77fc96a5250f9a2d27da3b26e826af5dc0'
  count: 2
  has: '0x0000000000000000000000008ffb387d2c152625936d57d23f5c956c2052aeae'
  says: the paid order moved the payer's USDC in two transfers, one of them to the fee address 0x8ffb387d...
  for:
  - what
- id: ecrecover-gas
  bytecode: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  has: 60015afa
  says: the recovery calls the ecrecover precompile with all gas, not a fixed amount
  for:
  - notes
- id: compare
  bytecode: '0x50d5b1e5c50d68e7568badf588c4fb5cfa015314'
  has: 905088600254891c1614
  says: the code loads storage slot 2, shifts and masks it, and compares it with the recovered address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-50d5b1e5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The contract pays an order only when ECDSA recovers the signer stored in slot 2; the owner rotates
    it with proposeSigner and executeSigner, and a real order executes at the block and reverts InvalidAuthorization
    when slot 2''s signer is changed. INFORMATIONAL, PQ-17: nothing fails unless that key''s account takes real
    code, and the owner can start the rotation first, at least two days before, since executeSigner enforces a two-day
    wait. Candidate: the code is unverified and the card rests on bytecode and an override pair; project and name
    are unknown. Refuter agreed, recovering the order''s signer itself.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: An order is paid only when the signature recovers the signer in slot 2, and the owner rotates it with proposeSigner and executeSigner; a real order reverts when slot 2 is changed. PQ-17 and INFORMATIONAL fit; the card is a candidate from unverified code."
  claims: "785412c22a3190ee9ea464abdb45a91133d269657c31c9d7e42d75ac184d1a88"
related: []
---

## What happens

It pays a signed order: the payer's token goes to the recipient and a fee address. It accepts only a signature that ECDSA recovers to the stored signer key, which the owner can replace. If that key takes real code, orders are refused until a new key is set; an EIP-7702 delegation keeps working.

## Evidence

- [The owner's executeSigner call](https://etherscan.io/tx/0xdb3667d0928a823145ea985bcc6b2d8c18a327c4bb013194cbf37c2e73091753) put 0x8F53…7E9F in the signer slot.
- [The order paid at block 26,321,972](https://etherscan.io/tx/0x12462a874e4fb396b45eca71f763cc5875c7f13e9faff15fad8e00799cbc53c3) is refused with InvalidAuthorization when the stored signer changes.
- [The contract's code](https://etherscan.io/address/0x50d5b1e5c50d68e7568badf588c4fb5cfa015314#code) carries signer(), proposeSigner and executeSigner; it is not verified.

## Reviewer notes

### Mechanism

The code is unverified and read from the bytecode at the block. Two entry points take a 65-byte signature: 0x1bb99686 (token, recipient, amount, fee, order id, deadline, signature) and 0x763aa358, which also calls the token's permit. Both hash an EIP-712 struct (typehash 0x49d09542…, the payer first) and call ecrecover with all gas; the recovered address is masked and compared with the address packed at bits 64-223 of slot 2 (opcodes at 0x2040-0x204a), reverting InvalidAuthorization (0x2ce87eeb) on a mismatch. signer() reads the same field. proposeSigner(address) is owner-only and writes slot 3 with a deadline two days ahead; executeSigner() copies slot 3 into slot 2 after that deadline. The owner is the constant 0x3f2263d8df6e1e6e2a418af0effb7e3db63db4be. At block 26,337,826 executeSigner moved the signer from 0x337e5076fb32af17df779d693d17a12a660e9bf1 to 0x8F53DDA7A5E89A358224Bb974b2c179953d97E9F, an account with no code; no rotation is pending and the contract is not paused. The deployer paid one order at block 26,321,972, the only real use of the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the check compares the raw ecrecover result with the stored address, so a contract account can never pass it; that is the fault.
- Ruled out: a fixed gas amount at the precompile: the call is PUSH1 1, GAS, STATICCALL (byte sequence 60015afa, once in the code).
- Ruled out: a closed or dormant path: the contract is not paused, no rotation is pending, and the payer's order executes at block 26,321,971.
- Ruled out: an unused address: the deployer's own order paid out at block 26,321,972, and it was called four times in the last 90 days, three of them by its owner.
- Ruled out: another copy of this code: none; the family is this address alone.
- Ruled out: a sender-gas-limit finding: the study's record holds no replay of this address, so nothing here rests on one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
