---
id: contract-ddb448e5-signed-shortcut-lost
format: 2
title: Pool share permits stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Only a way of signing is lost: approve stays open, and nothing breaks unless a holder moves to real
  code.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xddb448e57595d0e949a4b8f0c1d95dc12f72b131'
  code: bytecode
  code_url: https://etherscan.io/address/0xddb448e57595d0e949a4b8f0c1d95dc12f72b131#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a permit, once your account takes real code.
evidence_level: bytecode
checks:
- id: tok0
  call: '0xddb448e57595d0e949a4b8f0c1d95dc12f72b131'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's first token is the WETH contract
  for:
  - what
- id: tok1
  call: '0xddb448e57595d0e949a4b8f0c1d95dc12f72b131'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pool's second token is the USDT contract
  for:
  - what
- id: sym0
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: the first token's symbol is WETH
  for:
  - what
- id: sym1
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: the second token's symbol is USDT
  for:
  - what
- id: permit-ok
  call: '0xddb448e57595d0e949a4b8f0c1d95dc12f72b131'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c7b3a3f213d34d23622ff8cf5626e1404b719c0cf4d66e8f1f9b75ee0c0e3f3496bdd8ca5c88db532eb3bace9d5470c5e072557153a282c4cea4d66bffd6c8282'
  is: 0x
  says: permit succeeds with an ECDSA signature by the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xddb448e57595d0e949a4b8f0c1d95dc12f72b131'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c7b3a3f213d34d23622ff8cf5626e1404b719c0cf4d66e8f1f9b75ee0c0e3f3496bdd8ca5c88db532eb3bace9d5470c5e072557153a282c4cea4d66bffd6c8282'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'the same signature for another owner reverts: the recovered address must equal the owner'
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xddb448e57595d0e949a4b8f0c1d95dc12f72b131'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so it never asks an owner's code
  for:
  - evidence-1
  - what
- id: no1271old
  bytecode: '0xddb448e57595d0e949a4b8f0c1d95dc12f72b131'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: approve
  call: '0xddb448e57595d0e949a4b8f0c1d95dc12f72b131'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x000000000000000000000000000000000000beef'
  is: true
  says: approve works as a direct call from the holder, with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xddb448e57595d0e949a4b8f0c1d95dc12f72b131'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pool has 1,000 base units of shares in all
  for:
  - evidence-2
  - what
- id: zero
  call: '0xddb448e57595d0e949a4b8f0c1d95dc12f72b131'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds all 1,000 base units of shares
  for:
  - evidence-2
  - what
- id: mint
  call: '0xddb448e57595d0e949a4b8f0c1d95dc12f72b131'
  fn: mint(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000beef'
  is: 1000000000
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x24a0cd20cdfb00d61f379b8a3e539a239867d934419605db2f666f83f97b70b2': '0x00000000000000000000000000000000000000000000000000000bc01846cd68'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0xf4f2324d980a97aa5c8ef63dad13b27ddf2c708d7c84c4213d86d11bc6b318af': '0x00000000000000000000000000000000000000000000000000000000000f4241'
  says: with tokens deposited, an arbitrary caller's mint returns new shares
  for:
  - what
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xddb448e57595d0e949a4b8f0c1d95dc12f72b131'
  is: 12919656
  says: the pool holds 12,919,656 base units of WETH
  for:
  - notes
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xddb448e57595d0e949a4b8f0c1d95dc12f72b131'
  is: 1
  says: the pool holds 1 base unit of USDT
  for:
  - notes
- id: self-bal
  call: '0xddb448e57595d0e949a4b8f0c1d95dc12f72b131'
  fn: balanceOf(address)(uint256)
  args:
  - '0xddb448e57595d0e949a4b8f0c1d95dc12f72b131'
  is: 0
  says: the pool holds none of its own shares
  for:
  - notes
- id: no-proxy
  storage: '0xddb448e57595d0e949a4b8f0c1d95dc12f72b131'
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
- who: r-ddb448e5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, dormant path anyone can reopen by adding liquidity, the four extra
    functions gate only swap; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad show ECDSA-only permit, no1271/no1271old show no ERC-1271 path, approve stays open; supply and zero settle the stated dormant state"
  claims: "db3e482afee7d3ed9a8d43296906f19e6b36c4d4e5fb677ef9e08dd191a87dc2"
related: []
---

## What happens

Holders of this WETH/USDT pool's shares approve a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. Dormant: the zero address holds all 1,000 base units of shares; anyone who adds liquidity gets new ones.

## Evidence

- [permit](https://etherscan.io/address/0xddb448e57595d0e949a4b8f0c1d95dc12f72b131#code) accepts an ECDSA signature by the named owner and reverts otherwise; the code holds no ERC-1271 selector.
- [totalSupply and balanceOf](https://etherscan.io/address/0xddb448e57595d0e949a4b8f0c1d95dc12f72b131#code) show the zero address holding all 1,000 base units of shares.

## Reviewer notes

### Mechanism

The code is unverified. permit (0xd505accf) recovers the signer with ECDSA and reverts with UniswapV2: INVALID_SIGNATURE unless it equals the owner named in the call; a valid signature for a fresh key passes at the block. No ERC-1271 selector, final or legacy, is in the code. approve sets the same allowance by a direct call. totalSupply is 1,000 base units, all at the zero address, so no holder can sign a permit today. mint gives new shares to any caller that deposits WETH and USDT (a call with overridden token balances returns 1,000,000,000 base units).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a closed path: mint by an arbitrary caller with deposited tokens returns new shares, so holders can appear again.
- Ruled out: holdings: the pool holds 12,919,656 base units of WETH, 1 base unit of USDT and none of its own shares.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
