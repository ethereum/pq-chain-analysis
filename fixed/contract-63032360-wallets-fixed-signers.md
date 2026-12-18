---
id: contract-63032360-wallets-fixed-signers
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
  address: '0x630323602efa998792ca8de47143e29d34998325'
  code: decompiled
  code_url: code/0xa38fe394c2d587134202e0fe4c5e0a40133b11ebd76b59cbce69847ab5cdd53a.sol
  copies: 2
  family: 0ce76a69214462f0ef871ee6e79248d8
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
  bytecode: '0x630323602efa998792ca8de47143e29d34998325'
  has: 57806385b2566a146101ba578063a0e67e2b146101e2578063a24f31e11461020c578063b7d5e56414610234578063c6a2a9f11461025c578063d74f8edd14610286576100e8565b806301173672146100ec5780631398a5f6146101145780633bc334171461013e57806348389f47146101665780636f94a7211461018e57
  says: the dispatcher lists eleven functions; none sets owners
  for:
  - what
- id: erc20sel
  selector: '0x630323602efa998792ca8de47143e29d34998325'
  fn: spendERC20(address,address,uint256,uint8[],bytes32[],bytes32[])
  says: spendERC20 is in the dispatcher
  for:
  - action
- id: reqc
  bytecode: '0x630323602efa998792ca8de47143e29d34998325'
  has: 600480549050878790501115610dce575f80fd5b7f0000000000000000000000000000000000000000000000000000000000000002878790501015610dfd575f80fd
  says: the signature count must be at most the owner count (slot 4) and at least the immutable 2
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x630323602efa998792ca8de47143e29d34998325'
  has: 602081039080840390855afa158015
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0x630323602efa998792ca8de47143e29d34998325'
  has: ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff1661157a575f915050611622
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - what
- id: distinct
  bytecode: '0x630323602efa998792ca8de47143e29d34998325'
  has: 16036115f5575f92505050611622
  says: a recovered address equal to another one is rejected
  for:
  - evidence-1
  - what
- id: nonce
  bytecode: '0x630323602efa998792ca8de47143e29d34998325'
  has: 5b600160055461060d91906121a3565b6005819055
  says: a signed call increments the nonce in slot 5
  for:
  - what
- id: nocaller
  bytecode: '0x630323602efa998792ca8de47143e29d34998325'
  has: 7f5af8184bef8e4b45eb9f6ed7734d04da38ced226495548f46e0c8ff8d7d9a52433
  says: CALLER is read for the ETH-received event
  for:
  - what
- id: owners
  call: '0x630323602efa998792ca8de47143e29d34998325'
  fn: getOwners()(address[])
  is:
  - '0xa3e12f28589b17850b58a722ebde6ef56262e69d'
  - '0x18cf97d4b0bdd76974c3ee9e933a21834ff2a6c7'
  - '0x89e8f8ffeb3c19356a027df1b726b4d7e230643e'
  says: the wallet has three owners
  for:
  - action
  - justification
  - what
- id: req
  call: '0x630323602efa998792ca8de47143e29d34998325'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: slot4
  storage: '0x630323602efa998792ca8de47143e29d34998325'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the owner count is three
  for:
  - what
- id: ptx
  tx: '0xae7e065193878c9cae1f1a5d28a76b2c8b9017e1e13c7f82d9716361f78dfb03'
  to: '0x630323602efa998792ca8de47143e29d34998325'
  ok: true
  says: a signed setBorrowInfo call on this wallet succeeded
  for:
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x630323602efa998792ca8de47143e29d34998325'
  is: 736981
  says: the wallet holds 0.74 USDC
  for:
  - action
  - what
- id: no1271a
  bytecode: '0x630323602efa998792ca8de47143e29d34998325'
  has: 1626ba7e
  says: the code never asks an owner through ERC-1271
  absent: true
  for:
  - what
- id: no1271b
  bytecode: '0x630323602efa998792ca8de47143e29d34998325'
  has: 20c13b0b
  says: nor through the legacy ERC-1271 selector
  absent: true
  for:
  - what
- id: c0
  code: '0xa3e12f28589b17850b58a722ebde6ef56262e69d'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c1
  code: '0x18cf97d4b0bdd76974c3ee9e933a21834ff2a6c7'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
- id: c2
  code: '0x89e8f8ffeb3c19356a027df1b726b4d7e230643e'
  is: empty
  says: owner 3 has no code
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-63032360, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-3 wallet (0.74 USDC): three owners (slot 4 = 3, isOwner mapping at slot 3), required
    count 2 built into the code; setBorrowInfo writes only slots 0 to 2; no caller bypass, no ERC-1271. Locks once
    two owners take real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s wallet first in the same transaction, whose code vouches for that signature; the payout is a general call with no fixed gas, so nothing else locks'
related: []
---

## What happens

It spends, swaps, bridges and sets borrow details only on ECDSA signatures of two of its three owners, which nothing can change; the caller never counts. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 0.74 USDC is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x630323602efa998792ca8de47143e29d34998325#code) recovers each signature with ecrecover and requires two distinct stored owners.
- [A signed setBorrowInfo call](https://etherscan.io/tx/0xae7e065193878c9cae1f1a5d28a76b2c8b9017e1e13c7f82d9716361f78dfb03) on this wallet succeeded.

## Reviewer notes

### Mechanism

Unverified extended Ownbit code, read from the disassembly. The dispatcher lists spend, spendERC20, spendAny, crossChain, toSwap, setBorrowInfo, borrowInfo, getOwners, getRequired, getSpendNonce and MAX_OWNER_COUNT. The signed functions require the signature count to be at most the owner count (slot 4, 3 at the block) and at least an immutable 2, then recover each signature with the precompile (STATICCALL forwarding all remaining gas) and the validator returns false unless every recovered address is flagged in the owner mapping (slot 3) and all differ. SSTOREs write the spend nonce (slot 5) and the borrow-info struct (slots 0-2: a string, 1e9 and the USDT address at the block); none writes slots 3 or 4. CALLER appears only in the receive event. No DELEGATECALL or SELFDESTRUCT.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: CALLER is read only in the ETH-received event, never in the signature checks.
- Ruled out: a way to replace owners or the required count: no setter in the dispatcher, the required count is an immutable, and the storage writes hit only the nonce and borrow-info slots; no DELEGATECALL.
- Ruled out: owners already with code: all three owners are empty accounts at the block.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
