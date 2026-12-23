---
id: well-47ab5ca4-signed-shortcut-lost
format: 2
title: Basin Well LP holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permit breaks for holders who move to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47ab5ca4cddfc8de9ed1351318e228152d4911ec'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0x47ab5ca4cddfc8de9ed1351318e228152d4911ec#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell LP holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: delegate
  bytecode: '0x47ab5ca4cddfc8de9ed1351318e228152d4911ec'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the address delegate-calls Well implementation 0xba510e11
  for:
  - name
  - what
- id: name
  call: '0x47ab5ca4cddfc8de9ed1351318e228152d4911ec'
  fn: name()(string)
  is: BEAN:ARB Constant Product 2 Well
  says: the Well's own LP token name
  for:
  - what
- id: supply
  call: '0x47ab5ca4cddfc8de9ed1351318e228152d4911ec'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist at the block
  for:
  - what
- id: well
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: ERC20PermitUpgradeable
  says: Well inherits the permit token
  for:
  - name
  - what
- id: recover
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: require(signer == owner
  says: permit recovers with ECDSA and requires the owner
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
  has: function approve(
  says: approve is a direct call by the holder
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-47ab5ca4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:ARB Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 0). The LP token''s permit
    accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real code
    loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees;
    the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing check: the clone delegate-calls Well, whose permit needs the ECDSA-recovered owner, and approve stays open as a direct call. That makes it PQ-19, an INFORMATIONAL migration notice with liveness impact, as the rules require."
  claims: "dfff8be84cfeb050ea5c0f73648f3382ade4ecffea4139fa5620c8dafd66c1d7"
related: []
---

## What happens

This Basin Well runs the shared Well code by delegate call with its own LP token. Its permit takes only the holder's ECDSA signature, so holders whose accounts take real code lose it; an EIP-7702 delegation keeps working. Direct approve still works. No LP tokens exist here now.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to be the owner.
- [approve](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) lets the holder approve a spender by a direct call.

## Reviewer notes

### Mechanism

The address is a minimal clone that delegate-calls Well implementation 0xba510e11 with its own storage. Well inherits ERC20PermitUpgradeable; permit recovers the signer with ECDSA.recover and reverts unless it equals owner (lines 71-72), with no ERC-1271 fallback. approve (ERC20Upgradeable lines 141-143) is the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for holders with code: permit has none (lines 71-72).
- Ruled out: Fixed gas: ECDSA.recover forwards all gas to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
