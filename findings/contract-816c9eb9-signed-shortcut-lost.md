---
id: contract-816c9eb9-signed-shortcut-lost
format: 2
title: WETH/USDT pool shareholders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve and EIP-7702 delegations
  keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  code: bytecode
  code_url: https://etherscan.io/address/0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd#code
  copies: 2
  family: a673db1d069e6de60d4736e83d2b9c02
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity providers to call approve directly, not sign permits, once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-sig
  call: '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: permit with a signature that does not recover to the named holder reverts with INVALID_SIGNATURE
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c18bbc632632cdc6d84b9b1737f302ebf512838e46e5f7c1344d3f880db01d17a7949db159feac522ac5cf34bc43eaaf261bdd8c9417d5258edd2991d17c36ed0'
  is: 0x
  says: 'a permit correctly signed by the holder''s key (test key 1, nonce 0) succeeds at the block: the signed
    path is open'
  for:
  - what
- id: compare
  bytecode: '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  has: 6001600160a01b038116158015906129e25750886001600160a01b0316816001600160a01b0316145b612a3357
  says: after the recovery the code requires the recovered address to be non-zero and equal to the owner argument,
    else it reverts INVALID_SIGNATURE
  for:
  - evidence-1
  - justification
  - what
- id: gas
  bytecode: '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  has: 855afa1580156129ac57
  says: the recovery is called with all remaining gas (GAS then STATICCALL)
  for:
  - notes
- id: approve
  call: '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can approve a spender by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - notes
- id: tokens0
  call: '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: tokens1
  call: '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pool's second token is USDT
  for:
  - what
- id: supply
  call: '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  fn: totalSupply()(uint256)
  is: 1000
  says: 1,000 units of shares exist
  for:
  - what
- id: locked-min
  call: '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all 1,000 units are locked at the zero address
  for:
  - what
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  is: 20028391
  says: the pair holds 20,028,391 wei of WETH
  for:
  - notes
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  is: 1
  says: the pair holds 1 unit of USDT
  for:
  - notes
- id: lp-held
  call: '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  is: 0
  says: the pair holds none of its own shares
  for:
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
  is: 0
  says: the pair holds no ETH
  for:
  - notes
- id: no-proxy
  storage: '0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd'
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
- who: r-816c9eb9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified WETH/USDT Uniswap V2-style pair: permit accepts only ECDSA, no ERC-1271; a holder whose
    account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live (mint is open, so
    holders can appear). Refuter agreed; no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers only to the named owner (compare bytes, permit-sig revert) and works at the block (permit-ok); approve works directly (approve call); no ERC-1271 selector"
  claims: "81e0055b6a9c6d2b09b3dc1427947f44253d99ff0513817ee6a3af6a7907753d"
related: []
---

## What happens

This WETH/USDT pool token lets a holder approve a spender directly or by a permit that takes only an ECDSA signature recovering to the holder. Permit works; the only shares are 1,000 units locked at the zero address. A holder whose account takes real code loses permit; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd#code) reverts with INVALID_SIGNATURE unless the recovered address is the holder named in the call.
- [approve](https://etherscan.io/address/0x816c9eb9cbdc58fecf3f0f14913b515fddab8fbd#code) takes no signature: a holder calls it from its own account.

## Reviewer notes

### Mechanism

Unverified bytecode of a Uniswap V2 style pair (name Uniswap V2, symbol UNI-V2) of WETH and USDT. permit (0xd505accf) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (GAS before STATICCALL at offset 0x299a), then requires the result to be non-zero and equal to the owner argument (offsets 0x29ba-0x29e6), else reverts INVALID_SIGNATURE. A permit signed at the block by a test key succeeds, so no flag stops it; only its deadline and the owner's nonce guard it. approve (0x095ea7b3) sets the caller's own allowance without a signature. The code holds neither ERC-1271 selector. The total supply is 1,000, all at the zero address, so no holder has shares at the block. The pair holds 20,028,391 wei of WETH and 1 unit of USDT, and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a fixed gas amount: the recovery gets all remaining gas (GAS then STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a guard that closes permit: a correctly signed permit succeeds at the block.
- Ruled out: an EIP-1967 proxy: the implementation slot is empty.

### Questions

- The decompiled code delegate-calls a stored address and has an owner-only setter for it (selector 0x691bd2ae); whether that makes the pair upgradeable, and who can call it, is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
