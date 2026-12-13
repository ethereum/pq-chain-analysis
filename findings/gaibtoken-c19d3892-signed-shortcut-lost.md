---
id: gaibtoken-c19d3892-signed-shortcut-lost
format: 2
title: GAIB holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a holder moves to real code; approve by direct call still works, nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc19d38925f9f645337b1d1f37baf3c0647a48e50'
  name: GAIBToken
  project: gaib
  code: verified
  code_url: https://etherscan.io/address/0x298d71b2934cf62407e2917141036d762a4b2f59#code
  proxy_of: '0x298d71b2934cf62407e2917141036d762a4b2f59'
  copies: 1
  upgradeable: 'yes'
  admin: '0x959872bc7c76b2e322ca4201c24bca774068ef7b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code, and to call approve directly before relying
  on it.
evidence_level: source
checks:
- id: recover
  source: '0x298d71b2934cf62407e2917141036d762a4b2f59'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x298d71b2934cf62407e2917141036d762a4b2f59'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xc19d38925f9f645337b1d1f37baf3c0647a48e50'
  fn: totalSupply()(uint256)
  is: '949394147282506000000000000'
  says: the token has holders' tokens in circulation at the block
  for:
  - whose
- id: unpaused
  call: '0xc19d38925f9f645337b1d1f37baf3c0647a48e50'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: team
  source: '0x298d71b2934cf62407e2917141036d762a4b2f59'
  file: src/GAIBToken.sol
  line: 14
  has: Upgradeable ERC20 token for GAIB
  says: the verified source names GAIB as the token's team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c19d3892, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GAIB token proxy (implementation 0x298d...2f59): permit uses plain ecrecover against the owner,
    no ERC-1271; direct approve still works, not paused. Breaks only if a holder moves to real code. LOW to INFORMATIONAL,
    PQ-19 migration notice. Project gaib from the NatSpec line. Refuter agrees.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ECDSA only (ERC20PermitUpgradeable.sol:64-69, no ERC-1271) beside direct approve (ERC20Upgradeable.sol:143-147): exactly PQ-19; all five checks ok at block 26438999"
  claims: "c3559e0485f2c3024e5e35efa43e96dc533a9d1a4c0b2ec2d73abcdc651ab306"
related: []
---

## What happens

The GAIB token lets a holder approve a spender with an ECDSA permit signature, or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x298d71b2934cf62407e2917141036d762a4b2f59#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x298d71b2934cf62407e2917141036d762a4b2f59#code) sets the caller's allowance directly, without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to GAIBToken, which inherits OpenZeppelin ERC20PermitUpgradeable. permit (lines 47-70) builds the EIP-712 hash, recovers the signer with ECDSA.recover and reverts unless it equals owner, then calls _approve. approve in ERC20Upgradeable (lines 143-147) sets the caller's own allowance with no signature. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that holder; approve, transfer and transferFrom are unaffected. At the block the token is not paused, its supply is about 949 million GAIB, and the owner (a contract account) can upgrade it through UUPS _authorizeUpgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 47-70), so the signed path is lost rather than kept.
- Ruled out: a closed path: paused() is false and the supply is not zero at the block, so permit is live.
- Ruled out: a rated issue: the signature is used once by permit itself and nothing checks it again later; no fixed gas amount is given to the recovery (OpenZeppelin ECDSA uses the ecrecover builtin with all gas).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
