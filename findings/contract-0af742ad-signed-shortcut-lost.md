---
id: contract-0af742ad-signed-shortcut-lost
format: 2
title: Permit on this WETH/USDC pool token stops for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0af742ad59a82863da582fc9c6d730d72e7c06ee'
  code: bytecode
  code_url: https://etherscan.io/address/0x0af742ad59a82863da582fc9c6d730d72e7c06ee#code
  copies: 3
  family: 695a286637f8addddfa80ff261e8b776
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve by a direct call instead of permit once a holder account takes real code; an EIP-7702 delegation
  keeps permit.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x0af742ad59a82863da582fc9c6d730d72e7c06ee'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code dispatches the permit selector 0xd505accf
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x0af742ad59a82863da582fc9c6d730d72e7c06ee'
  has: 60015afa
  says: the runtime code contains PUSH1 0x01 GAS STATICCALL, a call to the ecrecover precompile with all remaining
    gas
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x0af742ad59a82863da582fc9c6d730d72e7c06ee'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the runtime code contains the revert text ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x0af742ad59a82863da582fc9c6d730d72e7c06ee'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 selector 0x1626ba7e
  for:
  - action
  - evidence-1
  - what
- id: approve
  call: '0x0af742ad59a82863da582fc9c6d730d72e7c06ee'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: approve called directly from an arbitrary address with no signature returns true
  for:
  - action
  - justification
  - what
- id: token0
  call: '0x0af742ad59a82863da582fc9c6d730d72e7c06ee'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0x0af742ad59a82863da582fc9c6d730d72e7c06ee'
  fn: token1()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: token1 is USDC
  for:
  - what
- id: supply
  call: '0x0af742ad59a82863da582fc9c6d730d72e7c06ee'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the token's total supply is 1,000 units
  for:
  - evidence-2
  - what
- id: zero-bal
  call: '0x0af742ad59a82863da582fc9c6d730d72e7c06ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds 1,000 units of the token
  for:
  - evidence-2
  - what
- id: reserves
  call: '0x0af742ad59a82863da582fc9c6d730d72e7c06ee'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '24505310'
  - '1'
  - '1764306359'
  says: getReserves returns reserves 24505310 and 1 and last-update timestamp 1764306359
  for:
  - notes
- id: factory-pair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  is: '0xB4e16d0168e52d35CaCD2c6185b44281Ec28C9Dc'
  says: the factory's pair for WETH and USDC is 0xB4e16d0168e52d35CaCD2c6185b44281Ec28C9Dc
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0af742ad59a82863da582fc9c6d730d72e7c06ee'
  is: '0'
  says: the address's ETH balance is 0
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0af742ad, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: unverified UniswapV2-style pool token permit is ECDSA-only, approve
    open; dormant (all shares at the zero address) but anyone can mint. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "328fe8de0bc9d3015415b4453b5bf0c265bbbba43da854ec22c64b00ee76efc7"
related: []
---

## What happens

This WETH/USDC pool's liquidity token sets allowances by permit, an ECDSA signature of the holder, or by approve, a direct call. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps it. It is dormant: its whole supply sits at the zero address.

## Evidence

- The [bytecode](https://etherscan.io/address/0x0af742ad59a82863da582fc9c6d730d72e7c06ee#code) of permit recovers the signer with ecrecover, reverts on a mismatch and has no ERC-1271 call.
- Its [token](https://etherscan.io/token/0x0af742ad59a82863da582fc9c6d730d72e7c06ee) has a supply of 1,000 units, all held by the zero address.

## Reviewer notes

### Mechanism

Unverified code; selectors and the revert text match a Uniswap V2 pair (token0 WETH, token1 USDC). permit (0xd505accf) builds the EIP-712 digest, calls the ecrecover precompile with PUSH1 0x01 GAS STATICCALL (all remaining gas, so no fixed gas amount), requires the result to be non-zero and equal to owner, else reverts with 'UniswapV2: INVALID_SIGNATURE', then sets the allowance. approve (0x095ea7b3) sets the same allowance for msg.sender with no signature; an eth_call from an arbitrary address returns true. The runtime code holds no ERC-1271 selector 0x1626ba7e. totalSupply is 1000, all at the zero address (the locked minimum liquidity), so no holder can sign a permit today; getReserves shows its last reserve update at timestamp 1764306359 (2025-11-28). It holds 24,505,310 wei of WETH and 1 base unit of USDC and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: the factory's own pool: factory() returns 0x5C69bEe701ef814a2B6a3EDD4B1652CB9cc5aA6f, whose getPair(WETH, USDC) is 0xB4e16d0168e52d35CaCD2c6185b44281Ec28C9Dc, not this address; the card names no project.
- Ruled out: unused implementation: this address has its own state (token0, token1, reserves, supply) and is not a proxy target in the dossier.
- Ruled out: copies: the row's two other addresses running this code are not listed in the dossier; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
