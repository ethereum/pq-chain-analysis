---
id: contract-9a6e4165-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: holders keep a direct approve.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  code: bytecode
  code_url: https://etherscan.io/address/0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving an account that holds this token to real code, approve spenders with a direct approve call
  instead of permit.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  has: 60015afa15610e4d5761032492611a3773ffffffffffffffffffffffffffffffffffffffff600051168015159081611a3c575b5061233d565b612fc8565b905073ffffffffffffffffffffffffffffffffffffffff83161438611a3156
  says: permit calls the recovery precompile with all remaining gas, requires a nonzero signer equal to the holder,
    then writes the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  bytecode: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  has: 906118a5428210156122a656
  says: permit reverts when block.timestamp is past the deadline
  for:
  - what
- id: nonce
  bytecode: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  has: 600354976118e28673ffffffffffffffffffffffffffffffffffffffff166000526004602052604060002090565b8054906118ee8261230b565b9055
  says: permit reads the domain separator from slot 3 and increments the holder's nonce in the slot-4 mapping; no
    other guard sits on the path
  for:
  - what
- id: permit-sel
  selector: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: typehash
  call: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the permit type hash is EIP-2612's
  for:
  - notes
- id: approve
  bytecode: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  has: 6024359033612fc856
  says: approve writes the allowance for the caller through the same routine permit uses
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 check
  for:
  - evidence-1
  - what
- id: token0
  call: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: token1
  call: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pool's second token is USDT
  for:
  - what
- id: supply
  call: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pool token's total supply is 1,000 units
  for:
  - evidence-2
  - what
- id: zero
  call: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds all 1,000 units
  for:
  - evidence-2
  - what
- id: factory
  call: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: factory() names Uniswap V2's factory
  for:
  - notes
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: Uniswap V2's factory lists another address as its WETH/USDT pair
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  is: 18275292
  says: the pool holds 18,275,292 wei of WETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  is: 1
  says: the pool holds 1 base unit of USDT
  for:
  - notes
- id: own
  call: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  is: 0
  says: the pool holds none of its own token
  for:
  - notes
- id: mint-gate
  call: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'UniswapV2: INSUFFICIENT_LIQUIDITY_MINTED'
  says: mint from an arbitrary caller fails only for lack of a deposit, not for access
  for:
  - what
- id: mint-open
  call: '0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441'
  data: '0x6a6278420000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x98f849ca8d576bcb5a6a86f3350c7609b9eabb29d07cb0736386efddbdab69da': '0x00000000000000000000000000000000000000000000000000000000022db7b8'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0xdb233ccef0efd61335b2576ae129b325f73aeccf851f4eb4b4b531f3f99b0de1': '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: with the pool's WETH and USDT balances doubled (a deposit of 18,275,292 wei and 1 unit), an arbitrary caller
    mints 1,000 pool tokens
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9a6e4165, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3 and justification: the card says no account holds the token but not that the permit path
    is only dormant; mint has no access guard and anyone depositing WETH and USDT gets new pool tokens, so the card
    should say the path is dormant and anyone who adds liquidity reopens it (the card was edited after this answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter''s objection applied: the permit path is dormant, not closed, since anyone who adds liquidity
    mints pool tokens; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and must equal the holder, no 1271 (rec, no1271*); approve uses the same allowance routine; card states permit dormant (supply at zero address) and mint open"
  claims: "c8d2f5ef95b0aa2a6d6d9adae978260a6d02586cea52f30911d37a8740988889"
related: []
---

## What happens

Holders of this WETH/USDT pool token approve by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; EIP-7702 delegation still works. Nothing pauses permit, but it is dormant: the zero address holds all 1,000 units. Anyone can add liquidity to mint more.

## Evidence

- The [code](https://etherscan.io/address/0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441#code) recovers the permit signer with ECDSA and requires it to equal the holder; it has no ERC-1271 check.
- The [token](https://etherscan.io/token/0x9a6e41653d95f6d3d8f2a56be7ccc3e130da6441) has a total supply of 1,000 units, all held by the zero address.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf, body from offset 0x1835) requires the deadline not to have passed (TIMESTAMP LT at 0x189d, revert at 0x22a6), increments the holder's nonce (mapping at slot 4, 0x18b5-0x18f0), hashes the EIP-2612 permit type with the stored domain separator (slot 3), calls the recovery precompile at address 1 with all remaining gas (0x19ff), requires the recovered address to be nonzero and equal to the holder (0x1a24-0x1a56, revert at 0x233d), then writes the allowance through the routine at 0x2fc8 (allowance mapping at slot 2, Approval event). approve (0x05a5) calls the same routine with the caller as holder. The permit path reads no other flag. The whole token supply of 1,000 units sits at the zero address, so at the block no account has a balance for permit to approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: A rated gas fault: the recovery call passes all remaining gas, not a fixed amount, so nothing breaks while nobody migrates.
- Ruled out: That this is Uniswap's own WETH/USDT pair: factory() names Uniswap V2's factory, but that factory's getPair for WETH and USDT returns 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852.
- Ruled out: A claim that it holds nothing is not made: it holds 18,275,292 wei of WETH and 1 base unit of USDT at the block, and 0 of its own token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
