---
id: contract-9d98ce03-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; approving by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d98ce031f558224ddd6e1786f0da64b183747b7'
  code: bytecode
  code_url: https://etherscan.io/address/0x9d98ce031f558224ddd6e1786f0da64b183747b7#code
  copies: 2
  family: 3c16897ca1ee6307b39433e398946612
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by calling approve directly instead of signing a permit once a holder's account takes real
  code.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x9d98ce031f558224ddd6e1786f0da64b183747b7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: sel-approve
  selector: '0x9d98ce031f558224ddd6e1786f0da64b183747b7'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - action
  - evidence-2
- id: no-1271
  selector: '0x9d98ce031f558224ddd6e1786f0da64b183747b7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - notes
- id: ecrecover
  bytecode: '0x9d98ce031f558224ddd6e1786f0da64b183747b7'
  has: 60015afa156106445773ffffffffffffffffffffffffffffffffffffffff85511690811515918261063a575b5050156105dc57
  says: permit calls the ecrecover precompile with all gas, requires a nonzero recovered address and reverts at
    0x05dc otherwise
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0x9d98ce031f558224ddd6e1786f0da64b183747b7'
  has: 5b14905038806105c956
  says: the recovered address is compared for equality with the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x9d98ce031f558224ddd6e1786f0da64b183747b7'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the failing branch reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: approve
  bytecode: '0x9d98ce031f558224ddd6e1786f0da64b183747b7'
  has: 5b602435903361312856
  says: approve calls the internal approve with the caller as owner and no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token0
  call: '0x9d98ce031f558224ddd6e1786f0da64b183747b7'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0x9d98ce031f558224ddd6e1786f0da64b183747b7'
  fn: token1()(address)
  is: '0x514910771af9ca656af840dff83e8264ecf986ca'
  says: token1 is LINK
  for:
  - what
- id: supply
  call: '0x9d98ce031f558224ddd6e1786f0da64b183747b7'
  fn: totalSupply()(uint256)
  is: '1000'
  says: 1,000 liquidity tokens exist
  for:
  - what
- id: zero-bal
  call: '0x9d98ce031f558224ddd6e1786f0da64b183747b7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds all 1,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d98ce03, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified pair calling itself Uniswap V2 (WETH/LINK), not the one the Uniswap factory registers.
    Its LP token''s permit recovers the holder with ecrecover, forwarding all gas, with no ERC-1271 path; approve
    by a direct call stays open. Only the 1,000 minimum-liquidity tokens exist, at the zero address, and mint stays
    open. A migration notice (PQ-19, INFORMATIONAL, was LOW); a candidate on bytecode evidence. Refuter agreed;
    no corrections.'
- who: "reader-52"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit requires ecrecover to equal the owner beside a direct approve (all checks ok at block 26438999); fits PQ-19, no ERC-1271 path, no duplicate filed"
  claims: "3461af3241fe988a84bf93eec068c5b7c20811618fe49a3bc64468ac2b749920"
related: []
---

## What happens

This unverified WETH/LINK pool issues liquidity tokens whose permit approves a spender on the holder's ECDSA signature. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. At the block all 1,000 of its tokens sit at the zero address.

## Evidence

- [Permit](https://etherscan.io/address/0x9d98ce031f558224ddd6e1786f0da64b183747b7#code) recovers the signer with ecrecover and reverts with INVALID_SIGNATURE unless it is the owner.
- The same [code](https://etherscan.io/address/0x9d98ce031f558224ddd6e1786f0da64b183747b7#code) has an approve that sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. permit (selector 0xd505accf, entry 0x040c) checks the deadline, increments nonces[owner], builds the EIP-712 digest with PERMIT_TYPEHASH 0x6e71edae... and calls the ecrecover precompile (address 1) with all remaining gas (0x059e). It requires the recovered address to be nonzero and equal to the owner argument (0x05c1, 0x063a), else reverts 'UniswapV2: INVALID_SIGNATURE'; on success it jumps to the internal approve at 0x3128, which writes allowance[owner][spender] and emits Approval. approve (0x095ea7b3, entry 0x1ae4) calls the same 0x3128 with CALLER as owner, so a holder with real code can still approve directly. No ERC-1271 path. token0 is WETH and token1 LINK; totalSupply is 1,000 and all of it is held by the zero address at the block, so no account holds liquidity tokens today, but mint stays open to anyone who deposits.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the selector isValidSignature(bytes32,bytes) is absent from the code and permit compares the recovered address only.
- Ruled out: a closed path: permit has no pause or owner gate before the recovery (entry 0x040c to 0x05a1); new holders can appear through mint.
- Ruled out: a fixed gas amount: the recovery call passes GAS (all remaining gas), so nothing breaks at activation.
- Ruled out: the other copy of this code (family of 2 addresses) is not this card; only this address's state was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
