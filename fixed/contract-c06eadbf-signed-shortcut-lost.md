---
id: contract-c06eadbf-signed-shortcut-lost
format: 2
title: D502Swap LP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc06eadbf9cac111380026c8e531f2af9047696e8'
  code: decompiled
  code_url: code/0x06395e8175e43801d12a16888087af2a064ca6a1c5f431270656c16157172fd8.sol
  copies: 9
  family: 040026ceb430273c99d61131e848f42c
  upgradeable: 'no'
value:
  usd: 25889
  whose: users
  basis: held
activity:
  txs_90d: 1825
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0xc06eadbf9cac111380026c8e531f2af9047696e8'
  has: 855afa158015611b7557
  says: permit's recovery is a STATICCALL given all gas but 1/64; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xc06eadbf9cac111380026c8e531f2af9047696e8'
  has: 6001600160a01b03811615801590611bc95750886001600160a01b0316816001600160a01b0316145b611c1a57
  says: permit goes on only if the recovered address is not zero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0xc06eadbf9cac111380026c8e531f2af9047696e8'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0xc06eadbf9cac111380026c8e531f2af9047696e8'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc06eadbf9cac111380026c8e531f2af9047696e8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc06eadbf9cac111380026c8e531f2af9047696e8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0xc06eadbf9cac111380026c8e531f2af9047696e8'
  fn: name()(string)
  args: []
  is: D502Swap LP Token
  says: the token's name is D502Swap LP Token
  for:
  - what
- id: token0
  call: '0xc06eadbf9cac111380026c8e531f2af9047696e8'
  fn: token0()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 of the pair is WETH
  for:
  - what
- id: token1
  call: '0xc06eadbf9cac111380026c8e531f2af9047696e8'
  fn: token1()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 of the pair is USDT
  for:
  - what
- id: reserves
  call: '0xc06eadbf9cac111380026c8e531f2af9047696e8'
  data: '0x0902f1ac'
  is: '0x00000000000000000000000000000000000000000000000063a16fd60bad73140000000000000000000000000000000000000000000000000000000303a8b940000000000000000000000000000000000000000000000000000000006afd075f'
  says: 'getReserves: the reserves were last updated at timestamp 1794967391, 2026-11-18'
  for:
  - notes
- id: supply
  call: '0xc06eadbf9cac111380026c8e531f2af9047696e8'
  fn: totalSupply()(uint256)
  args: []
  is: '42980071658150'
  says: the LP token supply is 42,980,071,658,150 base units
  for:
  - whose
- id: zero-holds
  call: '0xc06eadbf9cac111380026c8e531f2af9047696e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 of them sit at the zero address; holders own the rest
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc06eadbf9cac111380026c8e531f2af9047696e8'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c06eadbf, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified UniV2-fork pair ''D502Swap LP Token'' (WETH/USDT; 9 copies, this the richest): permit
    requires a nonzero ecrecover == owner (an empty recovery is rejected), no ERC-1271; approve does the same act.
    In use; holds 7.179 WETH and 12,946.29 USDT for LP holders. Re-rated LOW -> INFORMATIONAL PQ-19, liveness, candidate.
    Refuter agreed with no objection.'
related: []
---

## What happens

This D502Swap LP Token pair of WETH and USDT accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve.

## Evidence

- [Runtime code](https://etherscan.io/address/0xc06eadbf9cac111380026c8e531f2af9047696e8#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-fork pair code (name D502Swap LP Token, symbol D502LP; token0 WETH, token1 USDT; factory 0x8f9f4ca1290076c0f63edbf0390d7e69f07aec93), read from my own disassembly with the decompiler as a lead. permit (0xd505accf) checks the deadline, builds the EIP-712 digest with nonces[owner]++, recovers with the precompile given all gas but 1/64 (a failed call reverts), and requires recovered != 0 and recovered == owner, else 'UniswapV2: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the caller's own allowance. No ERC-1271 path. The pair has no owner and no upgrade path; nothing can change the check. The pair holds no ETH; its reserves were last updated at timestamp 1794967391 (2026-11-18).

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: an unused address: the LP supply sits with holders other than the zero address and the reserves were last updated on 2026-11-18.
- Ruled out: copies: 9 addresses run this code and this one is the richest; pairs of Uniswap V2 forks get no copy rows.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: verified source: none on Etherscan or Sourcify.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
