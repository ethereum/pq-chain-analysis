---
id: contract-1232a44c-signed-shortcut-lost
format: 2
title: Holders of this pair's LP token lose permit if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks by itself: a holder that moves to real code loses only permit, and approve still
  works.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1232a44ce5f092becd1022a5b394063658f5eb9b'
  code: bytecode
  code_url: https://etherscan.io/address/0x1232a44ce5f092becd1022a5b394063658f5eb9b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve, not permit, for LP holders whose accounts move to real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x1232a44ce5f092becd1022a5b394063658f5eb9b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - what
- id: approve-sel
  selector: '0x1232a44ce5f092becd1022a5b394063658f5eb9b'
  fn: approve(address,uint256)(bool)
  says: the code dispatches approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0x1232a44ce5f092becd1022a5b394063658f5eb9b'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - what
- id: recover
  bytecode: '0x1232a44ce5f092becd1022a5b394063658f5eb9b'
  has: 60015afa156105b45773ffffffffffffffffffffffffffffffffffffffff8551169081151591826105aa575b50501561054c57610549926132d8565b80f3
  says: permit calls the ecrecover precompile with all gas, requires a non-zero result and then sets the allowance
    at 0x32d8
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x1232a44ce5f092becd1022a5b394063658f5eb9b'
  has: 5b149050388061053956
  says: the recovered address is compared with EQ to the owner before the allowance is set
  for:
  - evidence-1
  - what
- id: invalid-sig
  bytecode: '0x1232a44ce5f092becd1022a5b394063658f5eb9b'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'a mismatch reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: no-1271
  selector: '0x1232a44ce5f092becd1022a5b394063658f5eb9b'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: same-approve
  bytecode: '0x1232a44ce5f092becd1022a5b394063658f5eb9b'
  has: 5b60243590336132d856
  says: approve passes CALLER as owner to the same internal step at 0x32d8 that permit ends in
  for:
  - action
  - evidence-2
  - justification
  - what
- id: code
  code: '0x1232a44ce5f092becd1022a5b394063658f5eb9b'
  is: contract
  bytes: 14954
  says: 'the address holds real code of the expected size (served bytecode: 14,954 bytes)'
  for:
  - notes
- id: token0
  call: '0x1232a44ce5f092becd1022a5b394063658f5eb9b'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pair was initialized with WETH as token0
  for:
  - what
- id: token1
  call: '0x1232a44ce5f092becd1022a5b394063658f5eb9b'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pair was initialized with USDT as token1
  for:
  - what
- id: supply
  call: '0x1232a44ce5f092becd1022a5b394063658f5eb9b'
  fn: totalSupply()(uint256)
  is: 1000
  says: 1,000 LP tokens exist at the block
  for:
  - what
- id: lp-burned
  call: '0x1232a44ce5f092becd1022a5b394063658f5eb9b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all 1,000 LP tokens are the minimum liquidity locked at the zero address
  for:
  - what
- id: uni-pair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: Uniswap V2's factory lists another address as the WETH/USDT pair, not this one
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1232a44c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open; nothing is locked and holders act by approve. Unverified pair code read from bytecode, so the card stays
    a candidate; the deployer-only paths in this code are in the reviewer notes, not on the card. The only LP supply
    is the 1,000-unit minimum at the zero address, stated with totalSupply and balanceOf(0x0) checks. Reader correction
    after the refuter agreed: ''all 1,000 LP tokens'' reworded to the 1,000-unit minimum, as another refuter showed;
    the card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires ecrecover to return the owner, no ERC-1271 selector, approve direct; totalSupply and balanceOf(0x0) show only the locked minimum"
  claims: "d1811f81e24b6388561a50f4e66dba52ab49ad2baa2138855a650266992f8774"
related: []
---

## What happens

This unverified WETH/USDT pair offers an ECDSA permit for its LP token beside approve. permit needs a signature that recovers the holder, so a holder whose account takes real code loses it; approve still works. No one holds LP tokens: its only supply is the 1,000-unit minimum at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x1232a44ce5f092becd1022a5b394063658f5eb9b#code) recovers the signer and reverts with INVALID_SIGNATURE unless it is the holder; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x1232a44ce5f092becd1022a5b394063658f5eb9b#code) sets the caller's allowance through the same internal step that permit ends in.

## Reviewer notes

### Mechanism

Bytecode only. permit (0xd505accf, entry 0x037c) checks the deadline, increments nonces (slot 4), hashes the EIP-2612 Permit struct (typehash 0x6e71edae...26c9) under the DOMAIN_SEPARATOR stored in slot 3, and calls the ecrecover precompile with all remaining gas (0x050e: PUSH1 1, GAS, STATICCALL). It requires the recovered address to be non-zero and equal to the owner argument (0x05aa), else reverts 'UniswapV2: INVALID_SIGNATURE', then jumps to the internal approve at 0x32d8, which writes allowance (slot 2) and logs Approval. approve (0x095ea7b3, entry 0x1b0b) calls the same 0x32d8 with CALLER as owner. No ERC-1271 selector and no other recovery is in the code; the dossier's scanner counts one recovery. No fixed gas amount is given to the precompile, so nothing breaks under the change with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code; permit compares the recovered address with the owner argument only.
- Ruled out: direct-path: approve(address,uint256) sets the same allowance for the caller with no signature (both paths end in the internal step at 0x32d8).
- Ruled out: breaks-by-itself / fixed gas: the precompile call forwards GAS, not a constant; no replays are listed for this code family and no transaction called it in the 90 days to the block.
- Ruled out: unused-implementation / path-closed: initialized (token0 WETH, token1 USDT); totalSupply is 1,000, all at the zero address, so no LP holder exists at the block. mint (entry 0x10ef) has no caller check (CALLER appears only as the Mint event's topic), so anyone who adds liquidity becomes a holder and the permit path reopens; no proxy points here and the dossier lists no copies.
- Ruled out: project: factory() returns the constant 0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f (Uniswap V2's factory), but initialize is gated by another fixed address, 0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618, and Uniswap's factory lists 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852 as its WETH/USDT pair, not this address; no project is attributed.
- Ruled out: wrong-code: the extra selector 0xb0202d50 is callable only by that fixed address and touches no signature; it does not change the permit path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
