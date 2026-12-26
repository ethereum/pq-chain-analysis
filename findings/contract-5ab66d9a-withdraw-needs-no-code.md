---
id: contract-5ab66d9a-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their PEPEKING back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5ab66d9ad0d4bac517901dac7c33471d99a14a2e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5ab66d9ad0d4bac517901dac7c33471d99a14a2e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x237ffcd3babb5273e111c8f59f6d75fdaf82f7d6"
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
- id: gate
  selector: '0x5ab66d9ad0d4bac517901dac7c33471d99a14a2e'
  fn: withdraw(uint256)
  says: the code has withdraw(uint256), the exit
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  bytecode: '0x5ab66d9ad0d4bac517901dac7c33471d99a14a2e'
  has: 333b15
  says: the code reads the size of an account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  selector: '0x5ab66d9ad0d4bac517901dac7c33471d99a14a2e'
  fn: withdraw(uint256)
  says: the code has withdraw
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  selector: '0x5ab66d9ad0d4bac517901dac7c33471d99a14a2e'
  fn: emergencyWithdraw(uint256)
  says: the code has emergencyWithdraw
  for:
  - what
  - evidence-1
- id: getter
  selector: '0x5ab66d9ad0d4bac517901dac7c33471d99a14a2e'
  fn: balanceOf(address)
  says: the code records a stake per account
  for:
  - what
  - notes
- id: plain
  call: '0x5ab66d9ad0d4bac517901dac7c33471d99a14a2e'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000024837880b89633a00000'
  from: '0x237ffcd3babb5273e111c8f59f6d75fdaf82f7d6'
  is: 0x
  says: an account without code can call withdraw for 172,430.4 PEPEKING
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x5ab66d9ad0d4bac517901dac7c33471d99a14a2e'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000024837880b89633a00000'
  from: '0x237ffcd3babb5273e111c8f59f6d75fdaf82f7d6'
  override:
    '0x237ffcd3babb5273e111c8f59f6d75fdaf82f7d6':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x70585a7dad1afd8ab66dbd894b7e1ff9cca39cfd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5ab66d9ad0d4bac517901dac7c33471d99a14a2e'
  is: 3693805750478650040000522173445
  says: the contract holds 3.694 trillion PEPEKING
  for:
  - whose
  - notes
  - evidence-2
- id: holder-1
  code: '0x237ffcd3babb5273e111c8f59f6d75fdaf82f7d6'
  is: empty
  says: one of the two stakers has no code
  for:
  - notes
- id: holder-2
  code: '0xde079ea51b5256a713b0c79eff88a411e1f47a27'
  is: empty
  says: one of the two stakers has no code
  for:
  - notes
- id: owner-rescue
  call: '0x5ab66d9ad0d4bac517901dac7c33471d99a14a2e'
  data: '0x1e10eeaf00000000000000000000000070585a7dad1afd8ab66dbd894b7e1ff9cca39cfd0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x237ffcd3babb5273e111c8f59f6d75fdaf82f7d6'
  is: 0x
  says: the owner can move tokens out with removeTokens
  for:
  - notes
- id: owner-only
  call: '0x5ab66d9ad0d4bac517901dac7c33471d99a14a2e'
  data: '0x1e10eeaf00000000000000000000000070585a7dad1afd8ab66dbd894b7e1ff9cca39cfd0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: removeTokens is the owner's alone
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f53-6a3b-72e4-8114-b9406c0a56f0, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and emergencyWithdraw, the 3.694 trillion PEPEKING held and the two holders' code re-run at the block; the owner's removeTokens can move tokens out."
  claims: "a55c71dd005640b8bdd3ca796e6c39ec1940cfa71d8d6791e39fd52c7cc9cb74"
related: []
---

## What happens

This PEPEKING staking pool keeps the PEPEKING that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its PEPEKING back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x5ab66d9ad0d4bac517901dac7c33471d99a14a2e#code) refuse any caller that has code. The decompiled code shows no other call that returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x5ab66d9ad0d4bac517901dac7c33471d99a14a2e#code) holds 3.694 trillion PEPEKING. 0x237ffcd3 can take out 172,430.4 PEPEKING today, but not once its account has code.

## Reviewer notes

### Mechanism

The source is not verified. withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can move tokens out with removeTokens, so it could repay a refused user by hand; nothing obliges it to.

At the block, 2 accounts have a stake, 172,431.4 PEPEKING in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as read-only calls at the block: 0x237ffcd3, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; none has code at 26,699,774.
