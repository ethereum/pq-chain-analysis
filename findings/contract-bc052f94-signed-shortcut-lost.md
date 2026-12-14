---
id: contract-bc052f94-signed-shortcut-lost
format: 2
title: Uniswap V2 pool token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder who moves that account to real code loses only the permit path; approve keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  code: bytecode
  code_url: https://etherscan.io/address/0xbc052f94aa57862d99bfb6278fe8e2140e05a922#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the holding account to real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  is: contract
  bytes: 13135
  says: the address runs its own 13,135-byte contract code, unverified on Etherscan or Sourcify
  for:
  - notes
- id: tok0
  call: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: tok1
  call: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pool's second token is USDT
  for:
  - what
- id: reserves
  call: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 822263545501
  - 5523
  - 1789064711
  says: the pool holds 0.000000822 WETH and 0.005523 USDT of reserves, last written 2026-09-10
  for:
  - evidence-2
  - what
- id: wbal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  is: 822263545501
  says: the pool's WETH balance equals its reserve
  for:
  - notes
- id: ubal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  is: 5523
  says: the pool's USDT balance equals its reserve
  for:
  - notes
- id: supply
  call: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  fn: totalSupply()(uint256)
  is: 6103704
  says: the LP token's total supply is 6,103,704 of 1e18 units, dust
  for:
  - notes
- id: tokname
  call: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  fn: name()(string)
  is: Uniswap V2
  says: the token is named Uniswap V2, the real pair's name
  for:
  - notes
- id: factory
  call: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  fn: factory()(address)
  is: '0x5C69bEe701ef814a2B6a3EDD4B1652CB9cc5aA6f'
  says: the pair names the real Uniswap V2 factory
  for:
  - notes
- id: deployer
  storage: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  slot: '0x8'
  is: '0x23dfdaf227ee54d9596263775785bbbe9ea0917d'
  says: an ordinary address created the pair and controls setFee and setTargetPair
  for:
  - notes
- id: targetpair
  storage: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  slot: '0xd'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: the pair stores the real WETH/USDT pair's address, which its swap path prices against
  for:
  - notes
- id: typehash
  bytecode: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the code holds the standard EIP-2612 permit typehash constant
  for:
  - evidence-1
- id: ecrecover
  bytecode: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  has: '0x60015afa'
  says: the recovery calls the ecrecover precompile with the remaining gas, not a fixed amount
  for:
  - evidence-1
- id: invalidsig
  bytecode: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  has: '0x556e697377617056323a20494e56414c49445f5349474e4154555245'
  says: 'the code holds the revert string UniswapV2: INVALID_SIGNATURE'
  for:
  - notes
- id: no1271
  bytecode: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent from the code
  for:
  - what
- id: no1271b
  bytecode: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  has: '0x20c13b0b'
  absent: true
  says: the legacy ERC-1271 selector is absent from the code
  for:
  - notes
- id: permit
  call: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  data: '0xd505accf000000000000000000000000f94cdb60a08a4d928d71326a584c1408af3726cd000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cd5fa494f6130d58d6e125c88a395dd5d462a24553774c95f120b97486cfb5dc87c7558fda563df4a98eed8fb445f893a1ff4e6a467672b1bd8090418ce614292'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a fresh valid permit for the holder succeeds, sent by an unrelated address
  for:
  - evidence-1
  - justification
  - what
- id: permit-other
  call: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cd5fa494f6130d58d6e125c88a395dd5d462a24553774c95f120b97486cfb5dc87c7558fda563df4a98eed8fb445f893a1ff4e6a467672b1bd8090418ce614292'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same valid signature naming a different holder reverts
  for:
  - evidence-1
  - what
- id: permit-1271
  call: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  data: '0xd505accf000000000000000000000000f94cdb60a08a4d928d71326a584c1408af3726cd000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001dd5fa494f6130d58d6e125c88a395dd5d462a24553774c95f120b97486cfb5dc87c7558fda563df4a98eed8fb445f893a1ff4e6a467672b1bd8090418ce614292'
  override:
    '0xf94cdb60a08a4d928d71326a584c1408af3726cd':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: a holder address holding contract code that answers the final ERC-1271 selector is still not asked
  for:
  - evidence-1
- id: approve
  call: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xf94cDB60A08A4d928d71326a584C1408aF3726CD'
  is: true
  says: the holder can grant the same allowance by calling approve directly
  for:
  - action
  - justification
  - what
