---
id: vytoken-40e5a14e-signed-shortcut-lost
format: 2
title: VYToken holders lose signed approvals once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only for a holder that moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40e5a14e1d151f34fea6b8e6197c338e737f9bf2'
  name: VYToken
  code: verified
  code_url: https://etherscan.io/address/0x40e5a14e1d151f34fea6b8e6197c338e737f9bf2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 50
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Approve spenders with a direct approve call instead of a signed permit after moving the account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x40e5a14e1d151f34fea6b8e6197c338e737f9bf2'
  file: contracts/token/VYToken.sol
  lines:
  - 289
  - 290
  has: require(recoveredAddress != address(0) && recoveredAddress == owner
  says: permit accepts only a signature that recovers to the owner, with no ERC-1271 fallback
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x40e5a14e1d151f34fea6b8e6197c338e737f9bf2'
  file: contracts/token/VYToken.sol
  lines:
  - 284
  - 294
  has: _approve(owner, spender, amount);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0x40e5a14e1d151f34fea6b8e6197c338e737f9bf2'
  file: contracts/lib/token/ERC20/ERC20.sol
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve lets the holder set the same allowance by a direct call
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
- who: r-40e5a14e-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: permit (VYToken.sol, lines 284-294) hashes owner, spender, amount and the owner''s nonce under
    the EIP-712 domain, recovers the signer with ecrecover, requires it to equal owner, bumps the nonce and calls
    _approve. approve (ERC20.sol, lines 136-140) sets the same allowance for msg.sender directly. INFORMATIONAL
    PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks pass: permit requires ecrecover result == owner with no ERC-1271 path, and approve sets the same allowance directly, which is PQ-19 (migration notice, INFORMATIONAL). Header facts and field limits hold."
  claims: "02e09aa0563d3ad64c8a04353ab23a337d71f2c5323503e34a027261a4df240d"
related: []
---

## What happens

VYToken's permit sets an allowance when the holder's ECDSA signature recovers to the holder's address. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and the holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x40e5a14e1d151f34fea6b8e6197c338e737f9bf2#code) compares the ecrecover result with the owner and has no ERC-1271 path.

## Reviewer notes

### Mechanism

permit (VYToken.sol, lines 284-294) hashes owner, spender, amount and the owner's nonce under the EIP-712 domain, recovers the signer with ecrecover, requires it to equal owner, bumps the nonce and calls _approve. approve (ERC20.sol, lines 136-140) sets the same allowance for msg.sender directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 284-294).
- Ruled out: a fixed gas amount for the recovery: permit uses the ecrecover builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
