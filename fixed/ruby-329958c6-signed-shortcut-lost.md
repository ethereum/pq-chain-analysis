---
id: ruby-329958c6-signed-shortcut-lost
format: 2
title: RUBY holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder with real code still calls approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x329958c6b828c32aef708264cec88d0e0d08c930'
  name: RUBY
  code: verified
  code_url: https://etherscan.io/address/0x329958c6b828c32aef708264cec88d0e0d08c930#code
  copies: 1
  upgradeable: 'no'
  admin: '0x86d3ef38baf892fd8c02730baa4cdfbd4df6685b'
value:
  usd: 111
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call before moving an account to real code, not by permit.
evidence_level: source
checks:
- id: permit
  source: '0x329958c6b828c32aef708264cec88d0e0d08c930'
  file: RUBY.sol
  line: 752
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit approves only when the recovered signer is the owner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x329958c6b828c32aef708264cec88d0e0d08c930'
  file: RUBY.sol
  line: 837
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover and no ERC-1271 fallback
  for:
  - what
- id: approve
  source: '0x329958c6b828c32aef708264cec88d0e0d08c930'
  file: RUBY.sol
  lines:
  - 430
  - 431
  has: _approve(_msgSender(), spender, amount);
  says: approve lets the holder set its own allowance by a direct call
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-329958c6-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: permit (lines 689-756) builds the EIP-712 hash, calls _recover (ecrecover with all gas, line
    837), requires signer == owner (line 752), then increments the nonce and calls _approve. The ERC-20 approve
    (lines 430-433) sets the caller''s own allowance without a signature. INFORMATIONAL PQ-19 (was LOW), as the
    author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers the holder by plain ecrecover with no ERC-1271 or code branch (lines 752, 837), and approve (430-431) stays open by direct call: a PQ-19 migration notice at INFORMATIONAL, backed by passing source checks."
  claims: "187c8f32b8aedb24f7f87ab1073340f004b8a0057d99126c73eb61ce07f14e00"
related: []
---

## What happens

RUBY's permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code can no longer use permit; it can still call approve itself, and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x329958c6b828c32aef708264cec88d0e0d08c930#code) requires the recovered signer to equal the owner before it approves.

## Reviewer notes

### Mechanism

permit (lines 689-756) builds the EIP-712 hash, calls _recover (ecrecover with all gas, line 837), requires signer == owner (line 752), then increments the nonce and calls _approve. The ERC-20 approve (lines 430-433) sets the caller's own allowance without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 748-756).
- Ruled out: a fixed gas amount for the recovery: _recover calls ecrecover directly (line 837).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
