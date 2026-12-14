---
id: contract-17c72828-signed-shortcut-lost
format: 2
title: WBTC/USDT LP holders of this Uniswap V2-named pair lose permit on real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17c728289dc722647900277172688ec7b9164e9b'
  code: bytecode
  code_url: https://etherscan.io/address/0x17c728289dc722647900277172688ec7b9164e9b#code
  copies: 2
  family: 4bd4ca942fe62f7f67a36f027e278cf9
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x17c728289dc722647900277172688ec7b9164e9b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0x17c728289dc722647900277172688ec7b9164e9b'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x17c728289dc722647900277172688ec7b9164e9b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x17c728289dc722647900277172688ec7b9164e9b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: ec-call
  bytecode: '0x17c728289dc722647900277172688ec7b9164e9b'
  has: 82805260015afa
  says: permit calls the ecrecover precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: owner-eq
  bytecode: '0x17c728289dc722647900277172688ec7b9164e9b'
  has: 8551169081151591826105cd575b50501561056f5761056c926128d2565b80f3
  says: the recovered address must be nonzero and (at 0x05cd) equal the owner argument before the allowance is written
  for:
  - evidence-1
  - justification
  - what
- id: sig-err
  bytecode: '0x17c728289dc722647900277172688ec7b9164e9b'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code carries the ''UniswapV2: INVALID_SIGNATURE'' error text'
  for:
  - evidence-1
- id: approve-caller
  bytecode: '0x17c728289dc722647900277172688ec7b9164e9b'
  has: 5b60243590336128d256
  says: approve calls the allowance writer with the caller as owner
  for:
  - evidence-3
  - justification
  - what
- id: name
  call: '0x17c728289dc722647900277172688ec7b9164e9b'
  fn: name()(string)
  is: Uniswap V2
  says: the LP token's name is Uniswap V2
  for:
  - what
- id: token0
  call: '0x17c728289dc722647900277172688ec7b9164e9b'
  fn: token0()(address)
  is: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  says: token0 of the pair is WBTC
  for:
  - what
- id: token1
  call: '0x17c728289dc722647900277172688ec7b9164e9b'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 of the pair is USDT
  for:
  - what
- id: factory
  call: '0x17c728289dc722647900277172688ec7b9164e9b'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: factory() answers the official Uniswap V2 factory, a constant the constructor wrote
  for:
  - notes
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0de0fa91b6dbab8c8503aaa2d1dfa91a192cb149'
  says: the official Uniswap V2 factory lists another address as its WBTC/USDT pair
  for:
  - notes
- id: reserves
  call: '0x17c728289dc722647900277172688ec7b9164e9b'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '22'
  - '47169'
  - '1764124499'
  says: the reserves last changed at timestamp 1764124499 (2025-11-26)
  for:
  - what
- id: supply
  call: '0x17c728289dc722647900277172688ec7b9164e9b'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the LP supply is 1,000 units
  for:
  - what
- id: zero-holds
  call: '0x17c728289dc722647900277172688ec7b9164e9b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: all 1,000 LP units sit at the zero address
  for:
  - what
- id: bal0
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x17c728289dc722647900277172688ec7b9164e9b'
  is: '22'
  says: the pair holds 22 units of WBTC
  for:
  - notes
- id: bal1
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x17c728289dc722647900277172688ec7b9164e9b'
  is: '47169'
  says: the pair holds 47,169 units of USDT
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x17c728289dc722647900277172688ec7b9164e9b'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: domain
  call: '0x17c728289dc722647900277172688ec7b9164e9b'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x143f63581f8356c3b6120ef266a3bf6e7ba0b608490bd38c5872a115fb2ff9f3'
  says: the domain separator the test permit was signed over
  for:
  - evidence-2
- id: typehash
  call: '0x17c728289dc722647900277172688ec7b9164e9b'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: permit signs the EIP-2612 Permit typehash
  for:
  - evidence-2
- id: nonce
  call: '0x17c728289dc722647900277172688ec7b9164e9b'
  fn: nonces(address)(uint256)
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0'
  says: the test owner's nonce is 0, the one the test permit used
  for:
  - evidence-2
