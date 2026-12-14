---
id: sharetoken-7ecd171b-signed-shortcut-lost
format: 2
title: Token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA signature; approve is the direct path, so a holder loses only the off-chain
  shortcut.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ecd171b1d5dfbe7ac9f7a4b663bd1fdb9c196fd'
  name: ShareToken
  code: verified
  code_url: https://etherscan.io/address/0x31748d4e5da7db4db5880df22b1c4462e0a69361#code
  proxy_of: '0x31748d4e5da7db4db5880df22b1c4462e0a69361'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to set allowances with approve, not permit, before moving their account to real code.
evidence_level: source
checks:
- id: permit
  source: '0x31748d4e5da7db4db5880df22b1c4462e0a69361'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.6.1/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 66
  has: ECDSA.recover(hash, v, r, s)
  says: permit recovers the signer with ECDSA and compares it with the owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x31748d4e5da7db4db5880df22b1c4462e0a69361'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.6.1/token/ERC20/ERC20Upgradeable.sol
  line: 143
  has: function approve(address spender, uint256 value)
  says: approve is the direct path to the same allowance
  for:
  - action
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
- who: r-7ecd171b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: permit recovers the signer with ECDSA only, no ERC-1271 branch;
    approve stays a direct call.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and reverts unless signer == owner (ERC20PermitUpgradeable.sol:64-66); ShareToken has no ERC-1271 branch and does not override approve (ERC20Upgradeable.sol:143)."
  claims: "87a278ebb171e5f8b08abecf09c2f6765f97bfc06f3be55d2a058d5aa9ca1a6a"
related: []
---

## What happens

The token's permit recovers the signer with ECDSA and compares it with the owner; it never asks the owner's account. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. Approve by direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x31748d4e5da7db4db5880df22b1c4462e0a69361#code) recovers the signer with ECDSA and reverts unless it equals the owner.

## Reviewer notes

### Mechanism

The proxy runs the implementation named in its EIP-1967 slot. permit (ERC20PermitUpgradeable.sol, lines 47-66) hashes the typed data, recovers the signer with ECDSA.recover and reverts unless it equals owner, then calls _approve. There is no ERC-1271 branch. approve (ERC20Upgradeable.sol, line 143) sets an allowance from the caller directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit has none (lines 47-66).
- Ruled out: direct path: approve is open to the holder by a direct call, so nothing is locked.
- Ruled out: not a bare implementation: this address is the proxy, its EIP-1967 slot names the implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
