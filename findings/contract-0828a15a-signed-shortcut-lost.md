---
id: contract-0828a15a-signed-shortcut-lost
format: 2
title: 'Ballswap USDC/WETH pool: permit stops for holders whose accounts take real code'
status: candidate
severity: INFORMATIONAL
justification: Only the gasless permit is lost for a holder that moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0828a15a3015ba8307a58172e4b984b061364843'
  code: bytecode
  code_url: https://etherscan.io/address/0x0828a15a3015ba8307a58172e4b984b061364843#code
  copies: 16
  family: 2a54f95b1a2de0d4564498e31101c2a1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell liquidity holders to approve directly, not by permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0828a15a3015ba8307a58172e4b984b061364843'
  fn: name()(string)
  is: Ballswap
  says: the token names itself Ballswap
  for:
  - what
- id: token0
  call: '0x0828a15a3015ba8307a58172e4b984b061364843'
  fn: token0()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: token0 of the pair is USDC
  for:
  - what
- id: token1
  call: '0x0828a15a3015ba8307a58172e4b984b061364843'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 of the pair is WETH
  for:
  - what
- id: permit-sel
  selector: '0x0828a15a3015ba8307a58172e4b984b061364843'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: permit-cmp
  bytecode: '0x0828a15a3015ba8307a58172e4b984b061364843'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415801561274e57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b6127c057
  says: after the ecrecover call, permit requires the recovered address to be non-zero and equal to the owner argument,
    else it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-rejects
  call: '0x0828a15a3015ba8307a58172e4b984b061364843'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x28f45459febe1de603cb7df759c4d08b5ac8a5c6'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'BallswapV1: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the owner reverts with INVALID_SIGNATURE
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x0828a15a3015ba8307a58172e4b984b061364843'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x28f45459febe1de603cb7df759c4d08b5ac8a5c6'
  is: true
  says: a holder can approve by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: permit-tx
  tx: '0xfb043bedb239fd97066547929ebc8a62ac1395ac5f407fc3602d66f5579e2731'
  to: '0x1ba8775147a8eb7df194a4d169c1d26e61aaeb5e'
  ok: true
  says: a 2022 removeLiquidityETHWithPermit call through the router succeeded
  for:
  - evidence-2
- id: permit-log
  logs: '0x0828a15a3015ba8307a58172e4b984b061364843'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 14256155
  to: 14256155
  topics:
  - '0x00000000000000000000000028f45459febe1de603cb7df759c4d08b5ac8a5c6'
  - '0x0000000000000000000000001ba8775147a8eb7df194a4d169c1d26e61aaeb5e'
  count: 1
  says: in that block this pair logged one Approval from the signer to the router, which the permit sets
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0828a15a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2-style Ballswap USDC/WETH pair; read from bytecode, so the card stays a
    candidate. permit requires the recovered signer to be the owner (BallswapV1: INVALID_SIGNATURE), forwards all
    gas and has no ERC-1271 path; approve stays open. A signed shortcut only: PQ-19, re-rated LOW to INFORMATIONAL.
    Fix: holders moving to real code approve directly. Author and refuter agree; the reader confirmed the code hash
    at the block matches the dossier''s; no correction by the reader.'
- who: "reader-47"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-cmp bytecode requires recovered==owner, a dummy permit reverts 'BallswapV1: INVALID_SIGNATURE', approve from the signer returns true; no 1626ba7e/20c13b0b in code"
  claims: "389b3b7c6df146496e28cab37ab70db778b8fda335ef1204ced54cad0aad6dbe"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires recovered==owner (bytecode pattern and a dummy permit reverting BallswapV1: INVALID_SIGNATURE) and approve works unsigned; the 2022 router permit tx and its Approval log re-read ok"
  claims: "389b3b7c6df146496e28cab37ab70db778b8fda335ef1204ced54cad0aad6dbe"
related: []
---

## What happens

This Ballswap pool token for USDC and WETH accepts a permit: an ECDSA signature whose recovered address must be the owner named in the call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- The [contract code](https://etherscan.io/address/0x0828a15a3015ba8307a58172e4b984b061364843#code) reverts a permit with "BallswapV1: INVALID_SIGNATURE" unless the recovered address is the named owner.
- A [real transaction](https://etherscan.io/tx/0xfb043bedb239fd97066547929ebc8a62ac1395ac5f407fc3602d66f5579e2731) removed liquidity through Ballswap's router with a signed permit.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 style pair (revert strings BallswapV1). permit (selector 0xd505accf) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (GAS STATICCALL at pc 0x26c8), then requires recovered != 0 and recovered == owner (pc 0x26e7-0x2752), else reverts BallswapV1: INVALID_SIGNATURE. A test call with a dummy signature reverts with that reason. approve (0x095ea7b3) sets the allowance for msg.sender without a signature; a call from the 2022 permit signer returns true at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount: the recovery gets all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a signature held by another party and rechecked later: permit is used at once by the caller; nothing stored is rechecked.
- Ruled out: the 2022 permit signer 0x28f45459febe1de603cb7df759c4d08b5ac8a5c6 holds an EIP-7702 delegation at the block, which EIP-8151 still recovers.
- Ruled out: 15 other addresses run the same code; this card covers this address only.

### Questions

- Who holds this pool's liquidity tokens (users or the deployer)? Only Transfer logs show it, so whose money it is stays open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
