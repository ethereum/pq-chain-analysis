---
id: contract-c1576448-signed-shortcut-lost
format: 2
title: Kwikswap DAI/WETH pair permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a liquidity holder that moves its account to real code loses permit, and approve stays open
  to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  project: kwikswap
  code: decompiled
  code_url: code/0x6b4e72f9165fdd47f443345753f405f0d8a1463aa10fb40a8592605499af3fd8.sol
  copies: 10
  family: 880f2b6fe836144511e36a0097330c18
  upgradeable: 'no'
value:
  usd: 4303
  whose: users
  basis: held
activity:
  txs_90d: 721
impact: liveness
action: Tell liquidity holders whose accounts will take real code to call approve directly instead of signing a
  permit.
evidence_level: bytecode
checks:
- id: reserves
  call: '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  data: '0x0902f1ac'
  is: '0x000000000000000000000000000000000000000000000074c98da551e7273c420000000000000000000000000000000000000000000000001087cac94eacb314000000000000000000000000000000000000000000000000000000006afd0273'
  says: 'getReserves: reserves last updated at timestamp 1794966131, 2026-11-18'
  for:
  - notes
- id: name
  call: '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  fn: name()(string)
  args: []
  is: Kwikswap
  says: the pair's liquidity token is named Kwikswap
  for:
  - project
  - what
- id: token0
  call: '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  fn: token0()(address)
  args: []
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: the pair's token0 is DAI
  for:
  - what
- id: token1
  call: '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  fn: token1()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pair's token1 is WETH
  for:
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  is: '2154345758694836747330'
  says: the pair holds 2,154.35 DAI
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  is: '1191143592419963668'
  says: the pair holds 1.19 WETH
  for:
  - what
- id: supply
  call: '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  fn: totalSupply()(uint256)
  args: []
  is: '47882273858439896591'
  says: 47.882273858439896591 liquidity shares exist
  for:
  - what
  - whose
- id: chef-bal
  call: '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x52d4d7ee135e24b0deb9bddd7d916d7d9db21a4b'
  is: '47849861810756602963'
  says: the MasterChef contract holds 47.849861810756602963 shares
  for:
  - what
  - whose
- id: eoa-bal
  call: '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00b9230c2bd40bf0cd12a97a5af34ac7a5e8b5d8'
  is: '32412047683292628'
  says: one account holds the other 0.032412047683292628 shares
  for:
  - what
  - whose
- id: zero-bal
  call: '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the 1000-wei burned minimum; the three sum to the supply
  for:
  - what
  - whose
- id: eoa-code
  code: '0x00b9230c2bd40bf0cd12a97a5af34ac7a5e8b5d8'
  is: empty
  says: the other holder is an account with no code
  for:
  - notes
- id: chef-src
  source: '0x52d4d7ee135e24b0deb9bddd7d916d7d9db21a4b'
  file: Kwikswap_masterchef.sol
  line: 1461
  has: contract MasterChef is Ownable {
  says: the main holder is a MasterChef farm contract
  for:
  - what
  - whose
- id: permit-sel
  selector: '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the pair's code
  for:
  - justification
- id: approve-sel
  selector: '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  fn: approve(address,uint256)
  says: approve is in the pair's code
  for:
  - action
  - justification
- id: sig-string
  bytecode: '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  has: 4b77696b7377617056313a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text KwikswapV1: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: permit-revert
  call: '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'KwikswapV1: INVALID_SIGNATURE'
  says: a permit whose signature recovers another address than the owner reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a plain address approves a spender on the pair by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  has: 1626ba7e
  absent: true
  says: the pair's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0'
  has: 20c13b0b
  absent: true
  says: the pair's code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c1576448, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Kwikswap DAI/WETH pair (10 addresses): permit requires a nonzero recovery equal to
    the owner (no ERC-1271) beside approve. 2,154.35 DAI and 1.19 WETH; reserves last changed 2026-11-18; LP 99.93%
    staked in Kwikswap''s MasterChef (stakers'' deposits) plus one plain account (users). LOW -> INFORMATIONAL PQ-19,
    liveness, candidate (unverified). Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team kwikswap rests on `name`: Kwikswap"
  claims: "11fb6b93bb302f4a70ba63f1fc18574ee58d1032bc2806d216b02bce095edcd5"
related: []
---

## What happens

This Kwikswap pair holds 2,154.35 DAI and 1.19 WETH; a MasterChef contract holds nearly all its liquidity shares. Holders approve by ECDSA-signed permit or by approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit.

## Evidence

- [The pair's bytecode](https://etherscan.io/address/0xc1576448b8e9ad83abadf38dffd4000bf51ac2f0#code) rejects a permit whose ECDSA signer is not the owner and takes approve with no signature; no ERC-1271 selector.

## Reviewer notes

### Mechanism

Unverified code: a Uniswap V2-style pair whose revert strings read KwikswapV1, token0 DAI, token1 WETH, factory 0xdd9efcbdf9f422e2fc159efe77add3730d48056d. The decompiled permit (selector 0xd505accf) checks the deadline, hashes the permit under the pair's domain, calls ecrecover and requires a non-zero result equal to the owner named in the call, else reverts with KwikswapV1: INVALID_SIGNATURE; a call with a signature that recovers another address reverts with that text at the block. approve (0x095ea7b3) sets the caller's allowance with no signature; a call from a plain address returns true. Holders: balanceOf of MasterChef 0x52d4d7ee135e24b0deb9bddd7d916d7d9db21a4b (47.849861810756602963), of 0x00b9230c2bd40bf0cd12a97a5af34ac7a5e8b5d8 (0.032412047683292628; an account with no code and nonce 158) and of the zero address (1000 wei, the burned minimum) add up exactly to the totalSupply of 47.882273858439896591, so these are all the holders. MasterChef (verified on Sourcify) keeps stakers' liquidity shares and returns them by withdraw and emergencyWithdraw without any signature. getReserves shows the last reserve update at timestamp 1794966131 (2026-11-18). The study's table lists 10 recovering calls to this pair, the last at block 14,201,698; that is a lead, not read here. The compiled recovery forwards all remaining gas (GAS before STATICCALL at the recovery site).

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the pair's code.
- Ruled out: A retired pair: two holders besides the zero address hold 47.88 liquidity shares backed by 2,154.35 DAI and 1.19 WETH, and the reserves last changed on 2026-11-18.
- Ruled out: A failure with nobody migrating: the scan found no constant gas on the recovery and the dossier lists no replay.
- Ruled out: MasterChef stakers: their shares sit in the MasterChef contract, which moves them by transfer; their withdraw needs no signature.
- Ruled out: The other 9 addresses with this code are not judged here; Uniswap V2-fork pairs get no copy rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
