---
id: liquiditygaugev6-621ef982-signed-shortcut-lost
format: 2
title: Curve gauge permit stops working for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Lost only by moving the holder's account to real code; approve still works and a 7702 delegation
  keeps permit working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x621ef98282ac42d2bf4c20fc73912a16599e12fb'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x621ef98282ac42d2bf4c20fc73912a16599e12fb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 95
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use the direct approve call after moving your account to real code; the signed permit path stops working
  there.
evidence_level: source
checks:
- id: permit-recover
  source: '0x621ef98282ac42d2bf4c20fc73912a16599e12fb'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signature with ecrecover and requires it to equal the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner-arg
  source: '0x621ef98282ac42d2bf4c20fc73912a16599e12fb'
  file: LiquidityGaugeV6.vy
  lines:
  - 534
  - 536
  has: '_owner: address,'
  says: the owner whose signature permit requires is the address named in the call
  for:
  - evidence-1
- id: no-erc1271
  bytecode: '0x621ef98282ac42d2bf4c20fc73912a16599e12fb'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector appears nowhere in the runtime code
  for:
  - evidence-3
  - what
- id: no-erc1271-legacy
  bytecode: '0x621ef98282ac42d2bf4c20fc73912a16599e12fb'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector also appears nowhere in the runtime code
  for:
  - evidence-3
- id: erc1271-comment
  source: '0x621ef98282ac42d2bf4c20fc73912a16599e12fb'
  file: LiquidityGaugeV6.vy
  line: 547
  has: Supports smart contract wallets which implement ERC1271
  says: the comment above permit claims contract-wallet support through ERC-1271
  for:
  - evidence-3
- id: approve-direct
  source: '0x621ef98282ac42d2bf4c20fc73912a16599e12fb'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply-zero
  call: '0x621ef98282ac42d2bf4c20fc73912a16599e12fb'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge's total supply is zero, so no account holds its tokens
  for:
  - what
- id: not-killed
  call: '0x621ef98282ac42d2bf4c20fc73912a16599e12fb'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed
  for:
  - what
- id: deposit-fn
  source: '0x621ef98282ac42d2bf4c20fc73912a16599e12fb'
  file: LiquidityGaugeV6.vy
  line: 407
  has: 'def deposit(_value: uint256, _addr: address = msg.sender'
  says: deposit mints gauge tokens to a caller who sends the pool's LP tokens
  for:
  - what
- id: crv-held
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x621ef98282ac42d2bf4c20fc73912a16599e12fb'
  is: 463719459786634031957
  says: the CRV the gauge holds, about 464 tokens
  for:
  - notes
- id: reward-registered
  call: '0x621ef98282ac42d2bf4c20fc73912a16599e12fb'
  fn: reward_tokens(uint256)(address)
  args:
  - 0
  is: '0xD533a949740bb3306d119CC777fa900bA034cd52'
  says: CRV is the gauge's registered reward token
  for:
  - whose
- id: claim-pays
  source: '0x621ef98282ac42d2bf4c20fc73912a16599e12fb'
  file: LiquidityGaugeV6.vy
  line: 343
  has: assert ERC20(token).transfer(receiver, total_claimable, default_return_value=True)
  says: on claim the gauge pays a staker their share of the reward token it holds
  for:
  - whose
- id: lp-token
  call: '0x621ef98282ac42d2bf4c20fc73912a16599e12fb'
  fn: lp_token()(address)
  is: '0x67701d67b60a96473BFc4873e7a484035c8609B0'
  says: the gauge's LP token is the silocrvUSD/crvUSD pool token
  for:
  - notes
- id: pool-name
  call: '0x67701d67b60a96473bfc4873e7a484035c8609b0'
  fn: name()(string)
  is: silocrvUSD/crvUSD
  says: the LP token's name is silocrvUSD/crvUSD
  for:
  - notes
- id: team
  source: '0x621ef98282ac42d2bf4c20fc73912a16599e12fb'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as the author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-621ef982, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Curve factory gauge (LiquidityGaugeV6, the silocrvUSD/crvUSD pool) whose permit recovers the holder''s
    ECDSA signature with ecrecover and requires it to equal the owner named in the call (line 573), with neither
    ERC-1271 selector in its 10,725-byte runtime code despite the comment above permit promising contract-wallet
    support: a holder whose account takes real code loses the gasless permit and keeps the direct approve (line
    514), so it is PQ-19 signed-shortcut-lost, INFORMATIONAL under the migration-notice rubric (nothing breaks until
    the holder itself moves its account to code, and an EIP-7702 delegation still recovers). At the block the gauge
    is live (is_killed false) with total supply zero, so no one holds its tokens today and a deposit reopens the
    signed path; it holds about 464 CRV of registered reward money, paid to stakers by share, so whose is users.
    The refuter agreed cold with no objections - all 13 attempts made (6 tried-holds with re-run checks, 7 does-not-apply),
    state re-read at the block matching the card (totalSupply 0, is_killed false) - and no correction to the draft
    was needed.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Vyper source settles it: permit's ecrecover must equal the owner argument (line 573), approve is the direct path, both ERC-1271 selectors absent; supply zero, gauge not killed."
  claims: "a7d512046d18edbb209323650b1a91e0666b59220456de04a4db4936d4f9fa8b"
related: []
---

## What happens

A holder can approve a spender by signature (permit) or by a direct call. permit only recovers an ECDSA signature, with no ERC-1271 fallback. A holder whose account takes real code loses permit and keeps approve. No one holds gauge tokens at this block; the live gauge still takes deposits.

## Evidence

- [permit](https://etherscan.io/address/0x621ef98282ac42d2bf4c20fc73912a16599e12fb#code) recovers the owner's signature with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x621ef98282ac42d2bf4c20fc73912a16599e12fb#code) sets the caller's allowance without any signature, so the same act stays open without one.
- [The code](https://etherscan.io/address/0x621ef98282ac42d2bf4c20fc73912a16599e12fb#code) comments that it supports contract wallets through ERC-1271, but never asks one: the interface selector is absent from the bytecode.

## Reviewer notes

### Mechanism

permit (lines 534-582) takes the owner as an argument, builds the EIP-712 digest, recovers the signature with ecrecover and requires the recovered address to equal that owner (line 573), then sets the owner's allowance and bumps the owner's nonce. The comment above permit promises support for contract wallets through ERC-1271, but nothing asks an owner's contract: the interface is declared and never used, and neither ERC-1271 selector appears in the runtime code. approve (line 514) sets msg.sender's allowance directly, so the same act stays open without a signature; an account holding an EIP-7702 delegation still recovers and keeps both paths. This gauge is a Curve factory gauge for the silocrvUSD/crvUSD pool. It holds about 464 CRV as its registered reward token, which it pays to a staker by that staker's share on claim (line 343). No account holds gauge tokens at this block and the gauge is not killed, so a deposit re-opens the signed path for a new holder; the notice is for whoever holds when their account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: permit checks only the recovered ECDSA signature, and the final and legacy ERC-1271 selectors are both absent from the runtime code.
- Ruled out: Not an unused implementation: this address is a factory-deployed gauge with its own state, initialised and called within the 90 days before the block, not code behind a proxy.
- Ruled out: The signed path is open, not closed: the gauge is not killed and deposit is open, so holders can exist; the owner permit checks is the caller's argument, not a stored key that could be unset.
- Ruled out: Nothing fails with nobody migrating: the recovery gets no fixed gas amount (the study's scan records none), approve has no signature to break, and no replay of this code is in the dossier.
- Ruled out: Not a rechecked signature: permit checks and uses the signature in the same call, so this stays a notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
