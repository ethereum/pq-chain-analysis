---
id: contract-6176571c-signed-shortcut-lost
format: 2
title: RoboDex pool token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit stops for holders whose accounts take real code; they can still call approve themselves.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6176571c32111cd7b242a957e1175d330feac7d2'
  code: bytecode
  code_url: https://etherscan.io/address/0x6176571c32111cd7b242a957e1175d330feac7d2#code
  copies: 2
  family: df153505130ac99775ce744241549ecd
  upgradeable: 'no'
value:
  usd: 11
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, after moving a holder account to real
  code.
evidence_level: bytecode
checks:
- id: name
  call: '0x6176571c32111cd7b242a957e1175d330feac7d2'
  fn: name()(string)
  is: RoboDex
  says: the token names itself RoboDex
  for:
  - what
- id: token0
  call: '0x6176571c32111cd7b242a957e1175d330feac7d2'
  fn: token0()(address)
  is: '0x95aDC656987F834edb10BC487Be915e46b8bFf27'
  says: the pool's first token
  for:
  - what
- id: sode
  call: '0x95adc656987f834edb10bc487be915e46b8bff27'
  fn: symbol()(string)
  is: SODE
  says: the first token is SODE
  for:
  - what
- id: token1
  call: '0x6176571c32111cd7b242a957e1175d330feac7d2'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: good
  call: '0x6176571c32111cd7b242a957e1175d330feac7d2'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b5a44bbe95f8fe23ee5a486c8087d2c8be6b352fa4e2a9a420a290d6a087057ef7ffddafb49e7adb9100dd447bb9da7e68f44ea49992b123baba08563948257e9'
  is: ''
  says: a permit signed by a test key for its own address passes at the block
  for:
  - evidence-1
  - justification
  - what
- id: bad
  call: '0x6176571c32111cd7b242a957e1175d330feac7d2'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b5a44bbe95f8fe23ee5a486c8087d2c8be6b352fa4e2a9a420a290d6a087057ef7ffddafb49e7adb9100dd447bb9da7e68f44ea49992b123baba08563948257e9'
  reverts_with: INVALID_SIGNATURE
  says: 'the same signature naming another owner reverts: the recovered address must equal the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x6176571c32111cd7b242a957e1175d330feac7d2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature call
  for:
  - evidence-2
  - justification
  - what
- id: approve
  call: '0x6176571c32111cd7b242a957e1175d330feac7d2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - 1
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: true
  says: a holder can approve a spender directly without a signature
  for:
  - action
  - justification
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6176571c32111cd7b242a957e1175d330feac7d2'
  is: 5906981322050399
  says: the pool holds 0.0059 WETH
  for:
  - notes
- id: symbol
  call: '0x6176571c32111cd7b242a957e1175d330feac7d2'
  fn: symbol()(string)
  is: RBIF
  says: the pool token's symbol is RBIF
  for:
  - notes
- id: t0dec
  call: '0x95adc656987f834edb10bc487be915e46b8bff27'
  fn: decimals()(uint8)
  is: 9
  says: SODE has 9 decimals
  for:
  - notes
- id: sodebal
  call: '0x95adc656987f834edb10bc487be915e46b8bff27'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6176571c32111cd7b242a957e1175d330feac7d2'
  is: 104301670631967552971
  says: the pool holds about 104.3 billion SODE
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6176571c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified pool token of a SODE/WETH pair (name RoboDex, symbol RBIF): permit accepts only the
    named owner''s ECDSA signature (executed good and bad permits; no ERC-1271). A holder whose account takes real
    code loses permit but keeps approve: INFORMATIONAL migration notice (PQ-19), evidence bytecode, re-rated from
    LOW. whose stays empty as a question, so the card stays a candidate. Reader corrections after the pre-filing
    check: SODE has 9 decimals, so the pair holds about 104.3 billion SODE, not 104.3; added checks of the symbol,
    SODE''s decimals and its balance, and called the holdings balances rather than reserves. Author and refuter
    agree.'
- who: "reader-47"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: good/bad show permit needs the named owner's recovered address, no1271 absent, approve works directly; symbol, t0dec and sodebal now back RBIF and about 104.3 billion SODE."
  claims: "7d891ecf685753addd6d7a8ca236fae550b0af01a7ee006e994aef87f60aefe6"
related: []
---

## What happens

This RoboDex token of a SODE and WETH pool lets a holder approve a spender by signed permit or by a direct approve call. Permit takes only the named owner's ECDSA signature, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6176571c32111cd7b242a957e1175d330feac7d2#code) accepts a test key's signature for its own address and reverts with INVALID_SIGNATURE when it names another owner.
- The [code](https://etherscan.io/address/0x6176571c32111cd7b242a957e1175d330feac7d2#code) has no ERC-1271 isValidSignature function to ask a holder with real code.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 style pair (name RoboDex, symbol RBIF, token0 SODE, token1 WETH). permit (0xd505accf) builds the standard EIP-2612 digest with PERMIT_TYPEHASH 0x6e71edae... and DOMAIN_SEPARATOR, recovers the signer with ecrecover and requires it to equal the owner argument, else reverts 'UniswapV2: INVALID_SIGNATURE'. Executed at the block: a permit signed by test key 0xf39f...2266 for itself, spender 0x7099...79c8, value 1, nonce 0, deadline max passes (empty return); the same signature naming 0x7099...79c8 as owner reverts with INVALID_SIGNATURE. Under EIP-8151 ecrecover returns nothing for an owner with real code, so its permits revert; approve (0x095ea7b3) still works from the holder's own address. The pair holds about 104.3 billion SODE and 0.0059 WETH (balances read; reserves not read).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the runtime code, and the bad-owner call reverts on the recovered address alone.
- Ruled out: a rated issue: no replay, no fixed gas amount recorded by the scan, and nothing here re-checks a signature another party already holds; permit only grants an allowance the holder can also grant directly.
- Ruled out: the row's second address of the same code: the dossier lists no copies to compare; this card is this address only.

### Questions

- Who holds the pool's liquidity tokens (whose money the reserves are)? Only Transfer logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
