---
id: contract-0381c77e-signed-shortcut-lost
format: 2
title: DIFX pool token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed permit and keeps approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0381c77ec17f51482a5a3e5b01be6e0e2f551950'
  project: difx
  code: bytecode
  code_url: https://etherscan.io/address/0x0381c77ec17f51482a5a3e5b01be6e0e2f551950#code
  copies: 9
  family: c9460869860eb73de3a3dc259876ce1d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve instead of signing a permit before moving a holder account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0381c77ec17f51482a5a3e5b01be6e0e2f551950'
  fn: name()(string)
  is: DIFX LP
  says: the pool token is named DIFX LP on chain
  for:
  - project
  - what
- id: token0
  call: '0x0381c77ec17f51482a5a3e5b01be6e0e2f551950'
  fn: token0()(address)
  is: '0x7d5f9a5e7bd2e10c348ee5d786ce212296281ffe'
  says: the pool's first token is ROBOFI
  for:
  - what
- id: token1
  call: '0x0381c77ec17f51482a5a3e5b01be6e0e2f551950'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: pair
  call: '0xe5aaa01c4732d6b20cbb8522803f84a2cdf96334'
  fn: getPair(address,address)(address)
  args:
  - '0x7d5f9a5e7bd2e10c348ee5d786ce212296281ffe'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x0381c77ec17f51482a5a3e5b01be6e0e2f551950'
  says: the factory lists this address as the ROBOFI-WETH pool
  for:
  - what
- id: supply
  call: '0x0381c77ec17f51482a5a3e5b01be6e0e2f551950'
  fn: totalSupply()(uint256)
  is: '1000'
  says: 1,000 pool tokens exist
  for:
  - what
- id: burned
  call: '0x0381c77ec17f51482a5a3e5b01be6e0e2f551950'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: all 1,000 are held by the zero address, the liquidity locked at creation
  for:
  - what
- id: permit-sel
  selector: '0x0381c77ec17f51482a5a3e5b01be6e0e2f551950'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x0381c77ec17f51482a5a3e5b01be6e0e2f551950'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - what
- id: approve
  call: '0x0381c77ec17f51482a5a3e5b01be6e0e2f551950'
  fn: approve(address,uint256)(bool)
  args:
  - '0x46b90d5fcc6b41244946dda1862e7c90f5a6006f'
  - '1'
  from: '0x494e2b162684d3fe0a84ca6114e955efa664a5f1'
  is: 'true'
  says: a holder can call approve directly, with no signature
  for:
  - action
  - justification
  - what
- id: permit-ecdsa
  bytecode: '0x0381c77ec17f51482a5a3e5b01be6e0e2f551950'
  has: 5afa158015611676573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906116ac5750886001600160a01b031681
  says: the precompile is called with all remaining gas and the recovered address must be non-zero and equal the
    owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x0381c77ec17f51482a5a3e5b01be6e0e2f551950'
  has: 444946583a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert reason DIFX: INVALID_SIGNATURE'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x0381c77ec17f51482a5a3e5b01be6e0e2f551950'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - what
- id: tx-permit
  tx: '0x8e3551f764bd6221c524cdf7b4b4d9567e36a8d52e3aaed57a1bd36b75a207a7'
  to: '0x46b90d5fcc6b41244946dda1862e7c90f5a6006f'
  ok: true
  says: a 2020 call to the router's remove-liquidity-with-permit succeeded
  for:
  - evidence-2
- id: permit-log
  logs: '0x0381c77ec17f51482a5a3e5b01be6e0e2f551950'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x000000000000000000000000494e2b162684d3fe0a84ca6114e955efa664a5f1'
  - '0x00000000000000000000000046b90d5fcc6b41244946dda1862e7c90f5a6006f'
  from: 11466555
  to: 11466555
  count: 1
  says: in that block the pool approved the router for the signer, the permit's Approval
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0381c77e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DIFX''s ROBOFI-WETH pool (unverified code, a Uniswap V2 copy, read from the bytecode; its on-chain
    token name is DIFX LP): permit reverts unless ECDSA recovers the owner, with no other way to accept a signature,
    and approve needs none. A holder whose account takes real code loses only the signed way: a migration notice
    (PQ-19), re-rated from the old LOW to INFORMATIONAL. Dormant: only the 1,000 pool tokens locked at creation
    exist, it holds 10 wei of WETH, and nobody called it in 90 days. A candidate: unverified code. The refuter agreed.
    Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (permit-ecdsa bytecode, DIFX: INVALID_SIGNATURE); approve works directly (call true); no 1271; cited tx is removeLiquidityETHWithPermit; no other card"
  claims: "447b5b4012c238da10011986bf77533fdcb573062901376ce6e60c445b0509e8"
related: []
---

## What happens

This DIFX pool for ROBOFI and WETH lets holders of its pool token approve a spender by ECDSA-signed permit or by calling approve. Once a holder's account takes real code, its permits are refused; an EIP-7702 delegation keeps working. No one holds its pool token today beyond 1,000 locked units.

## Evidence

- [permit](https://etherscan.io/address/0x0381c77ec17f51482a5a3e5b01be6e0e2f551950#code) recovers the signer with ecrecover and reverts with DIFX: INVALID_SIGNATURE unless it is the owner named in the call.
- A [2020 withdrawal](https://etherscan.io/tx/0x8e3551f764bd6221c524cdf7b4b4d9567e36a8d52e3aaed57a1bd36b75a207a7) through a router used a signed permit for the holder's pool tokens.

## Reviewer notes

### Mechanism

Unverified code, a Uniswap V2 pair fork whose revert strings say DIFX. permit (0xd505accf) builds the EIP-712 digest with PERMIT_TYPEHASH (PUSH32 at 0x1588), calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x1665-0x1666), then requires the recovered address to be non-zero and equal to the owner argument (0x1685-0x16a2), else reverts DIFX: INVALID_SIGNATURE; it then sets the allowance. approve (0x095ea7b3) sets the caller's allowance with no signature; a read-only call of approve from the 2020 permit signer returns true. The pair is registered in its factory 0xe5aa…6334 for ROBOFI (0x7d5f…1ffe) and WETH; totalSupply is 1,000, all held by the zero address (the minimum liquidity locked at creation), reserves 100,000 ROBOFI units and 10 wei WETH, last updated at the block of the 2020 withdrawal.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path: the code has no isValidSignature selector and permit compares the recovered address directly.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x1665), so the new price breaks nothing by itself.
- Ruled out: a proxy or upgrade: the tool reads the address as not upgradeable; it is a pair registered in its factory, not an implementation.
- Ruled out: the 8 other addresses with the same code were not read here; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