- id: permit-ok
  call: '0x17c728289dc722647900277172688ec7b9164e9b'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b43a64fdec72479a5ab928d47986669fa806d8ee526b6bd2c059955c37bf80dca68df6f039ec1b6a4dc49abc63ddb2e3b1b9b3d227c76ef3cc46cf99de331d4c0'
  is: ''
  says: a permit signed by the named owner is accepted at the block
  for:
  - evidence-2
  - what
- id: permit-wrong-owner
  call: '0x17c728289dc722647900277172688ec7b9164e9b'
  data: '0xd505accf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b43a64fdec72479a5ab928d47986669fa806d8ee526b6bd2c059955c37bf80dca68df6f039ec1b6a4dc49abc63ddb2e3b1b9b3d227c76ef3cc46cf99de331d4c0'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same signature under another owner reverts with the permit error
  for:
  - evidence-2
  - what
- id: approve-direct
  call: '0x17c728289dc722647900277172688ec7b9164e9b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: the permit owner approves the same spender by a direct call, with no signature
  for:
  - evidence-3
  - justification
  - what
- id: code
  code: '0x17c728289dc722647900277172688ec7b9164e9b'
  is: contract
  bytes: 11498
  says: the address runs 11,498 bytes of its own code
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28
  says: the change still recovers an account that holds an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-17c72828, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit compares the ecrecover result with the owner, approve direct; LP supply is only the zero-address minimum and reserves date read at the block"
  claims: "21774fae9c67144d7f371952e351fc30ca9c143eae160fc917aef40117e0f756"
related: []
---

## What happens

This WBTC/USDT pair's LP token, named Uniswap V2, accepts a permit only if an ECDSA signature recovers to the owner. An owner on real code loses permit but keeps approve; EIP-7702 delegations still sign. Dormant: its only LP supply is the 1,000-unit minimum at the zero address.

## Evidence

- [The code](https://etherscan.io/address/0x17c728289dc722647900277172688ec7b9164e9b#code) is unverified; permit recovers the signer with ecrecover and requires the owner named in the call.
- [The code](https://etherscan.io/address/0x17c728289dc722647900277172688ec7b9164e9b#code) accepts a valid permit at the block and reverts with 'UniswapV2: INVALID_SIGNATURE' for another owner.
- [The code](https://etherscan.io/address/0x17c728289dc722647900277172688ec7b9164e9b#code) sets the caller's own allowance in approve, with no signature.

## Reviewer notes

### Mechanism

Unverified code, 11,498 bytes, no DELEGATECALL; a UniswapV2Pair-style contract. permit (0xd505accf) checks the deadline, reads DOMAIN_SEPARATOR (slot 3) and nonces[owner] (slot 4, incremented), hashes the EIP-2612 Permit typehash, calls the precompile at 0x01 with all remaining gas (0x0531-0x0534), requires a nonzero result equal to the owner argument (0x0553-0x0563, 0x05cd), else reverts 'UniswapV2: INVALID_SIGNATURE', then writes the allowance (0x28d2, slot 2). approve (0x1921) calls the same writer with CALLER as owner. permit reads no lock, pause or role. The constructor writes the official Uniswap V2 factory address into slot 6 (what factory() returns) and CALLER into slot 5, which gates initialize and a flag setter 0x44d931c2. The reserve-token transfer helper (0x24ce), on mainnet, sends all but one unit of an output to the slot-5 address unless the recipient is flagged; it does not touch permit or approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A fixed gas amount: the precompile gets all remaining gas; no replay is listed for this code.
- Ruled out: A signature checked later: the permit is checked in the call that writes the allowance.
- Ruled out: A missing direct path: approve writes the same allowance and returns true at the block.
- Ruled out: A proxy or unused master: its own code, no DELEGATECALL; token0 WBTC and token1 USDT are set.
- Ruled out: A real Uniswap V2 pair: factory() is a constructor constant; the official factory lists 0x0de0fa91b6dbab8c8503aaa2d1dfa91a192cb149 for WBTC/USDT.
- Ruled out: A closed path: dormant, not closed. LP supply is 1,000, all at the zero address; it holds 22 units of WBTC and 47,169 of USDT; permit stays callable.
- Ruled out: The output diversion to the deployer is the deployer's design, not a signature issue nor a fault anyone could use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
