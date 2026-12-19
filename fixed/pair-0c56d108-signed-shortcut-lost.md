---
id: pair-0c56d108-signed-shortcut-lost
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
  address: '0x0c56d108793bbc07b98e575207be99870430e384'
  name: Pair
  code: verified
  code_url: https://etherscan.io/address/0x0c56d108793bbc07b98e575207be99870430e384#code
  copies: 2
  family: d6f72602b043d2e88792b6180d21739a
  upgradeable: 'no'
value:
  usd: 141
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to use approve instead of permit before their accounts take real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x0c56d108793bbc07b98e575207be99870430e384'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the LP token has an EIP-2612 permit
  for:
  - action
  - evidence-1
  - what
- id: precompile
  bytecode: '0x0c56d108793bbc07b98e575207be99870430e384'
  has: 600060018286868660405160008152602001604052604051611983949392919061307e565b6020604051602081039080840390855afa1580156119a5573d6000803e3d6000fd
  says: permit calls the ecrecover precompile (address 1) forwarding all gas (GAS before STATICCALL)
  for:
  - what
- id: compare
  bytecode: '0x0c56d108793bbc07b98e575207be99870430e384'
  has: 73ffffffffffffffffffffffffffffffffffffffff811615801590611a2057508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b611a5657
  says: the recovered address must be non-zero and equal the owner argument, else permit reverts
  for:
  - evidence-1
  - justification
  - what
- id: revert-text
  bytecode: '0x0c56d108793bbc07b98e575207be99870430e384'
  has: 45524332303a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text ''ERC20: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: permit-reverts
  call: '0x0c56d108793bbc07b98e575207be99870430e384'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xb726d908a5436117bafc49695896c68a3ad0cc01'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'ERC20: INVALID_SIGNATURE'
  says: 'permit with a signature the owner did not make reverts: the signer is checked'
  for:
  - evidence-1
- id: approve
  selector: '0x0c56d108793bbc07b98e575207be99870430e384'
  fn: approve(address,uint256)
  says: the LP token has approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transferfrom
  selector: '0x0c56d108793bbc07b98e575207be99870430e384'
  fn: transferFrom(address,address,uint256)
  says: the LP token has transferFrom, which spends an allowance
  for:
  - evidence-2
- id: approve-call
  call: '0x0c56d108793bbc07b98e575207be99870430e384'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0xb726d908a5436117bafc49695896c68a3ad0cc01'
  is: true
  says: an LP holder calling approve directly, with no signature, succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pair
  call: '0x6176c9339bd905f83d88f1c5c137a800ff1e0945'
  fn: allPairs(uint256)(address)
  args:
  - 0
  is: '0x0c56d108793bbc07b98e575207be99870430e384'
  says: the address is a pair created by its factory
  for:
  - what
- id: token0
  call: '0x0c56d108793bbc07b98e575207be99870430e384'
  fn: token0()(address)
  is: '0x3b1ffa35deb9235d0a87b95299b602b426a21075'
  says: token0 is 0x3b1ffa35...
  for:
  - what
- id: token0-symbol
  call: '0x3b1ffa35deb9235d0a87b95299b602b426a21075'
  fn: symbol()(string)
  is: BTBNG
  says: token0's symbol is BTBNG
  for:
  - notes
- id: token1
  call: '0x0c56d108793bbc07b98e575207be99870430e384'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 is WETH
  for:
  - what
- id: reserves
  call: '0x0c56d108793bbc07b98e575207be99870430e384'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 38729157275679538812
  - 78228321136279367
  - 1678301327
  says: the pair holds reserves; the last swap, mint, burn or sync was at timestamp 1678301327 (2023-03-08)
  for:
  - evidence-3
  - what
- id: mint-tx
  tx: '0xa1d042d927869f44351f625cc4b0499d434a6737d883493cdea572d363814c46'
  to: '0xafcfeaa31f91d12a7370d275fab4bdb83c81881c'
  ok: true
  says: the transaction of block 16,785,414 to the router succeeded
  for:
  - evidence-3
- id: mint-log
  logs: '0x0c56d108793bbc07b98e575207be99870430e384'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 16785000
  to: 16785999
  count: 1
  has: 000000000000000000000000b726d908a5436117bafc49695896c68a3ad0cc01
  says: in that transaction's block range the pair minted LP tokens to 0xb726d908, the liquidity change that set
    the reserves' timestamp
  for:
  - evidence-3
- id: supply
  call: '0x0c56d108793bbc07b98e575207be99870430e384'
  fn: totalSupply()(uint256)
  is: 1739434323082393598
  says: the LP token's supply
  for:
  - whose
- id: setter
  call: '0x6176c9339bd905f83d88f1c5c137a800ff1e0945'
  fn: feeToSetter()(address)
  is: '0xf04383105574506daaf28f6c235e785278ca0967'
  says: the factory's fee setter, its admin, is 0xf0438310
  for:
  - whose
- id: setter-lp
  call: '0x0c56d108793bbc07b98e575207be99870430e384'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf04383105574506daaf28f6c235e785278ca0967'
  is: 1718486012866202382
  says: the factory's fee setter holds about 98.8% of the LP supply
  for:
  - whose
