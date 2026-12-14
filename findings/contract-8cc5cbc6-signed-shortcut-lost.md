---
id: contract-8cc5cbc6-signed-shortcut-lost
format: 2
title: WETH-USDT pair token holders lose permit if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  code: bytecode
  code_url: https://etherscan.io/address/0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: use approve from your own account, not permit, once your account takes real code.'
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  has: 838052039060015afa15610d7e57
  says: permit calls the ecrecover precompile (address 1) with all remaining gas and reverts if the call fails
  for:
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  has: 6000511680151590816118af575b50612332565b612737565b
  says: the recovered address must be non-zero and equal the owner argument before the allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - notes
- id: expired
  bytecode: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  has: 556e697377617056323a2045585049524544
  says: 'the code holds the revert text ''UniswapV2: EXPIRED'''
  for:
  - notes
- id: deadline
  bytecode: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  has: 611718428210156122a0565b
  says: permit first requires the deadline to be at least the block time
  for:
  - what
- id: no1271
  bytecode: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  bytecode: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  has: 20c13b0b
  absent: true
  says: the code never asks an account through the legacy isValidSignature(bytes,bytes)
  for:
  - notes
- id: approve
  bytecode: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  has: 61059f610595610244565b6024359033612737565b
  says: approve sets the allowance with the caller as owner, through the same internal function permit uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - notes
- id: typehash
  call: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  fn: PERMIT_TYPEHASH()(bytes32)
  args: []
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the permit type hash is the standard EIP-2612 Permit type
  for:
  - what
- id: token0
  call: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  fn: token0()(address)
  args: []
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  fn: token1()(address)
  args: []
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: token1 is USDT
  for:
  - what
- id: supply
  call: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  fn: totalSupply()(uint256)
  args: []
  is: '1000'
  says: the pair token's supply is 1,000 base units
  for:
  - what
- id: zero-holds
  call: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the whole supply
  for:
  - what
- id: not-uni
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: '0x0d4a11d5EEaaC28EC3F61d100daF4d40471f1852'
  says: Uniswap's factory lists another address as its WETH-USDT pair
  for:
  - notes
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  is: '29211870'
  says: the pair holds 29,211,870 wei of WETH
  for:
  - notes
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  is: '1'
  says: the pair holds 1 base unit of USDT
  for:
  - notes
- id: own-bal
  call: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  is: '0'
  says: the pair holds none of its own token
  for:
  - notes
- id: mint-open
  call: '0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xe19a122d84b0f6100ef46d660e9058f48b3cb92983fb969cb96c8f01531ad2d7': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x55306db4998100c0689758dfdbd085474fa2814d069027dc993121c18d1f7dce': '0x000000000000000000000000000000000000000000000000000000003b9aca00'
  is: '999999999000'
  says: with 1 WETH and 1,000 USDT sent to the pair, an arbitrary sender mints 999,999,999,000 new pair tokens to
    an arbitrary address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8cc5cbc6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the dormancy is stated without its reopening condition; mint is open to any caller, so
    the card should say anyone who adds WETH and USDT liquidity mints new pair tokens and gives permit a use again.
    (the card was edited after this answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified lookalike WETH-USDT pair: permit accepts only ECDSA, no ERC-1271; a holder whose account
    takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; dormant (the zero address holds
    the supply). The refuter''s objection was applied: the card now says anyone who adds liquidity can mint, with
    the refuter''s mint check.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and must equal owner before the allowance helper approve also uses (bytecode 0x16ff-0x18ae); no 1271; dormant state read: zero address holds supply, mint open"
  claims: "64ab0bcbce1ebd9f6a5c5d68fddde92a033997d89721719c037c4e066e477548"
related: []
---

## What happens

This WETH-USDT pair's token sets allowances by the holder's ECDSA permit, guarded only by deadline and nonce. A holder whose account takes real code loses permit and keeps approve. Permit is dormant: the zero address holds the supply, but anyone adding liquidity can mint and revive it.

## Evidence

- The [contract's code](https://etherscan.io/address/0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8#code) recovers the permit signer with ECDSA and requires it to equal the holder; it has no ERC-1271 call.
- The [contract's code](https://etherscan.io/address/0x8cc5cbc63c6225892b85ad3d45438fdb7d3031e8#code) has approve, which sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf) requires the deadline to be at least the block time (reverts 'UniswapV2: EXPIRED'), hashes the permit type with the stored domain separator and the owner's nonce, which it increments, then calls the ecrecover precompile with all remaining gas. It requires the recovered address to be non-zero and equal to the owner argument (else 'UniswapV2: INVALID_SIGNATURE') and then sets the allowance through the same internal function approve (0x095ea7b3) uses with the caller as owner. No pause flag or other guard is read on this path. The supply is 1,000 and the zero address holds all of it, so no account holds the token at the block; the path is open to whoever holds it later.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile passes all remaining gas (GAS before STATICCALL).
- Ruled out: this being the pair Uniswap's factory lists for WETH and USDT: the factory's getPair returns another address, 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852.
- Ruled out: a claim that the pair holds nothing: it holds 29,211,870 wei of WETH and 1 base unit of USDT, and none of its own token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
