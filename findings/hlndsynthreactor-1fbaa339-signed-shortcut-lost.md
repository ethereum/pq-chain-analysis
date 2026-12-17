---
id: hlndsynthreactor-1fbaa339-signed-shortcut-lost
format: 2
title: Reactor users lose signed approvals when moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating users lose permit under EIP-8151 but can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fbaa3396c9a8bb322e8c88ed8bf38d3229a9e2d'
  name: HLNDSynthReactor
  code: verified
  code_url: https://etherscan.io/address/0x1fbaa3396c9a8bb322e8c88ed8bf38d3229a9e2d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa063ebd13fdd2dacc70ad36ec1603a52e9a03745'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to prepare direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0x1fbaa3396c9a8bb322e8c88ed8bf38d3229a9e2d'
  file: contracts/HLNDSynthReactor.sol
  lines:
  - 145
  - 165
  has: require(recovered != address(0) && recovered == owner
  says: permit verifies a deadline-bound, nonce-bound owner signature with ecrecover, then sets the allowance without
    a contract-signature fallback
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1fbaa3396c9a8bb322e8c88ed8bf38d3229a9e2d'
  file: contracts/HLNDSynthReactor.sol
  lines:
  - 132
  - 135
  has: _approve(msg.sender, spender, amount);
  says: approve directly sets the caller's allowance without signature or pause modifiers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: write
  source: '0x1fbaa3396c9a8bb322e8c88ed8bf38d3229a9e2d'
  file: contracts/HLNDSynthReactor.sol
  lines:
  - 298
  - 301
  has: _allowances[owner][spender] = amount;
  says: both entry points use the same unrestricted internal allowance write
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: pause-state
  call: '0x1fbaa3396c9a8bb322e8c88ed8bf38d3229a9e2d'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the pinned block
  for:
  - notes
- id: direct-read
  call: '0x1fbaa3396c9a8bb322e8c88ed8bf38d3229a9e2d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: a read-only direct approval succeeds at the pinned block
  for:
  - action
  - evidence-2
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
- who: r-1fbaa339, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: HLNDSynthReactor permit recovers the holder beside direct approve through the same local allowance
    writer. No pause, supply or external-contract guard applies to allowance creation. PQ-19 INFORMATIONAL concerns
    migrating users, who should prepare direct approvals. No corrections; no fork replay is claimed.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified permit requires holder recovery and shares its local allowance writer with direct approve; pinned direct approval succeeds and pause does not gate either route."
  claims: "72ff42b56d649d3843384429e2bc01c230894900e5d1e8b1f8b740954a6c9e42"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified permit requires holder recovery and shares its local allowance writer with direct approve; pinned direct approval succeeds and pause does not gate either route."
  claims: "72ff42b56d649d3843384429e2bc01c230894900e5d1e8b1f8b740954a6c9e42"
related: []
---

## What happens

HLNDSynthReactor sets allowances through ECDSA permits or direct approve calls. Under EIP-8151, users moving to real code lose permit but retain direct approvals; EIP-7702 delegations remain compatible.

## Evidence

- [permit](https://etherscan.io/address/0x1fbaa3396c9a8bb322e8c88ed8bf38d3229a9e2d#code) requires recovery of the owner's address before setting an allowance.
- [approve](https://etherscan.io/address/0x1fbaa3396c9a8bb322e8c88ed8bf38d3229a9e2d#code) sets the caller's allowance without a signature or pause check.

## Reviewer notes

### Mechanism

permit checks the deadline, hashes the owner, spender, value, current nonce and deadline with the immutable domain separator, increments the nonce, and requires ecrecover to return the nonzero owner argument. It then writes the allowance through _approve. Under EIP-8151, real code at the owner causes this signature check to fail. approve uses msg.sender and the same _approve without signature verification. Neither allowance entry point has a pause, balance, role or supply gate. The contract is not paused at the pinned block, and a read-only direct approval succeeds there.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 fallback: permit contains no contract-signature branch or external verifier.
- Ruled out: Stored signer rotation: the compared owner is supplied by the caller, not a stored operator key.
- Ruled out: Permanent path closure: permit has a per-call deadline and nonce, not a global window or pause gate; approve has neither.
- Ruled out: Later reliance: this path sets a revocable allowance in the same call that checks the permit, rather than settling a previously delivered service.
- Ruled out: No fixed recovery gas budget is specified in this Solidity permit path; the dossier provides no failing replay to support a separate sender-gas finding.
- Ruled out: No claim is made about all assets held, their ownership, or activity from the dossier's priced holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
