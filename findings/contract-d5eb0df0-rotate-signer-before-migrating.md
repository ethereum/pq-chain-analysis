---
id: contract-d5eb0df0-rotate-signer-before-migrating
format: 2
title: Name resolver's gateway signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Resolution works until the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969'
  code: bytecode
  code_url: https://etherscan.io/address/0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969#code
  copies: 1
  upgradeable: 'no'
  admin: '0x02d2e05261b4a802945280a498a1a33305284e44'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Replace the signer key with setSigner before the account that holds it takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: selres
  selector: '0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969'
  fn: resolveWithProof(bytes,bytes)
  says: the contract has the CCIP-read proof-resolving function
  for:
  - what
- id: url
  call: '0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969'
  fn: url()(string)
  is: https://gateway.moistly.xyz/v1/{sender}/{data}
  says: it names an off-chain gateway URL
  for:
  - what
- id: signer
  call: '0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969'
  fn: signer()(address)
  is: '0x320B3967CF5d80fdd72C8C4C56b13b7f91Bec011'
  says: one signer key is stored
  for:
  - justification
  - what
- id: signercode
  code: '0x320b3967cf5d80fdd72c8c4c56b13b7f91bec011'
  is: empty
  says: the signer is a plain account with no code at the block
  for:
  - what
- id: ec
  bytecode: '0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969'
  has: 60019060a0016020604051602081039080840390855afa15
  says: a staticcall to address 1 (ecrecover) with all gas is in the code
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969'
  has: 60025491935091506001600160a01b038084169116146107f057604051638baa579f60e01b81526004016
  says: slot 2 is loaded, compared for equality with the recovered address, and a mismatch reverts
  for:
  - evidence-1
  - justification
  - what
- id: setter
  call: '0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x02d2e05261b4a802945280a498a1a33305284e44'
  is: ''
  says: the owner's call to setSigner does not revert
  for:
  - action
  - justification
  - what
- id: nonowner
  call: '0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000002'
  says: a non-owner call to setSigner reverts as unauthorized
  for:
  - justification
  - what
- id: owner
  call: '0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969'
  fn: owner()(address)
  is: '0x02d2e05261b4a802945280A498a1A33305284e44'
  says: the owner is a Safe proxy
  for:
  - action
  - what
- id: ownersafe
  call: '0x02d2e05261b4a802945280a498a1a33305284e44'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe with a threshold of 2
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d5eb0df0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Name resolver''s gateway signer must rotate its key before moving to real code. PQ-17 INFORMATIONAL
    (a migration notice), was LOW. Filed as candidate. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show ecrecover compared to slot-2 signer (plain account), owner-only setSigner succeeds for the 2-of-N Safe owner, and no other card exists; INFORMATIONAL PQ-17 fits."
  claims: "70afd8b9d349ca723a4d89dcf24ba3eccfa07680d72ab3f4f8df8c6059f9dd9b"
related: []
---

## What happens

This resolver answers name lookups through an off-chain gateway and accepts the answer when it is signed by one stored key. That key is a plain account today. If it takes real code, its signatures stop counting. The owner can replace the key with setSigner.

## Evidence

- [Runtime code](https://etherscan.io/address/0xd5eb0df00ac5d7798a2d559b65ce6f45291d4969#code) recovers the signer with ecrecover and compares it to the stored signer.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. The proof-resolving function (selector 0xf4d4d2f8) calls an internal routine that runs ecrecover (staticcall to address 1 with all gas), then loads storage slot 2, which signer() returns, and reverts unless the recovered address equals it. setSigner(address) is owner-only: a non-owner call reverts with OwnableUnauthorizedAccount and the owner's call succeeds in simulation. The owner is a 2-owner Safe proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the only other external reads in the code go to the ENS registry (0x02571be3) and a name-wrapper-style token (0x6352211e); I did not decompile further, so this is a reading of the bytecode, not a proof.
- Ruled out: an owner sweep or withdraw: no such selector in the dispatcher; ETH balance 0 at the block. Token balances not read, so no holdings claim is made.
- Ruled out: a fixed-gas recovery: the staticcall forwards all gas (GAS opcode).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
