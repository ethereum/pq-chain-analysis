---
id: atoken-f7303119-signed-shortcut-lost
format: 2
title: Alpha Gold holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving to real code loses permit; approve by a direct call keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7303119e4e58c1f912cfc39d30f0167429a3dc2'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x274930732544ade21c753308d890d580ece5d262#code
  proxy_of: '0x274930732544ade21c753308d890d580ece5d262'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7d5a883f0c4b890a82e06e9d0f1253772df6f5db'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, once your account takes real code.
evidence_level: source
checks:
- id: name
  call: '0xf7303119e4e58c1f912cfc39d30f0167429a3dc2'
  fn: name()(string)
  is: Alpha Gold
  says: the proxy is initialized as the Alpha Gold token
  for:
  - what
- id: supply
  call: '0xf7303119e4e58c1f912cfc39d30f0167429a3dc2'
  fn: totalSupply()(uint256)
  is: '10000000000000000000'
  says: the token has a supply of 10 tokens at the block
  for:
  - notes
- id: paused
  call: '0xf7303119e4e58c1f912cfc39d30f0167429a3dc2'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: recover
  source: '0x274930732544ade21c753308d890d580ece5d262'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: match
  source: '0x274930732544ade21c753308d890d580ece5d262'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: _approve(owner, spender, value);
  says: permit requires the recovered signer to equal the holder, then sets the allowance
  for:
  - evidence-1
  - what
- id: approve
  source: '0x274930732544ade21c753308d890d580ece5d262'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: address owner = _msgSender();
  says: approve sets the caller's allowance by a direct call, without a signature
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
- who: r-f7303119, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Alpha Gold (XAUa) proxy: permit checks the holder only with ECDSA.recover and has no ERC-1271
    path; approve stays open as a direct call. LOW to INFORMATIONAL: a migration notice for holders. The refuter
    agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder with ECDSA.recover only and approve sets the same allowance with no signature; both are backed by source checks at the verified implementation. INFORMATIONAL fits a holder-side migration notice with a direct path open."
  claims: "5bafba43d772c5b4cf2b2bc6f4adc8e4d60c5b1eeb4d7e211876cfd1f0c6b357"
related: []
---

## What happens

The Alpha Gold (XAUa) token lets a holder approve a spender by a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses that permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x274930732544ade21c753308d890d580ece5d262#code) recovers the signer with ECDSA and requires it to equal the holder before it sets the allowance.
- [approve](https://etherscan.io/address/0x274930732544ade21c753308d890d580ece5d262#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to the AToken implementation, which inherits OpenZeppelin 5.4 ERC20PermitUpgradeable. permit (lines 46-70) builds the EIP-712 hash, calls ECDSA.recover (line 64), reverts when the recovered address differs from owner (line 65) and then calls _approve(owner, spender, value) (line 69). ECDSA.recover calls the ecrecover precompile and has no ERC-1271 branch, so under EIP-8151 a holder whose account has real code cannot produce a permit. ERC20Upgradeable.approve (lines 143-147) sets the same allowance for msg.sender. The token is initialized (name Alpha Gold, symbol XAUa), not paused and has a supply of 10 tokens at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit uses ECDSA.recover only (line 64).
- Ruled out: an unused implementation: this proxy is initialized, with name Alpha Gold, a supply of 10e18 and an owner set at the block.
- Ruled out: a closed path: paused() is false at the block, and permit has no pause guard; transferFrom checks pause and the blacklist, which do not depend on how the allowance was set.
- Ruled out: a break with nobody migrating: permit forwards all gas to the recovery, no fixed gas amount is in this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
