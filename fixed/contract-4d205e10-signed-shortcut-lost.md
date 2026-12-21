---
id: contract-4d205e10-signed-shortcut-lost
format: 2
title: FISH/WETH pair's LP holder loses permit if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the LP holder moves its account to real code; approve still does the same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  code: bytecode
  code_url: https://etherscan.io/address/0x4d205e1076eb49e099afa8e2172c176d2fcbad3e#code
  copies: 3
  family: 617b27e8e7ff0b739c963709fa701a9c
  upgradeable: 'no'
value:
  usd: 37
  whose: operator
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell the LP holder 0x3abd82891c05da067821dbf2a7887a4c5752deb4 to call approve directly if its account takes
  real code.
evidence_level: bytecode
checks:
- id: permit-revert
  call: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'SeaSwapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with SeaSwapV2: INVALID_SIGNATURE'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover-gas
  bytecode: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  has: 855afa
  says: the call without an EXTCODESIZE guard (the recovery) is given all remaining gas
  for:
  - notes
- id: no-3000
  bytecode: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  has: 610bb8
  absent: true
  says: the code pushes no constant 3,000
  for:
  - notes
- id: name
  call: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  fn: name()(string)
  is: Fish Token
  says: the LP token's name is Fish Token
  for:
  - what
- id: token0
  call: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  fn: token0()(address)
  is: '0x60757088c7140e9e7bc943632ee43a831f1112ac'
  says: token0 of the pair is 0x60757088...12ac
  for:
  - what
- id: token1
  call: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 of the pair is WETH
  for:
  - what
- id: sym0
  call: '0x60757088c7140e9e7bc943632ee43a831f1112ac'
  fn: symbol()(string)
  is: FISH
  says: token0's symbol is FISH
  for:
  - what
- id: supply
  call: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  fn: totalSupply()(uint256)
  is: '27232333722984521327'
  says: the LP supply is 27.2323 units
  for:
  - what
  - whose
- id: supply-mint
  call: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  fn: totalSupply()(uint256)
  at: 11948471
  is: '27232333722984521327'
  says: the supply was the same right after the first mint
  for:
  - notes
- id: mint-log
  logs: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 11948471
  to: 11948471
  count: 2
  says: 'the pair''s first block logged two LP transfers: the minimum and the first holder''s mint'
  for:
  - notes
- id: zero-lp
  call: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the 1,000 base units of minimum liquidity
  for:
  - what
- id: holder-lp
  call: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3abd82891c05da067821dbf2a7887a4c5752deb4'
  is: '27232333722984520327'
  says: 0x3abd8289...deb4 holds all LP but the 1,000-unit minimum
  for:
  - action
  - what
  - whose
- id: holder-code
  code: '0x3abd82891c05da067821dbf2a7887a4c5752deb4'
  is: empty
  says: the LP holder has no code at the block
  for:
  - notes
- id: holder-nonce
  nonce: '0x3abd82891c05da067821dbf2a7887a4c5752deb4'
  is: 16
  says: the LP holder has nonce 16 at the block
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  is: '20353338731186437'
  says: the pair holds 0.0204 WETH
  for:
  - what
- id: swap-log
  logs: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  topic: '0xd78ad95fa46c994b6551d0da85fc275fe613ce37657fb8d5e3d130840159d822'
  from: 26415453
  to: 26415453
  count: 1
  says: the pair logged one Swap at block 26,415,453 (2026-11-14)
  for:
  - evidence-2
  - what
- id: swap-tx
  tx: '0xaf13eb682ad0eb420fe628ece05c0832133173245ac3305c8533c7780ba74729'
  to: '0xf873dfcd185ef7dde4ad853e22ac6c8f3275f0f3'
  ok: true
  says: the 2026-11-14 swap went through 0xf873dfcd...f0f3 and succeeded
  for:
  - evidence-2
- id: factory-of-pair
  call: '0x4d205e1076eb49e099afa8e2172c176d2fcbad3e'
  fn: factory()(address)
  is: '0x2a3f3f53c836dc720aa855f9ec2c34bd2d6e8092'
  says: the pair's factory
  for:
  - whose
