---
id: contract-a164fba8-signed-shortcut-lost
format: 2
title: Pool's liquidity token permit stops for holders who move to real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost, and only for a holder who moves to real code; a direct approve stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa164fba87d3d7a2b3b760cd15c72600eead8a319'
  code: bytecode
  code_url: https://etherscan.io/address/0xa164fba87d3d7a2b3b760cd15c72600eead8a319#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a permit, once a holder's account takes real code.
evidence_level: bytecode
checks:
- id: uni-name
  call: '0xa164fba87d3d7a2b3b760cd15c72600eead8a319'
  fn: name()(string)
  args: []
  is: Uniswap V2
  says: the token names itself Uniswap V2, a Uniswap V2 pair's liquidity token
  for:
  - what
- id: sig-string
  bytecode: '0xa164fba87d3d7a2b3b760cd15c72600eead8a319'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code carries the revert reason UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: permit-ok
  call: '0xa164fba87d3d7a2b3b760cd15c72600eead8a319'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c2240dca46e58413514dc62e0bcb6496e4f2b1f3b03ad92273abc10722bdd67bf657340723ba608360d69a39905490803edca3cc7ed32565c93c830c79bf7988f'
  is: 0x
  says: a permit signed with ECDSA by the key of the owner it names passes
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xa164fba87d3d7a2b3b760cd15c72600eead8a319'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c2240dca46e58413514dc62e0bcb6496e4f2b1f3b03ad92273abc10722bdd67bf657340723ba608360d69a39905490803edca3cc7ed32565c93c830c79bf7988f'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'the same signature naming another owner reverts: the ECDSA signer must be the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa164fba87d3d7a2b3b760cd15c72600eead8a319'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa164fba87d3d7a2b3b760cd15c72600eead8a319'
  has: 20c13b0b
  absent: true
  says: the code never asks an owner through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: approve
  call: '0xa164fba87d3d7a2b3b760cd15c72600eead8a319'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a holder can approve a spender by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xa164fba87d3d7a2b3b760cd15c72600eead8a319'
  fn: totalSupply()(uint256)
  args: []
  is: 1000
  says: the liquidity token's supply is 1,000
  for:
  - evidence-2
  - what
- id: zero-holds
  call: '0xa164fba87d3d7a2b3b760cd15c72600eead8a319'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds the whole supply, so no account holds liquidity tokens
  for:
  - evidence-2
  - what
- id: mint-open
  call: '0xa164fba87d3d7a2b3b760cd15c72600eead8a319'
  data: '0x6a627842000000000000000000000000000000000000000000000000000000000000dead'
  override:
    '0x7791b70aeea9a87ca04a99a3a9cd7e1aff72f7d2':
      stateDiff:
        '0x4d61af966644533f181e3211db49568f46c35d961deb8487fe4c68b41cf461ef': '0x0000000000000000000000000000000000000000000000000de0b6b3a773410d'
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x31c937eb1d2316fab21a307ce4107769d879b164b948eec49399147ef1ddd1ae': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640002'
  is: '0x00000000000000000000000000000000000000000000000000038dc625054f37'
  says: with 10^18 more base units of each token deposited, mint by any caller issues new liquidity tokens
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a164fba8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, dormant path that anyone can reopen by adding liquidity, direct
    approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad show permit needs the named owner's ECDSA key, no ERC-1271 selector, approve works directly; dormant state (supply 1,000 at zero address, mint open) is read"
  claims: "19039f832a8b920eaf4743d85ca21aa19b8c96695085b508dc2c2114d0fec8c3"
related: []
---

## What happens

This Uniswap V2-style pool lets a liquidity token holder approve a spender by an ECDSA permit or by a direct approve call. Holders whose accounts take real code lose only the permit. The path is dormant: the zero address holds the whole supply of 1,000, and anyone who adds both tokens can mint more.

## Evidence

- In the [code](https://etherscan.io/address/0xa164fba87d3d7a2b3b760cd15c72600eead8a319#code), permit reverts with INVALID_SIGNATURE unless the ECDSA signer is the owner named; it has no ERC-1271 call.
- The [token](https://etherscan.io/address/0xa164fba87d3d7a2b3b760cd15c72600eead8a319#code) has a supply of 1,000, all held by the zero address at the block.

## Reviewer notes

### Mechanism

The code is unverified; its selectors and revert strings are those of a Uniswap V2 pair, and name() returns Uniswap V2. permit(owner, spender, value, deadline, v, r, s) recovers the signer with ECDSA and reverts with UniswapV2: INVALID_SIGNATURE unless it equals owner: a permit signed by a fresh key for its own address passes at the block, and the same signature naming another owner reverts. The code holds neither ERC-1271 selector, so an owner with real code has no signed path. approve(spender, value) called by the holder sets the same allowance without a signature. totalSupply() is 1,000 and balanceOf(0x0) is 1,000, so no account holds liquidity tokens; mint(to) is open: with both token balances raised by an override, it mints new liquidity tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a closed path: mint(to) runs for any caller once both tokens are deposited (override call), so a new holder can appear and use permit.
- Ruled out: a replay: the published record has none for this code, so the card rests on the code and calls at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
