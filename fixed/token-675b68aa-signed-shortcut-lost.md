---
id: token-675b68aa-signed-shortcut-lost
format: 2
title: FUEL holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only signed shortcuts stop for holders who move to real code; approve and delegate still work directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x675b68aa4d9c2d3bb3f0397048e62e6b7192079c'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x4ced0596344b58dd3b11ffc621da85f7f57a5972#code
  proxy_of: '0x4ced0596344b58dd3b11ffc621da85f7f57a5972'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and delegate directly, not permit or delegateBySig, once their accounts take
  real code.
evidence_level: source
checks:
- id: name
  call: '0x675b68aa4d9c2d3bb3f0397048e62e6b7192079c'
  fn: name()(string)
  is: FUEL
  says: the proxy is the FUEL token
  for:
  - what
- id: supply
  call: '0x675b68aa4d9c2d3bb3f0397048e62e6b7192079c'
  fn: totalSupply()(uint256)
  is: '10625000024000000000'
  says: the token is initialized and has holders' supply outstanding
  for:
  - whose
- id: permit
  source: '0x4ced0596344b58dd3b11ffc621da85f7f57a5972'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x4ced0596344b58dd3b11ffc621da85f7f57a5972'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 157
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegsig
  source: '0x4ced0596344b58dd3b11ffc621da85f7f57a5972'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 165
  - 184
  has: address signer = ECDSA.recover(
  says: delegateBySig delegates the votes of the ECDSA-recovered signer
  for:
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x4ced0596344b58dd3b11ffc621da85f7f57a5972'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 157
  - 159
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-675b68aa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FUEL token proxy: permit and delegateBySig accept only an ECDSA signature, no ERC-1271; direct
    approve and delegate still work, nothing locked. Breaks only if a holder moves to real code. LOW to INFORMATIONAL,
    PQ-19 migration notice. Project left empty: no source line names the team. Refuter agrees.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit (ERC20PermitUpgradeable.sol:66-67) and delegateBySig (VotesUpgradeable.sol:165-184) recover by ECDSA; approve/delegate act for msg.sender; no ERC-1271 path; proxy initialized with FUEL supply"
  claims: "073fd34fc1277675a0df5a259c655afd00cdee8d7fded31bf7f3714482ad91f8"
related: []
---

## What happens

The FUEL token lets a holder approve a spender by an ECDSA permit and delegate votes by an ECDSA signature. A holder whose account takes real code loses both signed paths; an EIP-7702 delegation keeps working, and approve and delegate still work by direct call.

## Evidence

- [permit](https://etherscan.io/address/0x4ced0596344b58dd3b11ffc621da85f7f57a5972#code) approves only if the ECDSA signer equals the owner; approve needs no signature.
- [delegateBySig](https://etherscan.io/address/0x4ced0596344b58dd3b11ffc621da85f7f57a5972#code) delegates for the ECDSA signer; delegate does the same for the caller.

## Reviewer notes

### Mechanism

The proxy runs Token (OpenZeppelin ERC20Permit, ERC20Votes, ERC1363, AccessControl, UUPS). permit (ERC20PermitUpgradeable lines 49-72) recovers the signer with ECDSA.recover (ecrecover, all gas forwarded) and requires it to equal owner, then calls _approve. delegateBySig (VotesUpgradeable lines 165-184) recovers the signer and delegates its votes. Under EIP-8151 a holder whose account has real code recovers nothing, so both revert for it. approve (ERC20Upgradeable line 155) and delegate (VotesUpgradeable line 157) do the same act for msg.sender with no signature. The proxy is initialized and in use: name FUEL, totalSupply 10,625,000,024 tokens (9 decimals) at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: none in the token's sources, so a holder with code is not asked another way; the direct calls remain.
- Ruled out: unused implementation: this address is the initialized proxy (name FUEL, nonzero totalSupply), not the implementation.
- Ruled out: a gas limit fixed in code: ECDSA.recover uses Solidity ecrecover, which forwards all gas.
- Ruled out: a signature held by another party and checked later: permit and delegateBySig act at once on the signer's own approval or votes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
