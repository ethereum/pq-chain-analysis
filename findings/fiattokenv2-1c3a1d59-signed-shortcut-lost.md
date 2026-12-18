---
id: fiattokenv2-1c3a1d59-signed-shortcut-lost
format: 2
title: Token holders lose signed approvals after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed approvals; direct approve remains available under the same pause and
  blacklist rules.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c3a1d59ab4789284af9a7e8834e6d84d1ea1c7f'
  name: FiatTokenV2
  code: verified
  code_url: https://etherscan.io/address/0xb7277a6e95992041568d9391d09d0122023778a2#code
  proxy_of: '0xb7277a6e95992041568d9391d09d0122023778a2'
  copies: 3
  family: fe9b04296538d10dbab2a3731ef0189e
  upgradeable: 'yes'
  admin: '0x3f55534fce61474af125c19c752448dc225f081f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to switch to direct approve and transfer calls before moving their accounts to real code.
evidence_level: source
checks:
- id: implementation
  storage: '0x1c3a1d59ab4789284af9a7e8834e6d84d1ea1c7f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b7277a6e95992041568d9391d09d0122023778a2'
  says: The proxy runs the reviewed implementation.
  for:
  - notes
- id: permit
  source: '0xb7277a6e95992041568d9391d09d0122023778a2'
  file: FiatTokenV2.sol
  lines:
  - 2042
  - 2068
  has: _approve(owner, spender, value);
  says: Permit checks deadline, nonce and recovered holder before setting allowance.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xb7277a6e95992041568d9391d09d0122023778a2'
  file: FiatTokenV2.sol
  lines:
  - 2329
  - 2340
  has: external whenNotPaused notBlacklisted(owner) notBlacklisted(spender)
  says: External permit applies pause and blacklist checks before calling _permit.
  for:
  - justification
  - what
- id: digest
  source: '0xb7277a6e95992041568d9391d09d0122023778a2'
  file: FiatTokenV2.sol
  lines:
  - 1586
  - 1602
  has: return ECRecover.recover(digest, v, r, s);
  says: Typed data recovery delegates to the ECDSA helper without a contract-signature branch.
  for:
  - evidence-1
  - what
- id: recover
  source: '0xb7277a6e95992041568d9391d09d0122023778a2'
  file: FiatTokenV2.sol
  lines:
  - 1482
  - 1513
  has: address signer = ecrecover(digest, v, r, s);
  says: Recovery uses ecrecover and rejects a failed recovery.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xb7277a6e95992041568d9391d09d0122023778a2'
  file: FiatTokenV2.sol
  lines:
  - 799
  - 829
  has: _approve(msg.sender, spender, value);
  says: Direct approve sets caller allowance without a signature, with pause and blacklist guards.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xb7277a6e95992041568d9391d09d0122023778a2'
  file: FiatTokenV2.sol
  lines:
  - 863
  - 900
  has: _transfer(msg.sender, to, value);
  says: Direct transfer moves caller tokens subject to pause, blacklist and balance checks.
  for:
  - action
- id: paused
  call: '0x1c3a1d59ab4789284af9a7e8834e6d84d1ea1c7f'
  fn: paused()(bool)
  is: false
  says: The token is not paused at the pinned block.
  for:
  - what
- id: supply
  call: '0x1c3a1d59ab4789284af9a7e8834e6d84d1ea1c7f'
  fn: totalSupply()(uint256)
  is: 197712203052
  says: The proxy has positive token supply.
  for:
  - notes
- id: blacklist
  call: '0x1c3a1d59ab4789284af9a7e8834e6d84d1ea1c7f'
  fn: isBlacklisted(address)(bool)
  args:
  - '0xc2e8a2325f0215dd8b95b4e444821adae2ece3af'
  is: false
  says: The sampled account is not blacklisted; this is not a statement about every holder.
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
- who: r-1c3a1d59, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: FiatTokenV2 proxy permits signed approvals and direct approve under the same pause and blacklist
    guards. The proxy is not paused and has supply; account-specific guards remain disclosed. PQ-19 INFORMATIONAL
    concerns holder migration, with direct approvals and transfers as alternatives. Signed cancellation is explicitly
    excluded from the claimed direct substitutes. No corrections.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned proxy state and verified permit show ECDSA-only approvals beside direct approve with matching pause and blacklist guards; cancellation is expressly excluded."
  claims: "c18ae3652934d913afea3cdf43de6eb86b8f85ce002b0493bec40b20dea05b93"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned proxy state and verified permit show ECDSA-only approvals beside direct approve with matching pause and blacklist guards; cancellation is expressly excluded."
  claims: "c18ae3652934d913afea3cdf43de6eb86b8f85ce002b0493bec40b20dea05b93"
related: []
---

## What happens

This token accepts signed approvals through ECDSA. Under EIP-8151, holders moving to real code lose that shortcut but retain direct approve, subject to pause and blacklist rules. The token is not paused; EIP-7702 delegations retain recovery.

## Evidence

- [Permit](https://etherscan.io/address/0xb7277a6e95992041568d9391d09d0122023778a2#code) requires the recovered signer to equal the token holder before setting allowance.
- [Direct approve](https://etherscan.io/address/0xb7277a6e95992041568d9391d09d0122023778a2#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

The EIP-1967 proxy points to the reviewed FiatTokenV2 source. permit applies pause and blacklist modifiers, then _permit checks a caller-supplied deadline and the holder's sequential nonce. EIP712.recover hashes the typed data and ECRecover.recover uses ecrecover, rejecting a failed recovery. The recovered address must equal the owner argument before _approve writes allowance. There is no ERC-1271 branch. Direct approve writes the caller's allowance with the same pause and blacklist guards and no signature. The proxy has positive token supply and is not paused. A sample account is not blacklisted; account-specific guards still apply. No fixed sale window or allocation controls permit. Signed transfer and allowance authorizations also recover the user, use caller-supplied validity windows and unused nonces, and have direct transfer/allowance counterparts. cancelAuthorization requires a signature and is not represented as having a direct substitute.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: Unused implementation: this address is a proxy with totalSupply 197712203052, not the implementation address.
- Ruled out: ERC-1271 fallback: permit's recovery chain has none; direct approve is the alternative, not contract-signature validation.
- Ruled out: Permanent closure: paused is false; permit's deadline and nonce are per authorization, not a global expired window. Blacklist restrictions apply to individual accounts.
- Ruled out: Rechecked-later: permit checks and uses the approval in the same call. Signed authorizations can also be canceled by their authorizer (lines 1904-1926).
- Ruled out: Activation-only gas claim: no replay is supplied, and the recovery source has no explicit fixed gas budget; no execution or sender-gas result is claimed.
- Ruled out: No claim that the address holds no assets: scaffold value covers priced holdings only. No claim about use of other copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
