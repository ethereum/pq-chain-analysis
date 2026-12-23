---
id: tethertoken-1b1a92b4-signed-shortcut-lost
format: 2
title: Token holders moving to real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Migration to real code stops a holder's permit signatures; direct approval remains available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b1a92b4d1fa954c645bae215fbff120cbe78be8'
  name: TetherToken
  code: verified
  code_url: https://etherscan.io/address/0x1b1a92b4d1fa954c645bae215fbff120cbe78be8#code
  copies: 2
  family: 4e6aa9e45b33364819fad54d11b02501
  upgradeable: 'no'
  admin: '0x8777b042d33f6ddf6f1551c2d9d6c72f92838ea2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to switch integrations to direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0x1b1a92b4d1fa954c645bae215fbff120cbe78be8'
  file: contracts/TetherToken.sol
  lines:
  - 489
  - 506
  has: allowed[_owner][spender] = value;
  says: permit checks deadline, hashes the holder nonce, recovers the holder and writes an allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x1b1a92b4d1fa954c645bae215fbff120cbe78be8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 185
  - 205
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses ecrecover and rejects an unsuccessful recovery
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1b1a92b4d1fa954c645bae215fbff120cbe78be8'
  file: contracts/TetherToken.sol
  lines:
  - 230
  - 241
  has: allowed[msg.sender][_spender] = _value;
  says: direct approve sets the caller allowance with a clear-first guard
  for:
  - action
  - evidence-2
  - justification
  - what
- id: forward
  source: '0x1b1a92b4d1fa954c645bae215fbff120cbe78be8'
  file: contracts/TetherToken.sol
  lines:
  - 451
  - 460
  has: super.approve(_spender, _value);
  says: nondeprecated approve uses the local direct approval implementation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: state
  call: '0x1b1a92b4d1fa954c645bae215fbff120cbe78be8'
  fn: deprecated()(bool)
  is: false
  says: approval and allowance reads use local storage at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause
  call: '0x1b1a92b4d1fa954c645bae215fbff120cbe78be8'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0x1b1a92b4d1fa954c645bae215fbff120cbe78be8'
  fn: totalSupply()(uint256)
  is: 1000000000000000
  says: the token has outstanding supply at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1b1a92b4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The token permit writes the same allowance as direct approve at the pinned nondeprecated state.
    Direct approve requires clearing before a new nonzero allowance; the notice discloses that difference. PQ-19
    INFORMATIONAL depends on holder migration, so prepare direct approval integrations. Verified source describes
    a replica and no team identity is asserted. No corrections.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit and the nondeprecated approve route write the same allowance; verified guards and pinned state support the disclosed clear-first direct alternative."
  claims: "1dad007dafef631d87f36f8e00363fad89a630d5d239be8d7c4dc185bff286f2"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit and the nondeprecated approve route write the same allowance; verified guards and pinned state support the disclosed clear-first direct alternative."
  claims: "1dad007dafef631d87f36f8e00363fad89a630d5d239be8d7c4dc185bff286f2"
related: []
---

## What happens

This token sets allowances through ECDSA permit signatures. Holders moving to real code lose permit but can call approve directly, clearing an existing allowance first. EIP-7702 delegations keep working.

## Evidence

- [Permit](https://etherscan.io/address/0x1b1a92b4d1fa954c645bae215fbff120cbe78be8#code) recovers the holder and writes the allowance.
- [Approve](https://etherscan.io/address/0x1b1a92b4d1fa954c645bae215fbff120cbe78be8#code) writes the caller's allowance without a signature; changing a nonzero allowance requires clearing it.

## Reviewer notes

### Mechanism

permit (489-506) checks a caller-supplied deadline, includes the holder nonce in the typed-data digest, recovers through ECDSA and requires the holder address before storing allowed. ECDSA rejects an unsuccessful recovery; no ERC-1271 branch exists. No pause, blacklist, supply-cap or deprecation guard gates permit. Direct approve (451-460) uses StandardToken.approve (230-241) while deprecated is false, as read at the block. Its payload-size requirement and nonzero-to-nonzero guard apply; clearing then setting an allowance provides the direct alternative. paused is false and totalSupply is 1000000000000000 at the block. This is a standalone constructor-deployed token, not a proxy implementation. Source describes a replica, not evidence of project affiliation.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: permit calls ECDSA.recover without a contract-signature alternative.
- Ruled out: Closed path: permit has only a per-message deadline and signature/nonce validation, not a global lifecycle gate.
- Ruled out: Only signed exit: approve uses msg.sender and remains available in the current nondeprecated state.
- Ruled out: Later recheck: permit consumes the authorization and sets the allowance in the same call.
- Ruled out: No fixed gas amount is supplied in the Solidity ecrecover call. No replay evidence is supplied, so no sender-gas finding is asserted.
- Ruled out: No claim is made about assets held, family activity, or project identity. The dossier's lack of activity is not proof of absence of use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