- id: synclast
  logs: '0xbc052f94aa57862d99bfb6278fe8e2140e05a922'
  topic: '0x1c411e9a96e071241c2f21f7726b17ae89e3cab4c78be50e062b03a9fffbbad1'
  from: 25948766
  to: 25948766
  has: '0x000000000000000000000000000000000000000000000000000000bf72b9fe9d0000000000000000000000000000000000000000000000000000000000001593'
  says: the reserves' Sync event in the 2026-09-10 swap already held today's values
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bc052f94, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Anonymous Uniswap-V2-style WETH/USDT LP token with no verified source anywhere: its permit requires
    ecrecover to recover exactly the holder named in the call, with approve beside it and no ERC-1271 path; at block
    26438999 the pool is near-dormant dust (0.000000822 WETH, 0.005523 USDT, one bot swap in 90 days) whose sole
    holder is the deployer EOA. INFORMATIONAL PQ-19 migration notice: nothing breaks unless a holder''s account
    takes real code, and approve keeps working (fix: use approve directly or keep an EIP-7702 delegation). Every
    claim is backed by live behavioral checks at the block (a fresh valid permit succeeds, a signature naming another
    holder reverts INVALID_SIGNATURE, an ERC-1271 stub at the owner does not rescue it), so the card is a candidate
    at bytecode level with no project claimed; no corrections, the refuter re-ran the behavioral checks and agreed.'
- who: "reader-102"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block from bytecode and live calls: a fresh valid permit succeeds, a permit naming another holder reverts INVALID_SIGNATURE, no ERC-1271 selector is present, reserves match the cited swap's Sync event (the log check re-ran ok), and approve works with no signature. The card is honestly a candidate at bytecode level since no verified source exists."
  claims: "1b5ae8b0dccbbffbddbce43cfc0db08b33aa3f160ddacf1b1c11464c171c7201"
related: []
---

## What happens

This nearly empty WETH/USDT pool token lets a holder grant an allowance by calling approve or by signing a permit anyone can submit. The permit must recover the holder's own key, so a holder whose account takes real code loses that path, while an EIP-7702 delegation and approve keep working.

## Evidence

- [Permit](https://etherscan.io/address/0xbc052f94aa57862d99bfb6278fe8e2140e05a922#code): a valid permit succeeds, a permit naming another holder reverts, and the code never asks the holder's contract.
- [A bot's September 2026 swap](https://etherscan.io/tx/0xc93ac6ae2360e227b14dff19895aa064a305a7b575e14f313c423c2ca6498408) left the dust reserves the pool still holds at the pinned block.

## Reviewer notes

### Mechanism

An LP token for a two-token pool (token0 WETH, token1 USDT), holding its reserves in dust: 822,263,545,501 wei of WETH (0.000000822) and 5,523 USDT units (0.005523), total supply 6,103,704 of 1e18 units. Its balances equal its reserves, and the reserve values equal the Sync event the pool emitted in the swap of 2026-09-10, the only transaction that called it in the dossier's 90-day window. Permit: the seven-argument function checks the deadline against the block timestamp, reads and bumps the holder's nonce, hashes keccak256(0x1901, DOMAIN_SEPARATOR, keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, nonce, deadline))) - the standard EIP-2612 digest, the typehash constant is in the code - calls the ecrecover precompile passing the remaining gas, and requires the recovered address to equal the owner argument, else the revert UniswapV2: INVALID_SIGNATURE. On success it writes allowance[owner][spender] = value and emits Approval. No other function takes a signature, and no ERC-1271 call exists. The pair names the real Uniswap V2 factory in slot 7 but was created by an ordinary address (slot 8), which also controls setFee and setTargetPair; its swap path prices against the real WETH/USDT pair it stores in slot 13. The code is unverified: every statement here comes from the bytecode and the calls at the pinned block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 rescue: both signature-validation selectors are absent from the code, and a permit naming a holder whose address holds a contract answering the final selector still reverts with the same message.
- Ruled out: A fixed 3,000-gas recovery: the precompile call passes the remaining gas, so the fixed-gas issue does not apply here.
- Ruled out: A dead path: a fresh valid permit succeeds at the pinned block, and anyone may submit it; the call does not check who sent it.
- Ruled out: A signature checked later by this contract (which would make it a rated finding): permit grants the allowance at once; nothing of the signature is stored and re-checked afterwards.
- Ruled out: Other code: the card describes the 13,135-byte code at this address; the factory and the pricing pair it names are stored addresses this pair only reads.
- Ruled out: Proxies or copies: no proxy points here and the dossier's scan holds one address running this code.
- Ruled out: Account-only issues: the address is a token pair, not an account, so issues about account entry or the account's own key do not apply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
