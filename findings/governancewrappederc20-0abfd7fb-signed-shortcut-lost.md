---
id: governancewrappederc20-0abfd7fb-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move to real code lose the signed path; approve and delegate stay open to them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0abfd7fbb9f6240b99ee20a22b775f4d25f6f0d0'
  name: GovernanceWrappedERC20
  code: verified
  code_url: https://etherscan.io/address/0xb5a08012c033b8a924dba08845fbec55cff9374a#code
  proxy_of: '0xb5a08012c033b8a924dba08845fbec55cff9374a'
  copies: 26
  family: 117c09ecc1b0cb785fb255c54181f408
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that once their accounts take real code they must call approve and delegate directly instead
  of signing.
evidence_level: source
checks:
- id: permit-recover
  source: '0xb5a08012c033b8a924dba08845fbec55cff9374a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: delegate-recover
  source: '0xb5a08012c033b8a924dba08845fbec55cff9374a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 182
  - 189
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates its votes
  for:
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xb5a08012c033b8a924dba08845fbec55cff9374a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets an allowance for the caller without a signature
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0xb5a08012c033b8a924dba08845fbec55cff9374a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 166
  - 167
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: underlying
  call: '0x0abfd7fbb9f6240b99ee20a22b775f4d25f6f0d0'
  fn: underlying()(address)
  args: []
  is: '0x777791c4d6dc2ce140d00d2828a7c93503c67777'
  says: the clone is initialized with an underlying token
  for:
  - what
- id: name
  call: '0x0abfd7fbb9f6240b99ee20a22b775f4d25f6f0d0'
  fn: name()(string)
  args: []
  is: Governance Hyperithm USDC
  says: the clone has its own name
  for:
  - what
- id: supply
  call: '0x0abfd7fbb9f6240b99ee20a22b775f4d25f6f0d0'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no wrapped tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0abfd7fb, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GovernanceWrappedERC20 clone (Governance Hyperithm USDC): permit and delegateBySig accept only ECDSA,
    beside direct approve and delegate: PQ-19, INFORMATIONAL. Zero supply and none of its underlying at the block.
    Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:71-72) and delegateBySig (ERC20VotesUpgradeable.sol:182-189) are ECDSA-only, approve and delegate stay open by direct call; supply 0 read"
  claims: "0924731ce3e1ee9cd528288628b1f01f73e6f3a4a3da80d65397e0d7ab457804"
related: []
---

## What happens

This token wraps an ERC-20 for voting and accepts ECDSA signatures for permit and delegateBySig. A holder whose account takes real code can no longer use those signatures; an EIP-7702 delegation keeps working. The holder can still call approve and delegate directly. No wrapped tokens exist yet.

## Evidence

- [permit](https://etherscan.io/address/0xb5a08012c033b8a924dba08845fbec55cff9374a#code) recovers the signer with ECDSA and requires it to equal the owner.
- [delegateBySig](https://etherscan.io/address/0xb5a08012c033b8a924dba08845fbec55cff9374a#code) delegates the votes of the ECDSA-recovered signer; delegate does the same for the caller.

## Reviewer notes

### Mechanism

The address is a minimal clone of GovernanceWrappedERC20. permit (ERC20PermitUpgradeable, lines 56-75) recovers the signer with ECDSAUpgradeable.recover and requires signer == owner before _approve. delegateBySig (ERC20VotesUpgradeable, lines 173-190) recovers the signer with ECDSA and delegates that signer's votes. Neither path asks a signer with code through ERC-1271. The same acts are open by direct call: approve (ERC20Upgradeable, lines 141-145) approves for msg.sender, delegate (ERC20VotesUpgradeable, lines 166-168) delegates for msg.sender. The clone is initialized (name and underlying are set) but totalSupply is 0 at the block, so no holder has anything at stake today; anyone can mint by wrapping the underlying token through depositFor.

### Checks

- Header facts: this address alone, at block 26,438,999; 26 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig call only ECDSAUpgradeable.recover.
- Ruled out: an unused implementation: this address is an initialized clone with its own name and underlying token.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards all gas.
- Ruled out: a signature checked later: both signatures are used in the call that checks them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
