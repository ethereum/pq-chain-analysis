---
id: contract-3b85851a-signed-shortcut-lost
format: 2
title: RoboDex V2 FLOW/WETH LP holders with real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an LP holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b85851a69057c90d7842e23d7ca43a9cc06bb0d'
  code: bytecode
  code_url: https://etherscan.io/address/0x3b85851a69057c90d7842e23d7ca43a9cc06bb0d#code
  copies: 3
  family: 74862467528b6bc65e97c13437ceee5f
  upgradeable: 'no'
value:
  usd: 319
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x3b85851a69057c90d7842e23d7ca43a9cc06bb0d'
  fn: name()(string)
  is: RoboDex V2
  says: the LP token's name is RoboDex V2
  for:
  - what
- id: token0
  call: '0x3b85851a69057c90d7842e23d7ca43a9cc06bb0d'
  fn: token0()(address)
  is: '0x3ec2d841927efc512a8618bae208572a6c88fab5'
  says: token0 of the pool is 0x3ec2d841
  for:
  - what
- id: token0-name
  call: '0x3ec2d841927efc512a8618bae208572a6c88fab5'
  fn: name()(string)
  is: FLOW
  says: token0 is named FLOW
  for:
  - what
- id: token1
  call: '0x3b85851a69057c90d7842e23d7ca43a9cc06bb0d'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 of the pool is WETH
  for:
  - what
- id: permit
  selector: '0x3b85851a69057c90d7842e23d7ca43a9cc06bb0d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x3b85851a69057c90d7842e23d7ca43a9cc06bb0d'
  has: 82805260015afa15610504
  says: permit calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-match
  bytecode: '0x3b85851a69057c90d7842e23d7ca43a9cc06bb0d'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'permit reverts with UniswapV2: INVALID_SIGNATURE when the recovered address is not the owner'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x3b85851a69057c90d7842e23d7ca43a9cc06bb0d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - action
  - what
- id: approve-direct
  bytecode: '0x3b85851a69057c90d7842e23d7ca43a9cc06bb0d'
  has: '6024359033611990'
  says: approve passes the caller as owner to the same internal approve that permit uses
  for:
  - action
  - justification
  - what
- id: reserves
  call: '0x3b85851a69057c90d7842e23d7ca43a9cc06bb0d'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '63834848272995078321884926787218'
  - '176639221887040175'
  - '1770957431'
  says: the pool's reserves are 63.8 trillion FLOW and 0.1766 WETH, last changed at 1770957431 (2026-02-13)
  for:
  - evidence-2
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b85851a69057c90d7842e23d7ca43a9cc06bb0d'
  is: '176639221887040175'
  says: the pool holds 0.1766 WETH
  for:
  - evidence-2
- id: no-proxy
  storage: '0x3b85851a69057c90d7842e23d7ca43a9cc06bb0d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3b85851a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified RoboDex V2 FLOW/WETH pair whose LP permit accepts only an ECDSA signature from
    the holder, beside a direct approve: INFORMATIONAL under PQ-19 (was LOW). Bytecode, so a candidate. Refuter
    agreed; it noted that a holder with code hits a different revert message, which the card does not claim otherwise.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26438999: permit recovers via ecrecover and reverts with INVALID_SIGNATURE, no 1271 path, approve takes CALLER into the same _approve (0x1990)"
  claims: "238ff7c16457991a2e8f677b6fa98d64e650ba80aa03cf45d5acb7ac8e29e745"
related: []
---

## What happens

This RoboDex V2 pool holds FLOW and WETH and issues LP tokens with a permit that accepts only an ECDSA signature from the holder. A holder whose account takes real code can no longer sign a permit; approve by a direct call keeps working, and an EIP-7702 delegation still signs.

## Evidence

- The [contract code](https://etherscan.io/address/0x3b85851a69057c90d7842e23d7ca43a9cc06bb0d#code) recovers the permit signer with ecrecover and reverts with INVALID_SIGNATURE unless it is the owner.
- The [pool](https://etherscan.io/address/0x3b85851a69057c90d7842e23d7ca43a9cc06bb0d) holds 0.1766 WETH; its reserves last changed on 2026-02-13.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 style pair (name() RoboDex V2, symbol RBIF-V2, token0 FLOW 0x3ec2d841, token1 WETH). permit (0xd505accf) checks the deadline, increments nonces[owner], builds the EIP-712 digest with PERMIT_TYPEHASH and a per-chain-id cached domain separator, rejects high s and v other than 27/28, then calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL at 0x445, all gas forwarded). A zero result reverts with 'ECDSA: invalid signature'; a result different from owner reverts with 'UniswapV2: INVALID_SIGNATURE'; otherwise it calls the internal _approve. approve (0x095ea7b3) calls the same _approve with CALLER as owner. There is no ERC-1271 path. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it; approve, transfer and transferFrom still work for it.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so the higher recovery price does not break it.
- Ruled out: a rated issue: no other party holds a signature that the contract re-checks later; the permit only sets an allowance the holder can also set directly.
- Ruled out: an upgrade path: the EIP-1967 implementation slot is empty and the code has no upgradeTo.
- Ruled out: who holds the LP tokens: not read (needs logs); whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
