---
id: well-5ddd63cf-signed-shortcut-lost
format: 2
title: BEAN:LDO Well LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops for an owner with real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ddd63cf3b69fbe0b88f6082feffbea9f4602b7a'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0x5ddd63cf3b69fbe0b88f6082feffbea9f4602b7a#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders by a direct call to approve once an LP holder's account takes real code.
evidence_level: source
checks:
- id: delegate
  bytecode: '0x5ddd63cf3b69fbe0b88f6082feffbea9f4602b7a'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the address delegate-calls Well implementation 0xba510e11
  for:
  - name
  - what
- id: name
  call: '0x5ddd63cf3b69fbe0b88f6082feffbea9f4602b7a'
  fn: name()(string)
  is: BEAN:LDO Constant Product 2 Well
  says: the Well's LP token name
  for:
  - what
- id: supply
  call: '0x5ddd63cf3b69fbe0b88f6082feffbea9f4602b7a'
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
  has: function approve(
  says: the owner can approve by a direct call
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
- who: r-5ddd63cf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:LDO Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 0). The LP token''s permit
    accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real code
    loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees;
    the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: On the node, the address delegate-calls the verified Well implementation, whose permit requires the ECDSA-recovered signer to equal the owner with no ERC-1271 path, and approve stays open by a direct call. That is PQ-19, an INFORMATIONAL migration notice with liveness impact, and every claim is backed by a passing check."
  claims: "610841c121735d43477c3d9a4a16cc6bf4af1c822658c25f055db7a103eba6fd"
related: []
---

## What happens

This BEAN:LDO Well runs the Basin Well code by delegate call and issues LP tokens with ECDSA permit. An owner whose account takes real code can no longer approve by signature; an EIP-7702 delegation keeps working, and approve by a direct call stays open. Its LP token supply is zero at this block.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to be the owner, with no ERC-1271 path.

## Reviewer notes

### Mechanism

The address's runtime code delegate-calls Well implementation 0xba510e11 with its own state. Well (src/Well.sol line 35) inherits ERC20PermitUpgradeable; permit recovers the signer with ECDSA.recover and requires signer == owner (lines 71-72), with no ERC-1271 check. ERC20Upgradeable.approve (lines 141-143) lets the owner approve directly from its own address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: none at lines 71-72.
- Ruled out: dormancy as a reason to drop: totalSupply is 0 at the block, but the Well can still mint LP on deposit, so it is filed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