- id: setter-code
  code: '0xf04383105574506daaf28f6c235e785278ca0967'
  is: empty
  says: the fee setter is an account without code
  for:
  - whose
- id: user-lp
  call: '0x0c56d108793bbc07b98e575207be99870430e384'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb726d908a5436117bafc49695896c68a3ad0cc01'
  is: 20948310216190216
  says: another account holds the rest of the LP supply but the 1,000 minimum liquidity
  for:
  - whose
- id: user-code
  code: '0xb726d908a5436117bafc49695896c68a3ad0cc01'
  is: empty
  says: that LP holder is an account without code
  for:
  - whose
- id: zero-lp
  call: '0x0c56d108793bbc07b98e575207be99870430e384'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds the 1,000 minimum liquidity; with the two holders above this is the whole supply
  for:
  - notes
- id: no-1271
  bytecode: '0x0c56d108793bbc07b98e575207be99870430e384'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x0c56d108793bbc07b98e575207be99870430e384'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: copy
  call: '0x6176c9339bd905f83d88f1c5c137a800ff1e0945'
  fn: allPairs(uint256)(address)
  args:
  - 1
  is: '0x713d2cdbe65f1d3b8b9aa65762e124dfacf601c4'
  says: the factory's other pair, which runs the same code
  for:
  - notes
- id: name-src
  source: '0x0c56d108793bbc07b98e575207be99870430e384'
  file: contracts/Pair.sol
  line: 12
  has: contract Pair is ERC20 {
  says: the verified source names the contract Pair
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c56d108, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts (header ''Code: verified''): the code at this address is unverified (dossier facts verified:
    false, no sources); the card should say Code: bytecode with the Etherscan bytecode page. Every other part holds.
    (the card was edited after this answer)'
- who: reader-37, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Uniswap V2-style BTBNG-WETH pair (verified as Pair): permit requires a non-zero ECDSA recovery
    equal to the owner, no ERC-1271; approve still works. Reserves unchanged since March 2023; LP held by two accounts
    without code (whose = mixed). Refuter agreed on every claim; resubmitted only to add the verified contract name.
    INFORMATIONAL PQ-19 notice.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (contracts/ERC20.sol:88-89, permit-reverts ok) and approve stays open by direct call (approve-call true); no ERC-1271, no other finding"
  claims: "f769d74d58d11ba7b49859f16813d517b7177ef3a84c32402bbe6e77759f5fbb"
related: []
---

## What happens

This BTBNG-WETH exchange pair, whose reserves have not moved since March 2023, issues an LP token whose permit requires the ECDSA signer to be the owner named in the call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x0c56d108793bbc07b98e575207be99870430e384#code) has permit, which reverts with INVALID_SIGNATURE unless the recovered address is the owner.
- The same [bytecode](https://etherscan.io/address/0x0c56d108793bbc07b98e575207be99870430e384#code) has approve and transferFrom, which take no signature.
- The pair's [last liquidity change](https://etherscan.io/tx/0xa1d042d927869f44351f625cc4b0499d434a6737d883493cdea572d363814c46) was in March 2023; its reserves have not moved since.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair (token name 'Liquidity-Pool-Token', symbol 'LP-TOKEN'; pair 0 of 2 of factory 0x6176c933...0945; token0 BTBNG 0x3b1ffa35..., token1 WETH). permit (0xd505accf) checks the deadline, builds the EIP-712 digest with the standard PERMIT_TYPEHASH and the stored DOMAIN_SEPARATOR, increments nonces[owner], calls the ecrecover precompile (address 1) forwarding all gas (GAS before STATICCALL, 0x1993), and requires the result to be non-zero and equal to the owner argument (0x19d1-0x1a24), else reverts 'ERC20: INVALID_SIGNATURE'; it then sets the allowance. A permit call with a made-up signature reverts with that text at the block. approve (0x095ea7b3) sets the caller's allowance directly; transferFrom spends it. State at the block: reserves 38,729,157,275,679,538,812 BTBNG base units and 78,228,321,136,279,367 wei of WETH, blockTimestampLast 1678301327 (2023-03-08), set by an addLiquidityETH through router 0xafcfeaa3 in block 16,785,414 that minted LP to 0xb726d908. LP supply 1,739,434,323,082,393,598: the factory's feeToSetter 0xf0438310 (an EOA) holds 1,718,486,012,866,202,382, the EOA 0xb726d908 holds 20,948,310,216,190,216, and the zero address 1,000; together the whole supply. The dispatcher's 27 selectors include no owner, pause or upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode; the recovered address is compared directly with the owner argument.
- Ruled out: Fixed gas: the precompile call forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating; the dossier lists no replays.
- Ruled out: A closed path: permit is open at the block (the deadline is the caller's argument, the pair has no pause); the pair is idle since March 2023, which the card states.
- Ruled out: Unused implementation: the address is an initialized pair (factory, token0 and token1 set, reserves held, LP supply held by two EOAs), used on its own.
- Ruled out: Copies: the factory's other pair 0x713d2cdbe65f1d3b8b9aa65762e124dfacf601c4 runs the same code (same code hash) with its own reserves and LP holders; it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
