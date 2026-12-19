---
id: oort-5651fa7a-signed-shortcut-lost
format: 2
title: OORT token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for holders whose accounts take real code; they can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5651fa7a726b9ec0cad00ee140179912b6e73599'
  name: OORT
  code: verified
  code_url: https://etherscan.io/address/0x1db06f5cb1053cde0be1590195e9d5c9c00ed444#code
  proxy_of: '0x1db06f5cb1053cde0be1590195e9d5c9c00ed444'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 100
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, before moving a holder account to real
  code.
evidence_level: source
checks:
- id: permit
  source: '0x1db06f5cb1053cde0be1590195e9d5c9c00ed444'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 56
  has: function permit(
  says: the token has permit
  for:
  - what
- id: recover
  source: '0x1db06f5cb1053cde0be1590195e9d5c9c00ed444'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 74
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner, then approves
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1db06f5cb1053cde0be1590195e9d5c9c00ed444'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unpaused
  call: '0x5651fa7a726b9ec0cad00ee140179912b6e73599'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: supply
  call: '0x5651fa7a726b9ec0cad00ee140179912b6e73599'
  fn: totalSupply()(uint256)
  is: '20000000000000000000000000'
  says: 20,000,000 OORT are in supply
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5651fa7a-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The proxy runs OORT (UUPS). permit (ERC20PermitUpgradeable, lines 56-75) builds the EIP-712 hash,
    recovers the signer with ECDSA.recover, which passes all gas to the precompile, requires signer == owner and
    calls _approve. approve (ERC20Upgradeable, lines 141-145) sets the caller''s allowance directly. The token is
    not paused at the block and has 20,000,000 OORT in supply. INFORMATIONAL PQ-19 (was LOW), as the author found
    and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers the signer with ECDSA and requires signer == owner while approve gives the same act by a direct call, so PQ-19, migration-notice, INFORMATIONAL follows the rules; all checks pass and field lengths are within limits."
  claims: "189dbac76c44d54a583b5f46480ac9b77954443ac2b5c004abb2bfe293048fee"
related: []
---

## What happens

The OORT token lets a holder approve a spender with a signed permit, checked by recovering the holder's address from the signature. A holder whose account takes real code can no longer use permit, and approves by calling approve directly; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1db06f5cb1053cde0be1590195e9d5c9c00ed444#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

The proxy runs OORT (UUPS). permit (ERC20PermitUpgradeable, lines 56-75) builds the EIP-712 hash, recovers the signer with ECDSA.recover, which passes all gas to the precompile, requires signer == owner and calls _approve. approve (ERC20Upgradeable, lines 141-145) sets the caller's allowance directly. The token is not paused at the block and has 20,000,000 OORT in supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit has none (lines 56-75).
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin with all gas.
- Ruled out: dormancy: paused() is false and totalSupply is 20,000,000 OORT at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
