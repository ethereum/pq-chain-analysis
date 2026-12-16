---
id: uniswapv2pair-99f08a67-signed-shortcut-lost
format: 2
title: WETH/USDT pool's signed LP-token permit stops for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99f08a67f1e1bd08b71c90763534a0c0e35c8c8c'
  name: UniswapV2Pair
  code: bytecode
  code_url: https://etherscan.io/address/0x99f08a67f1e1bd08b71c90763534a0c0e35c8c8c#code
  copies: 2
  family: 1c266969abe589869bddc73254de95dc
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity providers to approve spenders directly, not by signed permit, once their accounts take real
  code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x160ed4edf46bfa34d0b727242985a432e41c1d25'
  file: src/univ2/UniswapV2ERC20.sol
  lines:
  - 112
  - 113
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''UniswapV2: INVALID_SIGNATURE'');'
  says: permit accepts only a signature that ECDSA recovers to the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x160ed4edf46bfa34d0b727242985a432e41c1d25'
  file: src/univ2/UniswapV2ERC20.sol
  lines:
  - 103
  - 104
  has: 'require(deadline >= block.timestamp, ''UniswapV2: EXPIRED'');'
  says: permit has no modifier and its only other guard is its deadline
  for:
  - what
- id: approve
  source: '0x160ed4edf46bfa34d0b727242985a432e41c1d25'
  file: src/univ2/UniswapV2ERC20.sol
  lines:
  - 85
  - 88
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: min-liq
  source: '0x160ed4edf46bfa34d0b727242985a432e41c1d25'
  file: src/univ2/UniswapV2Pair.sol
  line: 102
  has: _mint(address(0), MINIMUM_LIQUIDITY);
  says: the first 1,000 LP units are minted to the zero address and locked
  for:
  - what
- id: pair-contract
  source: '0x160ed4edf46bfa34d0b727242985a432e41c1d25'
  file: src/univ2/UniswapV2Pair.sol
  line: 11
  has: contract UniswapV2Pair is IUniswapV2Pair, UniswapV2ERC20
  says: the factory's verified source holds the pair contract
  for:
  - name
- id: same-code-factory
  bytecode: '0x160ed4edf46bfa34d0b727242985a432e41c1d25'
  has: a265627a7a7231582049c70623b4718de77862488554766fe29983c65474ab909851a1ddaefc1a529f64736f6c63430005100032
  says: the verified factory embeds code with the same metadata hash as this pool
  for:
  - evidence-1
  - evidence-2
  - name
  - what
- id: same-code-pair
  bytecode: '0x99f08a67f1e1bd08b71c90763534a0c0e35c8c8c'
  has: a265627a7a7231582049c70623b4718de77862488554766fe29983c65474ab909851a1ddaefc1a529f64736f6c63430005100032
  says: this pool's code carries the metadata hash of the pair code in the verified factory
  for:
  - evidence-1
  - evidence-2
  - name
  - what
- id: no-1271
  selector: '0x99f08a67f1e1bd08b71c90763534a0c0e35c8c8c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the pool's code holds no ERC-1271 selector
  for:
  - notes
- id: factory
  call: '0x99f08a67f1e1bd08b71c90763534a0c0e35c8c8c'
  fn: factory()(address)
  args: []
  is: '0x160ed4edf46bfa34d0b727242985a432e41c1d25'
  says: the pool's factory is the verified factory
  for:
  - evidence-1
  - name
  - what
- id: getpair
  call: '0x160ed4edf46bfa34d0b727242985a432e41c1d25'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x99f08a67f1e1bd08b71c90763534a0c0e35c8c8c'
  says: the factory registers this address as its WETH/USDT pair
  for:
  - notes
- id: tokens0
  call: '0x99f08a67f1e1bd08b71c90763534a0c0e35c8c8c'
  fn: token0()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - what
- id: tokens1
  call: '0x99f08a67f1e1bd08b71c90763534a0c0e35c8c8c'
  fn: token1()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is USDT
  for:
  - what
