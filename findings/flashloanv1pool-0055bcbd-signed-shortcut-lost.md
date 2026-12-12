---
id: flashloanv1pool-0055bcbd-signed-shortcut-lost
format: 2
title: Pool share permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0055bcbd1eec6ba8a796874894aa61486e5be6c1'
  name: FlashLoanV1Pool
  code: verified
  code_url: https://etherscan.io/address/0x0055bcbd1eec6ba8a796874894aa61486e5be6c1#code
  copies: 17
  family: 28839288e6eca60cecd93127d2c828c9
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x0055bcbd1eec6ba8a796874894aa61486e5be6c1'
  file: /Users/xiahonglin/Dev/flashloan-v1-core/contracts/FlashLoanV1ERC20.sol
  lines:
  - 90
  - 91
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''FlashLoanV1: INVALID_SIGNATURE'');'
  says: permit recovers the signer with ecrecover and requires it to be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0055bcbd1eec6ba8a796874894aa61486e5be6c1'
  file: /Users/xiahonglin/Dev/flashloan-v1-core/contracts/FlashLoanV1ERC20.sol
  lines:
  - 63
  - 66
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-to
  source: '0x0055bcbd1eec6ba8a796874894aa61486e5be6c1'
  file: /Users/xiahonglin/Dev/flashloan-v1-core/contracts/FlashLoanV1Pool.sol
  line: 97
  has: _mint(to, liquidity);
  says: shares are minted to the depositor, so what the pool holds backs its depositors' shares
  for:
  - whose
- id: pool-token
  call: '0x0055bcbd1eec6ba8a796874894aa61486e5be6c1'
  fn: token()(address)
  is: '0x09Ccd2DA5dCDd0510268d4979e792381337138b8'
  says: the pool lends the token at 0x09cc...38b8
  for:
  - what
- id: pool-token-symbol
  call: '0x09ccd2da5dcdd0510268d4979e792381337138b8'
  fn: symbol()(string)
  is: NBOT
  says: that token's symbol is NBOT
  for:
  - what
- id: supply
  call: '0x0055bcbd1eec6ba8a796874894aa61486e5be6c1'
  fn: totalSupply()(uint256)
  is: '1000'
  says: 1,000 share units exist
  for:
  - what
- id: zero-balance
  call: '0x0055bcbd1eec6ba8a796874894aa61486e5be6c1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: all of them sit at the zero address, where the first mint locks them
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
- who: r-0055bcbd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Deer FlashLoan V1 pool share token: permit recovers the owner with ecrecover, with no ERC-1271
    path; approve by a direct call stays open. Dormant (only the 1,000 locked shares exist, at the zero address)
    but anyone can deposit through mint. A migration notice (PQ-19, INFORMATIONAL, was LOW); no team named, since
    no check shows one. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; the card's claims, pattern and INFORMATIONAL rating fit the rules, and the signed path's state at the block is stated."
  claims: "d2b5ce033382b5d05f8dcdbe4a7c725f41200fcc121d8bb4dfb9eb7d72179d88"
related: []
---

## What happens

This flash loan pool for NBOT issues shares that holders can approve by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Today its only shares are the 1,000 units locked at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x0055bcbd1eec6ba8a796874894aa61486e5be6c1#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (FlashLoanV1ERC20, lines 81-93) builds the EIP-712 digest, recovers it with ecrecover and requires the recovered address to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so the require fails. approve (lines 63-66) sets the same allowance for msg.sender without a signature, so the act stays open by a direct call. There is no ERC-1271 branch. mint (FlashLoanV1Pool, lines 83-102) is open to anyone and mints shares to the depositor; the first mint locks 1,000 units at the zero address. At the block totalSupply is 1,000 and the zero address holds 1,000, so no holder can use permit until someone deposits; a deposit reopens it.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 81-93).
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas, and no party holds a signature that the pool checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: mint is permissionless, so a new deposit gives someone shares that permit can approve again.
- Ruled out: an upgrade or admin path: the scaffold read no proxy slots and no owner; the factory only sets token once via initialize.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
