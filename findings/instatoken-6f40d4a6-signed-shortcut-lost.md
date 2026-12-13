---
id: instatoken-6f40d4a6-signed-shortcut-lost
format: 2
title: FLUID holders whose accounts take real code lose signed permit and delegation
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their account to real code lose the signed path; approve and delegate still
  work for them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f40d4a6237c257fff2db00fa0510deeecd303eb'
  name: InstaToken
  code: verified
  code_url: https://etherscan.io/address/0x6f40d4a6237c257fff2db00fa0510deeecd303eb#code
  copies: 1
  upgradeable: 'yes'
  admin: '0x2386dc45added673317ef068992f19421b481f4c'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Holders: call approve or delegate directly, or use an EIP-7702 delegation, before moving an account to
  real code.'
evidence_level: source
checks:
- id: impl
  call: '0x6f40d4a6237c257fff2db00fa0510deeecd303eb'
  fn: implementation()(address)
  is: '0x31de2088f38ed7F8a4231dE03973814edA1f8773'
  says: the token proxy runs the code of 0x31de2088
  for:
  - what
- id: permit-recover
  source: '0x31de2088f38ed7f8a4231de03973814eda1f8773'
  file: contracts/TokenDelegate.sol
  lines:
  - 144
  - 146
  has: 'require(signatory == owner, "Tkn::permit: unauthorized");'
  says: permit accepts only a signature whose ecrecover result equals the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: deleg-recover
  source: '0x31de2088f38ed7f8a4231de03973814eda1f8773'
  file: contracts/TokenDelegate.sol
  lines:
  - 244
  - 248
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates the votes of the address ecrecover returns
  for:
  - evidence-1
  - what
- id: approve
  source: '0x31de2088f38ed7f8a4231de03973814eda1f8773'
  file: contracts/TokenDelegate.sol
  lines:
  - 109
  - 117
  has: allowances[msg.sender][spender] = amount;
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x31de2088f38ed7f8a4231de03973814eda1f8773'
  file: contracts/TokenDelegate.sol
  lines:
  - 227
  - 228
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setimpl
  source: '0x6f40d4a6237c257fff2db00fa0510deeecd303eb'
  file: contracts/TokenDelegator.sol
  lines:
  - 35
  - 39
  has: function _setImplementation(address implementation_) external isMaster {
  says: the InstaIndex master can replace the implementation
  for:
  - admin
  - upgradeable
- id: master
  call: '0x2971adfa57b20e5a416ae5a708a8655a9c74f723'
  fn: master()(address)
  is: '0x2386DC45AdDed673317eF068992F19421B481F4c'
  says: the InstaIndex master at the block
  for:
  - admin
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6f40d4a6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-19: InstaToken permit and delegateBySig are ECDSA-only beside direct
    approve and delegate; upgradeable through the InstaIndex master. Refuter agreed'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit and delegateBySig recover via ecrecover and require the owner (TokenDelegate.sol 144-146, 244-248) while approve and delegate act for msg.sender: PQ-19 fits, all checks ok"
  claims: "b5a1e6d9c84dd48579996cde053adfdeaf62906fb92178e9a239f7fc978793dc"
related: []
---

## What happens

The FLUID token lets a holder approve a spender or delegate votes with an ECDSA signature (permit, delegateBySig). A holder whose account moves to real code can no longer sign these; an EIP-7702 delegation keeps working, and approve and delegate by direct call still work.

## Evidence

- [permit](https://etherscan.io/address/0x31de2088f38ed7f8a4231de03973814eda1f8773#code) requires the address recovered by ecrecover to equal the owner; delegateBySig acts for the recovered address.
- [approve and delegate](https://etherscan.io/address/0x31de2088f38ed7f8a4231de03973814eda1f8773#code) act for msg.sender with no signature.

## Reviewer notes

### Mechanism

The address is a delegator (InstaToken) whose fallback delegatecalls the implementation stored in slot implementation, 0x31de2088 at the block. Its state: name Fluid, symbol FLUID, supply 100M, transfers not paused. permit (TokenDelegate.sol lines 133-149) builds an EIP-712 digest, recovers it with ecrecover and requires the signatory to equal owner before setting the allowance. delegateBySig (lines 240-248) recovers the signatory and delegates its votes. Under EIP-8151 ecrecover returns zero for an account with real code, so both revert for such holders. approve (lines 109-121) and delegate (lines 227-229) act for msg.sender, so the holder can still do both by a direct call. _setImplementation is gated by isMaster, the InstaIndex master, a contract at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit and delegateBySig compare only the ecrecover result (lines 144-146, 244-248).
- Ruled out: a fixed gas amount: ecrecover is called as the Solidity builtin, which forwards all gas.
- Ruled out: the implementation 0x31de2088 itself: its row was settled removed as implementation code; this proxy holds the token's state (totalSupply 1e26).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
