---
id: contract-71b4668e-signed-shortcut-lost
format: 2
title: 'EVCDX-SPACEX token: permit stops for holders whose accounts take real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only the signed permit; a holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71b4668ed4dab0dd3c794cebd20710de3cbf6d73'
  code: bytecode
  code_url: https://etherscan.io/address/0x71b4668ed4dab0dd3c794cebd20710de3cbf6d73#code
  proxy_of: '0xeac973b78acf913a97a8da77685660cdcc2de708'
  copies: 2
  family: e77bd705313a1e8e806e0a28375b4cc4
value:
  usd: 8
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve by direct call instead of permit before their account takes real code.
evidence_level: bytecode
checks:
- id: supply
  call: '0x71b4668ed4dab0dd3c794cebd20710de3cbf6d73'
  fn: totalSupply()(uint256)
  is: '11000000000000000000'
  says: the token has a supply of 11 tokens at this address
  for:
  - what
- id: symbol
  call: '0x71b4668ed4dab0dd3c794cebd20710de3cbf6d73'
  fn: symbol()(string)
  is: EVCDX-SPACEX
  says: the token's symbol is EVCDX-SPACEX
  for:
  - what
- id: permit-fn
  selector: '0xeac973b78acf913a97a8da77685660cdcc2de708'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code the clone runs has permit
  for:
  - what
- id: typehash
  bytecode: '0xeac973b78acf913a97a8da77685660cdcc2de708'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 permit typehash
  for:
  - what
- id: approve-fn
  selector: '0xeac973b78acf913a97a8da77685660cdcc2de708'
  fn: approve(address,uint256)
  says: the code the clone runs has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xeac973b78acf913a97a8da77685660cdcc2de708'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeac973b78acf913a97a8da77685660cdcc2de708'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: ecrecover-shape
  bytecode: '0xeac973b78acf913a97a8da77685660cdcc2de708'
  has: 015260408301526060820152600092839182805260015afa
  says: a STATICCALL to address 1 (ecrecover) that forwards all gas (GAS then STATICCALL)
  for:
  - evidence-1
  - what
- id: permit-signer
  call: '0x71b4668ed4dab0dd3c794cebd20710de3cbf6d73'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0x4b800e46000000000000000000000000b9cb548feb82f719bfbe61fbf5885f4ebf5d39fe0000000000000000000000000000000000000000000000000000000000000001'
  says: permit recovers an address (0xb9cb...39fe) from the signature and rejects it as not the holder (0x...01)
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x71b4668ed4dab0dd3c794cebd20710de3cbf6d73'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: 'true'
  says: a holder sets an allowance by calling approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-71b4668e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Clone of unverified index-token code (EVCDX-SPACEX, 11 supply, not paused): permit accepts only
    an ECDSA signature recovering the holder, no ERC-1271 path; approve works directly. INFORMATIONAL PQ-19 notice,
    not LOW. Bytecode evidence, so a candidate. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts with ERC2612InvalidSigner for a non-holder signer, approve succeeds as a direct call, and the implementation has no ERC-1271 selector"
  claims: "7db303623821ff44a243695520bcac2a889806f27d08727e870a241990df2e03"
related: []
---

## What happens

This index token lets a holder approve a spender by permit, an ECDSA signature that must recover to the holder, or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xeac973b78acf913a97a8da77685660cdcc2de708#code) recovers an address from the signature with ecrecover and rejects it unless it is the holder; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0xeac973b78acf913a97a8da77685660cdcc2de708#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is a minimal clone (45 bytes) that delegates every call to the unverified implementation 0xeac973b7. Read from the implementation's bytecode: permit (selector 0xd505accf, body at 0x02ca) checks the deadline (ExpiredSignature 0x62791302), builds the EIP-2612 struct hash with the typehash 0x6e71edae and the owner's nonce, hashes it with the EIP-712 domain, recovers with an OpenZeppelin-style ECDSA routine (0x2d17: STATICCALL to address 1 forwarding all gas), and reverts with ERC2612InvalidSigner (0x4b800e46) unless the recovered address equals the owner argument; on success it calls the shared _approve (0x2be4). approve (selector 0x095ea7b3, body at 0x1dd2) rejects the token itself as spender and calls the same _approve with CALLER as owner. The recovery routine is called only from permit (one PUSH2 0x2d17 in the code). The state at the block: name Event Index — SpaceX IPO V2, supply 11 tokens, not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a fixed gas amount on the recovery: the STATICCALL to address 1 forwards GAS, so nothing breaks without a migration.
- Ruled out: another signed function: the ECDSA routine is jumped to only from permit; the DELEGATECALL and CALLCODE bytes in the disassembly lie in constant data after INVALID, not in reachable code.
- Ruled out: an unused implementation: this clone is initialized (name, symbol and a supply of 11 tokens at the block); the implementation itself has an empty name and zero supply, and is the family's other address.
- Ruled out: a closed path: paused() is false at the block, and permit reaches _approve, which is the same as approve's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
