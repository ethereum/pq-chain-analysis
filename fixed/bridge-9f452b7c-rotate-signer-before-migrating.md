---
id: bridge-9f452b7c-rotate-signer-before-migrating
format: 2
title: Gala bridge authority must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the authority moves its own account to real code; it can sign a new authority set
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f452b7cc24e6e6fa690fe77cf5dd2ba3dbf1ed9'
  name: Bridge
  project: gala
  code: verified
  code_url: https://etherscan.io/address/0xc664692f38d2528710edbb74f65db6599bc7dee6#code
  proxy_of: '0xc664692f38d2528710edbb74f65db6599bc7dee6'
  copies: 1
value:
  usd: 2024119
  basis: held
activity: {}
impact: funds-locked
action: Sign a changeAuthorities message installing a new key before the authority's account moves to real code.
evidence_level: source
checks:
- id: c1
  source: '0xc664692f38d2528710edbb74f65db6599bc7dee6'
  file: contracts/Authority.sol
  line: 35
  has: (address authority, ECDSA.RecoverError error) = ECDSA.tryRecover(digest, signature.v, signature.r, signature.s);
  says: verifyMessage recovers each signer with ECDSA tryRecover.
  for:
  - evidence-1
  - what
- id: c2
  source: '0xc664692f38d2528710edbb74f65db6599bc7dee6'
  file: contracts/Authority.sol
  line: 36
  has: if (error != ECDSA.RecoverError.NoError || authority != getAuthority(signature.index)) {
  says: The recovered address must equal the indexed authority.
  for:
  - evidence-1
  - what
- id: c3
  source: '0xc664692f38d2528710edbb74f65db6599bc7dee6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls ecrecover.
  for:
  - notes
- id: q1
  source: '0xc664692f38d2528710edbb74f65db6599bc7dee6'
  file: contracts/Authority.sol
  has: return 3 * sigLength >= 2 * allKeys;
  line: 48
  says: Quorum is two thirds of the authority set.
  for:
  - what
- id: chg
  source: '0xc664692f38d2528710edbb74f65db6599bc7dee6'
  file: contracts/Governance.sol
  has: function changeAuthorities(Structs.VSM calldata message) external {
  says: changeAuthorities replaces the authority set
  line: 23
  for:
  - action
  - evidence-2
  - justification
  - what
- id: chg-ver
  source: '0xc664692f38d2528710edbb74f65db6599bc7dee6'
  file: contracts/Governance.sol
  has: verifyAndUseGovernanceMessage(message);
  says: it needs a message signed by the current authorities
  line: 24
  for:
  - action
  - evidence-2
  - justification
  - what
- id: alen
  call: '0x9f452b7cc24e6e6fa690fe77cf5dd2ba3dbf1ed9'
  fn: authoritiesLength()(uint256)
  is: '1'
  says: the set has one authority
  for:
  - what
- id: au
  call: '0x9f452b7cc24e6e6fa690fe77cf5dd2ba3dbf1ed9'
  fn: getAuthority(uint256)(address)
  is: '0xf6901089c82b056858eea367bd252615b7634af0'
  says: the one authority
  args:
  - '0'
  for:
  - what
- id: au-eoa
  code: '0xf6901089c82b056858eea367bd252615b7634af0'
  is: empty
  says: the authority has no code today
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9f452b7c, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gala bridge authority must be replaced before moving to real code. Gala''s bridge releases funds
    and changes its authorities only on ECDSA signatures from two thirds of its authority set, which holds one key.
    If that key''s account moves to real code, releases, authority changes and upgrades all stop for good. An EIP-7702
    delegation keeps working. Sign a changeAuthorities message installing a new key before the authority''s account
    moves to real code. INFORMATIONAL PQ-17 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: The sole authority can submit changeAuthorities itself, or use a relayer. Its wallet can vouch for the signed message before submission in the same transaction, including for a rotation."
related: []
---

## What happens

Gala's bridge releases funds and changes its authorities only on ECDSA signatures from two thirds of its authority set, which holds one key. If that key's account moves to real code, releases, authority changes and upgrades all stop for good. An EIP-7702 delegation keeps working.

## Evidence

- [verifyMessage](https://etherscan.io/address/0xc664692f38d2528710edbb74f65db6599bc7dee6#code) recovers each signature with ECDSA and matches it to the indexed authority.
- [changeAuthorities](https://etherscan.io/address/0xc664692f38d2528710edbb74f65db6599bc7dee6#code) installs new authorities only on a message the current ones signed.

## Reviewer notes

### Mechanism

Authority.verifyMessage recovers each signature with ECDSA.tryRecover (line 35) and requires it to equal the indexed authority (line 36); quorum is two thirds of the set (line 48). The set has one authority, 0xf6901089, an account with no code. changeAuthorities (Governance.sol line 23) and upgrade both call verifyAndUseGovernanceMessage first (line 24), so only a message the current authority signed changes the set or the code. The bridge holds about $2M of bridged tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verifyMessage uses ECDSA only (line 35).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
