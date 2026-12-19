---
id: contract-4bd2009a-signed-shortcut-lost
format: 2
title: Liquidity providers whose accounts take real code lose this pair's permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder whose account takes real code; approve by direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4bd2009aa41fbb41828668b9143dc59605ad588c'
  code: bytecode
  code_url: https://etherscan.io/address/0x4bd2009aa41fbb41828668b9143dc59605ad588c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Call approve from the holder's own account instead of signing a permit once that account takes real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x4bd2009aa41fbb41828668b9143dc59605ad588c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
  - whose
- id: ecrecover-call
  bytecode: '0x4bd2009aa41fbb41828668b9143dc59605ad588c'
  has: '6000600182868686604051'
  says: permit pushes the ecrecover precompile address 1 as the call target
  for:
  - evidence-1
- id: gas-all
  bytecode: '0x4bd2009aa41fbb41828668b9143dc59605ad588c'
  has: 5afa1580156128ad57
  says: the recovery is a STATICCALL that forwards all remaining gas
  for:
  - notes
- id: recover-owner
  bytecode: '0x4bd2009aa41fbb41828668b9143dc59605ad588c'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415801561292157508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address must be nonzero and equal the owner argument of permit
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x4bd2009aa41fbb41828668b9143dc59605ad588c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the pair never asks an owner with code through ERC-1271
  for:
  - what
- id: approve
  call: '0x4bd2009aa41fbb41828668b9143dc59605ad588c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x7a250d5630B4cF539739dF2C5dAcb4c659F2488D'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: any holder can approve a spender by a direct call, without a signature
  for:
  - action
  - justification
  - what
- id: pair-name
  call: '0x4bd2009aa41fbb41828668b9143dc59605ad588c'
  fn: name()(string)
  is: Uniswap V2
  says: the contract names itself Uniswap V2
  for:
  - what
- id: token0
  call: '0x4bd2009aa41fbb41828668b9143dc59605ad588c'
  fn: token0()(address)
  is: '0x6bfDB6f4E65Ead27118592A41eB927cEa6956198'
  says: token0 is the FMC token
  for:
  - what
- id: token1
  call: '0x4bd2009aa41fbb41828668b9143dc59605ad588c'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token1 is WETH
  for:
  - what
- id: fmc
  call: '0x6bfdb6f4e65ead27118592a41eb927cea6956198'
  fn: symbol()(string)
  is: FMC
  says: token0's symbol is FMC
  for:
  - what
- id: supply
  call: '0x4bd2009aa41fbb41828668b9143dc59605ad588c'
  fn: totalSupply()(uint256)
  is: '93273790530888150455'
  says: liquidity tokens have been minted to liquidity providers
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4bd2009a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-19: a Uniswap V2 style FMC/WETH pair whose permit is ECDSA-only, while
    approve still works by direct call. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show permit staticcalls precompile 1 and requires a nonzero result equal to the owner argument, with no isValidSignature; a direct approve call returns true; pair is FMC/WETH"
  claims: "cfb7778f66d70068dd5cd664814b9aad65a7fa2c1561cc85b92b0aab556a9cd1"
related: []
---

## What happens

This Uniswap V2 style pair of FMC and WETH lets a liquidity token holder approve a spender with an ECDSA permit signature. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve by direct call stays open.

## Evidence

- The pair's [bytecode](https://etherscan.io/address/0x4bd2009aa41fbb41828668b9143dc59605ad588c#code) has permit, which recovers the signer and reverts unless it equals the owner named in the call.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) checks the deadline, builds the EIP-712 digest with PERMIT_TYPEHASH and the owner's nonce, and calls the ecrecover precompile (address 1) with all remaining gas (GAS STATICCALL). It then requires recovered != 0 and recovered == the owner argument, else reverts 'UniswapV2: INVALID_SIGNATURE', and sets the allowance. approve (0x095ea7b3) sets the caller's allowance with no signature. The code is unverified; read from the bytecode at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the call forwards all gas (GAS STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
