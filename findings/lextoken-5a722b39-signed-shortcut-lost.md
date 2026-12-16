---
id: lextoken-5a722b39-signed-shortcut-lost
format: 2
title: LexToken holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve still works for that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a722b3991f1f9be6a8da19aa3463d9591e53245'
  name: LexToken
  code: verified
  code_url: https://etherscan.io/address/0x9cc6beff59977fab7cdc77e4e899b313222c0053#code
  proxy_of: '0x9cc6beff59977fab7cdc77e4e899b313222c0053'
  copies: 2
  family: 613305ba73838a17b4bcf39fb628475e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call instead of permit before moving a holder account to real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x5a722b3991f1f9be6a8da19aa3463d9591e53245'
  file: browser/Untitled4.sol
  lines:
  - 171
  - 172
  has: require(signer != address(0) && signer == owner, "!signer");
  says: permit recovers the signer with ecrecover and requires it to equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x5a722b3991f1f9be6a8da19aa3463d9591e53245'
  file: browser/Untitled4.sol
  line: 173
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - action
- id: approve
  source: '0x5a722b3991f1f9be6a8da19aa3463d9591e53245'
  file: browser/Untitled4.sol
  lines:
  - 127
  - 128
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x5a722b3991f1f9be6a8da19aa3463d9591e53245'
  fn: name()(string)
  args: []
  is: I TEST IN PROD
  says: the clone is initialized and its token is named I TEST IN PROD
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
- who: r-5a722b39, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: LexToken clone I TEST IN PROD, permit ECDSA-only (lines 171-172), approve open
    (127-128); 112 tokens. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lextoken-5a722b39-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "9429f2c576e83e56efc19f3e1d1147c08d693b0f005f7910fc050f70926f01dd"
related: []
---

## What happens

This token, named I TEST IN PROD, lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x5a722b3991f1f9be6a8da19aa3463d9591e53245#code) recovers the signer with ecrecover and requires it to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the LexToken implementation 0x9cc6beff59977fab7cdc77e4e899b313222c0053 and was initialized (name I TEST IN PROD, supply 112 tokens). permit (lines 158-174) checks only the deadline, builds the EIP-2612 digest with nonces[owner]++, recovers the signer with ecrecover, requires it to be non-zero and equal to owner, then calls _approve(owner, spender, value). No pause flag, role or other guard sits on the path. approve (lines 127-130) sets the caller's own allowance with no signature, so the same act stays open by a direct call. There is no ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for owners with code: the source has no isValidSignature and no extcodesize.
- Ruled out: a lost act: approve, increaseAllowance and decreaseAllowance set the same allowance by a direct call, so nothing is locked.
- Ruled out: unused implementation: this address is the initialized clone, not the implementation; name() and totalSupply() answer at the block.
- Ruled out: a rated issue: nobody else holds a permit signature that the contract checks later; a permit is used once, at the moment it is submitted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
