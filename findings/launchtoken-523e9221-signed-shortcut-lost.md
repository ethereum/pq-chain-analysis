---
id: launchtoken-523e9221-signed-shortcut-lost
format: 2
title: SharkCat token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approvals by signature stop for a holder who moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x523e9221808dc2847116e89d0e566276df0fe3e8'
  name: LaunchToken
  code: verified
  code_url: https://etherscan.io/address/0x7c95cc89f3b42b7580b9c29ae43172f1e23583c8#code
  proxy_of: '0x7c95cc89f3b42b7580b9c29ae43172f1e23583c8'
  copies: 5
  family: 6356b6bfd43882082e74367dba0e7383
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders who plan to move their accounts to real code to use approve instead of a signed permit.
evidence_level: source
checks:
- id: recover
  source: '0x523e9221808dc2847116e89d0e566276df0fe3e8'
  file: src/LaunchToken.sol
  lines:
  - 123
  - 124
  has: if (signer != owner) revert InvalidSigner();
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x523e9221808dc2847116e89d0e566276df0fe3e8'
  file: src/LaunchToken.sol
  line: 125
  has: _approve(owner, spender, value);
  says: a valid permit approves a spender over the holder's own tokens
  for:
  - what
  - whose
- id: approve
  source: '0x523e9221808dc2847116e89d0e566276df0fe3e8'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x523e9221808dc2847116e89d0e566276df0fe3e8'
  fn: name()(string)
  is: SharkCat
  says: the clone is initialized as the SharkCat token
  for:
  - what
- id: supply
  call: '0x523e9221808dc2847116e89d0e566276df0fe3e8'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the fixed supply was minted
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-523e9221, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SharkCat, an initialized clone of a launchpad token: permit is ecrecover-only, approve stays open.
    PQ-19, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts unless the recovered signer is the named owner; approve by direct call sets the same allowance: PQ-19, INFORMATIONAL."
  claims: "8a93783eac591d3e8189a6e8ea65a329c1cadcc16395c73700bacab1574ab338"
related: []
---

## What happens

This SharkCat token lets a holder approve a spender with a signed permit, checked by ECDSA against the holder named in the call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x523e9221808dc2847116e89d0e566276df0fe3e8#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x523e9221808dc2847116e89d0e566276df0fe3e8#code) lets the holder set the same allowance by calling the token directly.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the LaunchToken implementation, initialized as SharkCat with its fixed supply of one billion tokens. permit (LaunchToken.sol, lines 116-126) builds the EIP-2612 digest, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover), reverts with InvalidSigner unless it equals the owner argument, then calls _approve(owner, spender, value). Under EIP-8151 a holder whose account has real code recovers to nothing, so the permit reverts. ERC20.approve (lines 120-124) sets the same allowance for msg.sender with no signature. Under the amended text a holder's wallet that vouches in the same transaction makes the permit work again.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 116-126); it calls ECDSA.recover only.
- Ruled out: the clone not in use: name() answers SharkCat and totalSupply() one billion tokens at the block, so it was initialized.
- Ruled out: a fixed gas amount or a later re-check of a held signature: the permit is checked in the same call that uses it, and ECDSA.recover forwards all gas.
- Ruled out: an owner, admin or upgrade path: the source has none and the clone's target is fixed in its code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
