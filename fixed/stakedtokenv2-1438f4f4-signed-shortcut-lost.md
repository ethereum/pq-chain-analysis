---
id: stakedtokenv2-1438f4f4-signed-shortcut-lost
format: 2
title: Staked token users lose signed shortcuts when taking real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating users lose signed approvals and delegation; direct calls remain available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1438f4f4e8ffd2d08f373af7fc84be0164f09e67'
  name: StakedTokenV2
  code: verified
  code_url: https://etherscan.io/address/0x523ea3adcf6ca0917bdeee39d95b82e6eb7789c6#code
  proxy_of: '0x523ea3adcf6ca0917bdeee39d95b82e6eb7789c6'
  copies: 2
  family: 84a6e73ac8e125d36fae14c0b7c797aa
  upgradeable: 'yes'
  admin: '0xee56e2b3d491590b5b31738cc34d5232f378a8d5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users to prepare direct approve and delegation calls before moving their accounts to real code.
evidence_level: source
checks:
- id: implementation
  storage: '0x1438f4f4e8ffd2d08f373af7fc84be0164f09e67'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000523ea3adcf6ca0917bdeee39d95b82e6eb7789c6'
  says: The proxy runs the reviewed implementation.
  for:
  - notes
- id: permit
  source: '0x523ea3adcf6ca0917bdeee39d95b82e6eb7789c6'
  file: contracts/stake/StakedTokenV2.sol
  lines:
  - 349
  - 374
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: Permit checks owner, deadline and nonce, recovers the owner and records approval.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed-delegation
  source: '0x523ea3adcf6ca0917bdeee39d95b82e6eb7789c6'
  file: contracts/stake/StakedTokenV2.sol
  lines:
  - 462
  - 508
  has: address signatory = ecrecover(digest, v, r, s);
  says: Signed delegation recovers a signatory, checks nonce and expiry and delegates its power.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x523ea3adcf6ca0917bdeee39d95b82e6eb7789c6'
  file: '@aave/aave-token/contracts/open-zeppelin/ERC20.sol'
  lines:
  - 136
  - 139
  has: _approve(_msgSender(), spender, amount);
  says: Direct approve records the caller's allowance without signature recovery.
  for:
  - action
  - justification
  - what
- id: allowance
  source: '0x523ea3adcf6ca0917bdeee39d95b82e6eb7789c6'
  file: '@aave/aave-token/contracts/open-zeppelin/ERC20.sol'
  lines:
  - 273
  - 279
  has: _allowances[owner][spender] = amount;
  says: The shared allowance setter requires valid parties and writes the allowance without a lifecycle gate.
  for:
  - evidence-1
- id: direct-delegation
  source: '0x523ea3adcf6ca0917bdeee39d95b82e6eb7789c6'
  file: '@aave/aave-token/contracts/token/base/GovernancePowerDelegationERC20.sol'
  lines:
  - 36
  - 47
  has: _delegateByType(msg.sender, delegatee, delegationType);
  says: Direct delegation uses the caller instead of a recovered signatory.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegation-setter
  source: '0x523ea3adcf6ca0917bdeee39d95b82e6eb7789c6'
  file: '@aave/aave-token/contracts/token/base/GovernancePowerDelegationERC20.sol'
  lines:
  - 117
  - 198
  has: delegates[delegator] = delegatee;
  says: The shared routine records the delegate and moves power snapshots without an external signature check.
  for:
  - notes
- id: supply
  call: '0x1438f4f4e8ffd2d08f373af7fc84be0164f09e67'
  fn: totalSupply()(uint256)
  is: 0
  says: The token supply at the pinned block is zero.
  for:
  - notes
- id: domain
  call: '0x1438f4f4e8ffd2d08f373af7fc84be0164f09e67'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x76b0e79ac17a8cb269ea95f4453c8125b6058b1ddb8bb4bf34b8285f2ee72ab5'
  says: The signature domain is read through this proxy.
  for:
  - notes
- id: direct-approve-call
  call: '0x1438f4f4e8ffd2d08f373af7fc84be0164f09e67'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: A read-only direct approval succeeds at the block.
  for:
  - notes
- id: direct-delegate-call
  call: '0x1438f4f4e8ffd2d08f373af7fc84be0164f09e67'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: A read-only direct delegation succeeds at the block.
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
- who: r-1438f4f4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The proxy accepts ECDSA permits and signed governance delegation beside direct approval and delegation.
    Checked implementation storage and direct calls establish both alternatives despite no issued supply. INFORMATIONAL
    PQ-19 applies to users migrating to real code. The reader accepted the author and refuter checks unchanged.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Proxy linkage and source show recovery-gated approvals and delegations with direct equivalents; pinned calls confirm both direct paths without a positive-supply requirement."
  claims: "f7a15f4b57ae51b8e63a76a98fc45fcdf84c86df493cf0dc764aab82c90c0d31"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Proxy linkage and source show recovery-gated approvals and delegations with direct equivalents; pinned calls confirm both direct paths without a positive-supply requirement."
  claims: "f7a15f4b57ae51b8e63a76a98fc45fcdf84c86df493cf0dc764aab82c90c0d31"
related: []
---

## What happens

This staked token accepts signed approvals and governance delegations through ECDSA. Under EIP-8151, users moving to real code lose these shortcuts but retain direct calls. EIP-7702 delegations remain compatible.

## Evidence

- [permit](https://etherscan.io/address/0x523ea3adcf6ca0917bdeee39d95b82e6eb7789c6#code) recovers the owner before recording an allowance.
- [Delegation](https://etherscan.io/address/0x523ea3adcf6ca0917bdeee39d95b82e6eb7789c6#code) has signed and direct entry points.

## Reviewer notes

### Mechanism

The proxy implementation slot identifies StakedTokenV2. permit (349-374) checks the named owner, deadline and current nonce, recovers the digest and calls _approve. Both signed delegation methods (462-508) require a recovered signatory, matching nonce and unexpired signature, then call _delegateByType. That routine requires a delegatee, updates the delegation mapping and moves snapshots. approve uses the caller and the same allowance setter; delegate and delegateByType use the caller and the same delegation routine. None of these signed paths asks ERC-1271. The proxy has totalSupply 0 at the block, but approvals and delegation are not gated on positive supply, a pause, a sale window or an operator setting. Direct approve and delegate eth_calls succeed at the pinned block. This is a source-based migration notice, not an executed EIP-8151 replay.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Unused implementation: the reviewed address is itself a proxy, with its implementation verified by storage; it is not the implementation address.
- Ruled out: ERC-1271 fallback: the signed entry points use ecrecover and reject failed recovery without another signature path.
- Ruled out: Permanently closed path: the signed methods have per-request expiry and nonce checks, not a global lifecycle gate. Zero token supply does not disable approval or delegation.
- Ruled out: Loss of direct access: approve and delegate call the same internal setters without ECDSA, and pinned read-only calls succeed.
- Ruled out: No family replay or activity evidence was supplied, so no gas regression or historical signature-use claim is made. No claim is made that all asset balances are empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
