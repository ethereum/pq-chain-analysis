---
id: contract-c3712ad5-signed-shortcut-lost
format: 2
title: 9mm WBTC/USDC LP holders lose permit if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an LP holder moves its account to real code; approve still does the same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  project: 9mm
  code: decompiled
  code_url: code/0x5e247b5f6c5873838904c97dff2575316cd56b9c1c86a76b34f2896bd742b35f.sol
  copies: 49
  family: dd4573e43871aa63aeec24f3f4a013ee
  upgradeable: 'no'
value:
  usd: 512
  basis: held
activity:
  txs_90d: 270
impact: liveness
action: Tell LP holders 0x382d6458...50b0 and 0x14c38a04...acf9 to call approve directly if their accounts take
  real code.
evidence_level: bytecode
checks:
- id: permit-revert
  call: '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'NineMM: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with NineMM: INVALID_SIGNATURE'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  fn: name()(string)
  is: 9mm LPs
  says: the LP token's name is 9mm LPs
  for:
  - project
  - what
- id: token0
  call: '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  fn: token0()(address)
  is: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  says: token0 of the pair is WBTC
  for:
  - what
- id: token1
  call: '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  fn: token1()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: token1 of the pair is USDC
  for:
  - what
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  is: '397607'
  says: the pair holds 0.00397607 WBTC
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  is: '256823871'
  says: the pair holds 256.82 USDC
  for:
  - what
- id: supply
  call: '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  fn: totalSupply()(uint256)
  is: '10016527'
  says: the LP supply is 10,016,527 units
  for:
  - what
- id: zero-lp
  call: '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the 1,000 units of minimum liquidity
  for:
  - what
- id: lp-382d
  call: '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  fn: balanceOf(address)(uint256)
  args:
  - '0x382d6458513a275a7b8ac1160c68f18406bb50b0'
  is: '7492018'
  says: 0x382d6458...50b0 holds 7,492,018 LP units
  for:
  - action
  - what
- id: lp-14c3
  call: '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  fn: balanceOf(address)(uint256)
  args:
  - '0x14c38a04027473fb50ae4fb74cbf8829b515acf9'
  is: '2523509'
  says: 0x14c38a04...acf9 holds 2,523,509 LP units; with the two above this is the supply
  for:
  - action
  - what
- id: code-382d
  code: '0x382d6458513a275a7b8ac1160c68f18406bb50b0'
  is: empty
  says: 0x382d6458...50b0 has no code at the block
  for:
  - notes
- id: code-14c3
  code: '0x14c38a04027473fb50ae4fb74cbf8829b515acf9'
  is: empty
  says: 0x14c38a04...acf9 has no code at the block
  for:
  - notes
- id: reserves
  call: '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '397607'
  - '256823871'
  - '1794956603'
  says: the reserves last changed at timestamp 1794956603 (2026-11-17) before the block
  for:
  - evidence-2
- id: reserves-later
  call: '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  fn: getReserves()(uint112,uint112,uint32)
  at: 26538999
  is:
  - '414054'
  - '246914825'
  - '1796168639'
  says: the reserves changed again by block 26,538,999
  for:
  - evidence-2
- id: swap-log
  logs: '0xc3712ad5e75015396cd52712752c0c28e0547b90'
  topic: '0xd78ad95fa46c994b6551d0da85fc275fe613ce37657fb8d5e3d130840159d822'
  from: 26437930
  to: 26437930
  count: 1
  says: the pair logged one Swap at block 26,437,930 (2026-11-17)
  for:
  - evidence-2
  - what
- id: swap-tx
  tx: '0x5c8440f8d2edb821abb2bf0d4f31209a79aafa1952c5c2bed6c69b08cc12c802'
  to: '0x0cab9af0ecfc663e55bb850089ebf6af1bbf46de'
  ok: true
  says: the 2026-11-17 swap's transaction succeeded
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c3712ad5, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 9mm LPs WBTC/USDC pair (49 addresses): permit ECDSA-only (no ERC-1271) beside approve;
    0.00397607 WBTC and 256.82 USDC; swaps on 2026-11-17 and after; two LP holders without code. LOW -> INFORMATIONAL
    PQ-19, liveness, candidate (unverified). Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team 9mm rests on `name`: 9mm LPs"
  claims: "fc72277dcc3efa857da3cc9431c2ee5edea44a9bb650c26c304f25c8b5a998e7"
related: []
---

## What happens

This 9mm LPs pair of WBTC and USDC lets LP holders approve by ECDSA permit or approve. It holds 0.00397607 WBTC and 256.82 USDC; two accounts hold all LP but the locked minimum. It was swapped on 2026-11-17. A holder whose account takes real code loses permit; approve and EIP-7702 delegations work.

## Evidence

- [permit](https://etherscan.io/address/0xc3712ad5e75015396cd52712752c0c28e0547b90#code) reverts with NineMM: INVALID_SIGNATURE unless the ECDSA signer is the owner named; the code has no ERC-1271 selector.
- [Swap](https://etherscan.io/tx/0x5c8440f8d2edb821abb2bf0d4f31209a79aafa1952c5c2bed6c69b08cc12c802) on 2026-11-17, the pair's last reserve change before the block; they changed again by block 26,538,999.

## Reviewer notes

### Mechanism

Unverified code (decompiled reading, confirmed by calls): permit (selector 0xd505accf) checks the deadline (NineMM: EXPIRED), builds the EIP-712 digest, recovers the signer with ecrecover (no fixed gas amount) and reverts with NineMM: INVALID_SIGNATURE unless it is non-zero and equals the owner named; approve (0x095ea7b3) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the code, so a holder's account is never asked. Under EIP-8151 an account with real code no longer recovers; an EIP-7702 delegation still does. State: the pair of factory 0xd5dd6e883779e63d8bc6a9319b5ea8bf4bcdc0e3 was created at block 22,901,400 (2025-07-12). Bisecting totalSupply over its history found 24 windows with supply changes; their Transfer logs name 15 minters, and the LP balances at the block of all addresses in them sum exactly to the supply of 10,016,527 units: 1,000 at the zero address, 7,492,018 at 0x382d6458513a275a7b8ac1160c68f18406bb50b0 (no code, nonce 108) and 2,523,509 at 0x14c38a04027473fb50ae4fb74cbf8829b515acf9 (no code, nonce 211); both still hold them at block 26,538,999. The pair holds 397,607 satoshi of WBTC and 256,823,871 base units of USDC, equal to its reserves. The dossier counts 270 transactions in the 90-day window; the last reserve change before the block is a swap at block 26,437,930.

### Checks

- Header facts: this address alone, at block 26,438,999; 49 addresses run this code.
- Ruled out: an unused or retired pair: it was swapped the day before the block and again after it, and two accounts without code hold its LP beyond the 1,000-unit minimum.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code; permit reverts with NineMM: INVALID_SIGNATURE when the recovery does not match.
- Ruled out: a break with nobody migrating: the dossier lists no replay of this family, and the recovery is not given a fixed gas amount in the decompiled reading.
- Ruled out: other copies: the family's 49 addresses include the richest, 0x09be75cc548bb85c97844853732941b90538a667 (a 9mm LPs USDC/USDT pair of the same factory, study value about $902); Uniswap V2-fork pairs get no copy rows, and this card speaks for this address only.
- Ruled out: a conflict with filed pair cards: they rate the same permit-beside-approve code an INFORMATIONAL notice; this card agrees.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
