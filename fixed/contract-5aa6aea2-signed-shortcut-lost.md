---
id: contract-5aa6aea2-signed-shortcut-lost
format: 2
title: BEAN:UNI Well LP holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit checks only an ECDSA signature by the owner; approve stays open to the holder by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5aa6aea25b6a3690043e7c92a8400e112b621de2'
  code: bytecode
  code_url: https://etherscan.io/address/0x5aa6aea25b6a3690043e7c92a8400e112b621de2#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell LP holders to use approve instead of permit before moving their accounts to real code.
evidence_level: source
checks:
- id: delegate
  bytecode: '0x5aa6aea25b6a3690043e7c92a8400e112b621de2'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the address delegate-calls Well implementation 0xba510e11
  for:
  - what
- id: name
  call: '0x5aa6aea25b6a3690043e7c92a8400e112b621de2'
  fn: name()(string)
  is: BEAN:UNI Constant Product 2 Well
  says: the Well's LP token name
  for:
  - what
- id: supply
  call: '0x5aa6aea25b6a3690043e7c92a8400e112b621de2'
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
  has: require(signer == owner
  says: permit recovers the signer with ECDSA and requires it to equal the owner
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
  says: approve lets the holder approve by a direct call
  for:
  - action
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
- who: r-5aa6aea2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:UNI Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 0). The LP token''s permit
    accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real code
    loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees;
    the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: a clone of the Well with an OZ ERC20Permit that only accepts an ECDSA signature by the owner, with approve still callable directly. That fits PQ-19, an INFORMATIONAL migration notice with liveness impact, and the action is sound."
  claims: "70dc986709da574bd48ac7b4606a2b7eb2cc13258e4ee051d6a442f411cd011e"
related: []
---

## What happens

This Basin Well, BEAN:UNI Constant Product 2 Well, runs the shared Well code, whose LP token accepts an ECDSA permit from the holder. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve still works. Its LP supply is zero at the block.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to be the owner, with no ERC-1271 path.

## Reviewer notes

### Mechanism

The address is a minimal clone that delegate-calls Well implementation 0xba510e11 with its own storage. Well inherits ERC20PermitUpgradeable; permit hashes the EIP-2612 struct, recovers the signer with ECDSA.recover and requires signer == owner (lines 71-72). approve (ERC20Upgradeable lines 141-143) lets the holder approve by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: permit has none (lines 71-72).
- Ruled out: other copies of this Well code (the Aquifer's other clones) have their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
