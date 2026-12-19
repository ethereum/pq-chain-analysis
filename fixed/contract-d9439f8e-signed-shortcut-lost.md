---
id: contract-d9439f8e-signed-shortcut-lost
format: 2
title: JustMoney pair's fee recipient, its only signing LP holder, would lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  code: decompiled
  code_url: code/0x571903095b4ceafd0993f55004c2d9a25ed3a25f95274e3e47530c7938cce28c.sol
  copies: 15
  family: f2addb4300ffaf81da7cc889bb12bd48
  upgradeable: 'no'
value:
  usd: 3236
  whose: operator
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Have the fee recipient approve or transfer its LP by a direct call, not permit, if its account takes real
  code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  has: 90855afa1580156116f4573d6000803e3d6000fd
  says: permit's recovery is a STATICCALL given all gas but 1/64; a failed call reverts
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  has: 6001600160a01b0381161580159061172a5750886001600160a01b0316816001600160a01b0316145b61177b57
  says: permit goes on only if the recovered address is not zero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'Factory: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with Factory: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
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
  bytecode: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  fn: name()(string)
  args: []
  is: JustMoney LP Shares
  says: the LP token's name is JustMoney LP Shares
  for:
  - what
- id: symbol
  call: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  fn: symbol()(string)
  args: []
  is: JMS
  says: the LP token's symbol is JMS
  for:
  - notes
- id: token0
  call: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  fn: token0()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 of the pair is WETH
  for:
  - what
- id: token1
  call: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  fn: token1()(address)
  args: []
  is: '0xe26cc5bea1e87c8e6c1cf3fbd23ebc71abf0f187'
  says: token1 of the pair is 0xe26cc5bea1e87c8e6c1cf3fbd23ebc71abf0f187
  for:
  - what
- id: ecod
  call: '0xe26cc5bea1e87c8e6c1cf3fbd23ebc71abf0f187'
  fn: symbol()(string)
  args: []
  is: ECOD
  says: token1's symbol is ECOD
  for:
  - what
- id: factory-pair
  call: '0xd36aba9ec96523b0a89886c76065852adfe2eb39'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xe26cc5bea1e87c8e6c1cf3fbd23ebc71abf0f187'
  is: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  says: the factory lists this address as its WETH/ECOD pair
  for:
  - notes
- id: pairs
  call: '0xd36aba9ec96523b0a89886c76065852adfe2eb39'
  fn: allPairsLength()(uint256)
  args: []
  is: '15'
  says: the factory has created 15 pairs
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  is: '1793306369190777271'
  says: the pair holds 1.7933 WETH
  for:
  - what
- id: reserves
  call: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '1793306369190777271'
  - '3421020889876304065956168074'
  - '1794292499'
  says: the reserves last changed at timestamp 1794292499 (2026-11-10)
  for:
  - what
- id: zero-holds
  call: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only 1,000 LP units sit at the zero address
  for:
  - notes
- id: feeto
  call: '0xd36aba9ec96523b0a89886c76065852adfe2eb39'
  fn: feeTo()(address)
  args: []
  is: '0x0a48d21f2cb0bed86edc1b78e32545a35c193bb2'
  says: the factory's fee recipient is 0x0a48d21f2cb0bed86edc1b78e32545a35c193bb2
  for:
  - notes
- id: self-lp
  call: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  is: '0'
  says: the pair holds none of its own LP tokens
  for:
  - notes
