---
id: contract-c1e8bd89-signed-shortcut-lost
format: 2
title: Pool share holders whose accounts take real code lose permit here
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  code: bytecode
  code_url: https://etherscan.io/address/0xc1e8bd89726d145aab0471ab6c3528c411626d96#code
  copies: 2
  family: 694f204cd8cade428ca1a43415feace0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders directly instead of signing permits for these pool shares before moving a holder account
  to real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit selector
  for:
  - evidence-1
  - what
- id: approve
  selector: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  fn: approve(address,uint256)
  says: the runtime code has the approve selector
  for:
  - action
  - justification
  - what
- id: ecdsa
  bytecode: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  has: 6020604051602081039080840390855afa
  says: permit calls the ecrecover precompile with a staticcall that forwards all gas (GAS STATICCALL)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigerr
  bytecode: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the runtime code holds the revert text ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - justification
  - what
- id: expired
  bytecode: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  has: 556e697377617056323a2045585049524544
  says: 'the runtime code holds the revert text ''UniswapV2: EXPIRED'''
  for:
  - notes
- id: permit-approve
  bytecode: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  has: 6135b5898989614d2e56
  says: permit ends by jumping to the internal approve routine at 0x4d2e with owner, spender and value
  for:
  - what
- id: approve-bytes
  bytecode: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  has: 6000611665338484614d2e56
  says: approve jumps to the same internal approve routine at 0x4d2e with msg.sender as the owner
  for:
  - notes
- id: no1271
  bytecode: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  has: 1626ba7e
  absent: true
  says: the runtime code does not hold the ERC-1271 selector 0x1626ba7e
  for:
  - evidence-1
  - justification
  - what
- id: no1271old
  bytecode: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  has: 20c13b0b
  absent: true
  says: the runtime code does not hold the legacy ERC-1271 selector 0x20c13b0b
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b308e0c599a2936a230db87c45c004abf80af6f7c626516613debc98b0a2a43787f902a04e946e7fc036063320fe02dacf92b14e1ce9d0c8cac1293dba490ebe4'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a permit signed by the key of 0x7e5f4552091a69125d5dfcb7b8c2659029395bdf for spender 0x1111…, value 1, succeeds
    at the block
  for:
  - what
- id: permit-bad
  call: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b308e0c599a2936a230db87c45c004abf80af6f7c626516613debc98b0a2a43787f902a04e946e7fc036063320fe02dacf92b14e1ce9d0c8cac1293dba490ebe4'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'the same signature with value 2 reverts with ''UniswapV2: INVALID_SIGNATURE'': the recovered address must
    equal the owner'
  for:
  - what
- id: approve-call
  call: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0x10b5dd01540d6d9e619bac532ed894faf57dd00e'
  is: true
  says: a direct approve call from the main holder returns true at the block, with no signature
  for:
  - action
  - justification
  - what
- id: token0
  call: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  fn: token1()(address)
  is: '0xCAf00437900D3aA0DF3A92352654683C3a7dE28F'
  says: token1 is 0xcaf00437900d3aa0df3a92352654683c3a7de28f
  for:
  - what
- id: reserves
  call: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 1000
  - 10000000000000501253132833
  - 1748397551
  says: the reserves are 1,000 and 10000000000000501253132833 base units, last synced at timestamp 1748397551 (2025-05-28)
  for:
  - what
- id: supply
  call: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  fn: totalSupply()(uint256)
  is: '100000000000000000000'
  says: the total supply is 100 shares (18 decimals)
  for:
  - evidence-2
- id: decimals
  call: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  fn: decimals()(uint8)
  is: 18
  says: the shares have 18 decimals
  for:
  - notes
- id: holder
  call: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  fn: balanceOf(address)(uint256)
  args:
  - '0x10b5dd01540d6d9e619bac532ed894faf57dd00e'
  is: '99999999999999999000'
  says: one account holds all shares but 1,000 base units
  for:
  - evidence-2
- id: zero
  call: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds 1,000 base units
  for:
  - evidence-2
- id: holder-code
  code: '0x10b5dd01540d6d9e619bac532ed894faf57dd00e'
  is: empty
  says: the main holder has no code at the block
  for:
  - notes
- id: holder-nonce
  nonce: '0x10b5dd01540d6d9e619bac532ed894faf57dd00e'
  is: 111
  says: the main holder has sent 111 transactions
  for:
  - notes
- id: name
  call: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  fn: name()(string)
  is: Uniswap V2
  says: name() returns 'Uniswap V2'
  for:
  - notes
- id: factory
  call: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  fn: factory()(address)
  is: '0x5C69bEe701ef814a2B6a3EDD4B1652CB9cc5aA6f'
  says: factory() returns 0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f
  for:
  - notes
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - '0xCAf00437900D3aA0DF3A92352654683C3a7dE28F'
  is: '0x0000000000000000000000000000000000000000'
  says: the factory it names lists no pair for its two tokens
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: token0's symbol is WETH
  for:
  - notes
- id: nonce0
  call: '0xc1e8bd89726d145aab0471ab6c3528c411626d96'
  fn: nonces(address)(uint256)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0
  says: the signing key's permit nonce is 0, the nonce its signed digest uses
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c1e8bd89, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only signed path, live, direct path remains; PQ-19 INFORMATIONAL. Corrected
    after the verifier''s note.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only (ecrecover GAS staticcall, no 1271 selector) and live: signed call succeeds at the block, bad one reverts; direct approve returns true"
  claims: "70912db376a32be07c96c86f0d571652f01bcc09dd5e90fdfb0abf91b679a52e"
related: []
---

## What happens

This pool share token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps it. The permit is live at the block: a correctly signed one succeeds.

## Evidence

- [permit](https://etherscan.io/address/0xc1e8bd89726d145aab0471ab6c3528c411626d96#code) recovers the signer with ecrecover, requires it to equal the owner and makes no ERC-1271 call.
- [Pool state](https://etherscan.io/address/0xc1e8bd89726d145aab0471ab6c3528c411626d96#readContract): 100 shares in all; one account holds all but 1,000 base units of them.

## Reviewer notes

### Mechanism

Unverified pair-style pool share token: token0 is WETH 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2, token1 is 0xcaf00437900d3aa0df3a92352654683c3a7de28f, reserves last synced on 2025-05-28. permit (0xd505accf) reverts with 'UniswapV2: EXPIRED' past its deadline, builds the EIP-712 digest with the holder's nonce, calls the ecrecover precompile with all gas, and requires the result to equal the owner argument, else it reverts with 'UniswapV2: INVALID_SIGNATURE'; it then jumps to the same internal approve routine that approve (0x095ea7b3) runs for msg.sender. No ERC-1271 selector is in the code. A permit signed by the key of 0x7e5f4552091a69125d5dfcb7b8c2659029395bdf succeeds in a call at the block, and the same signature with another value reverts with 'UniswapV2: INVALID_SIGNATURE'. The account 0x10b5dd01540d6d9e619bac532ed894faf57dd00e holds all shares but 1,000 base units, which the zero address holds; it is an account with no code and 111 transactions sent, and its direct approve call returns true. name() reads 'Uniswap V2', but getPair of the factory it names (0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f) for its two tokens returns the zero address, so the card does not name it a Uniswap pool. Judged from the bytecode and a decompiler reading; the source is not verified.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount: the ecrecover staticcall passes GAS (all gas), so nothing breaks with nobody migrating.
- Ruled out: a closed or paused permit: a correctly signed permit succeeds in a call at the block.
- Ruled out: a signature checked later: permit uses the signature in the same call that sets the allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
