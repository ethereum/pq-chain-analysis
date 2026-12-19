---
id: zstable-414fb941-signed-shortcut-lost
format: 2
title: Zeus Dollar permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; a direct approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x414fb9410444f8d392174d6f587d0e0115bd5ab5'
  name: ZStable
  code: verified
  code_url: https://etherscan.io/address/0x414fb9410444f8d392174d6f587d0e0115bd5ab5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not a permit, once their accounts take real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x414fb9410444f8d392174d6f587d0e0115bd5ab5'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit accepts only an ECDSA signature whose recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x414fb9410444f8d392174d6f587d0e0115bd5ab5'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 116
  - 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit is public and checks only the deadline before the signature
  for:
  - what
- id: no-pause
  selector: '0x414fb9410444f8d392174d6f587d0e0115bd5ab5'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-owner
  selector: '0x414fb9410444f8d392174d6f587d0e0115bd5ab5'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: approve
  source: '0x414fb9410444f8d392174d6f587d0e0115bd5ab5'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x414fb9410444f8d392174d6f587d0e0115bd5ab5'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 76
  - 77
  has: balanceOf[msg.sender] -= amount;
  says: balances belong to holders, who move them themselves
  for:
  - whose
- id: supply
  call: '0x414fb9410444f8d392174d6f587d0e0115bd5ab5'
  fn: totalSupply()(uint256)
  is: '2113503046'
  says: 2,113,503,046 units (6 decimals) are in circulation
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-414fb941, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ZStable (Zeus Dollar) solmate permit is ECDSA-only, direct approve
    open; the refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "4b51fe046292a8f8c9152dbb5304ee2c36be441a36c37e2a4555e889c00c55a0"
related: []
---

## What happens

The Zeus Dollar token lets a holder approve a spender with an ECDSA-signed permit, which is open: it has no pause or owner switch. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and a direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x414fb9410444f8d392174d6f587d0e0115bd5ab5#code) recovers the signer with ecrecover and requires it to equal the owner; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x414fb9410444f8d392174d6f587d0e0115bd5ab5#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

ZStable is a solmate ERC20 (6 decimals) whose only extra functions are mint and burn for an immutable vault 0xb543b5cebabee413e4e298a62f45a4c699421002. permit (solmate ERC20.sol, lines 116-160) checks the deadline, recovers the signer of the EIP-712 Permit message with ecrecover, requires it to be nonzero and equal to owner, and sets allowance[owner][spender]. There is no ERC-1271 branch, so under EIP-8151 an owner whose account has real code cannot permit. approve (lines 68-73) sets allowance[msg.sender][spender] with no signature, so the same act stays open by a direct call. The contract has no owner, pause or proxy; totalSupply at the block is 2,113,503,046 units (2,113.50 USDZEUS).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit has none (lines 116-160).
- Ruled out: a pause or owner that could close permit: the code has no pause() or owner() selector, and permit checks only the deadline and the signer.
- Ruled out: an upgrade path: no proxy slots, no DELEGATECALL, no upgrade selector (scaffold facts).
- Ruled out: a rated issue: nothing here fails under EIP-8151 with nobody migrating; ecrecover gets all remaining gas from the Solidity builtin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
