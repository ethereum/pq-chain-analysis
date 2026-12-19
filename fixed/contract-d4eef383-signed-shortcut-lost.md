---
id: contract-d4eef383-signed-shortcut-lost
format: 2
title: DiamondSwap DXN/WETH LP token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only gasless approval breaks for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4eef3833adcf3082aa6ff16ef8f6bc56c8c4c4a'
  code: bytecode
  code_url: https://etherscan.io/address/0xd4eef3833adcf3082aa6ff16ef8f6bc56c8c4c4a#code
  copies: 3
  family: af54b6c9d6ab1e2f53c4e24a408ce54f
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell LP holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xd4eef3833adcf3082aa6ff16ef8f6bc56c8c4c4a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - justification
  - what
- id: approve-sel
  selector: '0xd4eef3833adcf3082aa6ff16ef8f6bc56c8c4c4a'
  fn: approve(address,uint256)
  says: the code has approve, a direct call for the same act
  for:
  - action
  - justification
  - what
- id: typehash
  bytecode: '0xd4eef3833adcf3082aa6ff16ef8f6bc56c8c4c4a'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the code holds the EIP-2612 Permit typehash
  for:
  - what
- id: ecrecover
  bytecode: '0xd4eef3833adcf3082aa6ff16ef8f6bc56c8c4c4a'
  has: '0x60015afa'
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0xd4eef3833adcf3082aa6ff16ef8f6bc56c8c4c4a'
  has: '0x83831415'
  says: after recovery the code compares the recovered address with the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xd4eef3833adcf3082aa6ff16ef8f6bc56c8c4c4a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point
  for:
  - evidence-1
  - what
- id: pair-t0
  call: '0xd4eef3833adcf3082aa6ff16ef8f6bc56c8c4c4a'
  fn: token0()(address)
  is: '0x80f0c1c49891dcfdd40b6e0f960f84e6042bcb6f'
  says: the pool's first token is DXN
  for:
  - what
- id: pair-t1
  call: '0xd4eef3833adcf3082aa6ff16ef8f6bc56c8c4c4a'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: pool-dxn
  call: '0x80f0c1c49891dcfdd40b6e0f960f84e6042bcb6f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd4eef3833adcf3082aa6ff16ef8f6bc56c8c4c4a'
  is: '9841219682503003656'
  says: the pool holds DXN for its liquidity providers
  for:
  - whose
- id: lp-supply
  call: '0xd4eef3833adcf3082aa6ff16ef8f6bc56c8c4c4a'
  fn: totalSupply()(uint256)
  is: '28543191876859409'
  says: LP tokens are outstanding, held by liquidity providers
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d4eef383, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DiamondSwap DXN/WETH LP token (unverified): permit accepts only an ECDSA signature recovering
    to the owner named in the call (all gas, no ERC-1271); approve does the same act directly. Re-rated LOW -> INFORMATIONAL
    PQ-19. In use: reserves and LP supply nonzero; this address holds about $0.16 of WETH. Candidate on bytecode
    evidence. Refuter agreed; no correction by the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover/owner-eq: permit requires recovered == owner argument, no 1271; approve-sel gives the holder the same direct act"
  claims: "56bf3f1584a903c5026d080c6d465ca7080eb328d6bc7dd1f6b68aaa6b13366a"
related: []
---

## What happens

This DXN/WETH pool token lets a holder approve a spender with an ECDSA-signed permit. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xd4eef3833adcf3082aa6ff16ef8f6bc56c8c4c4a#code) recovers the signer with ecrecover and requires it to equal the owner argument; there is no ERC-1271 path.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair (name DiamondSwap LP, symbol DS-LP, token0 DXN 0x80f0c1c4..., token1 WETH). permit (0xd505accf) builds the EIP-712 digest from the Permit typehash 0x6e71edae... and DOMAIN_SEPARATOR, calls precompile 0x01 with all gas (PUSH1 0x01 GAS STATICCALL at 0x418), then requires recovered != 0 and recovered == owner (DUP4 DUP4 EQ ISZERO at 0x4a0) before writing the allowance and emitting Approval. The only key compared is the owner argument: the holder's own address. Address constants: the only PUSH20/PUSH32 address constant is 0xe1046fcb1057ef82b68f3a6b8ebb0e411cf334e0, the pair's factory (factory() returns it); it is not compared with any recovered address. approve (0x095ea7b3) lets the holder set the same allowance by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: isValidSignature(bytes32,bytes) is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the call passes GAS (all remaining gas), so nothing breaks without migration.
- Ruled out: another signing key (owner, signer or factory): the recovered address is compared only with the owner argument; the factory constant is not part of the signature check.
- Ruled out: not in use: the pool holds DXN and WETH reserves at the block and the LP supply is nonzero; the dossier lists 17 calls in the last 90 days (a lead, not cited).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
