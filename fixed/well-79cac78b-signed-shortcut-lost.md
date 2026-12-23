---
id: well-79cac78b-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose this Well's permit
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for holders whose accounts take real code; they can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79cac78b61f0c017c9c21f24bceecfa7828805e6'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0x79cac78b61f0c017c9c21f24bceecfa7828805e6#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell LP holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: dc
  bytecode: '0x79cac78b61f0c017c9c21f24bceecfa7828805e6'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the address delegate-calls Well implementation 0xba510e11
  for:
  - name
  - what
- id: name
  call: '0x79cac78b61f0c017c9c21f24bceecfa7828805e6'
  fn: name()(string)
  args: []
  is: USDC:FRAX Constant Product 2 Well
  says: the Well's own name
  for:
  - what
- id: supply
  call: '0x79cac78b61f0c017c9c21f24bceecfa7828805e6'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: LP supply is zero at the block
  for:
  - what
- id: well
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: ERC20PermitUpgradeable
  says: Well inherits ERC20PermitUpgradeable
  for:
  - what
- id: permit
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: ECDSA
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
  says: approve sets the allowance by a direct call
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
- who: r-79cac78b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (USDC:FRAX Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 0). The LP token''s permit
    accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real code
    loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees;
    the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing checks: the clone delegate-calls the Well implementation, whose OpenZeppelin permit requires an ECDSA-recovered signer equal to the owner with no ERC-1271 path, while approve stays open by direct call. PQ-19, migration-notice, INFORMATIONAL and liveness impact follow the rules."
  claims: "bca9c7ddfe48347bd9b19f20e4a9ab5102c17e0d854e83e845a6daa487eb50cc"
related: []
---

## What happens

The USDC:FRAX Constant Product 2 Well runs Basin Well code by delegate call; its LP token has a permit checked with ECDSA against the owner. A holder whose account takes real code can no longer permit; an EIP-7702 delegation keeps working, and approve still works. Its LP supply is zero at the block.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.

## Reviewer notes

### Mechanism

The address's code delegate-calls Well implementation 0xba510e11 (Well inherits ERC20PermitUpgradeable). permit (ERC20PermitUpgradeable lines 71-72) recovers the signer with ECDSA and reverts unless it equals owner; no ERC-1271 call. approve (ERC20Upgradeable lines 141-143) lets the owner set the allowance directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 fallback: permit has none (lines 71-72).
- Ruled out: Fixed gas: the recovery uses the library ECDSA call with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
