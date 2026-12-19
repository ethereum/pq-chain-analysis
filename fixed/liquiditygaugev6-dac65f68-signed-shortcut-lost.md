---
id: liquiditygaugev6-dac65f68-signed-shortcut-lost
format: 2
title: Curve ethenium gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; the direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdac65f689a207a197e1f1556be72555662779371'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xdac65f689a207a197e1f1556be72555662779371#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve from their own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xdac65f689a207a197e1f1556be72555662779371'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit
  for:
  - what
- id: recover
  source: '0xdac65f689a207a197e1f1556be72555662779371'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signature with ecrecover and requires it to equal the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0xdac65f689a207a197e1f1556be72555662779371'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - what
- id: approve-body
  source: '0xdac65f689a207a197e1f1556be72555662779371'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-code
  call: '0xdac65f689a207a197e1f1556be72555662779371'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1000
  from: '0xc0ffee0000000000000000000000000000000001'
  override:
    '0xc0ffee0000000000000000000000000000000001':
      code: '0x600160015500'
  is: true
  says: 'a simulation with real code placed at the caller: approve sets its allowance with no signature'
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0xdac65f689a207a197e1f1556be72555662779371'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdac65f689a207a197e1f1556be72555662779371'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0xdac65f689a207a197e1f1556be72555662779371'
  fn: symbol()(string)
  is: ethenium-gauge
  says: the gauge's token is the ethenium gauge deposit
  for:
  - what
- id: supply
  call: '0xdac65f689a207a197e1f1556be72555662779371'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - evidence-2
  - what
- id: lpheld
  call: '0x320e9f0b4040df33b36ed8235865ae7e154bcc25'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdac65f689a207a197e1f1556be72555662779371'
  is: 0
  says: the gauge holds none of its pool token
  for:
  - evidence-2
  - what
- id: rewards
  call: '0xdac65f689a207a197e1f1556be72555662779371'
  fn: reward_count()(uint256)
  is: 0
  says: no reward tokens are configured
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdac65f689a207a197e1f1556be72555662779371'
  is: 0
  says: the gauge holds no ETH
  for:
  - evidence-2
- id: alive
  call: '0xdac65f689a207a197e1f1556be72555662779371'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - notes
- id: team
  source: '0xdac65f689a207a197e1f1556be72555662779371'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dac65f68, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve LiquidityGaugeV6 (Curve.fi ethenium Gauge Deposit): a depositor
    approves a spender by an owner-signed EIP-2612 permit or a direct approve call, and permit accepts only a signature
    ECDSA recovers to the named owner, with no ERC-1271 path (the docstring claims smart-wallet support but neither
    isValidSignature selector is in the 10,725 bytes) and all remaining gas forwarded to the precompile. INFORMATIONAL
    PQ-19 migration notice: nothing breaks unless a holder''s own account takes real code, approve keeps working,
    and an EIP-7702 delegation recovers permit (fix: approve directly or keep the delegation); the gauge is not
    killed but holds no deposits at the block, so the notice is for future holders. No corrections: author and refuter
    agree, and the card carries the ruling''s attempts as checks — the refuter executed the central claim both ways
    (a fresh key''s valid permit returns true; the same signature with real code at the holder reverts), and re-read
    the empty state and the absent selectors.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit exists (selector 0xd505accf) and its only signature check is assert ecrecover(digest, _v, _r, _s) == _owner (line 573) with the zero-owner and deadline guards caller-chosen; approve exists (0x095ea7b3), sets the caller's allowance with no signature (line 527), and a simulation with real code placed at the caller passed; neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the 10,725 runtime bytes; the gauge is not killed and empty at block 26,438,999 (totalSupply 0, pool-token balance 0, reward_count 0, 0 ETH), its symbol reading ethenium-gauge; Curve.Fi is named in the verified source. PQ-19 fits (a signed permit lost for an account with real code beside a direct approve), and migration-notice always rates INFORMATIONAL because nothing breaks unless a holder moves its own account to code. No other card is filed for this contract."
  claims: "1754e59d8d5dc03aff47b176973c88acca0ecedf53c2e7f5880a41265bd49c6c"
related: []
---

## What happens

This Curve gauge for the ethenium pool lets a holder approve a spender by permit signature or a direct approve call. A holder whose account takes real code loses permit; approve still works; an EIP-7702 delegation keeps permit working. At this block its total supply is zero: nobody has deposited.

## Evidence

- [permit](https://etherscan.io/address/0xdac65f689a207a197e1f1556be72555662779371#code) requires the ECDSA signer to equal the owner; its code never asks the holder's account, and approve sets the caller's allowance directly.
- The [gauge](https://etherscan.io/address/0xdac65f689a207a197e1f1556be72555662779371) is empty at the block: total supply zero, none of its pool token held, no reward tokens configured, no ETH.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest from the stored domain separator and asserts ecrecover(digest, _v, _r, _s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and bumps the owner's nonce. Its only guards are the owner not being zero (line 558) and the deadline (line 559), both caller-chosen; the killed flag, false at the block, does not touch permit. Under EIP-8151 ecrecover returns no address for an owner whose account holds real code, so the assert fails and permit stops for that holder; an account holding an EIP-7702 delegation still recovers. approve (lines 514-530) sets allowance[msg.sender][_spender] (line 527) with no signature, so the same act stays open by a direct call; a simulation with real code placed at the caller passed. The docstring (line 547) claims ERC-1271 wallet support, but no code path asks the holder's account: neither isValidSignature selector appears in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the runtime code, permit's source has no such branch, and the only mentions of ERC-1271 are the docstring (line 547) and the unused interface (lines 27-28).
- Ruled out: another signed function: ecrecover appears once in the verified source, in permit (line 573); increaseAllowance and decreaseAllowance act for the caller with no signature.
- Ruled out: an unused or retired copy: the gauge was constructed (its symbol, name and pool token are read at the block), its code holds no delegatecall and nothing on record makes it an implementation, and the study's 90-day read holds one call to this address.
- Ruled out: a rechecked signature (the rated pattern beside this notice): permit checks the signature and sets the allowance in the same call, and no other party holds the signature first.
- Ruled out: a gas amount fixed in the code: the recovery is Vyper's ecrecover builtin with no gas constant beside it, and the dossier lists no replay for this address, so no real transaction of it is on record to fail at a sender's limit.
- Ruled out: a guard that closes the path: permit's only checks are the owner not being zero, the deadline and the signature match (lines 558-573), and is_killed is false at the block and does not gate permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
