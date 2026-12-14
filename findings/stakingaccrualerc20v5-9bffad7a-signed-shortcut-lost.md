---
id: stakingaccrualerc20v5-9bffad7a-signed-shortcut-lost
format: 2
title: Staking share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the permit shortcut breaks, and only for a holder who moves to real code; approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9bffad7a6d5f52dbc51cae33e419793c72fd7d9d'
  name: StakingAccrualERC20V5
  code: verified
  code_url: https://etherscan.io/address/0x5a35c5a4d28fa2cb33eba3de485083b739df63bb#code
  proxy_of: '0x5a35c5a4d28fa2cb33eba3de485083b739df63bb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x859a95b2b50c1fc25560a2c6dad5b3d0ba34b6e9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders with a direct approve call instead of permit once their accounts
  take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x5a35c5a4d28fa2cb33eba3de485083b739df63bb'
  file: contracts/token/Permittable.sol
  lines:
  - 104
  - 114
  has: recoveredAddress != address(0) && owner == recoveredAddress
  says: permit recovers the signer with ecrecover and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approves
  source: '0x5a35c5a4d28fa2cb33eba3de485083b739df63bb'
  file: contracts/token/BaseERC20.sol
  lines:
  - 215
  - 236
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0x5a35c5a4d28fa2cb33eba3de485083b739df63bb'
  file: contracts/token/BaseERC20.sol
  lines:
  - 164
  - 174
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  call: '0x9bffad7a6d5f52dbc51cae33e419793c72fd7d9d'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the proxy answers with the permit code's type hash
  for:
  - what
- id: supply
  call: '0x9bffad7a6d5f52dbc51cae33e419793c72fd7d9d'
  fn: totalSupply()(uint256)
  is: 1271365506692723815458399
  says: shares are outstanding at the block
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
- who: r-9bffad7a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StakingAccrualERC20V5 proxy: share permit is ECDSA only, beside approve for the caller; shares
    outstanding. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed;
    no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ecrecover result to equal the owner (permit-ecdsa); approve direct (approve-direct); shares outstanding (supply, typehash)"
  claims: "50f7f243bf9ea2968828451be5b915c35b2f3f5dba561f0672f4477ea5520d67"
related: []
---

## What happens

This staking contract issues share tokens, and shares are outstanding at the block. A holder can approve a spender by an ECDSA permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x5a35c5a4d28fa2cb33eba3de485083b739df63bb#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x5a35c5a4d28fa2cb33eba3de485083b739df63bb#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (ArcProxy) whose implementation is StakingAccrualERC20V5 0x5a35c5a4. The share token inherits BaseERC20, whose permit (BaseERC20.sol lines 215-236) calls _permit (Permittable.sol lines 67-116): it builds the EIP-712 digest, recovers the signer with ecrecover (lines 104-109) and requires it to be non-zero and equal to the owner argument (lines 111-114), then sets the allowance with _approve. approve (BaseERC20.sol lines 164-174) sets the same allowance for msg.sender with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a holder's permit reverts while approve, transfer and exit (all msg.sender based) stay open. No ERC-1271 path exists in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature call.
- Ruled out: stakeWithPermit (StakingAccrualERC20V5.sol lines 306-326): it calls permit on the staking token, whose recovery is that token's own; stake beside it is the direct path after approve.
- Ruled out: a break with nobody migrating: ecrecover is called by Solidity with all gas, no fixed amount.
- Ruled out: a path that loses funds: permit only sets an allowance; nothing is locked when it fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
