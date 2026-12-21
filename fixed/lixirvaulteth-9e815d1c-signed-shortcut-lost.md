---
id: lixirvaulteth-9e815d1c-signed-shortcut-lost
format: 2
title: LixirVaultETH share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e815d1c9a4be458e7f9a0add703e7545eda7c28'
  name: LixirVaultETH
  code: verified
  code_url: https://etherscan.io/address/0x24f4cfbb57c116fde789bce7ba583c5534849475#code
  proxy_of: '0x24f4cfbb57c116fde789bce7ba583c5534849475'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to set allowances with approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x9e815d1c9a4be458e7f9a0add703e7545eda7c28'
  file: LixirVaultDeps.sol
  lines:
  - 2155
  - 2183
  has: _setAllowance(owner, spender, value);
  says: permit sets the owner's allowance for the spender after the signature check
  for:
  - what
- id: recover
  source: '0x9e815d1c9a4be458e7f9a0add703e7545eda7c28'
  file: LixirVaultDeps.sol
  lines:
  - 2176
  - 2179
  has: (signer != address(0)) && (signer == owner)
  says: permit requires ecrecover to return the named owner, with no ERC-1271 fallback
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x9e815d1c9a4be458e7f9a0add703e7545eda7c28'
  file: LixirVaultDeps.sol
  lines:
  - 2088
  - 2096
  has: _setAllowance(msg.sender, spender, amount);
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x9e815d1c9a4be458e7f9a0add703e7545eda7c28'
  fn: totalSupply()(uint256)
  is: 49524776640950
  says: the vault's share supply at the block is above zero
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9e815d1c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LixirVaultETH clone: share permit is ECDSA only, beside approve for the caller; shares outstanding.
    Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed; no correction
    by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only when ecrecover returns the owner (recover); approve is direct (approve); shares outstanding (supply)"
  claims: "0f056a7056eef77778941b762d880be5d0474882d30f909d2c81abc2856297bc"
related: []
---

## What happens

This vault's share token takes a permit that sets an allowance when ECDSA recovers the named owner. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working. approve still sets the same allowance by a direct call. Shares are outstanding at the block.

## Evidence

- [permit](https://etherscan.io/address/0x9e815d1c9a4be458e7f9a0add703e7545eda7c28#code) accepts a signature only if ecrecover returns the owner; approve sets the caller's allowance directly.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of LixirVaultETH 0x24f4cfbb, verified at the clone itself. The share token is LixirVaultToken (LixirVaultDeps.sol). permit (lines 2155-2183) checks the deadline, hashes the EIP-2612 Permit struct with the owner's nonce under an EIP-712 domain built from address(this), calls ecrecover, requires a non-zero signer equal to owner, bumps the nonce and sets the allowance. approve (lines 2088-2096) sets the same allowance for msg.sender with no signature; increaseApproval and decreaseApproval do the same. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner while approve keeps working. No pause, role or flag guards permit or approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code; permit has none (lines 2155-2183).
- Ruled out: a signature another party already relies on; permit is checked in the same call that uses it, so it is not a re-checked signature.
- Ruled out: a fixed gas amount; permit calls the Solidity ecrecover builtin, which forwards the gas it needs.
- Ruled out: a guard on permit; no modifier, pause flag or role check is on its path.
- Ruled out: the clone's copies; the earlier note names two other clones (0x453a9f40, 0xda559e68) of the same template, not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
