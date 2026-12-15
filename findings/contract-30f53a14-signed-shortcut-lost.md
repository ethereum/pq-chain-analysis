---
id: contract-30f53a14-signed-shortcut-lost
format: 2
title: Pair token holders whose accounts take real code lose permit and keep approve
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval; approve still works by a direct call, so no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30f53a144c22f897caa58b219b148d44488817b1'
  code: bytecode
  code_url: https://etherscan.io/address/0x30f53a144c22f897caa58b219b148d44488817b1#code
  copies: 3
  family: d96ceae237ae76c9cc27b38c831dd022
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity holders that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x30f53a144c22f897caa58b219b148d44488817b1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has a permit function
  for:
  - justification
  - what
- id: approve-sel
  selector: '0x30f53a144c22f897caa58b219b148d44488817b1'
  fn: approve(address,uint256)
  says: the contract has a direct approve function
  for:
  - action
- id: ecdsa-call
  bytecode: '0x30f53a144c22f897caa58b219b148d44488817b1'
  has: 60015afa156105a957
  says: the ecrecover STATICCALL forwards all gas and its failure reverts
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  bytecode: '0x30f53a144c22f897caa58b219b148d44488817b1'
  has: 73ffffffffffffffffffffffffffffffffffffffff85511690811515918261059f575b50501561054157
  says: the recovered address must be nonzero and equal the owner argument, else the INVALID_SIGNATURE revert
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig-msg
  bytecode: '0x30f53a144c22f897caa58b219b148d44488817b1'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the revert reason ''UniswapV2: INVALID_SIGNATURE'' is in the code'
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x30f53a144c22f897caa58b219b148d44488817b1'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature
  for:
  - what
- id: approve-direct
  call: '0x30f53a144c22f897caa58b219b148d44488817b1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a holder sets an allowance by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x30f53a144c22f897caa58b219b148d44488817b1'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the pair token's total supply
  for:
  - evidence-2
  - what
- id: zero-bal
  call: '0x30f53a144c22f897caa58b219b148d44488817b1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the 1,000-unit minimum liquidity sits at the zero address
  for:
  - evidence-2
  - what
- id: code-here
  code: '0x30f53a144c22f897caa58b219b148d44488817b1'
  is: contract
  says: the address runs the code the notes read
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30f53a14, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: it tells someone to call approve, which only a holder can do; the card''s action for
    the team should be ''Tell holders that permit stops once their account takes real code; a direct approve call
    keeps working.'' (the card was edited after this answer)'
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); deployer-only paths are in the reviewer notes, not
    on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with checks.
    Refuter objection resolved: the action now addresses the team. Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; totalSupply and balanceOf(0x0) show only the minimum"
  claims: "9b36e3918d4d6243d280ca628970c1dda4e46181777912a2bd052cb8d69a0270"
related: []
---

## What happens

This pair token's permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and a direct approve still works. Its only supply is the 1,000-unit minimum at the zero address.

## Evidence

- The [bytecode](https://etherscan.io/address/0x30f53a144c22f897caa58b219b148d44488817b1#code) recovers the permit signature and requires it to equal the owner, else reverts INVALID_SIGNATURE.
- The [token's](https://etherscan.io/address/0x30f53a144c22f897caa58b219b148d44488817b1#code) total supply is the 1,000-unit minimum liquidity, all of it held by the zero address.

## Reviewer notes

### Mechanism

Unverified bytecode of a UniswapV2-style pair ('UniswapV2: ...' revert strings). permit (0xd505accf, entry pc 0x371) checks the deadline, increments nonces[owner] (slot 4), builds the EIP-712 digest, STATICCALLs precompile 0x01 with all gas (pc 0x503-0x50b), requires recovered != 0 and recovered == owner (pc 0x50c-0x535, 0x59f), else reverts 'UniswapV2: INVALID_SIGNATURE', then jumps to the internal approve (pc 0x2eff). approve (0x095ea7b3, pc 0x198b) calls the same internal approve with CALLER and no signature. No ERC-1271 selector 0x1626ba7e in the code. At the block totalSupply is 1000 and balanceOf(0x0) is 1000: the only supply is the 1,000-unit minimum, so no holder exists today; the notice applies to anyone who adds liquidity later. initialize(address,address) is callable only by an immutable deployer address (deployer-only, not on the card). factory() returns a constant equal to Uniswap V2's factory address; getPair was not read, so the card does not call the pair Uniswap's. Token payouts in swap and burn go through withdraw(address,uint256) on a helper at slot 12; swap also runs a block-environment check (coinbase, basefee, gasprice, chainid and others) whose purpose is not settled here; neither touches permit or approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit only compares the recovered address with owner (pc 0x50c-0x535); 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the STATICCALL to the precompile passes GAS (pc 0x505), so the change in price breaks nothing by itself.
- Ruled out: a closed path: permit has no pause or owner guard; only the deadline and nonce guard it.
- Ruled out: the deployer-only initialize and the helper's withdraw (callable only by the pair) are not paths a holder uses; kept off the card.
- Ruled out: set aside as unreviewed: the dossier's facts count one token held at the address, so the unverified-and-unused exception was not applied; the reader may weigh it, since no liquidity holder exists.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
