---
id: contract-be8e6443-signed-shortcut-lost
format: 2
title: Alium WBTC-WETH LP holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only for a holder that moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe8e644330c81a297883f057ec9a361023d985d7'
  project: alium
  code: bytecode
  code_url: https://etherscan.io/address/0xbe8e644330c81a297883f057ec9a361023d985d7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Tell LP holders to approve by a direct call, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xbe8e644330c81a297883f057ec9a361023d985d7'
  fn: name()(string)
  is: Alium LPs
  says: the token names itself Alium LPs
  for:
  - project
  - what
- id: token0
  call: '0xbe8e644330c81a297883f057ec9a361023d985d7'
  fn: token0()(address)
  is: '0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599'
  says: the pool's first token is WBTC
  for:
  - what
  - whose
- id: token1
  call: '0xbe8e644330c81a297883f057ec9a361023d985d7'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool's second token is WETH
  for:
  - what
  - whose
- id: reserves
  call: '0xbe8e644330c81a297883f057ec9a361023d985d7'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 4124
  - 1441863201044298
  - 1794609647
  says: the pool holds reserves for its LP holders, last updated 2026-11-13
  for:
  - whose
- id: permit-sel
  selector: '0xbe8e644330c81a297883f057ec9a361023d985d7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - justification
  - what
- id: typehash
  call: '0xbe8e644330c81a297883f057ec9a361023d985d7'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: permit signs the EIP-2612 Permit type
  for:
  - what
- id: gas-all
  bytecode: '0xbe8e644330c81a297883f057ec9a361023d985d7'
  has: 855afa15
  says: the ecrecover staticcall gets all remaining gas (GAS STATICCALL)
  for:
  - justification
- id: recover-eq-owner
  bytecode: '0xbe8e644330c81a297883f057ec9a361023d985d7'
  has: 8116158015906113d55750886001600160a01b0316816001600160a01b0316145b
  says: the recovered address must be non-zero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0xbe8e644330c81a297883f057ec9a361023d985d7'
  has: 416c69756d3a20494e56414c49445f5349474e4154555245
  says: 'a mismatch reverts with Alium: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xbe8e644330c81a297883f057ec9a361023d985d7'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: approve-direct
  call: '0xbe8e644330c81a297883f057ec9a361023d985d7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can approve by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-be8e6443, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Alium WBTC/WETH pool (unverified, Uniswap V2 style): LP permit accepts only a non-zero ECDSA
    signer equal to the owner, no ERC-1271 path; direct approve works: migration notice, INFORMATIONAL (PQ-19),
    down from the study''s LOW; the reserves are the LP holders'' (whose: users), pool in use. Bytecode evidence,
    a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode requires recovered != 0 and == owner, else 'Alium: INVALID_SIGNATURE'; no 1626ba7e; direct approve returns true; name() 'Alium LPs' backs project"
  claims: "299eac02bdf428fd094687a2e08c274baab8beeb3014ac1a9ff56a246cc1e1d1"
related: []
---

## What happens

This Alium pool of WBTC and WETH issues LP tokens that holders can approve by a signed permit, checked with ECDSA against the owner. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve by a direct call still works.

## Evidence

- The pool's [bytecode](https://etherscan.io/address/0xbe8e644330c81a297883f057ec9a361023d985d7#code) requires the recovered signer to be non-zero and equal to the owner, else reverts "Alium: INVALID_SIGNATURE".
- A plain [approve](https://etherscan.io/address/0xbe8e644330c81a297883f057ec9a361023d985d7#code) call from any holder succeeds without a signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair code (token0 WBTC, token1 WETH, factory 0x4d3d711853a4a25ae1d17347a97253a66ed63d18). permit(owner,spender,value,deadline,v,r,s) (selector 0xd505accf) builds the EIP-712 digest with PERMIT_TYPEHASH 0x6e71edae... and nonces[owner]++, calls the ecrecover precompile with all remaining gas (GAS STATICCALL at pc 0x138d), then requires recovered != 0 and recovered == owner (pc 0x13b5-0x13d5), else reverts 'Alium: INVALID_SIGNATURE', and calls _approve(owner, spender, value). There is no ERC-1271 path. approve(spender,value) approves for msg.sender without a signature. The pool is in use: reserves last updated 2026-11-13; 14 transactions in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the staticcall forwards GAS (pc 0x138d), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a proxy or upgrade: the tool reads no proxy and upgradeable no; the code is a pair with no admin.
- Ruled out: a signature held by another party and rechecked later: permit is used by the holder or its relayer at once, and the holder can approve directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
