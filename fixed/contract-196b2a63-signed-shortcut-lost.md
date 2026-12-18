---
id: contract-196b2a63-signed-shortcut-lost
format: 2
title: LP token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder's account takes real code; approve still works by
  a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  code: bytecode
  code_url: https://etherscan.io/address/0x196b2a633362c126622f4c60e6a4003ff6915c90#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to use approve instead of permit before their accounts take real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the LP token has an EIP-2612 permit
  for:
  - action
  - evidence-1
  - what
- id: precompile
  bytecode: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  has: 90855afa1580156116ca573d6000803e3d6000fd
  says: permit calls the ecrecover precompile (address 1) forwarding all gas (GAS before STATICCALL) and reverts
    if the call fails
  for:
  - what
- id: compare
  bytecode: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  has: 6001600160a01b038116158015906117005750886001600160a01b0316816001600160a01b0316145b61175157
  says: the recovered address must be non-zero and equal the owner argument, else permit reverts
  for:
  - evidence-1
  - justification
  - what
- id: revert-text
  bytecode: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: permit-reverts
  call: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x23dc8d60727036b8445e9b914dfc1597e6617d22'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'permit with a signature the owner did not make reverts: the signer is checked'
  for:
  - evidence-1
- id: approve
  selector: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  fn: approve(address,uint256)
  says: the LP token has approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transferfrom
  selector: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  fn: transferFrom(address,address,uint256)
  says: the LP token has transferFrom, which spends an allowance
  for:
  - evidence-2
- id: approve-call
  call: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x23dc8d60727036b8445e9b914dfc1597e6617d22'
  is: true
  says: the LP holder calling approve directly, with no signature, succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: factory
  call: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  fn: factory()(address)
  is: '0xdd5ea0014cb51d1aaaefdbef896a321b48571ce6'
  says: the pair's factory
  for:
  - what
- id: token0
  call: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  fn: token1()(address)
  is: '0xd0fb6753e4a2dffa6033836327e23ec2e417446e'
  says: token1 is 0xd0fb6753...
  for:
  - what
- id: token-symbol
  call: '0xd0fb6753e4a2dffa6033836327e23ec2e417446e'
  fn: symbol()(string)
  is: GOLN
  says: token1's symbol is GOLN
  for:
  - what
- id: reserves
  call: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 39414862527443
  - 15519237017065646775
  - 1644965807
  says: the pair holds reserves; the last swap, mint, burn or sync was at timestamp 1644965807 (2022-02-15)
  for:
  - evidence-3
  - what
- id: supply
  call: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  fn: totalSupply()(uint256)
  is: 24713661989568835
  says: the LP token's supply
  for:
  - evidence-3
  - what
  - whose
- id: lp-b
  call: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23dc8d60727036b8445e9b914dfc1597e6617d22'
  is: 24713661989567835
  says: 0x23dc8d60 holds all the LP supply but 1,000
  for:
  - evidence-3
  - what
  - whose
- id: lp-b-code
  code: '0x23dc8d60727036b8445e9b914dfc1597e6617d22'
  is: empty
  says: that LP holder is an account without code
  for:
  - evidence-3
  - whose
- id: zero-lp
  call: '0x196b2a633362c126622f4c60e6a4003ff6915c90'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds the 1,000 minimum liquidity; with 0x23dc8d60 this is the whole supply
  for:
  - evidence-3
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-196b2a63, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open; nothing is locked and holders act by approve. Unverified pair code read from bytecode, so the card stays
    a candidate; the deployer-only paths in this code are in the reviewer notes, not on the card. One codeless account
    holds the LP supply beyond the minimum; reserves idle since 2022. Refuter agreed.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts INVALID_SIGNATURE unless the owner signs (bytecode), approve direct; one codeless LP holder and idle reserves read at the block"
  claims: "d349da50ce043fbd42adcb6260b88833b3285606b4d24660f887970a5df91bcd"
related: []
---

## What happens

This WETH-GOLN pair's LP token has a permit that requires the ECDSA signer to be the owner named in a call. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps permit. Its reserves are unchanged since February 2022; one account holds nearly all its LP.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x196b2a633362c126622f4c60e6a4003ff6915c90#code) has permit, which reverts with INVALID_SIGNATURE unless the recovered address is the owner.
- The same [bytecode](https://etherscan.io/address/0x196b2a633362c126622f4c60e6a4003ff6915c90#code) has approve and transferFrom, which take no signature.
- The [pair's](https://etherscan.io/address/0x196b2a633362c126622f4c60e6a4003ff6915c90) reserves were last updated in February 2022; one account without code holds all LP but the 1,000 minimum.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair (revert texts 'UniswapV2: ...'; selectors factory, token0, token1, getReserves, mint, burn, swap, skim, sync, initialize, permit, nonces, DOMAIN_SEPARATOR, PERMIT_TYPEHASH). permit (0xd505accf, body at 0x1565) requires deadline >= block.timestamp ('UniswapV2: EXPIRED'), increments nonces[owner] (slot 4 mapping), hashes the standard PERMIT_TYPEHASH 0x6e71edae... struct with the stored DOMAIN_SEPARATOR (slot 3) under 0x1901, calls the ecrecover precompile at address 1 forwarding all gas (GAS then STATICCALL at 0x16b8-0x16b9), and requires the result to be non-zero and equal to the owner argument (0x16d8-0x1704), else reverts 'UniswapV2: INVALID_SIGNATURE'; it then sets the allowance (jump to 0x1cf8). An offline run of the runtime code with a made-up signature (geth evm, empty storage) showed the STATICCALL target 0x1 with all remaining gas and the revert text. approve (0x095ea7b3) sets the caller's allowance with no signature; transferFrom spends it. No ERC-1271 selector (0x1626ba7e or 0x20c13b0b) is in the code State at the block: reserves 39,414,862,527,443 wei of WETH and 15,519,237,017,065,646,775 GOLN base units, blockTimestampLast 1644965807 (2022-02-15); LP supply 24,713,661,989,568,835, of which EOA 0x23dc8d60 holds 24,713,661,989,567,835 and the zero address 1,000. The dispatcher's 29 selectors hold no owner, pause or upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode; the recovered address is compared directly with the owner argument.
- Ruled out: Fixed gas: the precompile call forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating; the dossier lists no replays.
- Ruled out: A closed path: the deadline is the caller's argument and the dispatcher has no pause, owner or upgrade selector.
- Ruled out: Unused implementation: the address is an initialized pair (factory 0xdd5ea001..., token0 WETH, token1 GOLN, reserves held, LP supply held by one EOA), used on its own. Its factory is not Uniswap's V2 factory address, so the card does not call it Uniswap's.
- Ruled out: Set aside as unreviewed: not applicable; the dossier records two signature recoveries by this address (blocks 13,910,676 and 14,213,555) and a WETH balance.
- Ruled out: Transaction 0xcd701e99... (block 13,910,676, from 0x89abb6a8, the dossier's example recovery) went to router 0xa2405777... and succeeded; not cited, since the tx check shows only the router call. 0x89abb6a8 holds no LP at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
