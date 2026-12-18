---
id: contract-25a0ce3d-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25a0ce3d53ad866c5566b0d7fe776e80060afac2'
  code: bytecode
  code_url: https://etherscan.io/address/0x25a0ce3d53ad866c5566b0d7fe776e80060afac2#code
  copies: 11
  family: 00cb878c2643265b86d9da8131fd3f78
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell any holder whose account takes real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: code
  code: '0x25a0ce3d53ad866c5566b0d7fe776e80060afac2'
  is: contract
  bytes: 13315
  says: the address holds the 13,315-byte runtime reviewed here
  for:
  - notes
- id: permit-fn
  selector: '0x25a0ce3d53ad866c5566b0d7fe776e80060afac2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0x25a0ce3d53ad866c5566b0d7fe776e80060afac2'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x25a0ce3d53ad866c5566b0d7fe776e80060afac2'
  has: 9060015afa15610d9f57
  says: permit calls the ecrecover precompile (address 1) with all remaining gas and stops if the call fails
  for:
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x25a0ce3d53ad866c5566b0d7fe776e80060afac2'
  has: ffff600051168015159081611860575b506121fc565b612a02565b905073ffffffffffffffffffffffffffffffffffffffff8316143861185556
  says: the recovered address must be non-zero and equal the owner before _approve runs
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  bytecode: '0x25a0ce3d53ad866c5566b0d7fe776e80060afac2'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'a failed match reverts with ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: permit-approve
  bytecode: '0x25a0ce3d53ad866c5566b0d7fe776e80060afac2'
  has: 5b612a0256
  says: after the match permit jumps to the shared _approve routine
  for:
  - what
- id: approve-fn
  selector: '0x25a0ce3d53ad866c5566b0d7fe776e80060afac2'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  bytecode: '0x25a0ce3d53ad866c5566b0d7fe776e80060afac2'
  has: 6024359033612a0256
  says: approve passes the caller as owner to the same _approve routine, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x25a0ce3d53ad866c5566b0d7fe776e80060afac2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x25a0ce3d53ad866c5566b0d7fe776e80060afac2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x25a0ce3d53ad866c5566b0d7fe776e80060afac2'
  fn: totalSupply()(uint256)
  is: '1000'
  says: 1,000 units of the pool token are in issue at the block
  for:
  - what
- id: locked
  call: '0x25a0ce3d53ad866c5566b0d7fe776e80060afac2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the 1,000-unit minimum liquidity
  for:
  - what
- id: token0
  call: '0x25a0ce3d53ad866c5566b0d7fe776e80060afac2'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pair was initialized with token0
  for:
  - what
- id: token1
  call: '0x25a0ce3d53ad866c5566b0d7fe776e80060afac2'
  fn: token1()(address)
  is: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  says: the pair was initialized with token1
  for:
  - what
- id: uni-getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  is: '0x3df07052c2617ea463fc35d9cf320634eaf5e345'
  says: the Uniswap V2 factory's WETH/cbBTC pair is another address, so this pair is not Uniswap's
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-25a0ce3d, the row's refuter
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
    open. Unverified pair code read from bytecode (candidate); deployer-only paths are in the reviewer notes, not
    on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with checks.
    Not Uniswap''s pair (getPair). Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; only the minimum supply; getPair returns another WETH/cbBTC pair"
  claims: "fcd1ae1f736ef5f29e73a638e0822dfaa28c695695679192a583af2e62fe2177"
related: []
---

## What happens

This unverified WETH and cbBTC pool token sets allowances by permit or by a direct approve. Permit takes only the holder's ECDSA signature, so a holder whose account takes real code loses it; an EIP-7702 delegation still works. Only the 1,000-unit minimum is in issue, locked at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x25a0ce3d53ad866c5566b0d7fe776e80060afac2#code) recovers the signer with ECDSA and reverts unless it is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x25a0ce3d53ad866c5566b0d7fe776e80060afac2#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code (solc 0.8.30), a pair in the Uniswap V2 style (not created by Uniswap's factory) whose LP token has an EIP-2612 permit. permit (selector 0xd505accf, entry 0x1659) checks the deadline, increments nonces[owner] (slot 4), hashes PERMIT_TYPEHASH 0x6e71edae... with the stored DOMAIN_SEPARATOR (slot 3), and calls precompile 1 with all remaining gas (0x1822: SWAP1 PUSH1 1 GAS STATICCALL). It requires the result to be non-zero and equal to owner (0x1846-0x187f), else reverts 'UniswapV2: INVALID_SIGNATURE' (0x21fc), and then calls the shared _approve (0x2a02), which writes allowance (slot 2) and logs Approval. approve (0x095ea7b3, entry 0x0566) calls the same _approve with CALLER as owner (0x05a1). No ERC-1271 selector is in the code. This is the only call to precompile 1 (one STATICCALL preceded by PUSH1 0x01 among 15).

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a holder with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime; the two EXTCODESIZE uses sit in swap before the uniswapV2Call callback (0x10d1e85c), not on the permit path.
- Ruled out: a fixed gas amount to the precompile: permit forwards GAS (all remaining gas), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: other signed paths: the only precompile-1 call is in permit; there is no CREATE or DELEGATECALL, so no child contract holds the check.
- Ruled out: the swap path is not stock Uniswap V2: it branches on block-environment values (basefee, gaslimit, difficulty, gasprice, coinbase, blockhash, chainid) before choosing how to swap. That is not this card's issue and was not reviewed further.
- Ruled out: attribution to Uniswap: the constructor writes the Uniswap V2 factory 0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f into the slot factory() returns, and initialize is deployer-only (slot 5, set by the constructor); the Uniswap V2 factory's getPair for WETH and cbBTC returns 0x3df07052c2617ea463fc35d9cf320634eaf5e345, not this address, so this is not Uniswap's pair and no project is set.
- Ruled out: holders: totalSupply is 1,000 and the zero address holds all 1,000 (the minimum liquidity), so no account holds a pool token that a permit could approve; reserves are 1,317,568,525 wei of WETH and 1 unit of cbBTC, last synced 2025-11-30. Dormant: anyone who adds liquidity through mint would become a holder.
- Ruled out: copies: the dossier counts 11 addresses of this code family with dust value and no calls in the study window; this card is this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
