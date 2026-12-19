---
id: contract-8dd2e52e-signed-shortcut-lost
format: 2
title: Uniswap V2-style pair permit stops for LP holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an LP holder moves its account to real code, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  code: bytecode
  code_url: https://etherscan.io/address/0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0#code
  copies: 2
  family: aea6843b5649381d485bb83017bfe63e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts take real code to call approve directly; an EIP-7702 delegation keeps permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  fn: name()(string)
  is: Uniswap V2
  says: the LP token calls itself Uniswap V2
  for:
  - what
- id: token0
  call: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  fn: token0()(address)
  is: '0x71fF62c5A3A9672E2D667fe3f52Fcc4635c546Fa'
  says: token0 is 0x71fF…46Fa
  for:
  - notes
- id: token1
  call: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: token1 is USDT
  for:
  - notes
- id: zusd-sym
  call: '0x71ff62c5a3a9672e2d667fe3f52fcc4635c546fa'
  fn: symbol()(string)
  is: zUSD
  says: token0's symbol is zUSD
  for:
  - notes
- id: zusd-dec
  call: '0x71ff62c5a3a9672e2d667fe3f52fcc4635c546fa'
  fn: decimals()(uint8)
  is: '18'
  says: zUSD has 18 decimals
  for:
  - notes
- id: usdt-sym
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: token1's symbol is USDT
  for:
  - notes
- id: zusd-bal
  call: '0x71ff62c5a3a9672e2d667fe3f52fcc4635c546fa'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  is: '1000000000'
  says: the pair holds 1,000,000,000 base units of zUSD
  for:
  - notes
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  is: '1'
  says: the pair holds 1 base unit of USDT
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: factory
  call: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  fn: factory()(address)
  is: '0x5C69bEe701ef814a2B6a3EDD4B1652CB9cc5aA6f'
  says: factory() returns the Uniswap V2 factory address
  for:
  - notes
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0x71ff62c5a3a9672e2d667fe3f52fcc4635c546fa'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0000000000000000000000000000000000000000'
  says: the Uniswap V2 factory has no pair for zUSD and USDT
  for:
  - notes
- id: permit-sel
  selector: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has permit
  for:
  - what
- id: sig-text
  bytecode: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text UniswapV2: INVALID_SIGNATURE'
  for:
  - notes
- id: all-gas
  bytecode: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  has: 60015afa
  says: the STATICCALL to the ecrecover precompile is preceded by GAS, so it forwards all remaining gas
  for:
  - notes
- id: permit-ok
  call: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c6385ccd52203dadeccb06356d9e242982be4ec20753486ac6df67d73774d0aca1243b2b4981ddf3c1b0ab22725e0879d15316df1da2e49c8617bcad10dfa8de9'
  is: 0x
  says: a permit signed by a test key for its own address (0xf39F…2266) passes at the block
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  data: '0xd505accf0000000000000000000000009bac1cd658b6c1f2680bbdf5a8f3e36d5e045618000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c6385ccd52203dadeccb06356d9e242982be4ec20753486ac6df67d73774d0aca1243b2b4981ddf3c1b0ab22725e0879d15316df1da2e49c8617bcad10dfa8de9'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'the same signature naming another owner reverts: permit requires the recovered address to be the named
    owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1000
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: true
  says: an account can call approve itself with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not ask signers through final ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code does not ask signers through legacy ERC-1271
  for:
  - what
- id: supply
  call: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  fn: totalSupply()(uint256)
  is: '1000'
  says: 1,000 LP units exist at the block
  for:
  - what
- id: zero-bal
  call: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: all 1,000 LP units are at the zero address
  for:
  - what
- id: mint-forbidden
  call: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'UniswapV2: FORBIDDEN'
  says: mint refuses a stranger
  for:
  - what
- id: mint-minter
  call: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  fn: mint(address)(uint256)
  args:
  - '0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
  from: '0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
  reverts_with: 'UniswapV2: INSUFFICIENT_LIQUIDITY_MINTED'
  says: mint lets 0x9bac…5618 past its caller guard; it fails only for lack of new liquidity
  for:
  - what
- id: minter-slot
  storage: '0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0'
  slot: '0x5'
  is: '0x0000000000000000000000009bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
  says: slot 5 holds 0x9bac…5618
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for a recovered account with real code, and still recovers an EIP-7702 delegation
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8dd2e52e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified zUSD/USDT Uniswap V2-style pair (not the factory''s): permit accepts only ECDSA, no ERC-1271;
    a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; dormant
    (the zero address holds the supply; one stored account can mint and reopen it). Refuter agreed; no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad show permit requires the recovered owner, approve returns true unsigned, no 1271 selector; dormant state read: all 1,000 LP at zero, mint gated to slot-5 minter"
  claims: "a255eae6a11037fb579c5cde41b392ee07f7031de7e0642546b2e3b6c91e26b8"
related: []
---

## What happens

This Uniswap V2-style pair lets an LP holder approve a spender by ECDSA-signed permit or by calling approve. It is dormant: all 1,000 LP units sit at the zero address, and mint refuses a stranger but accepts 0x9bac…5618. A holder whose account takes real code loses permit; approve stays.

## Evidence

- [permit](https://etherscan.io/address/0x8dd2e52ef27c5c5cc97e525073aaf09999a5a3a0#code) passes only when the signature recovers to the named owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified code; name() is 'Uniswap V2', token0 is zUSD 0x71fF…46Fa and token1 USDT. permit (0xd505accf) recovers the EIP-712 signer through the ecrecover precompile and reverts with 'UniswapV2: INVALID_SIGNATURE' unless it equals the owner argument: a permit signed by a test key for its own address passes at the block, and the same signature naming another owner reverts. The recovery's STATICCALL to address 1 is preceded by GAS, so it forwards all remaining gas. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit fails for it; an EIP-7702 delegation still recovers. approve called by an account returns true with no signature. At the block totalSupply is 1,000 and all of it is at address zero, so no account can spend LP units through permit today. mint reverts 'UniswapV2: FORBIDDEN' for a stranger and passes that guard for 0x9bac…5618, the address stored in slot 5 (it then reverts 'INSUFFICIENT_LIQUIDITY_MINTED'), so that account can create new LP units and reopen the path. The pair holds 1,000,000,000 base units of zUSD (18 decimals) and 1 base unit of USDT, and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither the final nor the legacy isValidSignature selector is in the code.
- Ruled out: breaking by itself: the family has no replays; the recovery forwards all gas (GAS before STATICCALL), and the test permit passes today.
- Ruled out: a canonical Uniswap V2 pair: factory() returns the Uniswap V2 factory, but that factory's getPair for zUSD and USDT returns the zero address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
