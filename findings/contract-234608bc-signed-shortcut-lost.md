---
id: contract-234608bc-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x234608bca353478709be49ebeacb7860f22b5162'
  code: bytecode
  code_url: https://etherscan.io/address/0x234608bca353478709be49ebeacb7860f22b5162#code
  copies: 8
  family: 02d41a3ef6d3235170c50a74ac98c1bd
  upgradeable: 'no'
  admin: '0xcab535b6360eed7b0d72b6de810aaa8a653e549c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve by a direct call, not by permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x234608bca353478709be49ebeacb7860f22b5162'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token exposes the ERC-2612 permit function
  for:
  - justification
  - what
- id: approve
  selector: '0x234608bca353478709be49ebeacb7860f22b5162'
  fn: approve(address,uint256)
  says: the token exposes approve for a direct call
  for:
  - action
  - what
- id: ecrec
  bytecode: '0x234608bca353478709be49ebeacb7860f22b5162'
  has: 60208060808960015afa
  says: permit calls the ecrecover precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x234608bca353478709be49ebeacb7860f22b5162'
  has: 90853d510361087357
  says: the recovered address is compared with the permit's owner argument
  for:
  - evidence-1
  - what
- id: invalid
  bytecode: '0x234608bca353478709be49ebeacb7860f22b5162'
  has: 63ddafbaef88526004601cfd
  says: a mismatch reverts with InvalidPermit
  for:
  - evidence-1
  - what
- id: approve-caller
  bytecode: '0x234608bca353478709be49ebeacb7860f22b5162'
  has: 637f5e9f20600c52335f52
  says: approve stores the allowance under the caller's own address
  for:
  - action
  - evidence-1
  - justification
- id: no-1271
  bytecode: '0x234608bca353478709be49ebeacb7860f22b5162'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: no-1271-legacy
  bytecode: '0x234608bca353478709be49ebeacb7860f22b5162'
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
- who: r-234608bc, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: permit compares the ecrecover result with the owner, with
    no ERC-1271 path, beside approve for the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice;
    a candidate at bytecode level. The refuter agreed after one read; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares the ecrecover result with the owner and reverts InvalidPermit (ecrec, cmp, invalid); approve uses the caller (approve-caller); no ERC-1271 (no-1271)"
  claims: "5df34c0eb5361b4c47f0022c5ec22c18523e3da5e6b5b6ab8e57214068f2a96c"
related: []
---

## What happens

This token lets a holder grant an allowance by a signed permit, checked with ECDSA, or by calling approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x234608bca353478709be49ebeacb7860f22b5162#code) recovers the signer with ECDSA and reverts unless it is the holder; approve needs no signature.

## Reviewer notes

### Mechanism

The code is unverified; it was read as bytecode. permit (selector 0xd505accf) builds the EIP-712 permit digest, calls the ecrecover precompile with all remaining gas, compares the returned address with the owner argument and reverts with InvalidPermit (0xddafbaef) when they differ; on a match it bumps the nonce and stores the allowance. The code holds no ERC-1271 selector, so an owner with real code is never asked. approve (0x095ea7b3) stores the allowance under msg.sender with no signature. The only extra guard on both is a fixed infinite allowance for the Permit2 contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code.
- Ruled out: a second signed path: the code has one call to the recovery precompile, in permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
