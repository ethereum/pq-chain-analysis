---
id: contract-00000000002f-signed-shortcut-lost
format: 2
title: 'AFTER token: permit and delegateBySig stop for holders with real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only the signed paths; a holder can still call approve and delegate directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000002f2f73525bfd668555ec7afc7e3284'
  code: bytecode
  code_url: https://etherscan.io/address/0x00000000002f2f73525bfd668555ec7afc7e3284#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and delegate by direct call before their account takes real code.
evidence_level: bytecode
checks:
- id: supply
  call: '0x00000000002f2f73525bfd668555ec7afc7e3284'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x00000000002f2f73525bfd668555ec7afc7e3284'
  fn: symbol()(string)
  is: AFTER
  says: the token's symbol is AFTER
  for:
  - what
- id: permit-fn
  selector: '0x00000000002f2f73525bfd668555ec7afc7e3284'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: delegatebysig-fn
  selector: '0x00000000002f2f73525bfd668555ec7afc7e3284'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: approve-fn
  selector: '0x00000000002f2f73525bfd668555ec7afc7e3284'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-fn
  selector: '0x00000000002f2f73525bfd668555ec7afc7e3284'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x00000000002f2f73525bfd668555ec7afc7e3284'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x00000000002f2f73525bfd668555ec7afc7e3284'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: ecrecover-shape
  bytecode: '0x00000000002f2f73525bfd668555ec7afc7e3284'
  has: 60019060a0016020604051602081039080840390855afa
  says: a STATICCALL to address 1 (ecrecover) that forwards all gas (GAS then STATICCALL)
  for:
  - evidence-1
  - what
- id: permit-signer
  call: '0x00000000002f2f73525bfd668555ec7afc7e3284'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0x4b800e46000000000000000000000000aed2500d33db7fdcaee65367a2d90835ae804d9e0000000000000000000000000000000000000000000000000000000000000001'
  says: permit recovers an address (0xaed2...4d9e) from the signature and rejects it as not the holder (0x...01)
  for:
  - evidence-1
  - justification
  - what
- id: delegatebysig-signer
  call: '0x00000000002f2f73525bfd668555ec7afc7e3284'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0x752d88c0000000000000000000000000a3c8e9cbf2f672613ed7e5895881f3d9d9acd8cd0000000000000000000000000000000000000000000000000000000000000000'
  says: delegateBySig recovers an address (0xa3c8...d8cd) from the signature and checks that address's nonce
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AFTER token (unverified OpenZeppelin v5 ERC20Votes, bytecode and revert probes): permit and delegateBySig
    trust an ECDSA-recovered address, direct approve and delegate stay open, no ERC-1271 path; whose unestablished;
    the dossier''s ''no calls in 90 days'' lead is in the notes only; candidate INFORMATIONAL PQ-19; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks ok: permit/delegateBySig recover via ecrecover with no 1271; approve/delegate selectors present; revert data shows recovered-signer compare"
  claims: "93657c798999ecc5ed29dcecc634d4291829b855ecbfa2f0b6dd761696997932"
related: []
---

## What happens

The AFTER token lets a holder approve a spender, or delegate votes, by an ECDSA signature (permit, delegateBySig) or by a direct call. A holder whose account takes real code loses the signed paths; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x00000000002f2f73525bfd668555ec7afc7e3284#code) recovers a signer by ECDSA and rejects it unless it equals the holder; the holder's account is never asked.
- [approve and delegate](https://etherscan.io/address/0x00000000002f2f73525bfd668555ec7afc7e3284#code) do the same acts by a direct call, with no signature.

## Reviewer notes

### Mechanism

The code is unverified (7,627 bytes, no proxy, no owner), read from bytecode and by calls at block 26,438,999. It is an OpenZeppelin v5 ERC20Votes with permit. permit with an unexpired deadline recovers an address from the signature and reverts with ERC2612InvalidSigner(recovered, owner) unless they match; delegateBySig recovers the delegator the same way and checks its nonce (InvalidAccountNonce). The one STATICCALL in the code goes to the ecrecover precompile with all gas (GAS then STATICCALL), so the fixed-gas case does not apply. Neither isValidSignature selector is present and the code has no CALL or DELEGATECALL, so a holder with real code is never asked. approve and delegate act on the caller without a signature. The study's tables saw no calls to this address in 90 days (a lead, not checked here).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the code, and no CALL, DELEGATECALL or second STATICCALL exists.
- Ruled out: a fixed gas amount for the recovery (PQ-14): the STATICCALL is preceded by GAS, so it forwards all gas.
- Ruled out: an unused copy or implementation: the address holds the token itself (symbol AFTER, supply 100,000,000 tokens) and is not a proxy.
- Ruled out: a direct-call path missing: approve and delegate selectors are in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
