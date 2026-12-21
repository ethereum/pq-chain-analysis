---
id: authtoken-1975c098-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; the holder's direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1975c098e8c6b98a47d424897efe9c02c7b416f5'
  name: AuthToken
  code: verified
  code_url: https://etherscan.io/address/0x1975c098e8c6b98a47d424897efe9c02c7b416f5#code
  copies: 2
  family: ee5972718c8383ed58ad0cc6864527bc
  upgradeable: 'no'
  admin: '0xeeb0030f133166cf4c586c0fa0913451cdd2f18a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not permit, before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0x1975c098e8c6b98a47d424897efe9c02c7b416f5'
  file: contracts/tokens/AuthToken.sol
  line: 9
  has: contract AuthToken is
  says: the contract is named AuthToken
  for:
  - what
- id: permithdr
  source: '0x1975c098e8c6b98a47d424897efe9c02c7b416f5'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 49
  has: function permit(
  says: header of permit
  for:
  - evidence-1
  - what
- id: permit
  source: '0x1975c098e8c6b98a47d424897efe9c02c7b416f5'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 49
  - 68
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner before _approve
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1975c098e8c6b98a47d424897efe9c02c7b416f5'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 136
  has: function approve(address spender, uint256 amount)
  says: header of the direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approveact
  source: '0x1975c098e8c6b98a47d424897efe9c02c7b416f5'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 138
  has: _approve(owner, spender, amount);
  says: approve calls _approve for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x1975c098e8c6b98a47d424897efe9c02c7b416f5'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: supply
  call: '0x1975c098e8c6b98a47d424897efe9c02c7b416f5'
  fn: totalSupply()(uint256)
  is: '1998000000000000000000'
  says: total supply reads 1998000000000000000000
  for:
  - what
- id: compare
  source: '0x1975c098e8c6b98a47d424897efe9c02c7b416f5'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 65
  has: require(signer == owner
  says: permit requires the recovered signer to equal the owner
  for:
  - evidence-1
  - justification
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
- who: r-0x1975c098, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses permit; the holder''s direct
    approve call still works.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit line 65 require(signer == owner) after ECDSA.recover; no 1626ba7e in runtime; approve line 138 _approve(owner,...) with owner=_msgSender() (line 137); supply read."
  claims: "19b267484b3529e3ae6cdf0f50d581126cab3cc977ca5c89b42c047e384db8af"
related: []
---

## What happens

AuthToken's permit recovers the signer with ECDSA and compares it with the owner; the code has no ERC-1271 selector. The holder's direct approve call still works. Total supply reads 1998000000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x1975c098e8c6b98a47d424897efe9c02c7b416f5#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x1975c098e8c6b98a47d424897efe9c02c7b416f5#code) calls _approve with the caller as owner.

## Reviewer notes

### Mechanism

permit (check permit) recovers with ECDSA and requires the result to equal the owner argument; approve (check approveact) does the same act directly. The runtime has no 1626ba7e selector (no1271).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: the bytecode check no1271 finds no 1626ba7e selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
