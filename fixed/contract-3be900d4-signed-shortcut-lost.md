---
id: contract-3be900d4-signed-shortcut-lost
format: 2
title: SUGAR holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3be900d41c378edc560a990404c7110d5b1aa24f'
  code: bytecode
  code_url: https://etherscan.io/address/0x3be900d41c378edc560a990404c7110d5b1aa24f#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 41
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: no-1271
  bytecode: '0x3be900d41c378edc560a990404c7110d5b1aa24f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: permit-fn
  selector: '0x3be900d41c378edc560a990404c7110d5b1aa24f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x3be900d41c378edc560a990404c7110d5b1aa24f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-compare
  call: '0x3be900d41c378edc560a990404c7110d5b1aa24f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46000000000000000000000000de48f840dcfb71a18c8f042348acba70de0475820000000000000000000000000000000000000000000000000000000000000001'
  says: a bad signature reverts with the recovered signer and the named owner, so the owner must equal the recovered
    address
  for:
  - what
- id: name-call
  call: '0x3be900d41c378edc560a990404c7110d5b1aa24f'
  fn: name()(string)
  is: Brownie Sugar
  says: the token is named Brownie Sugar
  for:
  - what
- id: symbol-call
  call: '0x3be900d41c378edc560a990404c7110d5b1aa24f'
  fn: symbol()(string)
  is: SUGAR
  says: the symbol is SUGAR
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3be900d4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; the card reviewer rejected the first version because the token name had no check;
    name() and symbol() checks (name-call, symbol-call) were added and a second reviewer model accepted it.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (0xd505accf) and approve (0x095ea7b3) are present, no 1626ba7e, and a bad permit reverts with recovered signer and named owner (0x4b800e46); fits PQ-19."
  claims: "2394c5b8c9337d6b73e83faf81de841d694ac60feeb7ad380acc498ca0992355"
related: []
---

## What happens

Brownie Sugar (SUGAR) is a token whose permit accepts only an ECDSA signature from the owner named in the call. A holder whose account takes real code loses permit; approve still works. An EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x3be900d41c378edc560a990404c7110d5b1aa24f#code): permit and approve are present, and no ERC-1271 selector is.

## Reviewer notes

### Mechanism

Unverified code. permit(owner,spender,value,deadline,v,r,s) recovers a signer by ecrecover and reverts with a signer-mismatch error carrying the recovered and the named owner (selector 0x4b800e46, the OpenZeppelin 5 ERC2612InvalidSigner shape). The code holds neither ERC-1271 selector, so a holder with real code cannot be asked. approve(spender,value) is a plain direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: an owner-only function replacing the check: the code has no owner() getter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
