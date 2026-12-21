---
id: contract-c9dc398e-signed-shortcut-lost
format: 2
title: Brownie Sugar holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Permit fails only after a holder moves its account to real code; approve from that account still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9dc398edc448a0ff793890f07022bbfbbbdb322'
  code: bytecode
  code_url: https://etherscan.io/address/0xc9dc398edc448a0ff793890f07022bbfbbbdb322#code
  copies: 10
  family: 38d14c03419bd862eece19423c36de64
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve instead of permit once a holder's account takes real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: bytecode
checks:
- id: name
  call: '0xc9dc398edc448a0ff793890f07022bbfbbbdb322'
  fn: name()(string)
  args: []
  is: Brownie Sugar
  says: the token names itself Brownie Sugar on chain
  for:
  - what
- id: sel-permit
  selector: '0xc9dc398edc448a0ff793890f07022bbfbbbdb322'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0xc9dc398edc448a0ff793890f07022bbfbbbdb322'
  fn: approve(address,uint256)
  says: the token has approve
  for:
  - what
- id: ecrecover
  bytecode: '0xc9dc398edc448a0ff793890f07022bbfbbbdb322'
  has: 52606082015282805260015afa15610ea157
  says: the signature is recovered by a STATICCALL to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-cmp
  bytecode: '0xc9dc398edc448a0ff793890f07022bbfbbbdb322'
  has: 6001600160a01b03168481036102ab57506102a99350610d2d565b005b84906325c0072360e11b
  says: the recovered address must equal the owner argument; then the approval routine runs, else it reverts with
    ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-caller
  bytecode: '0xc9dc398edc448a0ff793890f07022bbfbbbdb322'
  has: 6024359033610d2d
  says: approve passes the caller as owner to the same approval routine permit uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xc9dc398edc448a0ff793890f07022bbfbbbdb322'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0xc9dc398edc448a0ff793890f07022bbfbbbdb322'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xc9dc398edc448a0ff793890f07022bbfbbbdb322'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9dc398e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Brownie Sugar holders whose accounts take
    real code lose permit. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via STATICCALL(GAS,0x01), requires signer == owner arg else ERC2612InvalidSigner, then routine 0x0d2d; approve calls 0x0d2d with CALLER; no 1271 selector"
  claims: "6394954621aebe2557e7f5bb30575fb856eb34f69cad60b114164782e1aae9e2"
related: []
---

## What happens

Brownie Sugar's permit sets an allowance from an ECDSA signature, accepted only when the recovered address is the owner named in the call. It never asks a holder with real code through ERC-1271, so that holder loses permit; approve from its own account still works.

## Evidence

- [permit](https://etherscan.io/address/0xc9dc398edc448a0ff793890f07022bbfbbbdb322#code) recovers the signer with ecrecover and reverts unless it equals the owner named in the call.
- [The code](https://etherscan.io/address/0xc9dc398edc448a0ff793890f07022bbfbbbdb322#code) holds no ERC-1271 selector; approve sets the allowance of the calling account itself.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode (3,937 bytes). permit (0xd505accf) reverts if block.timestamp > deadline, hashes the EIP-2612 Permit struct with the owner's nonce (mapping at slot 7, incremented), builds the EIP-712 digest, and recovers it through the ecrecover precompile (STATICCALL to 0x01 with all gas, s bounded to the lower half). The recovered address is masked and compared with the owner argument; equal goes to the internal approval routine, otherwise it reverts with ERC2612InvalidSigner (0x4b800e46). approve (0x095ea7b3) calls the same routine with the caller as owner. No ERC-1271 selector in either form and no CALL, EXTCODESIZE or DELEGATECALL in the code. The signed path reads no stored guard: no pause, phase or cap; only the deadline argument and the per-owner nonce. It is live at the block for any holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the code holds neither 1626ba7e, its one-bit shift 0b135d3f, nor the legacy 20c13b0b.
- Ruled out: a fixed gas amount to the precompile: the STATICCALL forwards GAS.
- Ruled out: a stored guard on permit (pause, window, cap): the path from the selector to the approval reads only the nonce mapping.
- Ruled out: an implementation used only through proxies: the address is a standalone token, not a proxy; it is the address users call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
