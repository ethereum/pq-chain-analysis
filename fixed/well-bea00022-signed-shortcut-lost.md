---
id: well-bea00022-signed-shortcut-lost
format: 2
title: Basin Well LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for holders whose accounts take real code; they can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbea00022ee2f7e2eb222f75fe79efe4871e655ca'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0xbea00022ee2f7e2eb222f75fe79efe4871e655ca#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with approve from the holder's own account after it moves to real code; permit no longer
  works then.
evidence_level: source
checks:
- id: delegate
  bytecode: '0xbea00022ee2f7e2eb222f75fe79efe4871e655ca'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the code delegate-calls Well implementation 0xba510e11
  for:
  - name
  - what
- id: name
  call: '0xbea00022ee2f7e2eb222f75fe79efe4871e655ca'
  fn: name()(string)
  is: BEAN:wstETH Constant Product 2 Well
  says: this Well's LP token name
  for:
  - what
- id: supply
  call: '0xbea00022ee2f7e2eb222f75fe79efe4871e655ca'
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
  says: Well inherits the ECDSA permit
  for:
  - what
- id: permit
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: ECDSA
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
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
  says: approve sets an allowance by a direct call from the holder
  for:
  - action
  - evidence-2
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
- who: r-bea00022, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:wstETH Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 0). The LP token''s permit
    accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real code
    loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees;
    the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at the block back every claim: the clone delegate-calls Well, whose OpenZeppelin permit requires an ECDSA-recovered signer equal to the owner with no ERC-1271 path, while approve stays open by direct call. PQ-19, migration-notice, INFORMATIONAL and liveness follow the rules."
  claims: "fdf5302c51f6faa295dbf3f4cf2caf52748faf4f8133a0102a1f39c9ff2a5624"
related: []
---

## What happens

This BEAN:wstETH Basin Well runs the Well code by delegate call and its LP token accepts permit signed with ECDSA by the holder. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve stays open. Its LP supply at the block is zero.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to be the owner.
- [approve](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) lets the holder set an allowance by a direct call.

## Reviewer notes

### Mechanism

The address's code delegate-calls Well implementation 0xba510e11 with its own storage. Well (src/Well.sol line 35) inherits ERC20PermitUpgradeable, whose permit (lines 71-72) recovers the signer with ECDSA.recover and requires signer == owner, with no ERC-1271 path. ERC20Upgradeable.approve (lines 141-143) sets the allowance for msg.sender directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: none (ERC20PermitUpgradeable.sol lines 71-72).
- Ruled out: Other Basin Well clones run the same implementation with their own state; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
