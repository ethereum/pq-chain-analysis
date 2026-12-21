---
id: contract-e9c61d6b-wallets-fixed-signers
format: 2
title: Two-of-two fixed-owner wallet locks once one owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; before that, both owners can sign the ETH
  out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9c61d6b6d504f8bf247ab0109d15abafb346204'
  code: bytecode
  code_url: https://etherscan.io/address/0xe9c61d6b6d504f8bf247ab0109d15abafb346204#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before either owner moves its account to real code, have both owners sign a spend of the ETH to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xe9c61d6b6d504f8bf247ab0109d15abafb346204'
  has: 631398a5f6146100c857806398ad68a7146100f3578063a0e67e2b14610229578063c6a2a9f114610295578063d0590bad146102c0578063d74f8edd14610329575b
  says: the dispatcher lists six functions; none sets owners
  for:
  - what
- id: spendsel
  selector: '0xe9c61d6b6d504f8bf247ab0109d15abafb346204'
  fn: spend(address,address,uint256,uint8[],bytes32[],bytes32[])
  says: spend is in the dispatcher
  for:
  - what
- id: reqc
  bytecode: '0xe9c61d6b6d504f8bf247ab0109d15abafb346204'
  has: 60018054905087511115151561062b57600080fd5b60025487511015151561063d57600080fd
  says: the signature count must be at most the owner count (slot 1) and at least the required count (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xe9c61d6b6d504f8bf247ab0109d15abafb346204'
  has: 60206040516020810390808403906000865af1158015
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: isown
  bytecode: '0xe9c61d6b6d504f8bf247ab0109d15abafb346204'
  has: 16815260200190815260200160002060009054906101000a900460ff16151561092857600080fd
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - what
  - whose
- id: distinct
  bytecode: '0xe9c61d6b6d504f8bf247ab0109d15abafb346204'
  has: 141561099c57600080fd
  says: a recovered address equal to an earlier one is rejected
  for:
  - evidence-1
  - what
- id: sstore
  bytecode: '0xe9c61d6b6d504f8bf247ab0109d15abafb346204'
  has: '6001600354016003819055'
  says: the spend increments the nonce in slot 3, the only storage write
  for:
  - what
- id: owners
  call: '0xe9c61d6b6d504f8bf247ab0109d15abafb346204'
  fn: getOwners()(address[])
  is:
  - '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  - '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  says: the wallet has two owners
  for:
  - action
  - justification
  - what
  - whose
- id: req
  call: '0xe9c61d6b6d504f8bf247ab0109d15abafb346204'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce0
  call: '0xe9c61d6b6d504f8bf247ab0109d15abafb346204'
  fn: getSpendNonce()(uint256)
  is: 0
  says: no spend has succeeded
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe9c61d6b6d504f8bf247ab0109d15abafb346204'
  is: 100000000000000
  says: the wallet holds 0.0001 ETH
  for:
  - action
  - what
- id: no1271a
  bytecode: '0xe9c61d6b6d504f8bf247ab0109d15abafb346204'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0xe9c61d6b6d504f8bf247ab0109d15abafb346204'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: c0
  code: '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c1
  code: '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  is: empty
  says: owner 2 has no code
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
- who: r-e9c61d6b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HIGH to INFORMATIONAL PQ-17: 2-of-2 fixed owners, locks if either owner migrates. Author and
    refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed 2-of-2 ECDSA owners with no way to change them: bytecode checks pass, the runtime's only SSTORE writes nonce slot 3, no CALLER/DELEGATECALL/ERC-1271; owners codeless"
  claims: "507e3309cd8dd630d21ed7c7b83fc44ee590db9df055421441b62281efa232cb"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the two fixed owners lose; an owner sends spend (open to any caller) and first calls each migrated owner's wallet so it vouches; the 2,300-gas transfer goes to the destination the owners sign, so they can name an address without code."
related: []
---

## What happens

This wallet sends ETH only on ECDSA signatures of both its owners, which no function can change. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. It holds 0.0001 ETH and has never spent; once one owner takes real code, that ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xe9c61d6b6d504f8bf247ab0109d15abafb346204#code) recovers each signature with ecrecover and requires as many distinct stored owners as getRequired, which is two.

## Reviewer notes

### Mechanism

Unverified Ownbit-style code, read from the disassembly. The dispatcher lists six functions: getRequired, spend(address,address,uint256,uint8[],bytes32[],bytes32[]) (0x98ad68a7), getOwners, getSpendNonce, generateMessageToSign and MAX_OWNER_COUNT; the fallback only emits an event for received ETH. spend requires the balance to cover the value, then checks the signatures: the v, r and s arrays must have equal length, the count must be at most the owner count (slot 1) and at least the required count (slot 2, 2 at the block). The message is keccak256 of the spend nonce, this address, the value and the first address argument, with the Ethereum Signed Message prefix. Each signature is recovered by the precompile with all remaining gas; every recovered address must be flagged in the owner mapping (slot 0) and all must differ. On success the nonce (slot 3) is incremented and the value is sent to the first address argument; the second address argument is unused. The only SSTORE in the runtime writes the nonce; there is no DELEGATECALL, CALLER, SELFDESTRUCT or CREATE, and the only CALLs are the precompile and the payout. No token transfer exists in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a direct path for an owner: the CALLER opcode is absent from the runtime code, so sending the transaction from an owner's address counts for nothing.
- Ruled out: a way to replace owners or the required count: the only SSTORE writes the nonce in slot 3; no delegatecall.
- Ruled out: owners already with code: both owners are empty accounts at the block (both have nonce 0 and are presumed live).
- Ruled out: a fixed gas amount to the precompile: the recovery call forwards all remaining gas (GAS before CALL), so nothing breaks under EIP-8151 with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
