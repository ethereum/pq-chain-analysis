---
id: mappabletoken-3b73c1b2-signed-shortcut-lost
format: 2
title: ASAP token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still raise an allowance directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b73c1b2ea59835cbfcadade5462b6ab630d9890'
  name: MappableToken
  code: verified
  code_url: https://etherscan.io/address/0x104a47b947708086988f5a67ebabfa7ff83acd21#code
  proxy_of: '0x104a47b947708086988f5a67ebabfa7ff83acd21'
  copies: 1
  upgradeable: 'yes'
  admin: '0x35442a5eafb1dd68748e1279aac31be75d7ac1d6'
value:
  usd: 100
  basis: held
activity: {}
impact: liveness
action: Tell holders to set allowances with increaseAllowance, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x3b73c1b2ea59835cbfcadade5462b6ab630d9890'
  fn: name()(string)
  is: ChainSwap.com Governance Token
  says: the token's name at the block
  for:
  - what
- id: permit
  source: '0x104a47b947708086988f5a67ebabfa7ff83acd21'
  file: ChainSwap/contracts/Factory_.sol
  lines:
  - 2660
  - 2662
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, 'permit INVALID_SIGNATURE');
  says: permit approves only when the ECDSA-recovered address equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x104a47b947708086988f5a67ebabfa7ff83acd21'
  file: ChainSwap/contracts/Factory_.sol
  lines:
  - 1145
  - 1146
  has: _approve(_msgSender(), spender, _allowances[_msgSender()][spender].add(addedValue));
  says: increaseAllowance sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-call
  call: '0x3b73c1b2ea59835cbfcadade5462b6ab630d9890'
  fn: increaseAllowance(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a direct increaseAllowance call succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: transfer-off
  source: '0x104a47b947708086988f5a67ebabfa7ff83acd21'
  file: ChainSwap/contracts/Factory_.sol
  lines:
  - 1087
  - 1088
  has: revert();
  says: transfer reverts unconditionally
  for:
  - what
- id: transferfrom-off
  source: '0x104a47b947708086988f5a67ebabfa7ff83acd21'
  file: ChainSwap/contracts/Factory_.sol
  lines:
  - 1125
  - 1126
  has: revert();
  says: transferFrom reverts unconditionally
  for:
  - what
- id: transfer-call
  call: '0x3b73c1b2ea59835cbfcadade5462b6ab630d9890'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: transfer reverts at the block
  for:
  - what
- id: transferfrom-call
  call: '0x3b73c1b2ea59835cbfcadade5462b6ab630d9890'
  fn: transferFrom(address,address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  - 0
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: transferFrom reverts at the block
  for:
  - what
- id: upgrade
  source: '0x3b73c1b2ea59835cbfcadade5462b6ab630d9890'
  file: AdminUpgradeabilityProxy.sol
  line: 203
  has: function upgradeTo(address newImplementation) external ifAdmin
  says: the proxy admin can replace the implementation
  for:
  - what
- id: admin
  storage: '0x3b73c1b2ea59835cbfcadade5462b6ab630d9890'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000035442a5eafb1dd68748e1279aac31be75d7ac1d6'
  says: the proxy admin is 0x35442a5e
  for:
  - what
- id: admin-live
  nonce: '0x35442a5eafb1dd68748e1279aac31be75d7ac1d6'
  min: 86
  says: the admin account has sent transactions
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
- who: r-3b73c1b2-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The proxy delegates to MappableToken (implementation slot holds 0x104a47b9). permit (Factory_.sol
    lines 2651-2663) builds the EIP-712 digest, recovers it with ecrecover, requires the result to equal owner and
    calls _approve. increaseAllowance (lines 1145-1148) sets the same allowance for msg.sender with no signature.
    transfer and transferFrom begin with revert() (lines 1087-1088, 1125-1126), so allowances cannot be spent at
    the block; the proxy admin (an account with 86 transactions) can upgrade the implementation with upgradeTo.
    INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-19 fits: permit recovers ECDSA and requires owner match (lines 2660-2662) with no ERC-1271 branch, increaseAllowance is the direct path, and the claims are backed by passing checks; INFORMATIONAL/liveness matches the migration-notice rule."
  claims: "5473d3ae64eb98ad16376e3987ff3fa6af7fb661826e792a6e610e5cc91d6a5f"
related: []
---

## What happens

ASAP lets a holder grant an allowance by ECDSA-signed permit or directly by increaseAllowance. An account with real code loses permit; an EIP-7702 delegation keeps it. Transfers are switched off for everyone; the admin can upgrade the code.

## Evidence

- [permit](https://etherscan.io/address/0x104a47b947708086988f5a67ebabfa7ff83acd21#code) approves the spender only when the ECDSA-recovered address equals the owner.
- [increaseAllowance](https://etherscan.io/address/0x104a47b947708086988f5a67ebabfa7ff83acd21#code) raises the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to MappableToken (implementation slot holds 0x104a47b9). permit (Factory_.sol lines 2651-2663) builds the EIP-712 digest, recovers it with ecrecover, requires the result to equal owner and calls _approve. increaseAllowance (lines 1145-1148) sets the same allowance for msg.sender with no signature. transfer and transferFrom begin with revert() (lines 1087-1088, 1125-1126), so allowances cannot be spent at the block; the proxy admin (an account with 86 transactions) can upgrade the implementation with upgradeTo.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 2651-2663).
- Ruled out: a fixed gas amount: permit calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: the bridge receive() function's signatory recovery is a different issue (a stored signer set) and is not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
