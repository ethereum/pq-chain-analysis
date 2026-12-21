---
id: curvetwocryptooptimized-84a8cd81-signed-shortcut-lost
format: 2
title: Curve USDC/MAPU LP permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an LP holder's account takes real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84a8cd81b1601698dc840221ad49cca66c048967'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x84a8cd81b1601698dc840221ad49cca66c048967#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve LP spending with approve, not permit, from any holder account that takes real code.
evidence_level: source
checks:
- id: pname
  call: '0x84a8cd81b1601698dc840221ad49cca66c048967'
  fn: name()(string)
  is: USDC/MAPU
  says: the LP token's name is USDC/MAPU
  for:
  - what
- id: ecdsa
  source: '0x84a8cd81b1601698dc840221ad49cca66c048967'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires ecrecover to return the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x84a8cd81b1601698dc840221ad49cca66c048967'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001cf7f85a329a46f210f2a1d4a9819cc7d4646b1a9aabfcc29560e40d554fc6a890274c3806e97ce067805e4c970014886f92d5a125adb5a43c0d5f85ec8dc94218'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a permit signed with ECDSA by the holder is accepted at the block
  for:
  - evidence-1
  - what
- id: permit-foreign
  call: '0x84a8cd81b1601698dc840221ad49cca66c048967'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: a permit whose signature recovers another address is refused
  for:
  - evidence-1
  - what
- id: approve-src
  source: '0x84a8cd81b1601698dc840221ad49cca66c048967'
  file: CurveTwocryptoOptimized.vy
  line: 1352
  has: 'def approve(_spender: address, _value: uint256) -> bool:'
  says: approve is the direct path
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  call: '0x84a8cd81b1601698dc840221ad49cca66c048967'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x84a8cd81b1601698dc840221ad49cca66c048967'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist at the block
  for:
  - evidence-2
  - what
- id: coin0
  call: '0x84a8cd81b1601698dc840221ad49cca66c048967'
  fn: coins(uint256)(address)
  args:
  - '0'
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the pool's first coin
  for:
  - what
- id: coin1
  call: '0x84a8cd81b1601698dc840221ad49cca66c048967'
  fn: coins(uint256)(address)
  args:
  - '1'
  is: '0xe4b8e9920b86e603d99afaa0c0d1b9c7ab0195a1'
  says: the pool's second coin
  for:
  - what
- id: bal0
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84a8cd81b1601698dc840221ad49cca66c048967'
  is: '0'
  says: the pool holds none of its first coin
  for:
  - what
- id: bal1
  call: '0xe4b8e9920b86e603d99afaa0c0d1b9c7ab0195a1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84a8cd81b1601698dc840221ad49cca66c048967'
  is: '0'
  says: the pool holds none of its second coin
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-84a8cd81, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Empty Curve twocrypto-optimized pool LP token: permit accepts only the holder''s ECDSA signature
    (no ERC-1271, all gas); approve stays open. No LP supply. LOW to INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "08a21c15ae5c17b223f5fa12cd0de80ad752cc1b17f7e032b2c8296c81430ef2"
related: []
---

## What happens

This Curve pool's LP token has a permit checked with ECDSA only: the recovered address must equal the holder. A holder whose account takes real code loses permit; approve stays open. No LP tokens exist and the pool holds no coins.

## Evidence

- [permit](https://etherscan.io/address/0x84a8cd81b1601698dc840221ad49cca66c048967#code) requires ecrecover to return the holder and has no ERC-1271 path.
- [The pool](https://etherscan.io/address/0x84a8cd81b1601698dc840221ad49cca66c048967#readContract) lets a holder call approve directly; its LP supply is zero.

## Reviewer notes

### Mechanism

permit (lines 1365-1410) requires a non-zero owner (1391) and an unexpired deadline (1392), builds the EIP-712 digest with the holder's nonce, and requires ecrecover to return the holder (1406) before setting the allowance. There is no pause flag, role check or code-size branch on this path. approve (1351-1363) sets the caller's allowance without a signature, and transfer moves the caller's own tokens. Under EIP-8151 a holder whose account has real code no longer recovers, so its permits fail; an EIP-7702 delegation still recovers. Swaps, deposits and withdrawals take no signature. At the block totalSupply is 0 and the pool's USDC and MAPU balances are 0, so no holder exists yet; anyone who adds liquidity later becomes one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 1365-1410; no isValidSignature or is_contract in the source).
- Ruled out: a closed path: a permit signed by a code-less key at the block is accepted (call returns true), and no pause or admin setting guards permit.
- Ruled out: a rated issue: permit is the only recovery, it checks a signature once at the call and is not checked again later; nothing here waits on a signature another party holds.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
