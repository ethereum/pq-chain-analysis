---
id: well-bea00616-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose this Well's permit
status: confirmed
severity: INFORMATIONAL
justification: Permit stops working for holders that move to real code; approve still does the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbea0061680a2deebfa59076d77e0b6c769660595'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0xbea0061680a2deebfa59076d77e0b6c769660595#code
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
  bytecode: '0xbea0061680a2deebfa59076d77e0b6c769660595'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the code delegate-calls Well implementation 0xba510e11
  for:
  - name
  - what
- id: name
  call: '0xbea0061680a2deebfa59076d77e0b6c769660595'
  fn: name()(string)
  is: BEAN:wstETH Constant Product 2 Well
  says: this address answers as a Basin Well LP token
  for:
  - what
- id: supply
  call: '0xbea0061680a2deebfa59076d77e0b6c769660595'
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
  has: function approve
  says: approve sets the allowance directly from the caller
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
- who: r-bea00616, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: The clone delegate-calls the verified Well implementation, whose ERC20Permit permit requires an ECDSA signer equal to the owner with no ERC-1271 path, while approve gives the same allowance directly; this is PQ-19, an INFORMATIONAL liveness migration notice, and every claim is backed by a check that passed."
  claims: "e432f4bd13dde751e3eb3a5f8317cc4df255e07049233e355f0d83fa3ef3680d"
related: []
---

## What happens

This Basin Well's LP token runs the shared Well code by delegate call and accepts permit, an ECDSA-signed approval. A holder whose account takes real code can no longer permit; an EIP-7702 delegation keeps working, and approve does the same directly. Its LP supply is zero at the block.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to be the owner.
- [approve](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) lets a holder set the same allowance directly.

## Reviewer notes

### Mechanism

The address's code delegate-calls Well implementation 0xba510e11 (Well, src/Well.sol line 35, inherits ERC20PermitUpgradeable). permit (ERC20PermitUpgradeable.sol lines 71-72) recovers with ECDSA.recover and requires signer == owner; there is no ERC-1271 path. approve (ERC20Upgradeable.sol lines 141-143) sets the allowance from msg.sender. name() reads BEAN:wstETH Constant Product 2 Well; totalSupply() is 0 at block 26438999.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit has none (lines 71-72).
- Ruled out: a fixed gas recovery: permit calls ECDSA.recover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