- id: supply
  call: '0x99f08a67f1e1bd08b71c90763534a0c0e35c8c8c'
  fn: totalSupply()(uint256)
  args: []
  is: '1000'
  says: the pool's LP supply is 1,000 units
  for:
  - what
- id: zero-bal
  call: '0x99f08a67f1e1bd08b71c90763534a0c0e35c8c8c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds all 1,000 LP units
  for:
  - what
- id: self-lp
  call: '0x99f08a67f1e1bd08b71c90763534a0c0e35c8c8c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x99f08a67f1e1bd08b71c90763534a0c0e35c8c8c'
  is: '0'
  says: the pool holds none of its own LP tokens
  for:
  - notes
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x99f08a67f1e1bd08b71c90763534a0c0e35c8c8c'
  is: '17500182'
  says: the pool holds 17,500,182 wei of WETH
  for:
  - notes
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x99f08a67f1e1bd08b71c90763534a0c0e35c8c8c'
  is: '1'
  says: the pool holds 1 base unit of USDT
  for:
  - notes
- id: decimals
  call: '0x99f08a67f1e1bd08b71c90763534a0c0e35c8c8c'
  fn: decimals()(uint8)
  args: []
  is: '18'
  says: the LP token has 18 decimals, so 1000 base units are 1e-15 tokens
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-99f08a67, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the zero address holds 1,000 base units, i.e. 0.000000000000001 LP tokens (18 decimals),
    not 1,000 LP tokens; the sentence should say 1,000 base units, a dust amount (the card was edited after this
    answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter''s wording objection applied: the zero address holds 1,000 base units (18 decimals), not
    1,000 tokens; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (UniswapV2ERC20.sol:103-115) has only a deadline guard and requires ecrecover == owner; approve (85-88) is the direct twin; code match, factory, supply and balances checks pass"
  claims: "1bd11fa52c49ac68057c771d64bc6b9d3b4302483b7e9089f178cf34bae979b3"
related: []
---

## What happens

This WETH/USDT pool takes a signed LP-token permit, guarded only by a deadline, so it is live. All 1,000 base units of LP token sit at the zero address; no provider holds any at the block. A holder whose account takes real code loses permit but can still approve; EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x160ed4edf46bfa34d0b727242985a432e41c1d25#code) in the pool code, verified within its factory, approves only if ECDSA recovers the holder named in it.
- [approve](https://etherscan.io/address/0x160ed4edf46bfa34d0b727242985a432e41c1d25#code) lets a holder approve a spender itself, with no signature.

## Reviewer notes

### Mechanism

The address has no verified source of its own. Its runtime code, metadata hash included, sits in the code of its factory 0x160ed4ed, whose source is verified; factory() on the pool returns that factory. UniswapV2ERC20.permit (lines 103-115) checks deadline >= block.timestamp, builds the EIP-712 digest with the holder's nonce, calls ecrecover and requires a non-zero result equal to owner, then sets the allowance. It has no pause, no ERC-1271 branch and no other guard; the blacklist and whitelist guard of this code wraps only token transfers out of the pool, not permit. approve (lines 85-88) sets the caller's allowance directly. mint (pair lines 91-107) locks the first 1,000 LP units at the zero address; totalSupply is 1,000 and the zero address holds 1,000 at the block, so no provider holds LP tokens now; anyone who adds liquidity later gets some and can use permit or approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: permit has no ERC-1271 branch (lines 112-113), and the selector 0x1626ba7e is absent from the pool's code.
- Ruled out: breaks-by-itself: the recovery is Solidity's ecrecover, which forwards all gas; the dossier lists no replay of this code.
- Ruled out: direct-path: approve (lines 85-88) gives the same allowance without a signature.
- Ruled out: path-closed: permit's only guard is its deadline (line 104); nothing pauses it.
- Ruled out: unused-implementation: the pool is the factory's registered WETH/USDT pair (getPair), with its own reserves, not an implementation.
- Ruled out: value-whose: the pool holds 17,500,182 wei of WETH and 1 unit of USDT, and none of its own LP tokens; with all LP supply at the zero address, whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
