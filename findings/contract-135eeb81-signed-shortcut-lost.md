---
id: contract-135eeb81-signed-shortcut-lost
format: 2
title: Liquidity token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  code: bytecode
  code_url: https://etherscan.io/address/0x135eeb81d2c1fedd263f45e349f818c27d163fa1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of permit before your account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  is: contract
  bytes: 15338
  says: the address runs 15,338 bytes of code
  for:
  - what
- id: permit-fn
  selector: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 permit typehash
  for:
  - what
- id: recover
  bytecode: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  has: 838052039060015afa
  says: permit calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  has: 600051168015159081611a33575b50612357565b612fe0565b905073ffffffffffffffffffffffffffffffffffffffff83161438611a2856
  says: the recovered address must be non-zero and equal the owner before the internal approve runs
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'a failed match reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: approve-body
  bytecode: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  has: 6024359033612fe056
  says: approve passes the caller as owner to the same internal approve that permit uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: swap-fn
  selector: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  fn: swap(uint256,uint256,address,bytes)
  says: the code has a Uniswap V2 pair's swap
  for:
  - what
- id: reserves-fn
  selector: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  fn: getReserves()
  says: the code has a Uniswap V2 pair's getReserves
  for:
  - what
- id: token0
  call: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: 'the pair''s first token is WETH: the pair was initialized'
  for:
  - what
- id: token1
  call: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pair's second token is USDT
  for:
  - what
- id: name
  call: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  fn: name()(string)
  is: Uniswap V2
  says: the token's name is Uniswap V2
  for:
  - what
- id: supply
  call: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  fn: totalSupply()(uint256)
  is: 1000
  says: the liquidity token's whole supply is 1,000 base units, the minimum a Uniswap V2 pair locks on its first
    mint
  for:
  - what
- id: burnt
  call: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: 'all 1,000 units sit at the zero address: no account holds a balance that permit could approve'
  for:
  - what
- id: factory-claimed
  call: '0x135eeb81d2c1fedd263f45e349f818c27d163fa1'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: the contract names Uniswap's V2 factory as its factory
  for:
  - notes
- id: not-uniswap-pair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: Uniswap's factory lists another address as its WETH/USDT pair
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-135eeb81, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the contract is not the WETH/USDT Uniswap V2 pair (Uniswap''s factory maps that pair
    to 0x0d4a11d5…); it is a modified look-alike that claims Uniswap''s factory and gates on block builders, so
    the card should say ''a look-alike of a Uniswap V2 WETH/USDT pair, not created by Uniswap''s factory''. (the
    card was edited after this answer)'
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open; nothing is locked and holders act by approve. Unverified pair code read from bytecode, so the card stays
    a candidate; the deployer-only paths in this code are in the reviewer notes, not on the card. The only LP supply
    is the 1,000-unit minimum at the zero address, stated with totalSupply and balanceOf(0x0) checks. Refuter objection
    resolved: the card no longer calls it a Uniswap V2 pair, since Uniswap''s factory lists another WETH/USDT pair
    (getPair check added). Later wording fix to the 1,000-unit minimum; the card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via precompile 1 and compares with owner, approve direct, no 1271 selector; supply is the zero-address minimum and getPair shows it is not Uniswap's"
  claims: "f97d9b599aa6b789a473447efb4a70a4b6ac37e0155c36cc293e46f4167dc3e7"
related: []
---

## What happens

This WETH/USDT pool's liquidity token lets a holder approve a spender by signed permit or by direct approve. Its only LP supply is the 1,000-unit minimum locked at the zero address, so permit is dormant. A holder whose account takes real code would lose permit; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x135eeb81d2c1fedd263f45e349f818c27d163fa1#code) calls the ecrecover precompile and reverts unless the result is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x135eeb81d2c1fedd263f45e349f818c27d163fa1#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Unverified code; read from the runtime bytecode. The dispatcher sends permit (0xd505accf) to 0x182c. It checks the deadline against the block time (UniswapV2: EXPIRED), builds the EIP-712 struct hash with the standard permit typehash 0x6e71edae... and the stored nonce of the owner (mapping at slot 4, incremented), prefixes 0x1901 and the domain separator (slot 3), and calls address 1 with all remaining gas (STATICCALL at 0x19f9). It then requires the recovered address to be non-zero and equal to the owner argument (else UniswapV2: INVALID_SIGNATURE) and jumps to the internal approve at 0x2fe0, which writes allowance[owner][spender] (mapping at slot 2) and logs Approval. approve (0x095ea7b3, body at 0x059c) calls the same 0x2fe0 with CALLER as owner. Neither ERC-1271 selector is in the code, so under EIP-8151 an owner whose account has real code recovers to nothing and permit reverts; approve still works for that account. At the block the liquidity supply is 1,000 units, all at the zero address (the minimum locked on the first mint), so no account can use permit now; mint shows no caller check in the bytecode, so anyone adding liquidity would create holders again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: another signed function: the only call to address 1 in the code is the one in permit (one occurrence of PUSH1 1, GAS, STATICCALL); the other static calls are balanceOf reads of the pair's tokens.
- Ruled out: a fixed gas amount for the recovery: permit forwards GAS to the precompile, so the EIP-8151 price rise breaks nothing by itself.
- Ruled out: a rated issue from the extra functions: rec(address) (0x9bc5d0ef) lets the address in slot 5 set slot 6; 0x39ad6a45 and 0x44d931c2 let the address in slot 6 set slot 16 and a flag mapping at slot 15. None of them recovers a signature.
- Ruled out: a proxy or upgrade path: the code has no DELEGATECALL, and the scaffold reads it as not upgradeable.
- Ruled out: a path closed for good: mint has no caller check in the bytecode (read from the disassembly, no card claim rests on it), so new liquidity reopens permit for its holders.
- Ruled out: that this is Uniswap's own WETH/USDT pair: its code names Uniswap's factory, but that factory lists another pair for WETH/USDT, so the card does not call it Uniswap's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
