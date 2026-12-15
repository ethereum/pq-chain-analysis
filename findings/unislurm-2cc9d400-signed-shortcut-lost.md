---
id: unislurm-2cc9d400-signed-shortcut-lost
format: 2
title: UniSlurm pair's permit stops for LP holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an LP holder moves to real code, and it can still call approve; only the zero address
  holds the token.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c'
  name: UniSlurm
  code: bytecode
  code_url: https://etherscan.io/address/0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of permit for this pair's LP token once an account takes
  real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c'
  is: contract
  bytes: 8804
  says: the address holds 8,804 bytes of code, the pair analysed here
  for:
  - notes
- id: name
  call: '0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c'
  fn: name()(string)
  args: []
  is: UniSlurm
  says: the pair's LP token is named UniSlurm
  for:
  - name
  - what
- id: permit-sel
  selector: '0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: permit-typehash
  bytecode: '0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the standard EIP-2612 Permit typehash
  for:
  - what
- id: permit-recover
  bytecode: '0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c'
  has: 5afa1580156116d0573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906117065750886001600160a01b0316816001600160a01b0316145b61175757
  says: permit calls ecrecover with all gas and goes on only if the result is nonzero and equals the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  bytecode: '0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c'
  has: 5b611762898989611cfc56
  says: after the signature check permit sets the allowance through the internal approve routine at 0x1cfc
  for:
  - action
  - evidence-1
- id: approve-sel
  selector: '0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - what
- id: approve-direct
  bytecode: '0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c'
  has: 5b6000610b6c338484611cfc56
  says: approve passes the caller (CALLER) to the same internal approve routine at 0x1cfc, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: minimum
  call: '0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c'
  fn: MINIMUM_LIQUIDITY()(uint256)
  args: []
  is: '1000'
  says: the pair's minimum liquidity is 1,000 units
  for:
  - evidence-2
  - what
- id: supply
  call: '0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c'
  fn: totalSupply()(uint256)
  args: []
  is: '1000'
  says: the LP token's total supply at the block
  for:
  - evidence-2
  - justification
  - what
- id: min-burned
  call: '0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the units held by the zero address (the locked minimum)
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  call: '0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c'
  fn: nonces(address)(uint256)
  args:
  - '0x87516415e573f9bff4903273519bbe93d616bc81'
  is: '2'
  says: how many permits of the one signer the traces show this pair accepted
  for:
  - notes
- id: factory
  call: '0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c'
  fn: factory()(address)
  args: []
  is: '0x00000624264253944a702b8b812ae7bbb46af371'
  says: the factory that created and initialized the pair
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2cc9d400, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); deployer-only paths are in the reviewer notes, not
    on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with checks.
    Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; totalSupply and balanceOf(0x0) show only the minimum"
  claims: "1d757a0203fd333b74adc9ac12a0db5017d24097a5031f025487b1fd2d97050b"
related: []
---

## What happens

This UniSlurm pair lets a holder of its LP token approve a spender with an ECDSA signature (permit) or by calling approve. A holder whose account takes real code loses only permit; an EIP-7702 delegation keeps it. Its only supply is the 1,000-unit minimum at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c#code) needs ecrecover to return the named owner; approve sets the caller's allowance unsigned.
- [totalSupply](https://etherscan.io/address/0x2cc9d4000d7ad23e288a2e56b67ceb746a081a1c#readContract) is the 1,000-unit minimum, all held by the zero address.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair (strings 'UniSlurm: ...', selectors of UniswapV2Pair). permit(owner,spender,value,deadline,v,r,s) (selector 0xd505accf) checks the deadline ('UniSlurm: EXPIRED'), hashes the EIP-2612 Permit typehash 0x6e71edae... with nonces[owner]++ under the stored DOMAIN_SEPARATOR, calls the ecrecover precompile with all gas (GAS STATICCALL at 0x16bf), and requires recovered != 0 && recovered == owner ('UniSlurm: INVALID_SIGNATURE', bytes at 0x16bf-0x170a), then jumps to the internal _approve at 0x1cfc with (owner, spender, value). approve(address,uint256) (0x095ea7b3, body at 0xb5f) calls the same _approve with CALLER, so any holder can set the same allowance without a signature. No ERC-1271 call exists in the code. A signer whose account takes real code gets no address back from ecrecover under EIP-8151, so permit reverts for it; a delegated (EIP-7702) account still recovers. Lead from the dossier: 2 recoveries by this address at blocks 11,287,904-11,288,145, both of 0x87516415e573f9bff4903273519bbe93d616bc81; its nonce here is 2 (check signer-nonce), so the pair accepted both permits in 2020. Factory 0x00000624264253944a702b8b812ae7bbb46af371. No calls in the 90 days before the block; value is WETH dust.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e does not occur in the runtime code (check no-1271).
- Ruled out: a fixed gas amount to the precompile: the recovery call passes GAS (all remaining gas), not a constant (check permit-recover, bytes 5a fa at 0x16be-0x16bf).
- Ruled out: initialize(address,address): only the address in slot 5 (the factory, set at deployment) may call it (bytes 6005546001600160a01b031633 at 0xc55); a deployer-only path, not on the card.
- Ruled out: Uniswap's own pair: not claimed; the factory is 0x00000624264253944a702b8b812ae7bbb46af371 (check factory), not compared with Uniswap's getPair, so the card says only 'UniSlurm pair'.
- Ruled out: a rated issue beside the notice: no replay is listed for this family and the code forwards all gas, so nothing here fails under EIP-8151 with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
