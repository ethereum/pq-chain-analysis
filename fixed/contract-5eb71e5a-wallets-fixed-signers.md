---
id: contract-5eb71e5a-wallets-fixed-signers
format: 2
title: Three-of-three fixed-owner wallet locks once one owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; before that, the three owners can sign the
  funds out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5eb71e5a34ec8d41f6ef487e5a61138800b02436'
  code: bytecode
  code_url: https://etherscan.io/address/0x5eb71e5a34ec8d41f6ef487e5a61138800b02436#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before any owner moves its account to real code, have all three owners sign a transfer of the USDT to a
  wallet whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x5eb71e5a34ec8d41f6ef487e5a61138800b02436'
  has: 60806040526004361061007e575f3560e01c8063c6a2a9f11161004d578063c6a2a9f11461017b578063cc79f97b146101a5578063d74f8edd146101cf578063f23a6e61146101f95761007f565b80631398a5f6146100c3578063150b7a02146100ed5780637c99df4a14610129578063a0e67e2b146101515761007f56
  says: the dispatcher lists eight functions; none sets owners
  for:
  - what
- id: spendsel
  selector: '0x5eb71e5a34ec8d41f6ef487e5a61138800b02436'
  fn: spend(address,uint256,uint8[],bytes32[],bytes32[],bytes)
  says: spend is in the dispatcher
  for:
  - what
- id: reqc
  bytecode: '0x5eb71e5a34ec8d41f6ef487e5a61138800b02436'
  has: 60018054905085511115610530575f80fd5b6002548551101561053f575f80fd
  says: the signature count must be at most the owner count (slot 1) and at least the required count (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x5eb71e5a34ec8d41f6ef487e5a61138800b02436'
  has: 602081039080840390855afa158015
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0x5eb71e5a34ec8d41f6ef487e5a61138800b02436'
  has: ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff166107db575f915050610883
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - what
- id: distinct
  bytecode: '0x5eb71e5a34ec8d41f6ef487e5a61138800b02436'
  has: '160361085657'
  says: a recovered address equal to another one is rejected
  for:
  - evidence-1
  - what
- id: sstore
  bytecode: '0x5eb71e5a34ec8d41f6ef487e5a61138800b02436'
  has: 5b600160035461037891906110e8565b6003819055
  says: the spend increments the nonce in slot 3
  for:
  - evidence-2
  - what
- id: owners
  call: '0x5eb71e5a34ec8d41f6ef487e5a61138800b02436'
  fn: getOwners()(address[])
  is:
  - '0xa11de9d31d373175aa403ab9c7e8c3361233911c'
  - '0x8737d21256cf845bd2b8559fb9738bf2f7ce45d4'
  - '0x30d76f3e13a7031f1187594302e71e8577a138fa'
  says: the wallet has three owners
  for:
  - action
  - justification
  - what
- id: req
  call: '0x5eb71e5a34ec8d41f6ef487e5a61138800b02436'
  fn: getRequired()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0x5eb71e5a34ec8d41f6ef487e5a61138800b02436'
  fn: getSpendNonce()(uint256)
  is: 5
  says: five signed spends have gone through
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5eb71e5a34ec8d41f6ef487e5a61138800b02436'
  is: 477281
  says: the wallet holds 0.48 USDT
  for:
  - action
  - what
- id: no1271a
  bytecode: '0x5eb71e5a34ec8d41f6ef487e5a61138800b02436'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x5eb71e5a34ec8d41f6ef487e5a61138800b02436'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: c0
  code: '0xa11de9d31d373175aa403ab9c7e8c3361233911c'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c1
  code: '0x8737d21256cf845bd2b8559fb9738bf2f7ce45d4'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
- id: c2
  code: '0x30d76f3e13a7031f1187594302e71e8577a138fa'
  is: empty
  says: owner 3 has no code
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-5eb71e5a, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 3-of-3 wallet (bytecode only, same patterns as the Ownbit-style 0x01229270 card):
    the only spend needs ECDSA signatures of all three fixed owners; the only storage write is the spend counter;
    no owner setter, no delegatecall, no ERC-1271; recovery forwards all gas. Holds 0.48 USDT. Funds lock only once
    an owner moves its account to real code: a migration notice (PQ-17, INFORMATIONAL, funds-locked), re-rated from
    the study''s HIGH. Owners have no code and nonce 0, presumed live. Refuter agrees; no corrections.'
- who: "reader-11"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show 3-of-3 distinct stored owners recovered with all gas, no setter, no 1271; USDT balance read; migration notice holds"
  claims: "c89d866f5369589bda2f5a29aba5ef9a282a2acec41120a45b982aeb4343b369"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet spends only on ECDSA signatures of all three of its owners, which no function can change; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once one owner takes real code, its 0.48 USDT is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x5eb71e5a34ec8d41f6ef487e5a61138800b02436#code) recovers each signature with ecrecover and requires as many distinct stored owners as getRequired, which is three.
- [getSpendNonce](https://etherscan.io/address/0x5eb71e5a34ec8d41f6ef487e5a61138800b02436#readContract) is 5: five signed spends have gone through this wallet.

## Reviewer notes

### Mechanism

Unverified Ownbit-style code, read from the disassembly. The dispatcher lists eight functions; spend (0x7c99df4a) requires the signature count to be at most the owner count (slot 1) and at least the required count (slot 2, 3 at the block), recovers each signature with the precompile (STATICCALL forwarding all remaining gas), requires every recovered address to be flagged in the owner mapping and all recovered addresses to differ, increments the spend nonce (slot 3, the only SSTORE in the runtime), then calls the destination with the value and data. There is no DELEGATECALL, CALLCODE or SELFDESTRUCT. CALLER is read only in the deposit event of the receive path. getOwners returns three owners, getRequired 3, getSpendNonce 5. Same code idiom and byte patterns as the 0x01229270 card.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a direct path for an owner: CALLER appears once, at 0xa9, in the receive event; never in the spend checks.
- Ruled out: a way to replace owners or the required count: the only SSTORE (0x37d) writes the nonce in slot 3; no delegatecall or callcode, so a spend calling the wallet itself cannot change them either.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL at 0x632 forwards GAS, all remaining gas.
- Ruled out: owners already with code: all three owners are empty accounts at the block (each has nonce 0, never sent a transaction, so presumed live).
- Ruled out: other copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
