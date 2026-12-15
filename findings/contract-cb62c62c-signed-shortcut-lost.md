---
id: contract-cb62c62c-signed-shortcut-lost
format: 2
title: LP holders of this WETH/USDT pair lose permit if they move to real code
status: candidate
severity: INFORMATIONAL
justification: 'A notice: a holder whose account takes real code loses permit only; approve still works for it.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  code: bytecode
  code_url: https://etherscan.io/address/0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set allowances with approve, not permit, before moving an LP holder's account to real code.
evidence_level: bytecode
checks:
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: Uniswap V2's factory lists another address as its WETH/USDT pair
  for:
  - what
- id: factory
  call: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: the pair names Uniswap V2's factory as its factory
  for:
  - what
- id: token0
  call: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is 0xc02a...6cc2
  for:
  - what
- id: token1
  call: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is 0xdac1...1ec7
  for:
  - what
- id: weth-sym
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: token0's symbol is WETH
  for:
  - what
- id: usdt-sym
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: token1's symbol is USDT
  for:
  - what
- id: permit-ok
  call: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c8f585a257e58ad8f15d7638edec05724aae89da1b1533efb7156985c335745d37feefdea874c904d29be3264b481dd46f16e6fd672ab8166715c8097e2398e6c'
  is: 0x
  says: a permit for owner 0x7e5f...5bdf signed with ECDSA by its key succeeds at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c8f585a257e58ad8f15d7638edec05724aae89da1b1533efb7156985c335745d37feefdea874c904d29be3264b481dd46f16e6fd672ab8166715c8097e2398e6c'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same signature over a changed amount recovers another address and the permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigstr
  bytecode: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code carries the ''UniswapV2: INVALID_SIGNATURE'' revert reason of the owner comparison'
  for:
  - evidence-1
- id: expired
  bytecode: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  has: 42821061060d57
  says: permit's first guard compares the deadline with the block timestamp (TIMESTAMP DUP3 LT PUSH2 JUMPI) before
    the EXPIRED revert
  for:
  - what
- id: gas
  bytecode: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  has: 60015afa15
  says: the recovery's STATICCALL to precompile 1 takes all remaining gas (PUSH1 1 GAS STATICCALL), no fixed amount
  for:
  - notes
- id: no1271
  selector: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: no1271-legacy
  bytecode: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-2
  - justification
- id: approve
  call: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x23dfdaf227ee54d9596263775785bbbe9ea0917d'
  is: true
  says: an LP holder sets an allowance by calling approve directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  fn: totalSupply()(uint256)
  is: 185054275
  says: the LP supply is 185,054,275 units
  for:
  - evidence-3
- id: lp-dep
  call: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23dfdaf227ee54d9596263775785bbbe9ea0917d'
  is: 185053275
  says: 0x23df...917d holds 185,053,275 LP units
  for:
  - evidence-3
  - what
- id: lp-zero
  call: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds 1,000 LP units
  for:
  - evidence-3
- id: lp-self
  call: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  is: 0
  says: the pair holds none of its own LP tokens
  for:
  - notes
- id: dep-code
  code: '0x23dfdaf227ee54d9596263775785bbbe9ea0917d'
  is: empty
  says: the main LP holder's account has no code
  for:
  - evidence-3
  - what
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  is: 7684277153539
  says: the pair holds 7,684,277,153,539 wei of WETH
  for:
  - notes
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  is: 19345
  says: the pair holds 19,345 USDT units
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  is: 0
  says: the pair holds no ETH
  for:
  - notes
- id: extra1
  bytecode: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  has: 63196b3d0f
  says: the dispatcher carries selector 0x196b3d0f
  for:
  - notes
- id: extra2
  bytecode: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  has: 63443df5cb
  says: the dispatcher carries selector 0x443df5cb
  for:
  - notes
- id: extra3
  bytecode: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  has: 6385f8c259
  says: the dispatcher carries selector 0x85f8c259
  for:
  - notes
- id: extra4
  bytecode: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  has: 6397d2757f
  says: the dispatcher carries selector 0x97d2757f
  for:
  - notes
- id: digest
  bytecode: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 PERMIT_TYPEHASH struct
  for:
  - evidence-1
- id: prefix
  bytecode: '0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767'
  has: 7f1901000000000000000000000000000000000000000000000000000000000000
  says: and builds the EIP-712 digest with the 0x1901 prefix
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cb62c62c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path, direct approve remains; the four extra functions cannot
    stop or redirect permit or approve. PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok succeeds and permit-bad reverts INVALID_SIGNATURE at the block, no ERC-1271 selector, approve from the codeless LP holder returns true: a live signed shortcut beside approve"
  claims: "d3688cf12a70b1d322be7a09e9119e9973705aaf496f440997add2d64fe2b77e"
related: []
---

## What happens

This WETH/USDT pair runs Uniswap V2 style pair code and is not the pair Uniswap's factory lists. Its LP holders approve a spender by an ECDSA-signed permit or by calling approve. Permit is live (LP is held, a deadline is its only guard); a holder whose account takes real code loses it.

## Evidence

- [permit](https://etherscan.io/address/0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767#code) approves only when ECDSA recovers the owner: a signed call succeeds, the same with a changed amount reverts.
- [The code](https://etherscan.io/address/0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767#code) has no ERC-1271 check; approve sets an allowance by a direct call.
- [LP supply](https://etherscan.io/address/0xcb62c62c4e9ec27e4c47f7716d67116a4b16c767#code): an account with no code holds 185,053,275 of 185,054,275 units; 1,000 sit at the zero address.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) reverts 'UniswapV2: EXPIRED' when the deadline is below the block timestamp, increments the owner's nonce, hashes the PERMIT_TYPEHASH struct, builds the EIP-712 digest with the 0x1901 prefix, calls the recovery precompile forwarding all gas, and requires a non-zero recovered address equal to the owner, else 'UniswapV2: INVALID_SIGNATURE'; then it sets the allowance. At the block a permit signed by private key 1 for its own address succeeds, and the same signature over a changed amount reverts with INVALID_SIGNATURE. approve, called from the main LP holder, returns true. Neither ERC-1271 selector is in the code. totalSupply is 185,054,275; 0x23df...917d, which has no code, holds 185,053,275 and the zero address 1,000. The pair names Uniswap V2's factory, but the factory's getPair for WETH and USDT returns another address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the static call to the precompile passes all remaining gas (PUSH1 1 GAS STATICCALL), so nothing breaks under the change with nobody migrating.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: that this is Uniswap's own WETH/USDT pair: the factory's getPair returns 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852, another address.
- Ruled out: a closed or dormant path: an account with no code holds LP tokens, permit's first guard is the deadline, and a valid signature succeeds at the block.
- Ruled out: what the pair holds: 7,684,277,153,539 wei of WETH, 19,345 USDT units and no ETH; it holds none of its own LP tokens.

### Questions

- The code carries four functions outside the Uniswap V2 pair interface (selectors 0x196b3d0f, 0x443df5cb, 0x85f8c259, 0x97d2757f). Whether any of them sets allowances or moves LP tokens or reserves, and who can call them, is not established without verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
