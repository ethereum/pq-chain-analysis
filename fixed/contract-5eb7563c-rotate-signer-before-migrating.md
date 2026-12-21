---
id: contract-5eb7563c-rotate-signer-before-migrating
format: 2
title: Loan signing key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed calls stop working if the signer's account takes real code; an operator can first install
  a new signing key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5eb7563c48673bf134bda4396085ac94d06717f3'
  code: bytecode
  code_url: https://etherscan.io/address/0x5eb7563c48673bf134bda4396085ac94d06717f3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x541569d76728c0b0f0ec885cb62f8b43f62b8031'
value:
  usd: 985
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have an operator call setSigningEntity to install a new signing address before the current signer's account
  takes real code.
evidence_level: bytecode
checks:
- id: replay-ok
  call: '0x5eb7563c48673bf134bda4396085ac94d06717f3'
  data: '0x8df7ffa340cb6c1b172355bd994a123169d41a72f47b327aa59d791d00b01f76c1f97bc4000000000000000000000000000000000000000000000000000000000000001b21a54b629c3b21eb6cf19da72c8626d233ea58fc13f6c79fa30446a1bf009bdb15b68fc28fd4bc7d5b80a5db4c1a21ae82a985b7492ff0760c8f306d953d4fcd00000000000000000000000000000000000000000000000000000184094beeac00000000000000000000000034d85c9cdeb23fa97cb08333b511ac86e1c4e2580000000000000000000000000000000000000000000000000000000000003231000000000000000000000000000000000000000000000000000000000000070800000000000000000000000000000000000000000000000000470de4df82000000000000000000000000000000000000000000000000000000470de4df820000000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000470de4df820000'
  from: '0xffffe388e1e4cfaab94f0b883d28b8a424cb45a1'
  at: 15817466
  is: 0x
  says: just before block 15,817,467 the real call to the signed function, with its original signature, runs without
    reverting
  for:
  - evidence-1
  - what
- id: replay-badsig
  call: '0x5eb7563c48673bf134bda4396085ac94d06717f3'
  data: '0x8df7ffa340cb6c1b172355bd994a123169d41a72f47b327aa59d791d00b01f76c1f97bc4000000000000000000000000000000000000000000000000000000000000001b21a54b629c3b21eb6cf19da72c8626d233ea58fc13f6c79fa30446a1bf009bd015b68fc28fd4bc7d5b80a5db4c1a21ae82a985b7492ff0760c8f306d953d4fcd00000000000000000000000000000000000000000000000000000184094beeac00000000000000000000000034d85c9cdeb23fa97cb08333b511ac86e1c4e2580000000000000000000000000000000000000000000000000000000000003231000000000000000000000000000000000000000000000000000000000000070800000000000000000000000000000000000000000000000000470de4df82000000000000000000000000000000000000000000000000000000470de4df820000000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000470de4df820000'
  from: '0xffffe388e1e4cfaab94f0b883d28b8a424cb45a1'
  at: 15817466
  reverts_with: SignError
  says: the same call with one changed signature byte reverts with SignError
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x5eb7563c48673bf134bda4396085ac94d06717f3'
  slot: '0x0b'
  is: '0x0000000000000000000000008eafe6f7f9627d7d3c0b73d4ed5bda17d543dd3f'
  says: the stored signing address is 0x8eaf...dd3f
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x8eafe6f7f9627d7d3c0b73d4ed5bda17d543dd3f'
  is: empty
  says: the signing address has no code at the block
  for:
  - evidence-2
  - what
- id: owner-op
  call: '0x5eb7563c48673bf134bda4396085ac94d06717f3'
  fn: registeredOperators(address)(bool)
  args:
  - '0x541569d76728c0b0f0ec885cb62f8b43f62b8031'
  is: true
  says: the owner is a registered operator
  for:
  - evidence-3
- id: rotate-ok
  call: '0x5eb7563c48673bf134bda4396085ac94d06717f3'
  data: '0xa9f0e43200000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  from: '0x541569d76728c0b0f0ec885cb62f8b43f62b8031'
  is: 0x
  says: an operator's setSigningEntity call for a fresh address runs without reverting
  for:
  - action
  - evidence-3
  - justification
- id: rotate-nonop
  call: '0x5eb7563c48673bf134bda4396085ac94d06717f3'
  data: '0xa9f0e43200000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Bad guy
  says: the same call from a stranger reverts with Bad guy
  for:
  - action
  - evidence-3
  - justification
- id: selector-rotate
  selector: '0x5eb7563c48673bf134bda4396085ac94d06717f3'
  fn: setSigningEntity(uint256,uint256)
  says: the code has the setSigningEntity function
  for:
  - action
- id: loans-then
  call: '0x5eb7563c48673bf134bda4396085ac94d06717f3'
  fn: getLoanCount()(uint256)
  is: 13
  at: 16495408
  says: 13 loans existed at block 16,495,408, the last block with a recovery in the table
  for:
  - what
- id: loans-now
  call: '0x5eb7563c48673bf134bda4396085ac94d06717f3'
  fn: getLoanCount()(uint256)
  is: 13
  says: 13 loans exist at the pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5eb7563c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Loan signing key must be replaced before its account takes real code. A signed call to this lending
    contract works only if the signature recovers to one stored signing address, an account with no code. If that
    account takes real code, the signed call reverts; an EIP-7702 delegation keeps working. The loan count has stayed
    at 13 since January 2023. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose
    None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed function recovers with ecrecover and requires the slot-0x0b signer (replay and bad-sig checks ok); operator-only setSigningEntity rotates it; signer has no code."
  claims: "2d952991cfc63303b7d4f95f8e59ae8e9564b5d397cf2871c1cd194e9e82e79e"
related: []
---

## What happens

A signed call to this lending contract works only if the signature recovers to one stored signing address, an account with no code. If that account takes real code, the signed call reverts; an EIP-7702 delegation keeps working. The loan count has stayed at 13 since January 2023.

## Evidence

- [A past call](https://etherscan.io/tx/0x01341a124c4be285ccf1fc6c4c0183028735e6419032c1b9780d70aa2c71dcad) to the signed function succeeds; changing one byte of its signature makes the same call revert with SignError.
- [The signing address](https://etherscan.io/address/0x8eafe6f7f9627d7d3c0b73d4ed5bda17d543dd3f) is stored in slot 0x0b and has no code.
- [The contract](https://etherscan.io/address/0x5eb7563c48673bf134bda4396085ac94d06717f3#code) lets its owner, a registered operator, call setSigningEntity; a stranger gets Bad guy.

## Reviewer notes

### Mechanism

Unverified code, read from a decompilation (a lead) and from calls. The signed function (selector 0x8df7ffa3) checks that a keccak hash of its payload equals its first argument, recovers the signature of that hash with ecrecover and requires the result to equal the address in storage slot 0x0b, else reverts SignError. No ERC-1271 call is in that path. setSigningEntity (0xa9f0e432) needs a registered operator with right bits 0x05, and writes the low 160 bits of slot 0x0b; an address that served before cannot be installed again (Bad V). The owner is a registered operator with rights 127 and an EOA. The signer has nonce 0 and no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct owner path that does the same signed act without a signature: none seen among the code's 60 selectors, whose names are lender, loan and setting functions; the decompilation is a lead, not a proof.
- Ruled out: an ERC-1271 path for a signer with code: the signed function recovers with ecrecover and compares addresses; the decompilation shows no staticcall to the signer.
- Ruled out: a gas fault: the contract passes no fixed gas to the precompile in the decompilation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
