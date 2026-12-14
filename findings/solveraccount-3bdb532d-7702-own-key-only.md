---
id: solveraccount-3bdb532d-7702-own-key-only
format: 2
title: Account logic accepts only a signature by the account's own key
status: confirmed
severity: INFORMATIONAL
justification: A signature counts only if it recovers to the account itself, so the account's own key is the only
  signer.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bdb532d91f165befad5542700205f5bb5152a82'
  name: SolverAccount
  code: verified
  code_url: https://etherscan.io/address/0x3bdb532d91f165befad5542700205f5bb5152a82#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Finish any signing that relies on the account's own key before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0x3bdb532d91f165befad5542700205f5bb5152a82'
  file: src/apps/intentsv2/SolverAccount.sol
  line: 34
  has: contract SolverAccount is Account, ERC7821, IERC1271 {
  says: the contract is named SolverAccount
  for:
  - name
- id: raw
  source: '0x3bdb532d91f165befad5542700205f5bb5152a82'
  file: src/apps/intentsv2/SolverAccount.sol
  line: 136
  has: return ECDSA.recover(hash, signature) == address(this);
  says: the signature is recovered and compared with the address the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own
  call: '0x728a622778f567db1554ad121a4066e62925fd4d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x72254054fd82d6d9418141e0a06061884f07db6bd374a9589b2d95df8b0ef520104f9ed5055237bdd207a30ef9be3c23990a6216324cdb3f123aa836079808351b'
  is: '0x1626ba7e'
  override:
    '0x728a622778f567db1554ad121a4066e62925fd4d':
      code: '0xef01003bdb532d91f165befad5542700205f5bb5152a82'
  says: a throwaway account given the delegation accepts a signature by its own key
  for:
  - action
  - justification
  - what
- id: other
  call: '0x728a622778f567db1554ad121a4066e62925fd4d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x115a4235bfde9a2fb79a9c9e3182ade393014e21357ce656308f4040c478fa86582a555cda7f908b47cc25db3a3455aec24a3d1c4673f2116fa6ebf7b75b4bbf1c'
  is: '0xffffffff'
  override:
    '0x728a622778f567db1554ad121a4066e62925fd4d':
      code: '0xef01003bdb532d91f165befad5542700205f5bb5152a82'
  says: the same call with another key's signature is refused
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0x3bdb532d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential); refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SolverAccount.sol:136 compares ECDSA.recover to address(this), and the differential isValidSignature calls (same hash and delegation) gave 0x1626ba7e for own key and 0xffffffff for another."
  claims: "7d11433f5d1328b339ef65dfda95a1f4e11ebca6d8cf5c4c421c12320679fad0"
related: []
---

## What happens

The account logic checks a signature by ECDSA recovery and accepts it only if it recovers to the address the code runs at. On an account given the delegation, a signature by its own key is accepted and another key's is refused.

## Evidence

- [The recovered signer is compared with the account's own address](https://etherscan.io/address/0x3bdb532d91f165befad5542700205f5bb5152a82#code).

## Reviewer notes

### Mechanism

raw: the signature check recovers with ECDSA and compares with the account's own address. own and other: on a throwaway account given the delegation, the same hash and call give the magic value for its own key's signature and the refusal value for another key's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch for signers with code: raw shows only the recovery compare.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
