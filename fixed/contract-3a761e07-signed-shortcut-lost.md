---
id: contract-3a761e07-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose this pool's signed permit
status: candidate
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder that moves to real code; approve stays open to that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a761e0792973eb0faa915124c775eb1e222da1d'
  code: bytecode
  code_url: https://etherscan.io/address/0x3a761e0792973eb0faa915124c775eb1e222da1d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell LP holders to use approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x3a761e0792973eb0faa915124c775eb1e222da1d'
  has: 5afa1580156116d0573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906117065750886001600160a01b0316816001600160a01b0316145b61175757
  says: the precompile is called with all remaining gas and the recovered address must be non-zero and equal the
    owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-sig
  bytecode: '0x3a761e0792973eb0faa915124c775eb1e222da1d'
  has: 536166655377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code carries the revert reason ''SafeSwapV2: INVALID_SIGNATURE'' used when the recovered address does
    not match'
  for:
  - evidence-1
  - what
- id: typehash
  call: '0x3a761e0792973eb0faa915124c775eb1e222da1d'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the pair signs EIP-2612 permits (Permit(owner,spender,value,nonce,deadline))
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0x3a761e0792973eb0faa915124c775eb1e222da1d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: approve-direct
  bytecode: '0x3a761e0792973eb0faa915124c775eb1e222da1d'
  has: 5b6000610b5f338484611d0056
  says: approve passes the caller as owner to the same internal approve that permit reaches
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x3a761e0792973eb0faa915124c775eb1e222da1d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path
  for:
  - what
- id: pair-tokens
  call: '0x3a761e0792973eb0faa915124c775eb1e222da1d'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: token1
  call: '0x3a761e0792973eb0faa915124c775eb1e222da1d'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pool's second token is USDT
  for:
  - what
- id: reserves
  call: '0x3a761e0792973eb0faa915124c775eb1e222da1d'
  fn: totalSupply()(uint256)
  is: '50757936389'
  says: LP tokens are outstanding, so the pool's reserves belong to its liquidity providers
  for:
  - notes
- id: lp-supply
  call: '0x3a761e0792973eb0faa915124c775eb1e222da1d'
  fn: totalSupply()(uint256)
  is: 50757936389
  says: the LP supply is 50,757,936,389
  for:
  - whose
- id: lp-operator
  call: '0x3a761e0792973eb0faa915124c775eb1e222da1d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x48a1c4a492cc3d11aa5e780abc2e6da4e04cc190'
  is: 50757935389
  says: one key holds all LP tokens but the 1,000 burnt at creation
  for:
  - whose
- id: feeto
  call: '0x8b9e9e48a1a0d216f0df69475370850be31fed69'
  fn: feeTo()(address)
  is: '0x48a1c4a492cc3d11aa5e780abc2e6da4e04cc190'
  says: that key is the factory's feeTo, the operator
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a761e07, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: all LP tokens but the 1,000 burned belong to 0x48a1c4a4..., the factory''s feeTo and feeToSetter;
    the card should say operator, not users, and its LP holders are that one operator key (the card was edited after
    this answer)'
- who: reader-49, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Uniswap V2-style WETH/USDT pair (''SafeSwap V3''): permit requires a non-zero recovered
    signer equal to the owner, no ERC-1271 path; approve stays open: migration notice, INFORMATIONAL (PQ-19), down
    from the study''s LOW. The refuter objected that whose is the operator''s, not users'': all LP tokens but the
    1,000 burnt are held by one key, the factory''s feeTo; the reader set whose to operator with three checks (supply,
    that key''s balance, feeTo) and resubmitted (accepted). Bytecode evidence, a candidate.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires recovered == owner (bytecode 0x16de-0x1705) and jumps to internal approve 0x1d00 (node: 0x1757); approve at 0x0b52 calls 0x1d00 with CALLER; no 1271 selector"
  claims: "9f06dd6358493e5c91edb7241f2e013767d335816feb6ce78fc53e7a340a1278"
related: []
---

## What happens

This WETH/USDT pool's LP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit accepts only a signature that recovers to the holder, so a holder whose account takes real code loses it; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x3a761e0792973eb0faa915124c775eb1e222da1d#code) recovers the permit signer with ECDSA and requires it to equal the named owner.
- In the same [bytecode](https://etherscan.io/address/0x3a761e0792973eb0faa915124c775eb1e222da1d#code), approve sets the allowance of the caller with no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 style pair (name SafeSwap V3, token0 WETH, token1 USDT). permit (0xd505accf) checks the deadline, increments nonces[owner], builds the EIP-712 digest with PERMIT_TYPEHASH 0x6e71edae... and the stored domain separator, and calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x16be). It requires recovered != 0 and recovered == owner (0x16de-0x1705), else reverts 'SafeSwapV2: INVALID_SIGNATURE'; on success it calls the internal approve at 0x1d00 with (owner, spender, value). approve (0x095ea7b3, entry 0x0b52) calls the same internal approve at 0x1d00 with CALLER as owner. There is no ERC-1271 path. Under EIP-8151 a holder whose account has real code no longer recovers, so permit reverts for it; approve from the holder's own account stays open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the isValidSignature(bytes32,bytes) selector is absent from the runtime code.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and the tool reads the contract as not upgradeable.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a signature checked later by another party: a permit acts at once; the holder can always approve directly instead.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
