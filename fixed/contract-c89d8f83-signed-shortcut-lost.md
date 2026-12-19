---
id: contract-c89d8f83-signed-shortcut-lost
format: 2
title: Ichi LP Token holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc89d8f83a0939677f5405b7acb132561a623a961'
  code: decompiled
  code_url: code/0xb569a42b8bc97893844a3b169ddad8ec27c5f4e02b0ff70ea8d8adeb94dd9b26.sol
  copies: 24
  family: 85cadaf9248fc1e66810408eaf3f1f8f
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0xc89d8f83a0939677f5405b7acb132561a623a961'
  has: 855afa15801561180157
  says: permit's recovery is a STATICCALL given all remaining gas; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xc89d8f83a0939677f5405b7acb132561a623a961'
  has: 6001600160a01b038116158015906118375750886001600160a01b0316816001600160a01b0316145b61188857
  says: permit goes on only if the recovered address is not zero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0xc89d8f83a0939677f5405b7acb132561a623a961'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0xc89d8f83a0939677f5405b7acb132561a623a961'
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
  bytecode: '0xc89d8f83a0939677f5405b7acb132561a623a961'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc89d8f83a0939677f5405b7acb132561a623a961'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0xc89d8f83a0939677f5405b7acb132561a623a961'
  fn: name()(string)
  args: []
  is: Ichi LP Token
  says: the token's name is Ichi LP Token
  for:
  - what
- id: reserves
  call: '0xc89d8f83a0939677f5405b7acb132561a623a961'
  data: '0x0902f1ac'
  is: '0x00000000000000000000000000000000000000000000000000131a0f55b92da400000000000000000000000000000000000000000000000000000228b25a4654000000000000000000000000000000000000000000000000000000005fb8d905'
  says: 'getReserves: the reserves were last updated at timestamp 1605949701, 2020-11-21'
  for:
  - what
- id: supply
  call: '0xc89d8f83a0939677f5405b7acb132561a623a961'
  fn: totalSupply()(uint256)
  args: []
  is: '112847522712673'
  says: the LP token supply is 112,847,522,712,673 base units
  for:
  - whose
- id: zero-holds
  call: '0xc89d8f83a0939677f5405b7acb132561a623a961'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 of them sit at the zero address; holders own the rest
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc89d8f83a0939677f5405b7acb132561a623a961'
  is: '2373814208084'
  says: the pair holds 0.000002373814208084 WETH
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc89d8f83a0939677f5405b7acb132561a623a961'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: copy-code
  code: '0x3bab83c78c30ac4c082b06bd62587f1e31172f8f'
  is: contract
  bytes: 9077
  says: copy 0x3bab83c7...2f8f has code of the same length
  for:
  - notes
- id: copy-reserves
  call: '0x3bab83c78c30ac4c082b06bd62587f1e31172f8f'
  data: '0x0902f1ac'
  is: '0x0000000000000000000000000000000000000000000000000000cd10edb5834b00000000000000000000000000000000000000000000000384ad0f860087736b000000000000000000000000000000000000000000000000000000006af6ca27'
  says: copy 0x3bab83c7...2f8f last updated its reserves at timestamp 1794558503 (November 2026)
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
- who: r-c89d8f83, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2-fork pair ''Ichi LP Token'' (ichiLP; 24 copies): permit requires a nonzero
    ecrecover == owner, no ERC-1271; approve does the same act. In use: LP supply held by Ichi''s fee converter
    contract; anyone can mint liquidity, so dormant but reopenable (reserves last updated 2020-11-21). Re-rated
    LOW -> INFORMATIONAL PQ-19, liveness, candidate. The richest copy 0x3bab...2f8f shows this family''s card (no
    copy cards for UniV2-fork pairs); the reader reworded that ruled_out note and resubmitted ACCEPTED. Refuter
    agreed with no objection.'
related: []
---

## What happens

This Ichi LP Token pair accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve. The pair is dormant: its reserves were last updated in November 2020.

## Evidence

- [Runtime code](https://etherscan.io/address/0xc89d8f83a0939677f5405b7acb132561a623a961#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair code (name Ichi LP Token, symbol ichiLP; token0 0x6e10aacb...1890, token1 WETH); read from my own disassembly, the decompiler as a lead. permit (0xd505accf) builds the EIP-712 digest with nonces[owner]++, recovers with the precompile given all gas, and requires recovered != 0 and recovered == owner, else 'UniswapV2: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the caller's own allowance. No ERC-1271 path. The pair has no owner; nothing can change the check.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: Unused address: it holds 0.0000024 WETH and its LP supply sits with holders other than the zero address; the dossier lists 4 transactions calling it in the 90 days (last block 26,428,733), though it logged no event in that window by my 2,000-block scan.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: An ERC-1271 route: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: Copies: 24 addresses run this code; the richest, 0x3bab83c78c30ac4c082b06bd62587f1e31172f8f, updated its reserves in November 2026 and shows this family's card (pairs of Uniswap V2 forks get no copy cards).
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: No verified source on Etherscan or Sourcify.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
