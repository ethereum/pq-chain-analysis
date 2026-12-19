---
id: atoken-1c079395-signed-shortcut-lost
format: 2
title: AToken holders moving to real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder moving to real code loses permit under EIP-8151, but can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c07939578df14effc9ad510e486db9b1168577c'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x239cfc7d36a47e43ed6e1c41d887c5a81eb93eb2#code
  proxy_of: '0x239cfc7d36a47e43ed6e1c41d887c5a81eb93eb2'
  copies: 3
  family: 01191ad8c5a49c4f2adb934665bd9a54
  upgradeable: 'yes'
  admin: '0x62e1c00a1a69712b0168f656367517886a0e0ae1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to switch from permit to direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: implementation
  storage: '0x1c07939578df14effc9ad510e486db9b1168577c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000239cfc7d36a47e43ed6e1c41d887c5a81eb93eb2'
  says: The proxy runs the checked implementation.
  for:
  - what
- id: inherit
  source: '0x239cfc7d36a47e43ed6e1c41d887c5a81eb93eb2'
  file: project/contracts/AToken/AToken.sol
  lines:
  - 21
  - 28
  has: ERC20PermitUpgradeable
  says: AToken inherits the permit implementation.
  for:
  - what
- id: permit
  source: '0x239cfc7d36a47e43ed6e1c41d887c5a81eb93eb2'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 70
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: Permit checks deadline, nonce and recovered holder before approving.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x239cfc7d36a47e43ed6e1c41d887c5a81eb93eb2'
  file: npm/@openzeppelin/contracts@5.4.0/utils/cryptography/ECDSA.sol
  lines:
  - 143
  - 163
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery uses the precompile and rejects failed recovery.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x239cfc7d36a47e43ed6e1c41d887c5a81eb93eb2'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: Direct approve writes the caller's allowance without recovery.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0x239cfc7d36a47e43ed6e1c41d887c5a81eb93eb2'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 297
  - 309
  has: $._allowances[owner][spender] = value;
  says: Approval writes allowance after address validation, without transfer restrictions.
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: name
  call: '0x1c07939578df14effc9ad510e486db9b1168577c'
  fn: name()(string)
  is: AlphaToken Gold(Do not use)
  says: The token metadata carries a do-not-use warning.
  for:
  - notes
- id: supply
  call: '0x1c07939578df14effc9ad510e486db9b1168577c'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000
  says: The proxy reports a nonzero token supply.
  for:
  - notes
- id: paused
  call: '0x1c07939578df14effc9ad510e486db9b1168577c'
  fn: paused()(bool)
  is: false
  says: The token is not paused at the block.
  for:
  - notes
- id: domain
  call: '0x1c07939578df14effc9ad510e486db9b1168577c'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x5e39b25abc6707bf29593ed85830ceca6bdef40e91824da807e9c64f29696dee'
  says: The proxy exposes its permit domain separator.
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
- who: r-1c079395, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AToken proxy inherits permit and direct approve with a shared allowance writer; transfer restrictions
    do not gate approval creation. The name warning alone proves no retirement, and the proxy reports supply. PQ-19
    INFORMATIONAL replaces LOW because holders must migrate to lose permit; prepare direct approvals. No corrections.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The pinned proxy target inherits permit without overriding approval; signed and direct entries share allowance state independently of transfer restrictions."
  claims: "acde40902c3490315c4ec86727ac57b40c2199c161eaa639e880c29b33b197c3"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The pinned proxy target inherits permit without overriding approval; signed and direct entries share allowance state independently of transfer restrictions."
  claims: "acde40902c3490315c4ec86727ac57b40c2199c161eaa639e880c29b33b197c3"
related: []
---

## What happens

AToken lets holders approve spending with an ECDSA permit. Under EIP-8151, holders moving to real code lose permit but retain direct approve calls. EIP-7702 delegations keep the signed path.

## Evidence

- [permit](https://etherscan.io/address/0x239cfc7d36a47e43ed6e1c41d887c5a81eb93eb2#code) recovers the holder's signature before setting the allowance.
- [approve](https://etherscan.io/address/0x239cfc7d36a47e43ed6e1c41d887c5a81eb93eb2#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

The proxy points to the checked AToken implementation. AToken inherits ERC20PermitUpgradeable without overriding permit, approve or _approve. permit checks a caller-supplied deadline, consumes the holder nonce, hashes the typed data, and compares ECDSA.recover with the holder before writing allowance. ECDSA uses ecrecover and rejects unsuccessful recovery. approve sets the same allowance for msg.sender. Neither approval path has pause, blacklist, compliance, supply or balance guards; those restrictions apply to transfers rather than allowance creation. The proxy reports a nonzero supply and a domain separator. Its name includes 'Do not use'; this alone does not establish permanent retirement or disable approvals.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271 fallback: the complete permit path uses ECDSA only.
- Ruled out: Own-signature-only exit: direct approve provides the same allowance operation without recovery.
- Ruled out: Implementation-only address: this address is a proxy with token metadata, supply and a domain separator.
- Ruled out: Permanent closure: neither inherited approval entry point has a pause or compliance gate, and the token reports paused=false.
- Ruled out: Rated gas issue: source uses Solidity ecrecover without an explicit fixed gas budget; no replay evidence was supplied. No sender-gas conclusion is made.
- Ruled out: Retirement is not established by the token name warning. No claim of current user activity or asset ownership is made.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
