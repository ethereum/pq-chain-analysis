---
id: contract-6eace5a5-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their WETH/BITE LP tokens back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x6eace5a593b422443fb7750268004a1fece81c6a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6eace5a593b422443fb7750268004a1fece81c6a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc6e5ac2ff810b793ead04d264f8b90dbb07f290b"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: sel-exit
  selector: '0x6eace5a593b422443fb7750268004a1fece81c6a'
  fn: withdraw(uint256)
  says: the code has withdraw
  for:
  - evidence-1
  - what
- id: sel-em
  selector: '0x6eace5a593b422443fb7750268004a1fece81c6a'
  fn: emergencyWithdraw(uint256)
  says: the code has emergencyWithdraw
  for:
  - evidence-1
  - what
- id: plain
  call: '0x6eace5a593b422443fb7750268004a1fece81c6a'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000012f939c99edab80000'
  from: '0x89eacc5aee6688f75935b2240d74742f37659f64'
  is: 0x
  says: an account without code can call withdraw for 350 WETH/BITE LP tokens
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x6eace5a593b422443fb7750268004a1fece81c6a'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000012f939c99edab80000'
  from: '0x89eacc5aee6688f75935b2240d74742f37659f64'
  override:
    '0x89eacc5aee6688f75935b2240d74742f37659f64':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: em-plain
  call: '0x6eace5a593b422443fb7750268004a1fece81c6a'
  data: '0x5312ea8e000000000000000000000000000000000000000000000012f939c99edab80000'
  from: '0x89eacc5aee6688f75935b2240d74742f37659f64'
  is: 0x
  says: that account can call emergencyWithdraw too
  for: &id002
  - what
  - evidence-1
  - notes
- id: em-coded
  call: '0x6eace5a593b422443fb7750268004a1fece81c6a'
  data: '0x5312ea8e000000000000000000000000000000000000000000000012f939c99edab80000'
  from: '0x89eacc5aee6688f75935b2240d74742f37659f64'
  override:
    '0x89eacc5aee6688f75935b2240d74742f37659f64':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id002
- id: held
  call: '0x5259d715a527702988692f4c79f62f1ee6e630cd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6eace5a593b422443fb7750268004a1fece81c6a'
  is: 608274330953332339000
  says: the contract holds 608.274 WETH/BITE LP tokens
  for:
  - whose
  - notes
  - evidence-2
- id: owner-fn
  selector: '0x6eace5a593b422443fb7750268004a1fece81c6a'
  fn: recoverERC20(address,uint256)
  says: the code has recoverERC20
  for:
  - notes
- id: exit-sel
  selector: '0x6eace5a593b422443fb7750268004a1fece81c6a'
  fn: 'exit()'
  says: 'the code has exit'
  for:
  - notes
- id: owner-only
  call: '0x6eace5a593b422443fb7750268004a1fece81c6a'
  data: '0x8980f11f0000000000000000000000005259d715a527702988692f4c79f62f1ee6e630cd0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'recoverERC20 answers only the owner'
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a058-257d-7426-8d64-497c13c8880c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: the gate refuses an account with code, exits pay only the caller, stakers and coded stakers match the block, no other return path; no duplicate card."
  claims: "305d458755644b85344ea72936d4e835b19166b8fac90050599baf6a0440670f"
related: []
---

## What happens

This staking pool keeps the WETH/BITE LP tokens that users put in and gives them back only to the user itself, in a call that refuses an account with code. A user whose account moves to code can no longer get them back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x6eace5a593b422443fb7750268004a1fece81c6a#code) refuse a caller that has code, and let the same account through without it.
- [The contract](https://etherscan.io/address/0x6eace5a593b422443fb7750268004a1fece81c6a#code) holds 608.274 WETH/BITE LP tokens. 0x89eacc5a can take out 350 WETH/BITE LP tokens today, but not once its account has code.

## Reviewer notes

### Mechanism

The deployed code answers withdraw and emergencyWithdraw from a caller without code, and refuses the same calls with "contract not allowed" once the caller has one byte of code. Both pay the caller. exit calls withdraw's path too. The code also has an owner's recoverERC20, which could let the owner repay a refused user by hand; nothing obliges it to.

At the block, 5 accounts have a stake, 608.274 WETH/BITE LP tokens in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none is verified; the functions are named from their selectors, and every claim rests on calls and bytecode checks.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 5 stakers, none with code.
- 2026-12-24: #5097: at 26,690,000, 5 accounts; none has code at 26,699,774.
