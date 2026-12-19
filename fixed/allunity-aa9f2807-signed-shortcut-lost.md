---
id: allunity-aa9f2807-signed-shortcut-lost
format: 2
title: AllUnity CHF permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails once a holder's account takes real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa9f28076a309604d25e61b211377bad39b693ae'
  name: AllUnity
  project: allunity
  code: verified
  code_url: https://etherscan.io/address/0x815d23fcbd27c5127589a8acf97057b6d51413c5#code
  proxy_of: '0x815d23fcbd27c5127589a8acf97057b6d51413c5'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0x815d23fcbd27c5127589a8acf97057b6d51413c5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x815d23fcbd27c5127589a8acf97057b6d51413c5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 67
  - 71
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the owner, then sets the owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x815d23fcbd27c5127589a8acf97057b6d51413c5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x815d23fcbd27c5127589a8acf97057b6d51413c5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 149
  - 151
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xaa9f28076a309604d25e61b211377bad39b693ae'
  fn: name()(string)
  is: AllUnity CHF
  says: the token at this address is AllUnity CHF
  for:
  - what
- id: supply
  call: '0xaa9f28076a309604d25e61b211377bad39b693ae'
  fn: totalSupply()(uint256)
  is: '8928834000'
  says: 'the token has holders: 8,928.834 tokens are in circulation'
  for:
  - whose
- id: paused
  call: '0xaa9f28076a309604d25e61b211377bad39b693ae'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: mint
  source: '0x815d23fcbd27c5127589a8acf97057b6d51413c5'
  file: contracts/AllUnity.sol
  lines:
  - 89
  - 91
  has: _mint(to, amount);
  says: tokens are minted to holders, whose balances they are
  for:
  - whose
- id: team
  source: '0x815d23fcbd27c5127589a8acf97057b6d51413c5'
  file: contracts/AllUnity.sol
  line: 15
  has: security@allunity.com
  says: the verified source names AllUnity as the team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-aa9f2807, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The AllUnity CHF token proxy (verified; symbol stgCHFAU, about 8,929 tokens, not paused): permit
    uses only ECDSA, with no ERC-1271 path; approve stays open and is not blocked by pause or the blacklist. A PQ-19
    migration notice, INFORMATIONAL (added at LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA/ecrecover and requires signer == owner with no ERC-1271 branch (ERC20PermitUpgradeable.sol:66-71); approve (ERC20Upgradeable.sol:149) stays as the direct path"
  claims: "97d83ac28de1d5f7c3fc23b57e8c9ecca78c577800f9495717eeceb0b7b68e0e"
related: []
---

## What happens

The AllUnity CHF token lets a holder approve a spender with an ECDSA-signed permit. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. That holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x815d23fcbd27c5127589a8acf97057b6d51413c5#code) recovers the signer with ECDSA and requires it to be the owner, then sets the allowance.
- [approve](https://etherscan.io/address/0x815d23fcbd27c5127589a8acf97057b6d51413c5#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running AllUnity (UUPS, upgrade gated by DEFAULT_ADMIN_ROLE). permit (ERC20PermitUpgradeable, lines 49-72) builds the EIP-712 hash with the owner's nonce, calls ECDSA.recover (line 66), which calls the ecrecover precompile (ECDSA.sol line 148), reverts unless the recovered address equals owner (line 67), and then calls _approve. There is no ERC-1271 branch. Under EIP-8151 a holder whose account has real code recovers nothing, so its permit reverts; approve (ERC20Upgradeable lines 149-153) sets the caller's allowance directly. At the block the token is not paused and has a supply of 8,928.834 tokens (6 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 66-71).
- Ruled out: a path closed or paused: paused() is false at the block and the supply is not zero.
- Ruled out: an unused implementation: this address is the proxy that holds the token's state (name, supply); the implementation disables its initializers in its constructor.
- Ruled out: a rated issue: nothing breaks with nobody migrating; the library forwards all gas to the precompile, and no party holds a permit that is checked later.
- Ruled out: the quantum exposure of ECDSA permits (a first-study issue) is a separate matter and not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
