---
id: well-df9c4a06-signed-shortcut-lost
format: 2
title: BEAN:PEPE Well LP holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops working for a holder whose account takes real code; direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf9c4a067279857b463817ef773fe189c77e1686'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0xdf9c4a067279857b463817ef773fe189c77e1686#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell LP holders to use approve directly, not permit, before moving their accounts to real code.
evidence_level: source
checks:
- id: deleg
  bytecode: '0xdf9c4a067279857b463817ef773fe189c77e1686'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: this address delegate-calls the Well implementation
  for:
  - evidence-2
  - name
  - what
- id: name
  call: '0xdf9c4a067279857b463817ef773fe189c77e1686'
  fn: name()(string)
  is: BEAN:PEPE Constant Product 2 Well
  says: its own LP token name
  for:
  - what
- id: supply
  call: '0xdf9c4a067279857b463817ef773fe189c77e1686'
  fn: totalSupply()(uint256)
  is: '3222806044262025768984'
  says: LP tokens are in supply here
  for:
  - evidence-2
- id: well
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: contract Well
  says: Well is declared here
  for:
  - what
- id: permit
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: ECDSAUpgradeable.recover
  says: permit recovers with ECDSA and requires signer == owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: function approve
  says: approve is a direct call by the holder
  for:
  - action
  - justification
  - what
- id: well-contract
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: contract Well is ERC20PermitUpgradeable
  says: the implementation is Well, an ERC20 with permit
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-df9c4a06, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:PEPE Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 3222806044262025768984).
    The LP token''s permit accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a
    holder with real code loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found
    and the refuter agrees; the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader
    (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The clone delegate-calls the verified Well implementation, whose ECDSA-only permit sits beside a direct approve: the PQ-19 migration notice at INFORMATIONAL, and every claim is backed by checks that passed."
  claims: "ed277e98dc72e8ae1149e62ebdf669b2c65c4fe826cf7027147bc8892a784b96"
related: []
---

## What happens

This BEAN:PEPE Well runs Basin's Well code, whose LP token offers permit. Permit recovers an ECDSA signature and requires it to be the owner's, with no ERC-1271 fallback. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and reverts unless it is the owner.
- [This address](https://etherscan.io/address/0xdf9c4a067279857b463817ef773fe189c77e1686#code) delegate-calls that Well code and has LP tokens in supply.

## Reviewer notes

### Mechanism

The address is a minimal clone whose code delegate-calls Well implementation 0xba510e11eeb387fad877812108a3406ca3f43a4b with its own state. Well (src/Well.sol line 35) inherits ERC20PermitUpgradeable; permit recovers with ECDSA.recover and reverts when signer != owner (lines 71-72). ERC20Upgradeable.approve (lines 141-143) lets the holder approve directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: lines 71-72 compare the recovered address with owner only.
- Ruled out: a rated issue: the owner can approve directly, so nothing breaks unless a holder moves to real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
