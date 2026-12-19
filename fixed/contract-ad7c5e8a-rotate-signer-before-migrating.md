---
id: contract-ad7c5e8a-rotate-signer-before-migrating
format: 2
title: Deposit authorizer key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Deposits work until the authorizer's account moves to real code; the owner can install a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad7c5e8a554ea09c12246aca8c69f6e0c1089cd5'
  code: bytecode
  code_url: https://etherscan.io/address/0xad7c5e8a554ea09c12246aca8c69f6e0c1089cd5#code
  proxy_of: '0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x63885952c0f88ff6b3cf56944d39170107dfd20e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Install a new deposit authorizer with proposeConfiguration and executeConfiguration before this key's account
  takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f'
  has: 60015afa156133275789516001600160a01b03168015613318576006546001600160a01b03160361330957
  says: the code calls precompile 1 with all gas and reverts unless the recovered address is nonzero and equals
    slot 6
  for:
  - evidence-1
  - justification
  - what
- id: authorizer-slot
  storage: '0xad7c5e8a554ea09c12246aca8c69f6e0c1089cd5'
  slot: '0x6'
  is: '0x0d5389c43fe2f77278d836949f770b63ba65be36'
  says: slot 6 holds the deposit authorizer
  for:
  - evidence-1
  - what
- id: authorizer
  call: '0xad7c5e8a554ea09c12246aca8c69f6e0c1089cd5'
  fn: depositAuthorizer()(address)
  is: '0x0d5389c43fe2f77278d836949f770b63ba65be36'
  says: the deposit authorizer at the block
  for:
  - evidence-1
  - what
- id: authorizer-code
  code: '0x0d5389c43fe2f77278d836949f770b63ba65be36'
  is: empty
  says: the authorizer key has no code
  for:
  - notes
- id: deposit-tx
  tx: '0x229e6c50abe86c39a64ac17deffc06b852966ac181ff2f788006a349c8ce19e8'
  to: '0xad7c5e8a554ea09c12246aca8c69f6e0c1089cd5'
  ok: true
  says: a real deposit through this address succeeded
  for:
  - evidence-2
  - whose
- id: deposit-ok
  call: '0xad7c5e8a554ea09c12246aca8c69f6e0c1089cd5'
  data: '0x32ffbc223822e8fe4d3381ec488146532435337b4c684afad5fc921db4d2a76cf08d26bf0000000000000000000000009b788f9793aeef3b59e72b7dca7082135dea6bed0000000000000000000000001e195b530c80d9671f2b0e3e04e8c0f768d79d410000000000000000000000000000000000000000000000000000000005f5e1000000000000000000000000000000000000000000000000000000000005e69ec00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006ae4ea22c3ba77b1a53159e7b019d3e7c30f30b7716214421b2f30b17aed3a8536f2a63800000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000419f2fdb5f4cfdf6f837e2d05fcd45ca3b5fb04953a6f6be93331e7f9e248ead687805d99cf747574bf6a01745e74f1ad70646552b988f434c5fb51baba4d5f5931b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9b788f9793aeef3b59e72b7dca7082135dea6bed'
  at: 26307499
  is: 0x
  says: the real deposit's calldata succeeds at the block before it
  for:
  - evidence-2
  - what
- id: deposit-bad
  call: '0xad7c5e8a554ea09c12246aca8c69f6e0c1089cd5'
  data: '0x32ffbc223822e8fe4d3381ec488146532435337b4c684afad5fc921db4d2a76cf08d26bf0000000000000000000000009b788f9793aeef3b59e72b7dca7082135dea6bed0000000000000000000000001e195b530c80d9671f2b0e3e04e8c0f768d79d410000000000000000000000000000000000000000000000000000000005f5e1000000000000000000000000000000000000000000000000000000000005e69ec00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006ae4ea22c3ba77b1a53159e7b019d3e7c30f30b7716214421b2f30b17aed3a8536f2a63800000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000419f2fdb5f4cfdf6f937e2d05fcd45ca3b5fb04953a6f6be93331e7f9e248ead687805d99cf747574bf6a01745e74f1ad70646552b988f434c5fb51baba4d5f5931b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9b788f9793aeef3b59e72b7dca7082135dea6bed'
  at: 26307499
  reverts_with: '0x274cf401'
  says: the same call with one signature byte changed reverts with InvalidSignatures()
  for:
  - evidence-2
  - what
- id: mint-log
  logs: '0xad7c5e8a554ea09c12246aca8c69f6e0c1089cd5'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26307500
  to: 26307500
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000009b788f9793aeef3b59e72b7dca7082135dea6bed'
  count: 1
  says: the deposit minted receipt tokens to the depositor
  for:
  - what
  - whose
- id: no1271
  selector: '0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector
  for:
  - what
- id: no1271-legacy
  selector: '0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 selector
  for:
  - what
- id: sel-execute
  selector: '0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f'
  fn: executeConfiguration((address,address,address,uint16,uint16,bytes32),address)
  says: executeConfiguration is in the code
  for:
  - action
  - evidence-3
- id: sel-propose
  selector: '0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f'
  fn: proposeConfiguration((address,address,address,uint16,uint16,bytes32),address,bytes32)
  says: proposeConfiguration is in the code
  for:
  - action
- id: exec-owner
  bytecode: '0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f'
  has: 5b81546001600160a01b031633036113e8576001
  says: executeConfiguration reverts with NotOwner unless the caller is the owner in slot 0
  for:
  - action
  - evidence-3
  - justification
  - what
- id: exec-guard
  bytecode: '0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f'
  has: 5b63baf3f0f760e01b8352600483fd5b50600d54421061125c565b5081600c54141561125556
  says: executeConfiguration needs the pending configuration hash (slot 12) and its ready time (slot 13)
  for:
  - justification
  - what