- id: fee-setter
  call: '0x2a3f3f53c836dc720aa855f9ec2c34bd2d6e8092'
  fn: feeToSetter()(address)
  is: '0x3abd82891c05da067821dbf2a7887a4c5752deb4'
  says: the factory's admin (feeToSetter) is the pair's only LP holder
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4d205e10, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the sole LP holder 0x3abd...deb4 is the SeaSwap factory''s feeToSetter, so the pair''s
    funds are the operator''s own liquidity; value.whose should be operator, not users (the card was edited after
    this answer)'
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified FISH/WETH pair (SeaSwapV2): permit accepts only an ECDSA signature equal to the owner;
    approve stays direct. PQ-19, INFORMATIONAL (re-rated from LOW), candidate on bytecode. Refuter''s objection
    resolved: the only LP holder is the factory''s feeToSetter, so whose is operator, backed by the refuter''s factory-of-pair
    and fee-setter checks.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts SeaSwapV2: INVALID_SIGNATURE on a non-owner signature, the recovery STATICCALL at 0x1ccb forwards all gas, no 1271 selector, approve works directly; LP holder state matches the node"
  claims: "2262000e7a87214fe70fdf84fa830ee10b7b43851535790a12d061d561c16daf"
related: []
---

## What happens

This Fish Token pair of FISH and WETH lets LP holders approve by ECDSA permit or by approve. All LP but the locked minimum belongs to 0x3abd8289...deb4; the pair holds 0.0204 WETH, swapped on 2026-11-14. If that account takes real code it loses permit; approve and EIP-7702 delegations work.

## Evidence

- [permit](https://etherscan.io/address/0x4d205e1076eb49e099afa8e2172c176d2fcbad3e#code) reverts with SeaSwapV2: INVALID_SIGNATURE unless the ECDSA signer is the owner named; the code has no ERC-1271 selector.
- [Swap](https://etherscan.io/tx/0xaf13eb682ad0eb420fe628ece05c0832133173245ac3305c8533c7780ba74729) through the pair on 2026-11-14.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and confirmed by calls (no decompiled reading used). permit (selector 0xd505accf) builds the EIP-712 digest, recovers the signer with ecrecover and reverts with SeaSwapV2: INVALID_SIGNATURE unless it equals the owner named; the one call to the precompile (at 0x1ccb) forwards all remaining gas (DUP6 GAS STATICCALL), so no fixed gas amount. approve (0x095ea7b3) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the code, so a holder's account is never asked. Under EIP-8151 an account with real code no longer recovers; an EIP-7702 delegation still does. State: the pair (factory 0x2a3f3f53c836dc720aa855f9ec2c34bd2d6e8092, 3 pairs) was created and minted in block 11,948,471 (2021-02-28); totalSupply is the same at that block and at every probe up to 26,438,999. The mint put 1,000 units at the zero address and the rest at 0x3abd82891c05da067821dbf2a7887a4c5752deb4 (no code, nonce 16), which still holds them. The pair holds 0.0204 WETH and 36,743.97 FISH. A swap through 0xf873dfcd185ef7dde4ad853e22ac6c8f3275f0f3 at block 26,415,453 is the last call in the dossier's 90-day window.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code; permit reverts when the recovery does not match the owner.
- Ruled out: A break with nobody migrating: the recovery call forwards all gas (no PUSH2 0x0bb8 in the code), and the dossier lists no replay of this family.
- Ruled out: An unused pair: it was swapped at block 26,415,453, and its LP beyond the 1,000-unit minimum belongs to one account without code.
- Ruled out: The factory's fee recipient 0x2b53a5b4993af54d0b815e023f730e544a5188a9 holds no LP at the block.
- Ruled out: Other copies: the family's 3 addresses include the richest, 0x6be2468eea35da2ba60761015dc03ababb031fc1 (study value about $328); this card speaks for this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
