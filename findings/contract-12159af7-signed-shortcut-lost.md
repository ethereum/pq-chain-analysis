---
id: contract-12159af7-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose gasless permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the permit signature stops for such holders; approve by a direct call still works and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  code: bytecode
  code_url: https://etherscan.io/address/0x12159af7d983d1c7878143202a3a26d3bd2851d6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 80
impact: liveness
action: Before moving an account to real code, approve spenders by a direct approve call instead of a permit signature.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: recover
  bytecode: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code recovers a signer with a STATICCALL to precompile 1 that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  has: 896001600160a01b0316816001600160a01b03161461116c
  says: permit compares the recovered address with the owner argument and jumps to its revert when they differ
  for:
  - evidence-1
  - justification
  - what
- id: revert-text
  bytecode: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'the code carries the revert reason ERC20Permit: invalid signature'
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - notes
- id: permit-live
  call: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  data: '0xd505accf000000000000000000000000ef49b73fb13cb8e5a597928ae8880644ece6fd7b000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b458b03eaa21710860632d9a04fa4b3e5e23b97a642c81954d6c4d52225626b2b74c1effac52d34ac0b230916fad7ce40aa99f449b88473df0a00a7322af6bd59'
  is: 0x
  says: 'a permit signed by a fresh throwaway key for its own address succeeds at the block: the signed path is
    open'
  for:
  - evidence-2
  - what
- id: permit-wrong
  call: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  data: '0xd505accf000000000000000000000000a3d046f3c3bdf081f190f6196c94755497891722000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b458b03eaa21710860632d9a04fa4b3e5e23b97a642c81954d6c4d52225626b2b74c1effac52d34ac0b230916fad7ce40aa99f449b88473df0a00a7322af6bd59'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature naming another holder reverts: the recovered address must equal the holder'
  for:
  - evidence-1
  - what
- id: approve-direct
  bytecode: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  has: 5f3361081081858561142c
  says: approve passes msg.sender as the owner straight to _approve, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xa3d046f3c3bdf081f190f6196c94755497891722'
  is: true
  says: a holder's direct approve call succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-zero
  call: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'ownership is renounced: no owner can change the token''s settings'
  for:
  - action
- id: no-proxy
  storage: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the address is not a proxy'
  for:
  - notes
- id: first-owner
  logs: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  topic: '0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0'
  from: 25796636
  to: 25796636
  count: 1
  has: a3d046f3c3bdf081f190f6196c94755497891722
  says: at creation the token made 0xa3d0...1722 its first owner
  for:
  - notes
- id: supply
  call: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  fn: totalSupply()(uint256)
  is: '2017155087702011907981'
  says: the token's supply at the block
  for:
  - notes
- id: bal-deployer
  call: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa3d046f3c3bdf081f190f6196c94755497891722'
  is: '1978790064027059332410'
  says: the first owner holds most of the supply
  for:
  - notes
- id: bal-pool
  call: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: '20841684940588732196'
  says: Uniswap v4's PoolManager holds part of the supply
  for:
  - notes
- id: bal-d14b
  call: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd14bce27d3f3d0b4cd33ae3e73b6a958a3011ac4'
  is: '6040336773354248495'
  says: another account holds part of the supply
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  is: 0
  says: the token contract holds no ETH
  for:
  - notes
- id: self-bal
  call: '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x12159af7d983d1c7878143202a3a26d3bd2851d6'
  is: 0
  says: the token contract holds none of its own token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-12159af7, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: ''mixed'' (users'' and the operator''s) is not backed: the creator holds 98% and no read
    shows the PoolManager''s liquidity or the 0xd14b EOA belong to anyone else; leave whose empty with a question,
    or back it with who provided the pool liquidity and where 0xd14b''s tokens came from (the card was edited after
    this answer)'
- who: reader-68, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: test-df token, unverified: permit checks ECDSA only, with no ERC-1271 path, live and ungated; approve
    still works directly; owner() is zero. Candidate INFORMATIONAL PQ-19 from bytecode. Refuter objection resolved:
    whose mixed was not backed, so whose is empty with an open question. After the verifier''s rejection, removed
    two unchecked notes claims (the renouncing transaction and three role contracts holding the rest).'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only (recover, cmp, no-1271) and live at the block (permit-live passes, permit-wrong reverts); approve-call shows the direct approve still works"
  claims: "7c7e7a6749742f1b5c2c11a141a6919d4d23f28864d9bd37d27c8d515038a9bb"
related: []
---

## What happens

This unverified token lets a holder approve a spender with an ECDSA permit signature, checked against the holder with no ERC-1271 path; at the block the path is live. A holder whose account takes real code loses permit (an EIP-7702 delegation keeps it); a direct approve call still works.

## Evidence

- [Code](https://etherscan.io/address/0x12159af7d983d1c7878143202a3a26d3bd2851d6#code): permit recovers the signer with ecrecover and reverts "ERC20Permit: invalid signature" unless it is the holder.
- A permit signed by a fresh key succeeds at the block, and approve takes no signature ([code](https://etherscan.io/address/0x12159af7d983d1c7878143202a3a26d3bd2851d6#code)).

## Reviewer notes

### Mechanism

permit (0xd505accf, body at 0x1022) checks only the deadline, builds the EIP-712 Permit hash with the holder's nonce (slot 8 mapping, incremented), recovers the signer by a STATICCALL to precompile 1 that forwards all gas (0x1f83), reverts on a zero result, compares the result with the owner argument and reverts "ERC20Permit: invalid signature" when they differ, then calls the shared _approve (0x142c). There is no pause, phase or cap on this path, so nothing with a setter can close or reopen it; it is live at the block, shown by an eth_call of a permit signed by a fresh throwaway key that succeeds, while the same signature for another owner reverts. approve (0x803) and increaseAllowance (0xa4f) call _approve with msg.sender as the owner and take no signature: any holder can do the same act directly. owner() is zero, so nobody can change the code's settings; the code has no upgrade path (no EIP-1967 slot, no proxy). The token was created on 2026-08-20 by 0xa3d0...1722 through the CREATE2 factory and named test-df by name(). Whose: the creator, its first owner, holds 1,978.79 of the 2,017.16 supply; Uniswap v4's PoolManager holds 20.84 and an EOA 0xd14b...c4 holds 6.04.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code; the check is ECDSA only.
- Ruled out: A fixed gas amount: the recovery STATICCALL forwards GAS, so nothing breaks under EIP-8151 with nobody migrating; the dossier lists no replay.
- Ruled out: Holdings of the address: no ETH and no balance of its own token at the block; Etherscan's tokentx, tokennfttx and token1155tx lists for the address up to the block are empty (leads only).
- Ruled out: Proxy or copies: the EIP-1967 implementation slot is empty and the dossier lists no copies or proxies.

### Questions

- Whose tokens are at stake besides the creator's (0xd14b…1ac4's 6.04 and the PoolManager's 20.84 of 2,017.16)? The creator holds 1,978.79; showing whether the others are independent of the creator would settle mixed vs operator.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
