---
id: wrappedethereumdydxtoken-46b2deae-signed-shortcut-lost
format: 2
title: wethDYDX holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46b2deae6eff3011008ea27ea36b7c27255ddfa9'
  name: WrappedEthereumDydxToken
  project: dydx
  code: verified
  code_url: https://etherscan.io/address/0x46b2deae6eff3011008ea27ea36b7c27255ddfa9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Tell holders that permit and signed delegation stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x46b2deae6eff3011008ea27ea36b7c27255ddfa9'
  file: contracts/governance/bridge/WrappedEthereumDydxToken.sol
  line: 152
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit accepts only an ECDSA signature recovering to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-recover
  source: '0x46b2deae6eff3011008ea27ea36b7c27255ddfa9'
  file: contracts/governance/bridge/WrappedEthereumDydxToken.sol
  lines:
  - 286
  - 293
  has: address signer = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the delegator with ECDSA and delegates its power
  for:
  - action
  - evidence-1
  - what
- id: delegate-type-recover
  source: '0x46b2deae6eff3011008ea27ea36b7c27255ddfa9'
  file: contracts/governance/bridge/WrappedEthereumDydxToken.sol
  lines:
  - 258
  - 263
  has: address signer = ecrecover(digest, v, r, s);
  says: delegateByTypeBySig recovers the delegator with ECDSA
  for:
  - evidence-1
- id: approve-body
  source: '0x46b2deae6eff3011008ea27ea36b7c27255ddfa9'
  file: contracts/dependencies/open-zeppelin/ERC20.sol
  lines:
  - 135
  - 136
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  source: '0x46b2deae6eff3011008ea27ea36b7c27255ddfa9'
  file: contracts/governance/token/GovernancePowerDelegationERC20Mixin.sol
  lines:
  - 64
  - 69
  has: _delegateByType(msg.sender, delegatee, DelegationType.VOTING_POWER);
  says: delegate delegates the caller's power directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-type-direct
  source: '0x46b2deae6eff3011008ea27ea36b7c27255ddfa9'
  file: contracts/governance/token/GovernancePowerDelegationERC20Mixin.sol
  line: 56
  has: _delegateByType(msg.sender, delegatee, delegationType);
  says: delegateByType delegates the caller's power of one type directly
  for:
  - evidence-2
- id: bridge-mint
  source: '0x46b2deae6eff3011008ea27ea36b7c27255ddfa9'
  file: contracts/governance/bridge/WrappedEthereumDydxToken.sol
  lines:
  - 104
  - 105
  has: DYDX_TOKEN.safeTransferFrom(msg.sender, address(this), amount);
  says: bridge takes the caller's DYDX and mints wethDYDX to it
  for:
  - what
  - whose
- id: dydx-token
  call: '0x46b2deae6eff3011008ea27ea36b7c27255ddfa9'
  fn: DYDX_TOKEN()(address)
  is: '0x92D6C1e31e14520e676a687F0a93788B716BEff5'
  says: the wrapped token is DYDX
  for:
  - what
  - whose
- id: dydx-held
  call: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x46b2deae6eff3011008ea27ea36b7c27255ddfa9'
  is: '731503685592782490094334544'
  says: the contract holds about 731.5 million DYDX that users wrapped
  for:
  - whose
- id: no-1271
  bytecode: '0x46b2deae6eff3011008ea27ea36b7c27255ddfa9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x46b2deae6eff3011008ea27ea36b7c27255ddfa9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: team
  source: '0x46b2deae6eff3011008ea27ea36b7c27255ddfa9'
  file: contracts/governance/bridge/WrappedEthereumDydxToken.sol
  line: 13
  has: '@author dYdX'
  says: the verified source names dYdX as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-46b2deae, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-19: wethDYDX''s permit and signed delegation are ECDSA-only, while approve,
    delegate and delegateByType still work by direct call. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (line 152), delegateBySig and delegateByTypeBySig use ecrecover; approve and delegate/delegateByType act for msg.sender; no ERC-1271 selector in the code"
  claims: "3df7922e94c28250ea97541f84b7c57022e94cc19a1d19285c87c35616f0ad1f"
related: []
---

## What happens

This token wraps DYDX. Holders can approve a spender or delegate governance power by an ECDSA signature, or do the same by a direct call. A holder whose account takes real code loses only the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x46b2deae6eff3011008ea27ea36b7c27255ddfa9#code) requires the owner to be the ECDSA-recovered address; delegateBySig and delegateByTypeBySig recover the signer the same way.
- [approve, delegate and delegateByType](https://etherscan.io/address/0x46b2deae6eff3011008ea27ea36b7c27255ddfa9#code) act for the caller directly, with no signature.

## Reviewer notes

### Mechanism

permit (WrappedEthereumDydxToken.sol, lines 130-155) builds the EIP-712 digest and requires owner == ecrecover(digest, v, r, s), then sets the allowance. delegateByTypeBySig (lines 244-264) and delegateBySig (lines 276-294) recover the signer with ecrecover and delegate that signer's governance power. Under EIP-8151 ecrecover returns nothing for an account with real code, so these three functions refuse such a holder. The same acts stay open by direct calls: ERC20 approve (lines 135-138) sets the caller's allowance, and delegate / delegateByType in the mixin (lines 52-70) delegate the caller's power. bridge (lines 95-117) takes DYDX from the caller and mints wethDYDX to it; the contract holds about 731.5 million DYDX at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and the source has no isValidSignature.
- Ruled out: a fixed gas amount: the recoveries are Solidity's ecrecover builtin, which forwards the available gas, so nothing here breaks with nobody migrating.
- Ruled out: a signature another party already holds and acts on later: permit and the delegations are applied when submitted; nothing re-checks a signature afterwards.
- Ruled out: upgrade or admin paths: the tool reads the contract as not upgradeable with no admin; the source has no owner role.
- Ruled out: the USD value: the tool counts only priced tokens (about 6 USD of USDC); the DYDX it holds is not priced, and the figure is left as the tool read it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
