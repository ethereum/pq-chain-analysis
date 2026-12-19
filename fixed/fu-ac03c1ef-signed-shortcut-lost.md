---
id: fu-ac03c1ef-signed-shortcut-lost
format: 2
title: FU permit signatures stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit only recovers the signer with ECDSA; the same approval stays open by a direct approve call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac03c1efc03a62a4c86c544161e2103e9b90d6f9'
  name: FU
  code: verified
  code_url: https://etherscan.io/address/0xac03c1efc03a62a4c86c544161e2103e9b90d6f9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Approve spenders with a direct approve call from the account, and do not rely on permit signatures, before
  moving the account to real code.
evidence_level: source
checks:
- id: permit
  source: '0xac03c1efc03a62a4c86c544161e2103e9b90d6f9'
  file: src/core/ERC20Base.sol
  line: 133
  has: function permit(address owner, address spender, uint256 amount, uint256 deadline, uint8 v, bytes32 r, bytes32
    s)
  says: FU has an EIP-2612 permit function
  for:
  - action
  - justification
  - what
  - whose
- id: recover
  source: '0xac03c1efc03a62a4c86c544161e2103e9b90d6f9'
  file: src/core/ERC20Base.sol
  line: 165
  has: pop(staticcall(gas(), 0x01, 0x00, 0x80, 0x00, 0x20))
  says: permit recovers the signer by calling the ecrecover precompile
  for:
  - evidence-1
  - what
- id: mismatch
  source: '0xac03c1efc03a62a4c86c544161e2103e9b90d6f9'
  file: src/core/ERC20Base.sol
  line: 170
  has: if (signer != owner) {
  says: permit reverts unless the recovered address equals the owner
  for:
  - evidence-1
  - what
- id: approve
  source: '0xac03c1efc03a62a4c86c544161e2103e9b90d6f9'
  file: src/core/ERC20Base.sol
  line: 68
  has: function approve(address spender, uint256 amount)
  says: a holder can set an allowance by calling approve directly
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
- who: r-ac03c1ef, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: 'agree: note: delegateBySig (line ~207) is a second ECDSA-only path with direct delegate(); card omits it
    but is not false'
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FU permit signatures stop working for holders whose accounts take real code. A signed shortcut
    (permit, signed relay or vote) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19
    INFORMATIONAL (a migration notice), was LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Base.sol:133-175) recovers via ecrecover with gas() and reverts unless signer==owner, no ERC-1271 or pause guard; approve (line 68) stays open: PQ-19, INFORMATIONAL."
  claims: "de6419630f195b4fbd1ec037703a31359195cb5e77cb96065e290889cfa18b41"
related: []
---

## What happens

FU lets a holder set an allowance by signing a permit, which the contract checks by recovering the signer with ECDSA. A holder whose account takes real code can no longer sign a permit that counts; an EIP-7702 delegation keeps working. The same approval stays open by calling approve directly.

## Evidence

- [permit](https://etherscan.io/address/0xac03c1efc03a62a4c86c544161e2103e9b90d6f9#code) calls the ecrecover precompile and requires the signer to equal the owner, with no ERC-1271 path.

## Reviewer notes

### Mechanism

permit (ERC20Base.sol, lines 133-175) builds the EIP-712 digest and calls precompile 0x01 with all gas; the result must equal owner or it reverts. No isValidSignature call exists in the contract. approve (line 68) sets an allowance for the caller directly. delegateBySig (line 184) uses the same recovery for vote delegation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 133-175).
- Ruled out: a fixed gas amount for the recovery: the call forwards gas() (line 165), so no PQ-14 issue.
- Ruled out: holdings and use of the contract were not assessed; the card makes no claim about them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
