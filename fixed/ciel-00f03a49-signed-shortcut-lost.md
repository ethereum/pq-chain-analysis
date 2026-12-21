---
id: ciel-00f03a49-signed-shortcut-lost
format: 2
title: Ciel permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses permit; approve from that account still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00f03a498e84586a181540d066852fa99ffe9586'
  name: Ciel
  code: verified
  code_url: https://etherscan.io/address/0x00f03a498e84586a181540d066852fa99ffe9586#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe671de24448378e585186fa9b5b780cf9c471172'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Holders should approve spenders by calling approve from their own account before moving that account to
  real code.
evidence_level: source
checks:
- id: ecr
  source: '0x00f03a498e84586a181540d066852fa99ffe9586'
  file: contracts/ERC20Permit.sol
  line: 102
  has: address signer = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x00f03a498e84586a181540d066852fa99ffe9586'
  file: contracts/ERC20Permit.sol
  line: 104
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: set
  source: '0x00f03a498e84586a181540d066852fa99ffe9586'
  file: contracts/ERC20Permit.sol
  line: 106
  has: _approve(owner, spender, value);
  says: a matching signature sets the allowance
  for:
  - what
- id: dl
  source: '0x00f03a498e84586a181540d066852fa99ffe9586'
  file: contracts/ERC20Permit.sol
  line: 83
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: the only guard before the signature is the deadline
  for:
  - what
- id: appr
  source: '0x00f03a498e84586a181540d066852fa99ffe9586'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 138
  has: _approve(owner, spender, amount);
  says: approve sets the allowance from the caller's own account
  for:
  - action
  - justification
- id: live
  call: '0x00f03a498e84586a181540d066852fa99ffe9586'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: the token has supply at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00f03a49, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: permit accepts only an ecrecover match, so a holder whose
    account takes real code loses permit while approve from that account still works; live as read (only a deadline
    guards it).'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:75-106) uses only ecrecover, requires signer == owner, has only a deadline guard; Ciel does not override approve; no pause or isValidSignature in source."
  claims: "230d8ab3ad016e4f6cf9288a5a04fe6e471157111f84586d775c043d9eb86813"
related: []
---

## What happens

Ciel is a token whose permit sets an allowance when the owner's ECDSA signature recovers to the owner. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Permit runs now, limited only by its deadline.

## Evidence

- [permit](https://etherscan.io/address/0x00f03a498e84586a181540d066852fa99ffe9586#code) recovers the signer with ecrecover and requires it to equal the owner.

## Reviewer notes

### Mechanism

ecr and cmp: permit recovers the signer and requires it to equal the owner; set: it then sets the allowance. appr: approve sets the allowance from the caller's own account. dl: the only time guard. live: the token has supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: ecr and cmp show only ecrecover is used, with no other signature path.
- Ruled out: A closed path: dl shows only a deadline guard and live shows a nonzero supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
