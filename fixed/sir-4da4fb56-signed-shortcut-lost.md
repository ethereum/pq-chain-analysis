---
id: sir-4da4fb56-signed-shortcut-lost
format: 2
title: SIR holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder moving to real code loses permit only; approve still does the same by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4da4fb565dcd5d5c5db495205c109ba983a8aba2'
  name: SIR
  code: verified
  code_url: https://etherscan.io/address/0x4da4fb565dcd5d5c5db495205c109ba983a8aba2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 830
  basis: held
activity:
  txs_90d: 198
impact: liveness
action: Tell holders to approve spenders directly with approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x4da4fb565dcd5d5c5db495205c109ba983a8aba2'
  file: src/Staker.sol
  line: 242
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4da4fb565dcd5d5c5db495205c109ba983a8aba2'
  file: src/Staker.sol
  line: 255
  has: recoveredAddress != owner) revert InvalidSigner();
  says: the recovered address must be the owner
  for:
  - evidence-1
  - what
- id: approve
  source: '0x4da4fb565dcd5d5c5db495205c109ba983a8aba2'
  file: src/Staker.sol
  lines:
  - 171
  - 172
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4da4fb56, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SIR (verified): its permit recovers the holder''s ECDSA signature with ecrecover and has no ERC-1271
    path; approve gives the same allowance directly, so a holder with real code loses only the signed shortcut.
    Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the owner (Staker.sol 242, 255), and approve (171-172) sets the same allowance by a direct call, so this is a PQ-19 migration notice: INFORMATIONAL, impact liveness. The action follows from the approve check."
  claims: "1ed326419d636d7e7f298a10f71373d5472f351475637aa639ce606d2e6b0622"
related: []
---

## What happens

SIR lets a holder grant an allowance with a signed permit, checked with ECDSA against the holder's address. Once a holder's account takes real code, its permit signatures stop counting; an EIP-7702 delegation keeps working, and approve still works by a direct call.

## Evidence

- [permit](https://etherscan.io/address/0x4da4fb565dcd5d5c5db495205c109ba983a8aba2#code) recovers the signer with ecrecover and requires it to be the owner; approve sets the caller's allowance directly.

## Reviewer notes

### Mechanism

Staker.permit (lines 228-261) builds the EIP-712 digest, recovers the signer with ecrecover (line 242) and reverts unless it equals owner (line 255), then sets allowance. Staker.approve (line 171-172) sets allowance[msg.sender][spender] directly. SIR inherits Staker (SIR.sol line 15). The builtin ecrecover forwards all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit has none (lines 228-261).
- Ruled out: a fixed gas amount: the builtin ecrecover is used, not a staticcall with constant gas.
- Ruled out: an unused address: the dossier records 198 transactions calling it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
