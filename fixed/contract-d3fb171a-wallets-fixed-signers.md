---
id: contract-d3fb171a-wallets-fixed-signers
format: 2
title: Two-of-three fixed-owner wallet locks once two owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; before that, any two of the three owners
  can sign the funds out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3fb171ae872b574576549ef6df5d17af835b923'
  code: bytecode
  code_url: https://etherscan.io/address/0xd3fb171ae872b574576549ef6df5d17af835b923#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves its account to real code, have two owners sign a spendERC20 of the USDC to a
  wallet whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xd3fb171ae872b574576549ef6df5d17af835b923'
  has: 57806385b2566a146101ba578063a0e67e2b146101e2578063a24f31e11461020c578063b7d5e56414610234578063c6a2a9f11461025c578063d74f8edd14610286576100e8565b806301173672146100ec5780631398a5f6146101145780633bc334171461013e57806348389f47146101665780636f94a7211461018e57
  says: the dispatcher lists eleven functions; none sets owners
  for:
  - what
- id: erc20sel
  selector: '0xd3fb171ae872b574576549ef6df5d17af835b923'
  fn: spendERC20(address,address,uint256,uint8[],bytes32[],bytes32[])
  says: spendERC20 is in the dispatcher
  for:
  - action
- id: reqc
  bytecode: '0xd3fb171ae872b574576549ef6df5d17af835b923'
  has: 600480549050878790501115610dce575f80fd5b7f0000000000000000000000000000000000000000000000000000000000000002878790501015610dfd575f80fd
  says: the signature count must be at most the owner count (slot 4) and at least the immutable 2
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xd3fb171ae872b574576549ef6df5d17af835b923'
  has: 602081039080840390855afa158015
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0xd3fb171ae872b574576549ef6df5d17af835b923'
  has: ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661156e575f91505061160a
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - what
- id: distinct
  bytecode: '0xd3fb171ae872b574576549ef6df5d17af835b923'
  has: 16036115e9575f9250505061160a
  says: a recovered address equal to another one is rejected
  for:
  - evidence-1
  - what
- id: nonce
  bytecode: '0xd3fb171ae872b574576549ef6df5d17af835b923'
  has: 5b60016005546103c7919061218b565b6005819055
  says: a signed call increments the nonce in slot 5
  for:
  - what
- id: nocaller
  bytecode: '0xd3fb171ae872b574576549ef6df5d17af835b923'
  has: 7f5af8184bef8e4b45eb9f6ed7734d04da38ced226495548f46e0c8ff8d7d9a52433
  says: CALLER is read for the ETH-received event
  for:
  - what
- id: owners
  call: '0xd3fb171ae872b574576549ef6df5d17af835b923'
  fn: getOwners()(address[])
  is:
  - '0x8f16042fa142d5b756304748d14d1a3593d4ae55'
  - '0x9d5dc12c5fbd62f9e2febc38309eb61614dd1df6'
  - '0x6f98ca2c5881a2cfe48642ef4378541bd5be4572'
  says: the wallet has three owners
  for:
  - action
  - justification
  - what
- id: req
  call: '0xd3fb171ae872b574576549ef6df5d17af835b923'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: snonce
  call: '0xd3fb171ae872b574576549ef6df5d17af835b923'
  fn: getSpendNonce()(uint256)
  is: 8
  says: eight signed calls have run
  for:
  - evidence-2
- id: slot4
  storage: '0xd3fb171ae872b574576549ef6df5d17af835b923'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the owner count is three
  for:
  - what
- id: slot5
  storage: '0xd3fb171ae872b574576549ef6df5d17af835b923'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: the nonce slot holds eight
  for:
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd3fb171ae872b574576549ef6df5d17af835b923'
  is: 614196
  says: the wallet holds 0.61 USDC
  for:
  - action
  - what
- id: no1271a
  bytecode: '0xd3fb171ae872b574576549ef6df5d17af835b923'
  has: 1626ba7e
  says: the code never asks an owner through ERC-1271
  absent: true
  for:
  - what
- id: no1271b
  bytecode: '0xd3fb171ae872b574576549ef6df5d17af835b923'
  has: 20c13b0b
  says: nor through the legacy ERC-1271 selector
  absent: true
  for:
  - what
- id: c0
  code: '0x8f16042fa142d5b756304748d14d1a3593d4ae55'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - evidence-2
  - justification
- id: c1
  code: '0x9d5dc12c5fbd62f9e2febc38309eb61614dd1df6'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - evidence-2
  - justification
- id: c2
  code: '0x6f98ca2c5881a2cfe48642ef4378541bd5be4572'
  is: empty
  says: owner 3 has no code
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-d3fb171a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-3 wallet (0.61 USDC): all six state-changing selectors revert on a direct owner
    call without signatures; CALLER only feeds an event; 3 owners, required 2. Locks once two owners take real code.
    Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

It spends, swaps, bridges and sets borrow details only on ECDSA signatures of two of its three owners, which nothing can change; the caller never counts. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 0.61 USDC is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xd3fb171ae872b574576549ef6df5d17af835b923#code) recovers each signature with ecrecover and requires two distinct stored owners.
- [The wallet](https://etherscan.io/address/0xd3fb171ae872b574576549ef6df5d17af835b923) has run eight signed calls, and its three owners hold no code.

## Reviewer notes

### Mechanism

Unverified extended Ownbit code, read from the disassembly; its dispatcher bytes match the filed card on 0x63032360 (spend, spendERC20, spendAny, crossChain, toSwap, setBorrowInfo and views). The signed functions require the signature count to be at most the owner count (slot 4, 3 at the block) and at least an immutable 2, recover each signature with a STATICCALL to the precompile forwarding all remaining gas, and the validator at 0x14f2 returns false unless every recovered address is flagged in the owner mapping (slot 3) and all differ. SSTOREs write the spend nonce (slot 5, 8 at the block) and the borrow-info slots 0-2; none writes slots 3 or 4. The one CALLER opcode is in the ETH-received event. No DELEGATECALL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: the only CALLER is in the ETH-received event, never in the signature checks.
- Ruled out: a way to replace owners or the required count: no setter in the dispatcher, the required count is an immutable, and the storage writes hit only the nonce and borrow-info slots; no DELEGATECALL.
- Ruled out: owners already with code: all three owners are empty accounts at the block.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
