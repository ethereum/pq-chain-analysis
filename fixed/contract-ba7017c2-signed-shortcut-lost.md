---
id: contract-ba7017c2-signed-shortcut-lost
format: 2
title: CHKN.farm LP holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba7017c2abadae712b733aa543f52895f5552feb'
  name: UniswapV2Pair
  code: verified
  code_url: https://etherscan.io/address/0xba7017c2abadae712b733aa543f52895f5552feb#code
  copies: 38
  family: ce7ee8fe9b4536e0c7515001b66c65c7
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: source
checks:
- id: src-permit
  source: '0xba7017c2abadae712b733aa543f52895f5552feb'
  file: Main.sol
  lines:
  - 162
  - 163
  has: address recoveredAddress = ecrecover(digest, v, r, s); require(recoveredAddress != address(0) && recoveredAddress == owner
  says: permit recovers with ecrecover and requires a non-zero recovered address equal to the owner named in the call
  for:
  - evidence-1
  - action
  - justification
  - what
- id: permit-revert
  call: '0xba7017c2abadae712b733aa543f52895f5552feb'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0xba7017c2abadae712b733aa543f52895f5552feb'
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
  bytecode: '0xba7017c2abadae712b733aa543f52895f5552feb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xba7017c2abadae712b733aa543f52895f5552feb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0xba7017c2abadae712b733aa543f52895f5552feb'
  fn: name()(string)
  args: []
  is: CHKN.farm LP Token
  says: the token's name is CHKN.farm LP Token
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xba7017c2abadae712b733aa543f52895f5552feb'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: zero-holds
  call: '0xba7017c2abadae712b733aa543f52895f5552feb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 LP base units sit at the zero address; holders own the rest
  for:
  - whose
- id: factory
  call: '0xba7017c2abadae712b733aa543f52895f5552feb'
  fn: factory()(address)
  args: []
  is: '0x644b3950b04738a9b3a5fbd11ff9644a79e4a5ed'
  says: the pair's factory is 0x644b3950b04738a9b3a5fbd11ff9644a79e4a5ed
  for:
  - notes
- id: getpair
  call: '0x644b3950b04738a9b3a5fbd11ff9644a79e4a5ed'
  fn: getPair(address,address)(address)
  args:
  - '0x6b3595068778dd592e39a122f4f5a5cf09c90fe2'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0xba7017c2abadae712b733aa543f52895f5552feb'
  says: the factory lists this address as its SUSHI/WETH pair
  for:
  - what
- id: reserves
  call: '0xba7017c2abadae712b733aa543f52895f5552feb'
  data: '0x0902f1ac'
  is: '0x000000000000000000000000000000000000000000000000182990dc0425bd1800000000000000000000000000000000000000000000000000009165c5dc93930000000000000000000000000000000000000000000000000000000069d6e143'
  says: 'getReserves: the reserves were last updated at timestamp 1775690051, 2026-04-08'
  for:
  - what
- id: supply
  call: '0xba7017c2abadae712b733aa543f52895f5552feb'
  fn: totalSupply()(uint256)
  args: []
  is: '16360480651139966'
  says: the LP token supply is 16,360,480,651,139,966 base units
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xba7017c2abadae712b733aa543f52895f5552feb'
  is: '159866297291667'
  says: the pair holds 0.000159866297291667 WETH
  for:
  - what
- id: sushi
  call: '0x6b3595068778dd592e39a122f4f5a5cf09c90fe2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xba7017c2abadae712b733aa543f52895f5552feb'
  is: '1741082005592194328'
  says: the pair holds 1.741082005592194328 SUSHI
  for:
  - what
- id: copy-code
  code: '0x9e4c98a6e67f2ad1ea41e37536e86a22bb445b4a'
  is: contract
  bytes: 9378
  says: copy 0x9e4c98a6e67f2ad1ea41e37536e86a22bb445b4a has code of the same length
  for:
  - notes
- id: copy-name
  call: '0x9e4c98a6e67f2ad1ea41e37536e86a22bb445b4a'
  fn: name()(string)
  args: []
  is: CHKN.farm LP Token
  says: the copy is also named CHKN.farm LP Token
  for:
  - notes
- id: copy-factory
  call: '0x9e4c98a6e67f2ad1ea41e37536e86a22bb445b4a'
  fn: factory()(address)
  args: []
  is: '0x644b3950b04738a9b3a5fbd11ff9644a79e4a5ed'
  says: the copy comes from the same factory
  for:
  - notes
- id: copy-reserves
  call: '0x9e4c98a6e67f2ad1ea41e37536e86a22bb445b4a'
  data: '0x0902f1ac'
  is: '0x00000000000000000000000000000000000000000000026a7d4c91c8823a7b3000000000000000000000000000000000000000000000000057e41ae41e2f625e000000000000000000000000000000000000000000000000000000006afd076b'
  says: copy 0x9e4c98a6...4b4a last updated its reserves at timestamp 1794967403 (November 2026)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ba7017c2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified UniV2-fork pair ''CHKN.farm LP Token'' (SUSHI/WETH; 38 copies, richest 0x9e4c...5b4a
    left to the family card): permit requires a nonzero ecrecover == owner, no ERC-1271; approve does the same act.
    Holds 0.00016 WETH (priced) and 1.74 SUSHI, so not dropped as unused; dormant (reserves last updated 2026-04-08;
    no logs since, per a refuter''s scan), anyone can trade or add liquidity. Re-rated LOW -> INFORMATIONAL PQ-19,
    liveness, candidate. Refuter agreed with no objection.'
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok: the source's permit recovers with ecrecover and requires the named owner, the node re-ran the INVALID_SIGNATURE revert, no ERC-1271 exists, and approve works by direct call."
  claims: "c0c896cf3fd8a012226575449387eb1bcf6ae5027792d5fd17591e1a0986a38a"
related: []
---

## What happens

This CHKN.farm LP Token pair (SUSHI/WETH) accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve. It is dormant: its reserves were last updated on 2026-04-08.

## Evidence

- [Verified source](https://etherscan.io/address/0xba7017c2abadae712b733aa543f52895f5552feb#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Uniswap V2 pair code, verified on Etherscan (Main.sol; the chain names it CHKN.farm LP Token, symbol FLP; token0 SUSHI, token1 WETH; factory 0x644b3950...a5ed). permit (0xd505accf, Main.sol lines 153-164) builds the EIP-712 digest with nonces[owner]++, recovers with ecrecover (line 162; the compiler's precompile call takes all remaining gas), and requires recovered != 0 and recovered == owner (line 163), else 'UniswapV2: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the caller's own allowance with no signature. No ERC-1271 path. The pair has no owner and no setter; nothing can change the check. Its 27 selectors are the standard Uniswap V2 pair interface. Anyone can trade, add or remove liquidity again, so the dormant pair can be reopened.

### Checks

- Header facts: this address alone, at block 26,438,999; 38 addresses run this code.
- Ruled out: Unused address: it holds 0.00016 WETH and 1.74 SUSHI, and its LP supply sits with holders other than the zero address; the dossier lists no transaction calling it in the 90 days before the block.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: An ERC-1271 route: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A failure with nobody migrating: the recovery gets all remaining gas, not a fixed amount.
- Ruled out: Copies: 38 addresses run this code; the richest, 0x9e4c98a6e67f2ad1ea41e37536e86a22bb445b4a (also CHKN.farm LP Token, same factory), updated its reserves in November 2026; pairs of Uniswap V2 forks get no copy rows.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: the code re-read as verified source (Routescan); bytecode checks replaced with a source check, and the stale no-verified-source note removed.
