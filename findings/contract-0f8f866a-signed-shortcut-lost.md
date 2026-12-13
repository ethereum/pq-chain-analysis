---
id: contract-0f8f866a-signed-shortcut-lost
format: 2
title: Pool LP holders whose accounts take real code lose signed permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f8f866abc56c0f6c5cde1bd90bef7a9951dcba5'
  code: bytecode
  code_url: https://etherscan.io/address/0x0f8f866abc56c0f6c5cde1bd90bef7a9951dcba5#code
  copies: 8
  family: 70abe8c68552821d6d66b18e39992ee7
  upgradeable: 'no'
value:
  usd: 6
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Approve spenders with a direct approve call instead of a signed permit once your account takes real code.
evidence_level: bytecode
checks:
- id: token0
  call: '0x0f8f866abc56c0f6c5cde1bd90bef7a9951dcba5'
  fn: token0()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: token1
  call: '0x0f8f866abc56c0f6c5cde1bd90bef7a9951dcba5'
  fn: token1()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pool's second token is USDT
  for:
  - what
- id: permit-sel
  selector: '0x0f8f866abc56c0f6c5cde1bd90bef7a9951dcba5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0x0f8f866abc56c0f6c5cde1bd90bef7a9951dcba5'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - justification
  - what
- id: approve-body
  bytecode: '0x0f8f866abc56c0f6c5cde1bd90bef7a9951dcba5'
  has: 5b6000610b30338484611e2b565b5060015b
  says: approve calls the internal approve with the caller (CALLER) as owner, the same internal approve permit ends
    in
  for:
  - action
  - justification
  - what
- id: ecrecover-call
  bytecode: '0x0f8f866abc56c0f6c5cde1bd90bef7a9951dcba5'
  has: 855afa15
  says: permit calls the recovery precompile with all remaining gas (GAS STATICCALL)
  for:
  - what
- id: permit-eq
  bytecode: '0x0f8f866abc56c0f6c5cde1bd90bef7a9951dcba5'
  has: 8116158015906118395750886001600160a01b0316816001600160a01b0316145b61188a57
  says: permit requires the recovered address to be nonzero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: sigerr
  bytecode: '0x0f8f866abc56c0f6c5cde1bd90bef7a9951dcba5'
  has: 556e697377617056323a20494e56414c49445f5349474e415455524500000000
  says: 'a failed comparison reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0f8f866a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2 pair (WETH/USDT, Bakumatsu LP Token): permit accepts only an ECDSA signature
    recovering the named holder; approve works directly. INFORMATIONAL PQ-19 notice, not LOW. Bytecode evidence,
    so a candidate. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires recovered == owner else INVALID_SIGNATURE (bytes at 0x1819-0x183d); approve at 0xb23 calls the same internal approve 0x1e2b with CALLER; WETH/USDT via token0/token1"
  claims: "4bbdffe222096c97246eb17816e1698b7db0e8a471bb7cbfbe77d3c427802da1"
related: []
---

## What happens

This WETH/USDT pool's LP token lets a holder approve a spender with a signed permit or with a direct approve call. The permit accepts the signature only if the recovered address is the holder named in the call, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- The pool's [unverified code](https://etherscan.io/address/0x0f8f866abc56c0f6c5cde1bd90bef7a9951dcba5#code) requires the recovered signer to equal the holder named in permit, else it reverts with INVALID_SIGNATURE.

## Reviewer notes

### Mechanism

Unverified bytecode of a Uniswap V2 pair (name() returns Bakumatsu LP Token; token0 WETH, token1 USDT; reserves and LP supply nonzero at the block, so the address is initialized and in use). permit (0xd505accf) checks the deadline, builds the EIP-712 digest with the permit typehash and the owner's nonce, calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x17f1), then requires recovered != 0 and recovered == owner (0x1819-0x183d), reverting with 'UniswapV2: INVALID_SIGNATURE', and calls the internal approve at 0x1e2b. approve (0x095ea7b3) jumps to 0xb23, which calls the same internal approve with CALLER as owner. Under EIP-8151 an owner whose account has real code gets an empty recovery and permit reverts; approve by direct call is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch in permit: none between the recovery and the comparison (0x17f2-0x183d).
- Ruled out: a fixed gas amount: the recovery is given all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: an unused implementation: token0, token1, getReserves and totalSupply are nonzero at the block, and the dossier counts 28 calls in 90 days.
- Ruled out: other addresses with the same code (8 in the family) are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
