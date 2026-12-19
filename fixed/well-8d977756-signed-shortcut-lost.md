---
id: well-8d977756-signed-shortcut-lost
format: 2
title: BEAN:MAGA Well LP holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA signature by the owner; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d97775623368f833f8fa82209e220f1c60508ea'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0x8d97775623368f833f8fa82209e220f1c60508ea#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve by a direct call instead of permit once an LP holder's account takes real code.
evidence_level: source
checks:
- id: delegate
  bytecode: '0x8d97775623368f833f8fa82209e220f1c60508ea'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the clone delegate-calls Well implementation 0xba510e11
  for:
  - name
  - what
- id: name
  call: '0x8d97775623368f833f8fa82209e220f1c60508ea'
  fn: name()(string)
  is: BEAN:MAGA Constant Product 2 Well
  says: the Well's own name
  for:
  - what
- id: supply
  call: '0x8d97775623368f833f8fa82209e220f1c60508ea'
  fn: totalSupply()(uint256)
  is: '21290371799324336'
  says: LP supply at the block
  for:
  - notes
- id: well
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: ERC20PermitUpgradeable
  says: Well inherits the permit
  for:
  - what
- id: recover
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: require(signer == owner
  says: permit recovers the signer with ECDSA and compares it with owner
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
  says: approve is a direct call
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
- who: r-8d977756, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:MAGA Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 21290371799324336). The
    LP token''s permit accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder
    with real code loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the
    refuter agrees; the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an
    idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run on the node show the clone delegate-calls the Well implementation, whose OZ permit requires the ECDSA-recovered signer to equal the owner with no ERC-1271 path, while approve stays open by direct call; this matches PQ-19, migration-notice, INFORMATIONAL, impact liveness."
  claims: "30dcb42ba576d55c8c11db1079101b89c90bead1292fb08fd4ead7a27479302a"
related: []
---

## What happens

This BEAN:MAGA Basin Well runs the Well code; its LP token has a permit that recovers the signer with ECDSA and requires it to be the owner. A holder whose account takes real code can no longer approve by signature; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and reverts unless it is the owner; no ERC-1271 path.
- [approve](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) lets a holder approve by a direct call.

## Reviewer notes

### Mechanism

The address is a 352-byte clone that delegate-calls Well implementation 0xba510e11eeb387fad877812108a3406ca3f43a4b with its own state. Well (src/Well.sol line 35) inherits ERC20PermitUpgradeable, whose permit (lines 71-72) recovers the signer with ECDSA and reverts unless it equals owner. ERC20Upgradeable approve (lines 141-143) is a direct call open to every holder. LP supply at the block is 21290371799324336.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 71-72).
- Ruled out: fixed gas: the recovery is the OpenZeppelin ECDSA library call with all gas.
- Ruled out: other clones of the same Aquifer: each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
