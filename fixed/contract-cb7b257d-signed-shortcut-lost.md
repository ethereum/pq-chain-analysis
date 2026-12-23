---
id: contract-cb7b257d-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose permit; approve stays
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder that moves to real code; approve still works, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb7b257d2cb460712dc018e1cbc65aab9f74ee81'
  code: bytecode
  code_url: https://etherscan.io/address/0xcb7b257d2cb460712dc018e1cbc65aab9f74ee81#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 14
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Use approve instead of permit for any holder account before it moves to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xcb7b257d2cb460712dc018e1cbc65aab9f74ee81'
  fn: name()(string)
  is: Ukswap V2
  says: the token names itself Ukswap V2, a pool token
  for:
  - what
- id: token0
  call: '0xcb7b257d2cb460712dc018e1cbc65aab9f74ee81'
  fn: token0()(address)
  is: '0x84d24CeBe8A00e579AddeDaDa1BA231f362E6E30'
  says: the pool's first token is this address
  for:
  - what
- id: weth
  call: '0x84d24cebe8a00e579addedada1ba231f362e6e30'
  fn: symbol()(string)
  is: WETH
  says: the first token calls itself WETH
  for:
  - what
- id: token1
  call: '0xcb7b257d2cb460712dc018e1cbc65aab9f74ee81'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pool's second token is USDT
  for:
  - what
- id: ecrecover
  bytecode: '0xcb7b257d2cb460712dc018e1cbc65aab9f74ee81'
  has: 855afa158015611cdc
  says: the code makes a STATICCALL forwarding all remaining gas (GAS then STATICCALL), the precompile call in permit
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xcb7b257d2cb460712dc018e1cbc65aab9f74ee81'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 permit typehash
  for:
  - what
- id: no1271
  bytecode: '0xcb7b257d2cb460712dc018e1cbc65aab9f74ee81'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: permit-ok
  call: '0xcb7b257d2cb460712dc018e1cbc65aab9f74ee81'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cadda3909d07bbb484224c1ee3860ae9da136a9f98802ece05403366f02072ad37022580bc1bc917e68b501b87dbb21bb92c6782cb24d08af3cefa3fcf0a4b44f'
  is: 0x
  says: a permit signed with ECDSA by the owner it names succeeds at the block, so the signed path is live
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xcb7b257d2cb460712dc018e1cbc65aab9f74ee81'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cadda3909d07bbb484224c1ee3860ae9da136a9f98802ece05403366f02072ad37022580bc1bc917e68b501b87dbb21bb92c6782cb24d08af3cefa3fcf0a4b44f'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'the same signature for another named owner is refused: the recovered address must equal the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xcb7b257d2cb460712dc018e1cbc65aab9f74ee81'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x33b9f14b29200bd8c80be68ce4925a1ec3d75af8'
  is: true
  says: an account sets an allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-tx
  tx: '0x5da56412cb354f99de24fc4b056a17a6ee67388cb23053fc6f08dc596124c99c'
  to: '0xb5e415cc3cae01567a7ed35f3510f042fe48d12f'
  ok: true
  says: a holder's removal of liquidity with a permit succeeded through the router
  for:
  - evidence-3
- id: router
  call: '0xb5e415cc3cae01567a7ed35f3510f042fe48d12f'
  fn: factory()(address)
  is: '0x9556344196965E034032A304F7DFbEC1c981CB7d'
  says: the router uses the same factory as this pool
  for:
  - evidence-3
- id: factory
  call: '0xcb7b257d2cb460712dc018e1cbc65aab9f74ee81'
  fn: factory()(address)
  is: '0x9556344196965E034032A304F7DFbEC1c981CB7d'
  says: the pool's factory
  for:
  - evidence-3
- id: token0name
  call: '0x84d24cebe8a00e579addedada1ba231f362e6e30'
  fn: name()(string)
  is: Wrapped Ether
  says: token0 names itself Wrapped Ether
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cb7b257d, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Uniswap V2 fork pair (Ukswap V2) of USDT and a non-canonical token named Wrapped
    Ether; its permit recovers the holder''s ECDSA signature with all gas and requires the named owner, no ERC-1271
    path, and approve sets the same allowance directly; a permit through the fork''s router succeeded in 2023 and
    a fresh-key permit succeeds at the block, so the path is live. Re-rated LOW to INFORMATIONAL (PQ-19): only a
    holder whose account takes real code loses permit, and keeps approve. Bytecode evidence, so the card stays a
    candidate; whose is not established. Author and refuter agree; reader''s correction on the refuter''s note:
    the card called the pair WETH/USDT, but token0 is 0x84d24ceb, not canonical WETH; the text and mechanism now
    say so, with token0, token1 and name checks.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: At the block a valid permit succeeds, the same signature for another owner reverts INVALID_SIGNATURE, a direct approve returns true, and the code has no 1271 selector"
  claims: "2179eec80ef267d4289c117e58199179b3a55f16e77b1ebe78beb1fca90f92a4"
related: []
---

## What happens

The Ukswap V2 pool token of USDT and a non-canonical "Wrapped Ether" lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses the permit; approve keeps working, and so does permit under an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0xcb7b257d2cb460712dc018e1cbc65aab9f74ee81#code) accepts a valid ECDSA signature and reverts with INVALID_SIGNATURE when the signer is not the owner named.
- [approve](https://etherscan.io/address/0xcb7b257d2cb460712dc018e1cbc65aab9f74ee81#code) sets an allowance by a direct call, without a signature.
- [A holder removed liquidity with a permit](https://etherscan.io/tx/0x5da56412cb354f99de24fc4b056a17a6ee67388cb23053fc6f08dc596124c99c) through the pool's router in April 2023.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) checks the deadline, builds the EIP-712 digest from the stored domain separator and the standard permit typehash with the owner's nonce, and calls the ecrecover precompile once with STATICCALL, forwarding all remaining gas (DUP6 GAS STATICCALL at 0x1cc9). The recovered address must be non-zero and equal the owner named in the call, else it reverts with UniswapV2: INVALID_SIGNATURE; then it sets the allowance. There is no ERC-1271 selector and no code-size branch. approve (0x095ea7b3) sets the same allowance for msg.sender without a signature. A permit signed by a fresh key succeeds in a call at the block, so the signed path is live. The pool pairs token0 0x84d24cebe8a00e579addedada1ba231f362e6e30, a token named Wrapped Ether that is not canonical WETH, with USDT; it holds 5,952,714,374,029,778 base units of that token and 14,168,345 USDT units (about 14 USD). The supply is 288,457,662,704 units, 1,000 of them locked at the zero address. The router 0xb5e415cc... (same factory) used permit in removeLiquidityETHWithPermitSupportingFeeOnTransferTokens in block 17,101,420.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a fixed gas amount: the only precompile call forwards all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating; the dossier lists no replay of this code.
- Ruled out: a proxy: the scaffold read no proxy slots; this address runs its own code, and no copies of it are listed.
- Ruled out: a signature another party relies on later: permit is checked and used in the same call.

### Questions

- Who holds the 288,457,661,704 units of the supply outside the 1,000 locked at the zero address (users or the pool's own operator)? Listing holders needs the token's Transfer logs, which this review cannot read; whose money it is stays open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
