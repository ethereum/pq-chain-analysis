---
id: orionpoolv2pair-4789d942-signed-shortcut-lost
format: 2
title: OrionPool V2 LP holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  name: OrionPoolV2Pair
  code: verified
  code_url: https://etherscan.io/address/0x4789d942c83b8263ac393e77ab252ccd9785719e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 11087
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: source
checks:
- id: recover
  source: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  file: Users/koloale/orion-projects/orion-exchange_dev/contracts/utils/orionpool/core/OrionPoolV2ERC20.sol
  line: 88
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: permit
  source: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  file: Users/koloale/orion-projects/orion-exchange_dev/contracts/utils/orionpool/core/OrionPoolV2ERC20.sol
  lines:
  - 88
  - 89
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''OrionPoolV2: INVALID_SIGNATURE'');'
  says: permit requires the recovered address to be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  file: Users/koloale/orion-projects/orion-exchange_dev/contracts/utils/orionpool/core/OrionPoolV2ERC20.sol
  lines:
  - 61
  - 62
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'OrionPoolV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with OrionPoolV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  fn: name()(string)
  args: []
  is: OrionPool V2
  says: the token's name is OrionPool V2
  for:
  - what
- id: token0
  call: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  fn: token0()(address)
  args: []
  is: '0x7d5121505149065b562c789a0145ed750e6e8cdd'
  says: token0 of the pair is 0x7d5121505149065b562c789a0145ed750e6e8cdd
  for:
  - what
- id: token1
  call: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  fn: token1()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 of the pair is USDT
  for:
  - what
- id: vr-sym
  call: '0x7d5121505149065b562c789a0145ed750e6e8cdd'
  fn: symbol()(string)
  args: []
  is: VR
  says: token0's symbol is VR
  for:
  - what
- id: factory-pair
  call: '0x5fa0060fcfea35b31f7a5f6025f0ff399b98edf1'
  fn: getPair(address,address)(address)
  args:
  - '0x7d5121505149065b562c789a0145ed750e6e8cdd'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  says: the factory lists this address as its VR/USDT pair
  for:
  - notes
- id: pairs
  call: '0x5fa0060fcfea35b31f7a5f6025f0ff399b98edf1'
  fn: allPairsLength()(uint256)
  args: []
  is: '37'
  says: the factory has created 37 pairs
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  is: '11097669800'
  says: the pair holds 11,097.6698 USDT
  for:
  - what
- id: vr
  call: '0x7d5121505149065b562c789a0145ed750e6e8cdd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  is: '6706758327059274058699400'
  says: the pair holds 6,706,758.33 VR
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '6706758327059274058699400'
  - '11097669800'
  - '1794898379'
  says: the reserves last changed at timestamp 1794898379 (2026-11-17)
  for:
  - evidence-2
  - what
- id: supply
  call: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  fn: totalSupply()(uint256)
  args: []
  is: '205453291132518065'
  says: the LP token supply is 205,453,291,132,518,065 base units
  for:
  - whose
- id: zero-holds
  call: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 LP units sit at the zero address
  for:
  - whose
- id: feeto
  call: '0x5fa0060fcfea35b31f7a5f6025f0ff399b98edf1'
  fn: feeTo()(address)
  args: []
  is: '0x87feac80055327b557c46a84a3a731494501e019'
  says: the factory's fee recipient is 0x87feac80055327b557c46a84a3a731494501e019
  for:
  - whose
- id: feeto-lp
  call: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x87feac80055327b557c46a84a3a731494501e019'
  is: '19010549778508288'
  says: the fee recipient holds about 9% of the LP supply
  for:
  - whose
- id: self-lp
  call: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  is: '0'
  says: the pair holds none of its own LP tokens
  for:
  - whose
- id: last-swap
  logs: '0x4789d942c83b8263ac393e77ab252ccd9785719e'
  topic: '0xd78ad95fa46c994b6551d0da85fc275fe613ce37657fb8d5e3d130840159d822'
  from: 26433096
  to: 26433096
  count: 2
  says: the pair logged two Swaps in block 26,433,096, the block of its last reserve update
  for:
  - evidence-2
  - what
- id: swap-tx
  tx: '0x464f0ea99a9805a238e9baa37e5d366349bfeb2bf6d0a7991aef371ec4d30016'
  to: '0x447a03c131c0a97a8b8d548e3cd81aec4ce05d73'
  ok: true
  says: the later swap transaction of 2026-11-17 succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4789d942, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (richest OrionPoolV2Pair copy in use, after the never-used 0xbbf3...f85d
    was removed). permit requires a nonzero ecrecover equal to the named owner (no ERC-1271) beside approve. VR/USDT,
    11,097.67 USDT, reserves last updated 2026-11-17; LP mostly with its first provider (users). INFORMATIONAL PQ-19,
    liveness. Refuter agreed with no objection.'
related: []
---

## What happens

This OrionPool V2 pair (VR/USDT, 11,097.67 USDT held) accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve. Its reserves last changed on 2026-11-17.

## Evidence

- [permit](https://etherscan.io/address/0x4789d942c83b8263ac393e77ab252ccd9785719e#code) recovers the signer with ecrecover and requires a nonzero result equal to the owner; approve takes no signature.
- [A swap on 2026-11-17](https://etherscan.io/tx/0x464f0ea99a9805a238e9baa37e5d366349bfeb2bf6d0a7991aef371ec4d30016) through this pair is its last reserve update.

## Reviewer notes

### Mechanism

Verified OrionPoolV2Pair (Uniswap V2 fork; name OrionPool V2, symbol UNI-V2; token0 VR 0x7d5121505149065b562c789a0145ed750e6e8cdd, token1 USDT; factory 0x5fa0060fcfea35b31f7a5f6025f0ff399b98edf1, which lists it as the VR/USDT pair among 37 pairs). permit (OrionPoolV2ERC20.sol, lines 79-91) builds the EIP-712 digest with nonces[owner]++, calls ecrecover (line 88) and requires a nonzero result equal to the owner named in the call (line 89), else 'OrionPoolV2: INVALID_SIGNATURE'. approve (lines 61-64) sets the caller's own allowance. No ERC-1271 path. The pair has no owner and no upgrade path; nothing can change the check. It holds 6,706,758.3270592740586994 VR and 11,097.6698 USDT; of 205,453,291,132,518,065 LP units, 1,000 sit at the zero address, 19,010,549,778,508,288 (about 9%) with the factory's fee recipient 0x87feac80055327b557c46a84a3a731494501e019 and none with the pair; the rest is with other holders. The stored reserve timestamp 1794898379 (2026-11-17) is that of block 26,433,096, which holds two swaps through the pair; no reserve change came after.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unused address: it holds 11,097.6698 USDT, its LP supply sits mostly with holders other than the zero address, the fee recipient and the pair, and its reserves changed on 2026-11-17.
- Ruled out: an ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and permit has no such branch (lines 79-91).
- Ruled out: a stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: a failure with nobody migrating: the recovery is Solidity's plain ecrecover, with no fixed gas amount; the dossier lists no replay.
- Ruled out: copies: the never-used pair 0xbbf306b7b0d6403c0ffb9e3d2e91de89f437f85d (same code, same factory) was removed in this review; this pair carries the code's card; pairs of Uniswap V2 forks get no copy rows.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
