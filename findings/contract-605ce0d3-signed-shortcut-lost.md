---
id: contract-605ce0d3-signed-shortcut-lost
format: 2
title: 'aBUSD/aUSD pair: holders whose accounts take real code lose permit, keep approve'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x605ce0d3b04ecfdc3dd0baf6af015dcab93e4207'
  code: bytecode
  code_url: https://etherscan.io/address/0x605ce0d3b04ecfdc3dd0baf6af015dcab93e4207#code
  copies: 3
  family: ca9485ffbbb5fdcbbf07d4605b4661ff
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x605ce0d3b04ecfdc3dd0baf6af015dcab93e4207'
  has: 855afa1580156118dc573d6000803e3d6000fd
  says: permit's recovery is a STATICCALL given all remaining gas; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x605ce0d3b04ecfdc3dd0baf6af015dcab93e4207'
  has: 6001600160a01b038116158015906119125750886001600160a01b0316816001600160a01b0316145b611963
  says: permit goes on only if the recovered address is not zero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x605ce0d3b04ecfdc3dd0baf6af015dcab93e4207'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0x605ce0d3b04ecfdc3dd0baf6af015dcab93e4207'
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
  bytecode: '0x605ce0d3b04ecfdc3dd0baf6af015dcab93e4207'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x605ce0d3b04ecfdc3dd0baf6af015dcab93e4207'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: getpair
  call: '0x31de39d94153a42edb20d1e11f2b27004542a4a5'
  fn: getPair(address,address)(address)
  args:
  - '0x6ee0f7bb50a54ab5253da0667b0dc2ee526c30a8'
  - '0xa612f9e9ba5e3b57b0d64de4bdfccd36e08f3e6a'
  is: '0x605ce0d3b04ecfdc3dd0baf6af015dcab93e4207'
  says: the factory lists this address as its aBUSD/aUSD pair
  for:
  - what
- id: abusd
  call: '0x6ee0f7bb50a54ab5253da0667b0dc2ee526c30a8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x605ce0d3b04ecfdc3dd0baf6af015dcab93e4207'
  is: '10694527162736445279'
  says: the pair holds 10.69 aBUSD (18 decimals)
  for:
  - what
- id: ausd
  call: '0xa612f9e9ba5e3b57b0d64de4bdfccd36e08f3e6a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x605ce0d3b04ecfdc3dd0baf6af015dcab93e4207'
  is: '1135722575'
  says: the pair holds 11.36 aUSD (8 decimals)
  for:
  - what
- id: zero-holds
  call: '0x605ce0d3b04ecfdc3dd0baf6af015dcab93e4207'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 LP base units sit at the zero address; holders own the rest
  for:
  - what
  - whose
- id: supply
  call: '0x605ce0d3b04ecfdc3dd0baf6af015dcab93e4207'
  fn: totalSupply()(uint256)
  args: []
  is: '109728890913901'
  says: the LP token supply is 109728890913901 base units
  for:
  - whose
- id: reserves
  call: '0x605ce0d3b04ecfdc3dd0baf6af015dcab93e4207'
  data: '0x0902f1ac'
  is: '0x000000000000000000000000000000000000000000000000946a97cadfac075f0000000000000000000000000000000000000000000000000000000043b1c04f000000000000000000000000000000000000000000000000000000006a96e227'
  says: 'getReserves: the reserves were last updated at timestamp 1788273191, 2026-09-01'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-605ce0d3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Uniswap V2-style aBUSD/aUSD pair whose permit passes only when an ECDSA signature
    recovers, nonzero, to the named owner; no ERC-1271 path and approve works directly. Re-rated LOW to INFORMATIONAL
    (PQ-19): only a holder whose account takes real code loses permit. Its extra functions (redirectInterestStream,
    claim) refuse outside callers and are not on the card. Bytecode evidence, so the card stays a candidate. Author
    and refuter agree; no correction by the reader.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires a nonzero recovered address equal to the owner (bytecode cmp, INVALID_SIGNATURE revert), approve works unsigned, no 1271 selector; a valid permit succeeds at the block"
  claims: "6c792dcbd03d5259433cc5574c36be39f7037f1405232bc7e57b0dbfbd987e29"
related: []
---

## What happens

This Uniswap V2-style aBUSD/aUSD pair accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve. It holds 10.69 aBUSD and 11.36 aUSD for its LP holders.

## Evidence

- [Runtime code](https://etherscan.io/address/0x605ce0d3b04ecfdc3dd0baf6af015dcab93e4207#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair code (name Uniswap V2, symbol UNI-V2; token0 aBUSD 0x6ee0f7bb...30a8, token1 aUSD 0xa612f9e9...3e6a; factory 0x31de39d9...a4a5, whose getPair returns this address), read from my own disassembly; no decompiled code. permit (0xd505accf) recovers with a STATICCALL to the precompile given all remaining gas (GAS opcode), reverts if the call fails, and requires recovered != 0 and recovered == owner, else 'UniswapV2: INVALID_SIGNATURE' (shown by a call with a bad signature). approve (0x095ea7b3) sets the caller's own allowance with no signature (a call returns true). Two extra functions, redirectInterestStream(address) and claim(address,address), revert with 'UniswapV2: FORBIDDEN' for an outside caller; neither touches permit. The pair has no setter for the signature check.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 route: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a failure with nobody migrating: the recovery gets all remaining gas, not a fixed amount, and the dossier lists no replay.
- Ruled out: an unused address: getReserves was last updated at timestamp 1788273191 (2026-09-01), it holds 10.69 aBUSD and 11.36 aUSD, and its LP supply sits with holders other than the zero address.
- Ruled out: a stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: copies: 3 addresses run this code (the richest is 0xbd41db81f354b9e3ee028a9de6a7e6c34150d563); this card is this address's own.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
