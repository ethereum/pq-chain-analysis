---
id: contract-2c44abde-signed-shortcut-lost
format: 2
title: This token's permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder whose account takes real code can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c44abde2d5485620d3a1b0f57d75f5bce14c01e'
  code: bytecode
  code_url: https://etherscan.io/address/0x2c44abde2d5485620d3a1b0f57d75f5bce14c01e#code
  copies: 7
  family: 069a34f8604bb8b296a7285b4beb86bc
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders and integrators that permit fails for accounts with real code, and that approve still works.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x2c44abde2d5485620d3a1b0f57d75f5bce14c01e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function of EIP-2612
  for:
  - what
- id: ecr
  bytecode: '0x2c44abde2d5485620d3a1b0f57d75f5bce14c01e'
  has: 60015afa156109ce57
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x2c44abde2d5485620d3a1b0f57d75f5bce14c01e'
  has: 6001600160a01b03168015159081611106575b506118bc565b612016565b6001600160a01b03841614
  says: the recovered address must be non-zero and equal the owner argument
  for:
  - action
  - evidence-1
  - what
- id: approve
  bytecode: '0x2c44abde2d5485620d3a1b0f57d75f5bce14c01e'
  has: 5b602435903361201656
  says: approve passes the caller as owner to the internal approve routine
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x2c44abde2d5485620d3a1b0f57d75f5bce14c01e'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: factory
  call: '0x2c44abde2d5485620d3a1b0f57d75f5bce14c01e'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: factory() returns a non-zero factory address set when the pair was made
  for:
  - notes
- id: token0
  call: '0x2c44abde2d5485620d3a1b0f57d75f5bce14c01e'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0() returns WETH, so the pair was initialized at this address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2c44abde, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified pair code, read from its bytes: the LP token''s permit requires a non-zero recovered
    owner, with no ERC-1271 path, beside approve for the caller; the pair is set up. Re-rated from LOW to INFORMATIONAL
    (PQ-19), a migration notice; a candidate at bytecode level. The refuter agreed after one read; no correction
    by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LP permit requires a non-zero ecrecover result equal to the owner (ecr, match); approve direct (approve); no ERC-1271 (no1271); pair set up (factory, token0)"
  claims: "118b1de9c2743aae4262062a4fc582093c8a7dc3a323f3472df695906f949b29"
related: []
---

## What happens

A holder can let a spender use its tokens by calling approve or by signing a permit with ECDSA. The permit requires the recovered address to equal the owner and has no ERC-1271 path. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit.

## Evidence

- The [bytecode](https://etherscan.io/address/0x2c44abde2d5485620d3a1b0f57d75f5bce14c01e#code) checks the permit signer with ecrecover against the owner; approve sets the caller's own allowance.

## Reviewer notes

### Mechanism

Unverified code; read from the runtime bytecode. permit (selector 0xd505accf) checks the deadline against the block time, increments the owner's nonce, builds the EIP-712 digest from the stored domain separator, and calls the ecrecover precompile (address 1) with all gas. It then requires the recovered address to be non-zero and equal to the owner argument, else reverts with 'UniswapV2: INVALID_SIGNATURE', and writes the allowance through the same internal approve routine that approve (0x095ea7b3) calls with the caller as owner. So the same allowance can be set by a direct call. No other guard (pause flag, window) sits on the permit path. The code holds no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the bytes 1626ba7e are absent from the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS, all remaining gas.
- Ruled out: the address being unused implementation code: factory() and token0() return non-zero addresses at the block, so the pair was initialized here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
