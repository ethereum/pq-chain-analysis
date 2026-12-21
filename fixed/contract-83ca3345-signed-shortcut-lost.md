---
id: contract-83ca3345-signed-shortcut-lost
format: 2
title: Legoswap pool token permit fails for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x83ca334510c31aa6eb606e4a7c179987c2d922a2'
  code: bytecode
  code_url: https://etherscan.io/address/0x83ca334510c31aa6eb606e4a7c179987c2d922a2#code
  copies: 2
  family: fbd53a64de17fcb9ea262864a82a152f
  upgradeable: 'no'
value:
  usd: 3412
  basis: held
activity:
  txs_90d: 872
impact: liveness
action: Tell pool token holders to call approve directly, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x83ca334510c31aa6eb606e4a7c179987c2d922a2'
  fn: name()(string)
  is: Legoswap
  says: the pool token is named Legoswap
  for:
  - what
- id: token0
  call: '0x83ca334510c31aa6eb606e4a7c179987c2d922a2'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0x83ca334510c31aa6eb606e4a7c179987c2d922a2'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: token1 is USDT
  for:
  - what
- id: permit
  selector: '0x83ca334510c31aa6eb606e4a7c179987c2d922a2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x83ca334510c31aa6eb606e4a7c179987c2d922a2'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigerr
  bytecode: '0x83ca334510c31aa6eb606e4a7c179987c2d922a2'
  has: 4c65676f737761703a20494e56414c49445f5349474e4154555245
  says: 'the code reverts with ''Legoswap: INVALID_SIGNATURE'' when the recovered signer does not match'
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x83ca334510c31aa6eb606e4a7c179987c2d922a2'
  has: ffffffffffffffffe081019281900390910190855afa
  says: the signature is recovered by a static call to the precompile with all remaining gas
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-83ca3345, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Legoswap WETH/USDT pool (unverified, Uniswap V2 shape): permit checks only ecrecover with all
    gas (no ERC-1271); a holder whose account takes real code can still approve directly. Re-rated from LOW to INFORMATIONAL
    PQ-19. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The pair's permit recovers the owner through the ecrecover precompile with all remaining gas and reverts INVALID_SIGNATURE on mismatch (re-checked by an eth_call with a fresh key's permit at the block: passes, and reverts on a changed value), approve is a direct path and no ERC-1271 path exists, so PQ-19, migration-notice, INFORMATIONAL and liveness follow the rules."
  claims: "69a3c5f0fcab772552bc71f80049210b3782f315cafd448cd133c9090a75b789"
related: []
---

## What happens

This Legoswap WETH/USDT pool's token takes approvals signed with ECDSA through permit. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- The [code](https://etherscan.io/address/0x83ca334510c31aa6eb606e4a7c179987c2d922a2#code) has permit, which recovers the signer and reverts with INVALID_SIGNATURE, and a direct approve.

## Reviewer notes

### Mechanism

Uniswap V2 style pair (name Legoswap, symbol LEGO-V1). permit (0xd505accf, unverified bytecode) checks the deadline, increments the owner's nonce, builds the EIP-712 digest and calls the ecrecover precompile with all remaining gas (GAS STATICCALL); it requires the recovered address to be non-zero and equal to owner, else reverts 'Legoswap: INVALID_SIGNATURE', then sets the allowance. approve (0x095ea7b3) sets the caller's allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the code has no isValidSignature selector; the recovered address is compared with owner only.
- Ruled out: fixed gas: the precompile call passes GAS (all remaining gas), no constant 3,000 in the code.
- Ruled out: path closed: the pool is in use (872 transactions in 90 days per the study's data) and holds reserves at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
