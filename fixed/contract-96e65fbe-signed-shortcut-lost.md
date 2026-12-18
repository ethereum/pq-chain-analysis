---
id: contract-96e65fbe-signed-shortcut-lost
format: 2
title: Pair liquidity holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: approve stays open to every holder and nothing is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  code: bytecode
  code_url: https://etherscan.io/address/0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit for this pair's liquidity token once a holder's account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  is: contract
  bytes: 23723
  says: the address runs 23,723 bytes of unverified code
  for:
  - notes
- id: permit-sel
  selector: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: permit-ecdsa
  bytecode: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  has: 838052039060015afa15610c175761031492611aa873ffffffffffffffffffffffffffffffffffffffff600051168015159081611aad575b50612e96565b613fcd565b905073ffffffffffffffffffffffffffffffffffffffff83161438611aa2565b
  says: permit calls ecrecover and requires a nonzero result equal to the owner, then the internal approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-typehash
  bytecode: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - notes
- id: permit-guards
  bytecode: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  has: a4359160c4359061191642821015612dff
  says: permit requires the deadline to be at or after the block time (else EXPIRED)
  for:
  - notes
- id: permit-nonce
  bytecode: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  has: 80549061195f82612e64565b9055
  says: permit reads the owner's nonce and stores it incremented
  for:
  - notes
- id: invalid-sig
  bytecode: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert reason UniswapV2: INVALID_SIGNATURE'
  for:
  - notes
- id: approve
  bytecode: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  has: 61060a610600610244565b6024359033613fcd565b
  says: approve(address,uint256) calls the same internal approve at 0x3fcd with the caller as owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks a signer through final ERC-1271
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  fn: isValidSignature(bytes,bytes)(bytes4)
  absent: true
  says: the code never asks a signer through legacy ERC-1271
  for:
  - evidence-1
  - what
- id: supply
  call: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  fn: totalSupply()(uint256)
  is: 1000
  says: the liquidity token's supply is 1,000
  for:
  - evidence-3
  - what
- id: zero-bal
  call: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds the whole supply
  for:
  - evidence-3
  - what
- id: mint-sel
  selector: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  fn: mint(address)
  says: the code has a mint(address) function
  for:
  - what
- id: no-proxy
  storage: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  is: 0
  says: the pair holds no ETH
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  is: 1
  says: the pair holds 1 wei of WETH
  for:
  - notes
- id: token0
  call: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - notes
- id: token1
  call: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  fn: token1()(address)
  is: '0x51d7cb4104991fb7b50dc450fd0dd5096f8fc11f'
  says: token1 is 0x51d7…c11f
  for:
  - notes
- id: token1-bal
  call: '0x51d7cb4104991fb7b50dc450fd0dd5096f8fc11f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  is: 1723174
  says: the pair holds 1,723,174 base units of token1
  for:
  - notes
- id: other-bal
  call: '0x799528a31aad353706eb0958d255a033586db6c8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  is: 0
  says: the pair holds none of the other token it once received
  for:
  - notes
- id: self-bal
  call: '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf'
  is: 0
  says: the pair holds none of its own liquidity token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-96e65fbe, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ecrecover-only permit, no ERC-1271, dormant pair whose liquidity sits at the zero
    address.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover-equals-owner check, no ERC-1271 selector, approve via the same internal approve with the caller, and supply 1,000 all at the zero address all pass at the block"
  claims: "051fea124ec47d818ec1b172c7b576bd65b85f8ae9c766aaea3d7cdd10f9b1f1"
related: []
---

## What happens

This Uniswap V2-style pair lets a liquidity-token holder approve a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit, not approve; an EIP-7702 delegation keeps working. It is dormant: only the zero address holds the token until mint adds more.

## Evidence

- [permit](https://etherscan.io/address/0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf#code) recovers the signer with ecrecover and requires the owner; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf#code) sets the caller's allowance with no signature.
- The liquidity token's supply is 1,000, all held by the zero address ([contract](https://etherscan.io/address/0x96e65fbe37af1f3a9f4cae93f8c0058bfef80cdf)).

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) requires the deadline to be at or after the block time, hashes the EIP-2612 typehash with the owner's nonce, which it increments, calls the ecrecover precompile and requires a nonzero result equal to the owner, else it reverts with UniswapV2: INVALID_SIGNATURE. It then calls the same internal approve that approve(address,uint256) calls with the caller as owner. There is no pause flag on this path; the only guards are the deadline, the nonce and the signature. totalSupply is 1,000 and the zero address holds all of it, so no account has a liquidity balance to sign for until mint(address) creates more, which would make the path live again. The code is unverified; this reading is from the bytecode. The pair holds 1 wei of WETH and 1,723,174 base units of its token1 at the block, and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector is in the code.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the code has no upgradeTo function.
- Ruled out: the second listed token and the liquidity token itself: the pair holds none of either at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
