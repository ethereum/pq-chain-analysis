---
id: contract-cf934e16-signed-shortcut-lost
format: 2
title: Pool shareholders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; nobody holds shares today and approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  code: bytecode
  code_url: https://etherscan.io/address/0xcf934e168ae989bc226df117bb83b5248c3e9cf7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity providers whose accounts will take real code to approve spenders directly instead of signing
  permits.
evidence_level: bytecode
checks:
- id: permit-sig
  call: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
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
  says: a permit whose signature does not recover to the named holder reverts with INVALID_SIGNATURE
  for:
  - action
  - evidence-1
  - justification
  - what
- id: expired
  call: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 0
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'UniswapV2: EXPIRED'
  says: permit's only guard before the signature is the deadline
  for:
  - what
- id: compare
  bytecode: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  has: 60015afa15610de357610314926119cd73ffffffffffffffffffffffffffffffffffffffff6000511680151590816119d2575b506122d3
  says: the recovery gets all remaining gas; its result must be non-zero and equal the owner, else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - what
- id: no-pause
  selector: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  fn: paused()
  absent: true
  says: the code has no pause flag
  for:
  - what
- id: approve
  call: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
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
- id: token0
  call: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's first token is the token at 0xc02a…6cc2
  for:
  - what
- id: token1
  call: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pool's second token is the token at 0xdac1…1ec7
  for:
  - what
- id: weth-sym
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: the first token's symbol is WETH
  for:
  - what
- id: usdt-sym
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: the second token's symbol is USDT
  for:
  - what
- id: lp-name
  call: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  fn: name()(string)
  is: Uniswap V2
  says: the pool token's name is Uniswap V2
  for:
  - notes
- id: lp-sym
  call: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  fn: symbol()(string)
  is: UNI-V2
  says: the pool token's symbol is UNI-V2
  for:
  - notes
- id: supply
  call: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pool token's supply is 1,000 units
  for:
  - justification
  - what
- id: zero-holds
  call: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all 1,000 units sit at the zero address
  for:
  - justification
  - what
- id: self-lp
  call: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  is: 0
  says: the pool holds none of its own shares
  for:
  - notes
- id: mint-now
  call: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'UniswapV2: INSUFFICIENT_LIQUIDITY_MINTED'
  says: with no tokens added, mint creates no shares
  for:
  - what
- id: mint-open
  call: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xe8435e2e73df1db2ab4c6a818f69118aeba8a94b9cbc7aca6a2415d4c9a1068f': '0x00000000000000000000000000000000000000000000000000000000022a30a8'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x45045cbbe5105c7cb66c15ac4a3f168c4beb20e851e8565d8e8ede93d7e41fa0': '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: 1000
  says: once WETH and USDT are added, any address can mint 1,000 new shares
  for:
  - what
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  is: 18159700
  says: the pool holds 18,159,700 wei of WETH
  for:
  - notes
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  is: 1
  says: the pool holds 1 unit of USDT (0.000001 USDT)
  for:
  - notes
- id: reserves
  call: '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 18159700
  - 1
  - 1764498899
  says: the reserves equal the pool's two token balances
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcf934e168ae989bc226df117bb83b5248c3e9cf7'
  is: 0
  says: the pool holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cf934e16, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, dormant path anyone can reopen by adding liquidity, direct approve
    remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only the named holder's ECDSA signature (a signed permit passes at the block, the same one for another owner reverts INVALID_SIGNATURE); approve needs none; dormant state read"
  claims: "73cf7bd684c7d0a217adaf6d871b37fda55de393b9c70df50a342c5e2ad589b6"
related: []
---

## What happens

This WETH/USDT pool token accepts permit only with the holder's ECDSA signature; approve needs none. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. Permit is dormant: all 1,000 shares sit at the zero address; anyone who adds liquidity reopens it.

## Evidence

- [permit](https://etherscan.io/address/0xcf934e168ae989bc226df117bb83b5248c3e9cf7#code) reverts with INVALID_SIGNATURE unless the recovered address is the holder named in the call.
- [approve](https://etherscan.io/address/0xcf934e168ae989bc226df117bb83b5248c3e9cf7#code) takes no signature: a holder calls it from its own account.

## Reviewer notes

### Mechanism

Unverified bytecode of a Uniswap V2 style pair (name Uniswap V2, symbol UNI-V2), token0 WETH, token1 USDT. permit checks the deadline (UniswapV2: EXPIRED), builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas, then requires the result to be non-zero and equal to the owner argument, else reverts UniswapV2: INVALID_SIGNATURE. approve sets the caller's own allowance without a signature. Neither ERC-1271 selector is in the code and there is no pause. The share supply is 1,000 units, all at the zero address, so no holder can approve or sign today. mint has no caller check: with tokens added to the pool, any address mints shares, after which permit applies to that holder. The pool holds 18,159,700 wei of WETH and 1 unit of USDT, equal to its reserves, no ETH and none of its own shares.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL given all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: a path closed for good: mint from an arbitrary address returns 1,000 new shares once tokens are added, so permit can reopen.
- Ruled out: a pause on permit: the code has no paused() function; its only guard before the signature is the deadline.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
