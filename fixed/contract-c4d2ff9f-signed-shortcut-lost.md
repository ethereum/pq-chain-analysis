---
id: contract-c4d2ff9f-signed-shortcut-lost
format: 2
title: SPIRAL DOG permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4d2ff9f4f11e7716c4851519e15e69339f29bc2'
  code: decompiled
  code_url: code/0x37c37bb6cc8b15ad2a0081a60b74270c1d160c5568817e82ef6ab728727eed7a.sol
  copies: 13
  family: d3c84d04a43144ce39ba5f7206e0a481
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: 'Holders: before moving an account to real code, approve spenders with a direct approve call instead of
  a permit signature.'
evidence_level: bytecode
checks:
- id: name
  call: '0xc4d2ff9f4f11e7716c4851519e15e69339f29bc2'
  fn: name()(string)
  is: SPIRAL DOG
  says: the token's name on chain is SPIRAL DOG
  for:
  - what
- id: permit-fn
  selector: '0xc4d2ff9f4f11e7716c4851519e15e69339f29bc2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: recover
  bytecode: '0xc4d2ff9f4f11e7716c4851519e15e69339f29bc2'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: permit-match
  call: '0xc4d2ff9f4f11e7716c4851519e15e69339f29bc2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46000000000000000000000000f7e4cede5fa7adddd3d8103c512e0154848ca9950000000000000000000000001111111111111111111111111111111111111111'
  says: permit recovers the signer and reverts with ERC2612InvalidSigner(recovered, owner) when it is not the holder
    named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc4d2ff9f4f11e7716c4851519e15e69339f29bc2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc4d2ff9f4f11e7716c4851519e15e69339f29bc2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: approve-direct
  call: '0xc4d2ff9f4f11e7716c4851519e15e69339f29bc2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: approve called directly by a holder succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-owner
  call: '0xc4d2ff9f4f11e7716c4851519e15e69339f29bc2'
  fn: owner()(address)
  reverts: true
  says: the token has no owner() function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c4d2ff9f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SPIRAL DOG token (unverified, no admin): permit compares the recovered signer with the named
    holder, no 1271; direct approve remains. PQ-19 INFORMATIONAL candidate. 12 other addresses run this code (listed
    on the task). Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Calls at the block show permit reverts with ERC2612InvalidSigner unless the recovered signer is the named holder, no 1271 selector; approve works directly. Candidate on bytecode evidence; PQ-19 INFORMATIONAL fits."
  claims: "a70c3f92e0d27de42e317da5715f54b8d6fad21fc079f234b03e39af1213b1a9"
related: []
---

## What happens

The SPIRAL DOG token lets a holder approve a spender with a signed permit. The recovered signer must be the holder named in the call, so a holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. A direct approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0xc4d2ff9f4f11e7716c4851519e15e69339f29bc2#code) reverts with ERC2612InvalidSigner unless the recovered signer is the named holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc4d2ff9f4f11e7716c4851519e15e69339f29bc2#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code; read from bytecode, a decompiler's output and calls. permit(owner, spender, value, deadline, v, r, s) checks the deadline, builds the EIP-712 digest with the stored nonce, and calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL: all gas forwarded). A call with a well-formed but foreign signature reverts with ERC2612InvalidSigner(recovered, owner), which shows the recovered address is compared with the owner named in the call. Under EIP-8151 an owner whose account has real code recovers nothing and permit reverts; an EIP-7702 delegation still recovers. approve(spender, amount) sets the caller's allowance directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: a fixed gas amount to the precompile: the recovery call forwards all gas (60015afa).
- Ruled out: an admin or owner that could change permit: owner() reverts and the decompiled code has no setter; the address is not a proxy per the tool's facts.
- Ruled out: 12 other addresses share this code per the study's family; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
