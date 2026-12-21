---
id: well-2395c14a-signed-shortcut-lost
format: 2
title: Basin BEAN:weETH Well LP holders lose permit if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops for holders whose accounts take real code; approve still does the same directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2395c14a7b8856e362a93c8afef552b30cbb5c0d'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0x2395c14a7b8856e362a93c8afef552b30cbb5c0d#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call instead of permit before moving an LP holder's account to real
  code.
evidence_level: source
checks:
- id: delegate
  bytecode: '0x2395c14a7b8856e362a93c8afef552b30cbb5c0d'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the address delegate-calls Well implementation 0xba510e11
  for:
  - name
  - what
- id: name
  call: '0x2395c14a7b8856e362a93c8afef552b30cbb5c0d'
  fn: name()(string)
  args: []
  is: BEAN:weETH Constant Product 2 Well
  says: its LP token's name
  for:
  - what
- id: supply
  call: '0x2395c14a7b8856e362a93c8afef552b30cbb5c0d'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no LP tokens at the block
  for:
  - what
- id: well
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: contract Well
  says: Well is the implementation's contract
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
  has: function approve(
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
- who: r-2395c14a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:weETH Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 0). The LP token''s permit
    accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real code
    loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees;
    the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run checks back every claim: the clone delegate-calls the Well implementation, whose permit is ECDSA-only (OZ lines 71-72), while approve gives the same allowance by a direct call; that is PQ-19, migration-notice, INFORMATIONAL, impact liveness."
  claims: "df994f9e59e27d99aaeaa024e278bb5118bc080e9df6c77d67be3cc785092d1f"
related: []
---

## What happens

This Basin Well runs the Well code by delegate call. Its permit takes only an ECDSA signature of the holder, so a holder whose account takes real code can no longer use it; an EIP-7702 delegation keeps working. Holders can still approve directly; No LP tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

The address's 352-byte code delegate-calls Well implementation 0xba510e11 (Well.sol line 35), which inherits ERC20PermitUpgradeable. permit (lines 71-72) recovers the signer with ECDSA.recover and reverts unless it equals owner; there is no ERC-1271 path. approve (ERC20Upgradeable lines 141-143) sets the same allowance on a direct call from the holder. totalSupply at the block is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 71-72).
- Ruled out: a fixed gas for the recovery: ECDSA.recover uses the precompile with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