- id: allowance
  call: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  fn: transferFrom(address,address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x3333333333333333333333333333333333333333'
  - '1'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: ds-math-sub-underflow
  says: transferFrom without an allowance reverts
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: supply
  call: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  fn: totalSupply()(uint256)
  args: []
  is: '77683054252590561610435'
  says: LP supply 77,683.054...; equals dead + fee recipient + 1,000 units at zero exactly
  for:
  - whose
- id: dead-lp
  call: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: '77547000000000000000000'
  says: 77,547 LP tokens (99.82%) sit at the dead address
  for:
  - whose
- id: burn-to-dead
  logs: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 21753022
  to: 21753022
  topics:
  - '0x0000000000000000000000007dda5a1c04d20fc2c21de664fac28ed0109583c1'
  - '0x000000000000000000000000000000000000000000000000000000000000dead'
  count: 1
  says: ECOD's owner, who received the first mint, sent 77,547 LP to the dead address
  for:
  - whose
- id: feeto-lp
  call: '0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0a48d21f2cb0bed86edc1b78e32545a35c193bb2'
  is: '136054252590561609435'
  says: the factory's fee recipient holds the remaining 136.05 LP
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d9439f8e, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: not users. 77,547 of 77,683.05 LP tokens (99.82%) sit at 0x000000000000000000000000000000000000dEaD,
    sent there by ECOD''s owner 0x7dda...83c1 in block 21,753,022, and the only other holders are the factory''s
    fee recipient 0x0a48d21f2cb0bed86edc1b78e32545a35c193bb2 (136.05 LP) and the zero address (1,000 units). Fix:
    whose = operator; the value line should say the pool''s liquidity is 99.82% burned and the 0.18% anyone can
    withdraw is the fee recipient''s.; title and action: ''JustMoney LP ho (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified JustMoney LP pair WETH/ECOD (15 addresses): permit requires a nonzero recovery equal
    to the named owner (no ERC-1271) beside approve; 1.7933 WETH; reserves changed 2026-11-10. 99.82% of LP burned
    at the dead address by ECOD''s owner; the factory fee recipient (no code) is the only signing holder (operator).
    LOW -> INFORMATIONAL PQ-19, liveness, candidate (unverified). Refuter objected to whose and the holders wording;
    the reader applied the fixes with the refuter''s checks and resubmitted ACCEPTED.'
related: []
---

## What happens

This JustMoney LP pair (WETH/ECOD, 1.7933 WETH) accepts a permit only on an ECDSA signature recovering to the owner it names. 99.82% of the LP sits at the dead address; the fee recipient, the only holder that can sign, keeps approve if it takes real code. Its reserves last changed on 2026-11-10.

## Evidence

- [Runtime code](https://etherscan.io/address/0xd9439f8ef8ec20f3aec8f6203e91d572673bcfd8#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-fork pair code (name JustMoney LP Shares, symbol JMS; token0 WETH, token1 EcoDoge (ECOD) 0xe26cc5bea1e87c8e6c1cf3fbd23ebc71abf0f187; factory 0xd36aba9ec96523b0a89886c76065852adfe2eb39, which lists it as its WETH/ECOD pair among 15 pairs), read from the runtime code with the decompiler as a lead. permit (0xd505accf) checks the deadline ('Factory: EXPIRED'), increments nonces[owner], builds the EIP-712 digest and recovers it with a STATICCALL to the precompile given all gas but 1/64 (a failed call reverts); it requires recovered != 0 and recovered == owner, else 'Factory: INVALID_SIGNATURE', then sets the allowance. approve (0x095ea7b3) sets the caller's own allowance with no signature. No ERC-1271 path. The pair's code has no owner or upgrade path. It holds 1.793306369190777271 WETH, equal to its WETH reserve; its LP supply is 77,683.054252590561610435 tokens, of which 1,000 base units sit at the zero address, about 136.05 at the factory's fee recipient 0x0a48d21f2cb0bed86edc1b78e32545a35c193bb2 and none at the pair, so the rest sits with other holders. A holder whose account takes real code (an EIP-7702 delegation still recovers) gets nothing back from ecrecover, so its permits revert; it can still approve, transfer or burn by direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: An unused address: it holds 1.7933 WETH, its LP supply sits mostly with holders other than the zero address, the fee recipient and the pair, and its reserves changed on 2026-11-10.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery gets all gas but 1/64, not a fixed amount; the dossier lists no replay.
- Ruled out: Copies: 15 addresses run this code and the factory has created 15 pairs; this pair is the family's richest in the study's data; pairs of Uniswap V2 forks get no copy rows.
- Ruled out: transferFrom without allowance, as the decompiler suggests: a transferFrom of the zero address's LP by another caller reverts ds-math-sub-underflow, so the allowance is enforced.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: Verified source: none; the tool found none for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
