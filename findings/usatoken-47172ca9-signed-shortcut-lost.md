---
id: usatoken-47172ca9-signed-shortcut-lost
format: 2
title: USA Token holders whose accounts take real code lose the permit shortcut
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only ECDSA; a holder that moves to real code still approves directly, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47172ca995e17d62a4bedfaedfd27c9873b6f02c'
  name: USAToken
  project: manifest-finance
  code: verified
  code_url: https://etherscan.io/address/0x082f240555f8ea2ec30d123485ce9dc2c78c9998#code
  proxy_of: '0x082f240555f8ea2ec30d123485ce9dc2c78c9998'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve instead of permit before their accounts take real code, or add ERC-1271 to permit.
evidence_level: source
checks:
- id: name
  call: '0x47172ca995e17d62a4bedfaedfd27c9873b6f02c'
  fn: name()(string)
  is: USA Token
  says: the token's name read through the proxy
  for:
  - what
- id: supply
  call: '0x47172ca995e17d62a4bedfaedfd27c9873b6f02c'
  fn: totalSupply()(uint256)
  is: '100000000000000'
  says: 100,000,000 USA (6 decimals) exist at the block
  for:
  - what
- id: paused
  call: '0x47172ca995e17d62a4bedfaedfd27c9873b6f02c'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: permit
  source: '0x082f240555f8ea2ec30d123485ce9dc2c78c9998'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  lines:
  - 175
  - 181
  has: if (block.timestamp > deadline) revert PermitDeadlineExpired();
  says: permit has no pause or role modifier and checks only the deadline before the signature
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x082f240555f8ea2ec30d123485ce9dc2c78c9998'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  lines:
  - 206
  - 209
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) revert InvalidPermitSignature();
  says: the signature is recovered with ecrecover and must equal the owner before the allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x082f240555f8ea2ec30d123485ce9dc2c78c9998'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  lines:
  - 91
  - 93
  has: $.allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x082f240555f8ea2ec30d123485ce9dc2c78c9998'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271 isValidSignature
  for:
  - justification
  - what
- id: team
  source: '0x082f240555f8ea2ec30d123485ce9dc2c78c9998'
  file: contracts/ush/USAToken.sol
  line: 9
  has: '@author Manifest Finance'
  says: the verified source names Manifest Finance as the token's author
  for:
  - project
- id: uups-role
  source: '0x082f240555f8ea2ec30d123485ce9dc2c78c9998'
  file: contracts/ush/USHTokenBase.sol
  line: 252
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(UPGRADER_ROLE)
  says: upgrades are authorized only for the upgrader role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-47172ca9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USA Token proxy (Manifest Finance): permit accepts only ECDSA, no ERC-1271; a holder whose account
    takes real code loses permit and keeps approve. INFORMATIONAL PQ-19; live. Refuter agreed; after verification
    a source check of the upgrade role was added.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (SolmateERC20Upgradeable.sol:175-210) is ECDSA-only, unguarded and not overridden; approve (91-93) does the same act directly; paused() false at the block: live"
  claims: "3d9e9948ccdb51070bed6d2116dcaeffeffa39713d345448672af3708166e196"
related: []
---

## What happens

USA Token lets a holder approve a spender by ECDSA permit or by calling approve; permit never asks ERC-1271. Permit has no pause or allowlist guard and is live at the block; a holder whose account takes real code loses it (an EIP-7702 delegation keeps it).

## Evidence

- [permit](https://etherscan.io/address/0x082f240555f8ea2ec30d123485ce9dc2c78c9998#code) recovers the owner's address with ECDSA only and reverts unless it matches.
- [approve](https://etherscan.io/address/0x082f240555f8ea2ec30d123485ce9dc2c78c9998#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to USAToken. permit (SolmateERC20Upgradeable.sol lines 175-211) checks only the deadline (181), the low-s bound (202) and the signature: ecrecover on (v, r, s) (206) must return the owner named in the call (207); then it sets the allowance (209). No whenNotPaused, auth-manager or role check is on this path; USHTokenBase overrides transfer and transferFrom with those guards but not permit or approve. approve (91-93) sets the caller's allowance directly. At the block the token is not paused, holds 100,000,000 USA of supply, and is upgradeable through UUPS by the upgrader role.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation's runtime code has neither 0x1626ba7e nor 0x20c13b0b, and permit asks no contract.
- Ruled out: an unused implementation: this proxy is initialized (name and supply read through it); the implementation behind it is not filed.
- Ruled out: a rated issue: ecrecover is called by Solidity with all gas, no gas amount is fixed, and no signature is checked later than the call that uses it.
- Ruled out: a closed path: permit carries no pause or phase guard; paused() is false at the block, and a pause would stop transferFrom, not permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
