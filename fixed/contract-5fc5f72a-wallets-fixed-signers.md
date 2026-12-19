---
id: contract-5fc5f72a-wallets-fixed-signers
format: 2
title: Two-of-two fixed-owner wallet locks once one owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; before that, both owners can sign the dust
  out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5fc5f72abf73abd13c125b7fb233af2555c48b14'
  code: decompiled
  code_url: code/0xef15435eebe47dcd943061ebb421b13489318b982050136e3a3e1b8e1ad29165.sol
  copies: 2
  family: 86bc396922158825b5ed6d03060b70bc
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before either owner moves its account to real code, have both owners sign a transfer of the held USDT to
  an account whose key can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x5fc5f72abf73abd13c125b7fb233af2555c48b14'
  has: 806301173672146100de5780631398a5f61461021457806385b2566a1461023f578063a0e67e2b14610355578063c26e69ca146103c1578063c6a2a9f1146104f7578063d74f8edd14610522578063da1a35d51461054d
  says: the dispatcher's selectors never include an owners or required setter
  for:
  - what
- id: ecrec
  bytecode: '0x5fc5f72abf73abd13c125b7fb233af2555c48b14'
  has: 6020810390808403906000865af11580156112a0573d
  says: a signature is recovered by a call to the precompile forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: validate
  bytecode: '0x5fc5f72abf73abd13c125b7fb233af2555c48b14'
  has: 600080858481518110151561142957fe5b9060200190602002015173ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff161515
  says: each recovered address must be flagged as a stored owner, and a later loop rejects any two recovered addresses
    that are equal
  for:
  - evidence-1
  - justification
  - what
- id: nowrite
  bytecode: '0x5fc5f72abf73abd13c125b7fb233af2555c48b14'
  has: '6001600354016003819055'
  says: every storage write in the runtime increments the same nonce slot (3); none writes the owners or required
    count
  for:
  - justification
  - what
- id: no1271a
  bytecode: '0x5fc5f72abf73abd13c125b7fb233af2555c48b14'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - justification
- id: no1271b
  bytecode: '0x5fc5f72abf73abd13c125b7fb233af2555c48b14'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - justification
- id: owners
  call: '0x5fc5f72abf73abd13c125b7fb233af2555c48b14'
  fn: getOwners()(address[])
  is:
  - '0x68c14b6839a9487d656d4af8a19b2c11c743ce62'
  - '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da'
  says: the wallet has exactly two owners
  for:
  - action
  - evidence-1
  - justification
  - what
- id: required
  call: '0x5fc5f72abf73abd13c125b7fb233af2555c48b14'
  fn: getRequired()(uint256)
  is: 2
  says: both owners must sign
  for:
  - action
  - evidence-1
  - justification
  - what
- id: spendnonce
  call: '0x5fc5f72abf73abd13c125b7fb233af2555c48b14'
  data: '0xc6a2a9f1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the spend nonce is 0: no spend from this wallet has ever gone through'
  for:
  - what
- id: c0
  code: '0x68c14b6839a9487d656d4af8a19b2c11c743ce62'
  is: empty
  says: owner 0 has no code
  for:
  - justification
  - what
- id: c1
  code: '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da'
  is: empty
  says: owner 1 has no code
  for:
  - justification
  - what
- id: n0
  nonce: '0x68c14b6839a9487d656d4af8a19b2c11c743ce62'
  is: 0
  says: owner 0 has never sent a transaction
  for:
  - what
- id: n1
  nonce: '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da'
  is: 0
  says: owner 1 has never sent a transaction
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fc5f72abf73abd13c125b7fb233af2555c48b14'
  is: 10000
  says: the wallet holds 0.01 USDT
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-5fc5f72a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the wallet''s acts are spend (ETH), spendERC20 and compoundAction, all 2-of-2; say ''runs
    spends and Compound actions'', not only mint/redeem; what-2: both owners'' keys signed the failed spendERC20
    tx 0x22ec0a19… (block 10,425,931); say ''neither owner has sent a transaction; both signed one spend in 2020,
    which failed'' (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Ownbit-style wallet (0.01 USDT): spend, spendERC20 and mint/redeem actions need both
    fixed owners'' ECDSA signatures; the only storage write is the nonce; no ERC-1271. Locks once either owner takes
    real code. Re-rated HIGH to INFORMATIONAL, PQ-17. The refuter objected that what-1 left out spend and spendERC20
    and that the owners did sign once (a failed transaction); the reader corrected both sentences and the card passed.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet spends ETH or tokens, or runs mint/redeem actions, only when both its two fixed owners sign with ECDSA; nothing changes them. An owner whose account takes real code can no longer sign; a 7702 delegation still works. Neither owner has sent a transaction, and no spend has gone through.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x5fc5f72abf73abd13c125b7fb233af2555c48b14#code) recovers each signature with ecrecover and checks the recovered addresses against the two stored owners.

## Reviewer notes

### Mechanism

Unverified older Ownbit-style code (Compound action variant), read from the disassembly; heimdall's decompile shows compoundAction gated on the same owner check. compoundAction (selector 0xc26e69ca) builds the ERC-191 hash of the action, recovers each signature with a CALL to the precompile forwarding all remaining gas, then jumps into a shared validator (offset 0x13ee) that requires every recovered address to appear in the stored owners array and all recovered addresses to be pairwise distinct, reverting otherwise; getOwners() returns exactly two addresses and getRequired() returns 2, so both must sign. Every one of the contract's 8 SSTORE sites writes only the nonce slot after a successful check; none writes the owners or the required count, and there is no delegatecall.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace the owners or the required count: all 8 SSTORE sites in the runtime write the same nonce slot; no delegatecall.
- Ruled out: owners already with code: both owners are empty accounts (EOAs) at the block.
- Ruled out: a fixed gas amount: the recovery is a CALL to the precompile forwarding all remaining gas.
- Ruled out: a successful spend as evidence: the only recovery calls on record (block 10,425,931) belong to a transaction that reverted; the spend nonce is still 0, so no spend from this wallet has ever gone through.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
