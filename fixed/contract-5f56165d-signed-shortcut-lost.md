---
id: contract-5f56165d-signed-shortcut-lost
format: 2
title: MUTY/USDT pair LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f56165dd487f41ed57df2c3faebe051c31c6e39'
  code: bytecode
  code_url: https://etherscan.io/address/0x5f56165dd487f41ed57df2c3faebe051c31c6e39#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 13933
  basis: held
activity:
  txs_90d: 115
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x5f56165dd487f41ed57df2c3faebe051c31c6e39'
  has: 6001600160a01b038116158015906119af5750886001600160a01b0316816001600160a01b0316145b611a0057
  says: permit goes on only if the recovered address is not zero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x5f56165dd487f41ed57df2c3faebe051c31c6e39'
  has: 855afa15801561197957
  says: permit's recovery is a STATICCALL given all remaining gas, and a failed call reverts
  for:
  - notes
- id: permit-revert
  call: '0x5f56165dd487f41ed57df2c3faebe051c31c6e39'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - what
- id: approve
  call: '0x5f56165dd487f41ed57df2c3faebe051c31c6e39'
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
  bytecode: '0x5f56165dd487f41ed57df2c3faebe051c31c6e39'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5f56165dd487f41ed57df2c3faebe051c31c6e39'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x5f56165dd487f41ed57df2c3faebe051c31c6e39'
  fn: name()(string)
  args: []
  says: the LP token's name is Uniswap V2
  is: Uniswap V2
  for:
  - notes
- id: token0
  call: '0x5f56165dd487f41ed57df2c3faebe051c31c6e39'
  fn: token0()(address)
  args: []
  says: token0 of the pair is USDT
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  for:
  - what
- id: token1
  call: '0x5f56165dd487f41ed57df2c3faebe051c31c6e39'
  fn: token1()(address)
  args: []
  says: token1 of the pair is 0xecdbe205...77af
  is: '0xecdbe2054968acf76039c4c28c41e8acc27f77af'
  for:
  - what
- id: muty
  call: '0xecdbe2054968acf76039c4c28c41e8acc27f77af'
  fn: symbol()(string)
  args: []
  says: token1's symbol is MUTY
  is: MUTY
  for:
  - what
- id: factory
  call: '0x5f56165dd487f41ed57df2c3faebe051c31c6e39'
  fn: factory()(address)
  args: []
  says: the pair's factory is 0xa9de836b...592d
  is: '0xa9de836b75f64471dac2cce6e1bfcecc407b592d'
  for:
  - notes
- id: factory-pair
  call: '0xa9de836b75f64471dac2cce6e1bfcecc407b592d'
  fn: getPair(address,address)(address)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xecdbe2054968acf76039c4c28c41e8acc27f77af'
  says: the factory lists this address as its USDT/MUTY pair
  is: '0x5f56165dd487f41ed57df2c3faebe051c31c6e39'
  for:
  - what
- id: pairs
  call: '0xa9de836b75f64471dac2cce6e1bfcecc407b592d'
  fn: allPairsLength()(uint256)
  args: []
  says: the factory has created one pair
  is: '1'
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5f56165dd487f41ed57df2c3faebe051c31c6e39'
  says: the pair holds 13,947.321714 USDT
  is: '13947321714'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5f56165dd487f41ed57df2c3faebe051c31c6e39'
  says: the pair holds no ETH
  is: '0'
  for:
  - notes
- id: reserves
  call: '0x5f56165dd487f41ed57df2c3faebe051c31c6e39'
  fn: getReserves()(uint112,uint112,uint32)
  args: []
  says: the reserves last changed at timestamp 1794743303 (2026-11-15)
  is:
  - '13947321714'
  - '1268413385649002232756366'
  - '1794743303'
  for:
  - what
- id: permit-use
  logs: '0x5f56165dd487f41ed57df2c3faebe051c31c6e39'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x000000000000000000000000bd4a41ba5ed4a21529b150dbb526c2748de8ff10'
  from: 23266575
  to: 23266575
  count: 1
  says: the pair logged one Approval for owner 0xbd4a41ba...ff10 in block 23,266,575
  for:
  - evidence-2
- id: permit-tx
  tx: '0x5c8c4a59bba63522c38bdaa78c7463f6e0552afd74cb9ab853ac9d3d52df924f'
  to: '0x2bcbbfa0c6ecf46dcf05ab9e5be234275a760128'
  ok: true
  says: in that block the owner's removeLiquidityWithPermit (selector 0x2195995c) to the factory's router succeeded
  for:
  - evidence-2
- id: router-factory
  call: '0x2bcbbfa0c6ecf46dcf05ab9e5be234275a760128'
  fn: factory()(address)
  args: []
  says: that router belongs to the pair's factory
  is: '0xa9de836b75f64471dac2cce6e1bfcecc407b592d'
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5f56165d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Uniswap V2-style pair (MUTY/USDT, bytecode): permit accepts only an ECDSA signature recovering
    to the named owner, direct approve open; live pair (reserves last changed 2026-11-15, 115 calls in 90 days);
    whose left unestablished (one account holds ~91% of the LP supply). Candidate INFORMATIONAL PQ-19, re-rated
    from LOW; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: permit recovers via ecrecover and requires owner match, approve is a direct call, no ERC-1271 selectors, pair identity/holdings and a 2025 permit tx confirmed."
  claims: "78b4acc7c7fb53b6a0e3b5b55824e949d86a92c2f3f6e75b3a54e8b345b9e5f7"
related: []
---

## What happens

This Uniswap V2-style pair (MUTY/USDT, 13,947.32 USDT held) accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve. Its reserves last changed on 2026-11-15.

## Evidence

- [Runtime code](https://etherscan.io/address/0x5f56165dd487f41ed57df2c3faebe051c31c6e39#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.
- [A real removeLiquidityWithPermit](https://etherscan.io/tx/0x5c8c4a59bba63522c38bdaa78c7463f6e0552afd74cb9ab853ac9d3d52df924f) used this pair's permit in 2025.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair (LP token name Uniswap V2, symbol UNI-V2; token0 USDT, token1 MUTY 0xecdbe2054968acf76039c4c28c41e8acc27f77af; factory 0xa9de836b75f64471dac2cce6e1bfcecc407b592d lists it as its only pair), read from my own disassembly of the runtime code; no source is published. permit (0xd505accf) builds the EIP-712 digest with the nonce, calls the precompile at address 1 with all remaining gas (a failed call reverts), and requires the recovered address to be nonzero and equal to the owner named in the call, else 'UniswapV2: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the caller's own allowance. Neither isValidSignature selector is in the code. The only STATICCALL to the precompile is that one; no DELEGATECALL, CALLCODE or SELFDESTRUCT opcode appears in the disassembly, so nothing can change the check. In use: reserves updated 2026-11-15 and the dossier counts 115 calls in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and permit has no such branch.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery gets all remaining gas, not a fixed amount (not a fixed-gas-recovery card); the dossier lists no replay.
- Ruled out: An unused address: 115 calls in the 90 days to the block and reserves updated 2026-11-15.
- Ruled out: Whose money: LP holders' claims, but I did not establish whether the LP supply sits with ordinary users or with the token's team (one account without code holds about 91% of it), so whose is left empty.
- Ruled out: Copies: the dossier lists none; the factory has only this pair.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
