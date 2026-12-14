---
id: contract-90caa745-signed-shortcut-lost
format: 2
title: 'Copied WETH/USDT pair: LP permit stops for holders with real code'
status: candidate
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses the signed permit; approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90caa74502c2d2362f361279cc21d0e95004786b'
  code: bytecode
  code_url: https://etherscan.io/address/0x90caa74502c2d2362f361279cc21d0e95004786b#code
  copies: 2
  family: 01997e639fccf52c8d0a416f3c07f5da
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of a permit before moving your account to real code.
evidence_level: bytecode
checks:
- id: selpermit
  selector: '0x90caa74502c2d2362f361279cc21d0e95004786b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit selector
  for:
  - notes
- id: lpname
  call: '0x90caa74502c2d2362f361279cc21d0e95004786b'
  fn: name()(string)
  is: Uniswap V2
  says: the LP token calls itself Uniswap V2
  for:
  - what
- id: t0
  call: '0x90caa74502c2d2362f361279cc21d0e95004786b'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token0 is WETH
  for:
  - what
- id: t1
  call: '0x90caa74502c2d2362f361279cc21d0e95004786b'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: token1 is USDT
  for:
  - what
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: '0x0d4a11d5EEaaC28EC3F61d100daF4d40471f1852'
  says: Uniswap's V2 factory lists another address as its WETH/USDT pair
  for:
  - what
- id: permitgood
  call: '0x90caa74502c2d2362f361279cc21d0e95004786b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xaE30dF8a4BD0A6965fEC4d2ADAc0973b311A61CC'
  - '0x3333333333333333333333333333333333333333'
  - 5
  - 18446744073709551616
  - 27
  - '0x48a95d9719acc8725064fd59df25d857a5f638ba0b60b6f3bf0d104f136708c5'
  - '0x76fb15aba74e28abb9fd29bab01cd98a4d5b40e4ce08d241c77af2f435c1af26'
  is: []
  says: a holder's valid ECDSA permit signature is accepted at the block (the permit path is open)
  for:
  - evidence-1
  - what
- id: permitbad
  call: '0x90caa74502c2d2362f361279cc21d0e95004786b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xaE30dF8a4BD0A6965fEC4d2ADAc0973b311A61CC'
  - '0x3333333333333333333333333333333333333333'
  - 6
  - 18446744073709551616
  - 27
  - '0x48a95d9719acc8725064fd59df25d857a5f638ba0b60b6f3bf0d104f136708c5'
  - '0x76fb15aba74e28abb9fd29bab01cd98a4d5b40e4ce08d241c77af2f435c1af26'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: a signature that does not recover to the holder is refused
  for:
  - evidence-1
- id: permitstub
  call: '0x90caa74502c2d2362f361279cc21d0e95004786b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xaE30dF8a4BD0A6965fEC4d2ADAc0973b311A61CC'
  - '0x3333333333333333333333333333333333333333'
  - 6
  - 18446744073709551616
  - 27
  - '0x48a95d9719acc8725064fd59df25d857a5f638ba0b60b6f3bf0d104f136708c5'
  - '0x76fb15aba74e28abb9fd29bab01cd98a4d5b40e4ce08d241c77af2f435c1af26'
  override:
    '0xae30df8a4bd0a6965fec4d2adac0973b311a61cc':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'the same call is still refused when the holder has code answering ERC-1271: no ERC-1271 path'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x90caa74502c2d2362f361279cc21d0e95004786b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - 1
  from: '0xaE30dF8a4BD0A6965fEC4d2ADAc0973b311A61CC'
  is: true
  says: a holder's direct approve succeeds without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x90caa74502c2d2362f361279cc21d0e95004786b'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the LP supply is 1,000 units
  for:
  - what
- id: zerobal
  call: '0x90caa74502c2d2362f361279cc21d0e95004786b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: all 1,000 LP units are held by the zero address
  for:
  - what
- id: mint
  call: '0x90caa74502c2d2362f361279cc21d0e95004786b'
  fn: mint(address)(uint256)
  args:
  - '0xaE30dF8a4BD0A6965fEC4d2ADAc0973b311A61CC'
  from: '0xaE30dF8a4BD0A6965fEC4d2ADAc0973b311A61CC'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x7ddcf622e0478cf58beb96cf5502b67a624c85965cd9aae4d7fb8f139c8c6fb7': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x9b2e1d18eb38d2a0f45d0f87ec47abc3a17d949ee8f8678dc066722dcee7aa36': '0x00000000000000000000000000000000000000000000000000000000b2d05e00'
  is: '2999999999000'
  says: with 1 WETH and 3,000 USDT deposited in the pair, an arbitrary caller's mint creates LP tokens for it
  for:
  - evidence-1
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x90caa74502c2d2362f361279cc21d0e95004786b'
  is: '6982710'
  says: the pair holds 6,982,710 wei of WETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x90caa74502c2d2362f361279cc21d0e95004786b'
  is: '1'
  says: the pair holds 1 base unit of USDT
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x90caa74502c2d2362f361279cc21d0e95004786b'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0x90caa74502c2d2362f361279cc21d0e95004786b'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '6982710'
  - '1'
  - '1764510899'
  says: the recorded reserves equal the WETH and USDT balances
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-90caa745, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified lookalike Uniswap V2 WETH/USDT pair: permit accepts only ECDSA, no ERC-1271; a holder
    whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live. Refuter agreed;
    no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitgood/permitbad/permitstub show an ECDSA-only permit with no ERC-1271 path, approve stays open, and supply, zerobal and mint show the path is live with no LP holders yet"
  claims: "9a0d819f42e347d02f13b47b8c713b3fe2c16455e4ca0c640b57b3b4112c24ab"
related: []
---

## What happens

This unverified copy of a WETH/USDT Uniswap V2 pair, not the factory's own, has an LP permit that takes only the holder's ECDSA signature. A holder whose account takes real code loses permit; approve still works. Permit is live, but no one holds LP tokens; anyone adding liquidity becomes a holder.

## Evidence

- [Contract code](https://etherscan.io/address/0x90caa74502c2d2362f361279cc21d0e95004786b#code) is not verified; permit, approve and mint are re-run against the node with a test key.

## Reviewer notes

### Mechanism

The code is unverified; it was judged from calls at the block. A permit signed by a test key for this contract's domain is accepted; the same signature for another value reverts with INVALID_SIGNATURE, and still reverts when the holder's address runs code that answers ERC-1271, so permit asks no ERC-1271. The holder's own approve succeeds. The LP supply is 1,000 units, all at the zero address. With 1 WETH and 3,000 USDT set as the pair's balances, mint gives an arbitrary caller 2,999,999,999,000 LP units, so new holders can appear. The pair holds 6,982,710 wei of WETH, 1 base unit of USDT and no ETH, equal to its reserves.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: an invalid signature reverts the same with ERC-1271-answering code at the holder.
- Ruled out: a closed path: a valid signature is accepted at the block, and mint still creates LP tokens.
- Ruled out: the factory's pair: Uniswap's factory lists 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852 for WETH/USDT, not this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