- id: exec-write
  bytecode: '0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f'
  has: 60018060a01b03166001600160601b0360a01b60065416176006557fa6eea6c1ac99d4b58d5322b5a938d834538c0e7705d30247ae15083645174af0
  says: executeConfiguration writes the new authorizer into slot 6 and emits ConfigurationExecuted
  for:
  - action
  - evidence-3
  - justification
  - what
- id: exec-paused
  bytecode: '0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f'
  has: 60ff60025460a81c161580156113cd575b80156113c2575b6113b357
  says: executeConfiguration reverts with ConfigUnavailable unless deposits are paused (slot 2 bit 168)
  for:
  - what
- id: propose-owner
  bytecode: '0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f'
  has: 5b815460e435906001600160a01b0316330361077b57
  says: proposeConfiguration requires the caller to be the owner
  for:
  - action
- id: pause-owner
  bytecode: '0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f'
  has: 82546001600160a01b0316330361077b57
  says: setPaused requires the caller to be the owner
  for:
  - what
- id: delay
  call: '0xad7c5e8a554ea09c12246aca8c69f6e0c1089cd5'
  fn: CONFIG_DELAY()(uint256)
  is: 172800
  says: a configuration change waits two days
  for:
  - what
- id: deposits-open
  call: '0xad7c5e8a554ea09c12246aca8c69f6e0c1089cd5'
  fn: depositsPaused()(bool)
  is: false
  says: deposits are not paused at the block
  for:
  - what
- id: owner
  call: '0xad7c5e8a554ea09c12246aca8c69f6e0c1089cd5'
  fn: owner()(address)
  is: '0x63885952c0f88ff6b3cf56944d39170107dfd20e'
  says: the owner at the block
  for:
  - action
  - evidence-3
- id: owner-eoa
  code: '0x63885952c0f88ff6b3cf56944d39170107dfd20e'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x63885952c0f88ff6b3cf56944d39170107dfd20e'
  is: 54
  says: 'the owner key is live: it has sent 54 transactions'
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ad7c5e8a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified deposit proxy: deposit needs exactly one ECDSA signature recovering the deposit authorizer
    stored in slot 6 (all gas, no ERC-1271 path); the owner (no code, 54 transactions) can replace it with proposeConfiguration
    and executeConfiguration after pausing deposits and a 2-day delay, without an upgrade. Moved from signer-upgrade-only
    to rotate-signer-before-migrating, INFORMATIONAL (PQ-17), a candidate on bytecode evidence. It holds 0 USDT
    and 0 ETH; deposits open, withdrawals paused; an upgrade to 0x15c6495b is queued but not executed at the block.
    The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the bytecode recovery against the authorizer in slot 6 with a wrong signature reverting, the owner-only configuration change and its guards, the owner a live plain account. PQ-17 INFORMATIONAL fits as a migration notice; the card stays a candidate on bytecode evidence."
  claims: "b1ac9d73e3c0dbe887fa4e5b8dccc5aa05a1990424ac13d6b10aa450c0e91918"
related: []
---

## What happens

A deposit mints receipt tokens when its signature recovers to the stored deposit authorizer key; a wrong signature reverts. If that key's account takes real code, deposits stop; an EIP-7702 delegation still works. Deposits are open; the owner can set a new key after pausing them and a two-day delay.

## Evidence

- [deposit](https://etherscan.io/address/0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f#code) calls ecrecover and reverts unless the signer equals the stored deposit authorizer.
- [A real deposit](https://etherscan.io/tx/0x229e6c50abe86c39a64ac17deffc06b852966ac181ff2f788006a349c8ce19e8) passes; with one signature byte changed it reverts.
- [executeConfiguration](https://etherscan.io/address/0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f#code) lets the owner store a new deposit authorizer.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy; its implementation is unverified bytecode. deposit((bytes32,address,address,uint256,uint256,uint256,uint256,bytes32),bytes[]) builds a digest and calls precompile 1 by STATICCALL with all remaining gas (0x2fbe); it reverts if the result is zero or differs from slot 6 (0x2fd8), which depositAuthorizer() returns. A replay of a real deposit at the block before it succeeds, and the same call with one signature byte changed reverts with InvalidSignatures(). Slot 6 is written by initialize and by executeConfiguration (0x11d7): the caller must be the owner (slot 0, else NotOwner), deposits must be paused (slot 2 bit 168), the configuration hash must match the pending one (slot 12) and its ready time (slot 13) must have passed; it then writes the configuration to slots 8-11 and the new authorizer (calldata 0xc4) to slot 6 and emits ConfigurationExecuted. proposeConfiguration (owner only, 0x39c3) queues it with CONFIG_DELAY of 172,800 seconds; setPaused (owner only, 0x1c61) sets the deposit pause bit. The owner is an account without code that has sent 54 transactions; the authorizer is an account without code that has sent none.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authorizer with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the implementation, and the recovered address is compared with slot 6 directly.
- Ruled out: the earlier note's root issue (a key only an upgrade can replace): executeConfiguration writes the authorizer to slot 6 under the owner's control, so the key can be rotated without an upgrade.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards all remaining gas (GAS before STATICCALL at 0x2fc0); the real deposit used 395,723 of a 412,061 limit, a margin above the 3,100 more one recovery may cost (no replay of it is listed).
- Ruled out: the key already on code: the authorizer has no code and nonce 0 at the block; deposits are not paused (depositsPaused false), withdrawals are paused.
- Ruled out: an upgrade to 0x15c6495b748538fe66a00eda27b5b09e61df7395 is queued and was ready from 2026-10-25; it has not been executed at the block, and this card describes the code running at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
