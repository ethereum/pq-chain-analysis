---
id: contract-4ca4ac73-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit, and keep approve
status: candidate
severity: INFORMATIONAL
justification: Only the off-chain signed permit stops for holders whose accounts take real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ca4ac7329737d6bafd0af93388c11f5eb06285e'
  code: bytecode
  code_url: https://etherscan.io/address/0x4ca4ac7329737d6bafd0af93388c11f5eb06285e#code
  copies: 5
  family: f5e44b4accff33a33c73b2bb116c233c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Approve spenders with approve before moving the account to real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x4ca4ac7329737d6bafd0af93388c11f5eb06285e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x4ca4ac7329737d6bafd0af93388c11f5eb06285e'
  fn: approve(address,uint256)
  says: the code has approve, a direct path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x4ca4ac7329737d6bafd0af93388c11f5eb06285e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - evidence-1
  - what
- id: tok
  call: '0x4ca4ac7329737d6bafd0af93388c11f5eb06285e'
  fn: symbol()(string)
  is: T
  says: the token's symbol is T
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4ca4ac73, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Token holders whose accounts take real code lose permit, and keep approve. A signed shortcut
    (permit, signed relay or vote) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19
    INFORMATIONAL (a migration notice: it breaks only when a holder moves its own account to code), was LOW. Filed
    as candidate. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (0xd505accf) and approve (0x095ea7b3) present, no isValidSignature, symbol T, all re-run ok at block; fits PQ-19 (signed shortcut lost, direct approve remains), no duplicate card."
  claims: "4d75bae48f5201c1833f59fe40567a655b861808cb38c2b8e317bd11b2b49ea2"
- who: "skylenet:T-01a264c0-4d6e-76d1-84f9-c207fa419123, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts a fresh key's own signature, refuses it for another owner; approve present; no 1271 selector in either form; symbol T, decimals() 6 at the block"
  claims: "4d75bae48f5201c1833f59fe40567a655b861808cb38c2b8e317bd11b2b49ea2"
related: []
---

## What happens

This small token (symbol T, 6 decimals) lets a holder approve a spender with an ECDSA signature through permit, or by calling approve. A holder whose account takes real code loses the signed path; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [Contract code](https://etherscan.io/address/0x4ca4ac7329737d6bafd0af93388c11f5eb06285e#code) has permit (0xd505accf) and approve (0x095ea7b3), and no ERC-1271 selector.

## Reviewer notes

### Mechanism

Unverified code (read from the disassembly). permit(0xd505accf) builds the EIP-2612 digest, calls the ecrecover precompile with all gas (GAS, STATICCALL at 0x7bd) and, as in the standard form, accepts only if the recovered address is the named owner. No ERC-1271 call exists. approve gives the holder the same result with a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent from the code.
- Ruled out: Fixed gas: the staticcall to the precompile is preceded by GAS, so no amount is fixed.
- Ruled out: Owner/admin: owner() reverts; no upgrade path read (not a proxy).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
