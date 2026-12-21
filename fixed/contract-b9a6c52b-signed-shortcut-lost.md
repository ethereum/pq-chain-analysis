---
id: contract-b9a6c52b-signed-shortcut-lost
format: 2
title: Exofiswap DAI/WETH LP holders with real code lose permit, not approve
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder can still call approve directly, so no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9a6c52b608c7b4d6b78d75d49ca82cf9f15e684'
  code: bytecode
  code_url: https://etherscan.io/address/0xb9a6c52b608c7b4d6b78d75d49ca82cf9f15e684#code
  copies: 15
  family: 51249122ddd3df3632b66a7707673a02
  upgradeable: 'no'
value:
  usd: 43
  whose: users
  basis: held
activity:
  txs_90d: 43
impact: liveness
action: Tell LP holders to approve directly instead of signing a permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0xb9a6c52b608c7b4d6b78d75d49ca82cf9f15e684'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the pool token has permit
  for:
  - justification
  - what
- id: approve
  selector: '0xb9a6c52b608c7b4d6b78d75d49ca82cf9f15e684'
  fn: approve(address,uint256)
  says: the pool token has a direct approve
  for:
  - action
  - justification
- id: compare
  bytecode: '0xb9a6c52b608c7b4d6b78d75d49ca82cf9f15e684'
  has: '0x8873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614'
  says: the recovered address is masked and compared for equality with the owner argument
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: badsig
  bytecode: '0xb9a6c52b608c7b4d6b78d75d49ca82cf9f15e684'
  has: '0x45786f6669737761703a20494e56414c49445f5349474e4154555245'
  says: 'a mismatch reverts with ''Exofiswap: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: nofull1271
  bytecode: '0xb9a6c52b608c7b4d6b78d75d49ca82cf9f15e684'
  says: no ERC-1271 selector is pushed
  has: '0x631626ba7e'
  absent: true
  for:
  - justification
- id: factory
  call: '0xb9a6c52b608c7b4d6b78d75d49ca82cf9f15e684'
  fn: factory()(address)
  is: '0xdbA29F325ee52FA2B6D85692d98D3E52A34e443f'
  says: the pair's factory
  for:
  - what
- id: token0
  call: '0xb9a6c52b608c7b4d6b78d75d49ca82cf9f15e684'
  fn: token0()(address)
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: token0 is DAI
  for:
  - what
- id: token1
  call: '0xb9a6c52b608c7b4d6b78d75d49ca82cf9f15e684'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token1 is WETH
  for:
  - what
- id: supply
  call: '0xb9a6c52b608c7b4d6b78d75d49ca82cf9f15e684'
  fn: totalSupply()(uint256)
  is: '497699837457405849'
  says: LP tokens are held by liquidity providers at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b9a6c52b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Exofiswap DAI/WETH pool token (unverified; the only address constant is the factory): permit
    recovers once with all gas and reverts unless the result is the owner named in the call, no ERC-1271; a holder''s
    approve does the same act directly. Re-rated LOW -> INFORMATIONAL PQ-19. In use: nonzero LP supply and reserves,
    43 calls in the 90 days before the block. 14 other addresses run this code. Candidate on bytecode evidence.
    Refuter agreed; no correction by the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares the recovered signer with the owner argument (compare, badsig checks), no ERC-1271 selector, and direct approve (0x095ea7b3) remains: PQ-19"
  claims: "03fd5b52bc2ddfd5ae5568f230e9544bd0f4d7c7edd2672ce7bc010f32409fb7"
related: []
---

## What happens

This Exofiswap DAI/WETH pool token lets a holder approve a spender with an ECDSA permit signature. The recovered address must equal the named owner, so a holder whose account takes real code can no longer permit; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0xb9a6c52b608c7b4d6b78d75d49ca82cf9f15e684#code): permit recovers the signer and reverts with INVALID_SIGNATURE unless it equals the owner argument.

## Reviewer notes

### Mechanism

Unverified bytecode of a Uniswap V2 style pair (strings 'Exofiswap: ...', factory() returns 0xdba29f325ee52fa2b6d85692d98d3e52a34e443f). permit (0xd505accf) builds an EIP-712 digest (0x1901 prefix), calls precompile 0x01 with all remaining gas (GAS STATICCALL at 0x1d29), then requires recovered != 0 and recovered == the owner argument (DUP9 ... EQ at 0x1d87-0x1db5), else reverts 'Exofiswap: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the same allowance from msg.sender. Address constants: only 0xdba29f325ee52fa2b6d85692d98d3e52a34e443f (the factory, PUSH32 immutable); every PUSH20 is the 0xff..ff mask.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: fixed gas to the precompile: the recovery call passes GAS, all remaining gas.
- Ruled out: ERC-1271 path for owners with code: no isValidSignature selector (0x1626ba7e) in the code.
- Ruled out: pool not in use: totalSupply and reserves are nonzero at the block; 43 calls in the 90 days before it.
- Ruled out: 14 other addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
