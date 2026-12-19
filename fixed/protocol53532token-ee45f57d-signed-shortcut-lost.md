---
id: protocol53532token-ee45f57d-signed-shortcut-lost
format: 2
title: Permit signatures of holders whose accounts take real code stop working
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; the holder's own approve still works, and an EIP-7702 delegation
  keeps recovering.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee45f57dfe5be450bd87835b674ed37bb50b6a38'
  name: Protocol53532Token
  code: verified
  code_url: https://etherscan.io/address/0xee45f57dfe5be450bd87835b674ed37bb50b6a38#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Approve spenders with approve from the account itself before moving it to real code, instead of signing
  permits.
evidence_level: source
checks:
- id: name
  source: '0xee45f57dfe5be450bd87835b674ed37bb50b6a38'
  file: src/core/Protocol53532Token.sol
  line: 10
  has: contract Protocol53532Token is ERC20, ERC20Permit
  says: the contract is named Protocol53532Token and is an ERC-20 with permit
  for:
  - name
  - what
- id: permit-src
  source: '0xee45f57dfe5be450bd87835b674ed37bb50b6a38'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 62
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-live
  call: '0xee45f57dfe5be450bd87835b674ed37bb50b6a38'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '27'
  - '0x0e7c9f9b68b1b1e551b237ed1094e317a302e5514e71fd695db1648b741bee06'
  - '0x054c92063b93ce38e4cc01d4651b124e0707ed3540a491a17627c4f5b8c97bae'
  says: a permit signed by the owner's own key runs without reverting at the block
  is: ''
  for:
  - what
- id: permit-stub
  call: '0xee45f57dfe5be450bd87835b674ed37bb50b6a38'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000057b0'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '28'
  - '0x1014b48224a87828ffdf6a557fe7f16842c3122e140712264887be2a0fe59021'
  - '0x6f4d08837f8f1b9025efa48e3d151977b537edfd679261732284a51a4caed649'
  override:
    '0x00000000000000000000000000000000000057b0':
      code: '0x631626ba7e60e01b5f5260205ff3'
  reverts_with: '0x4b800e4600000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000057b0'
  says: with ERC-1271-answering code at the owner, permit still compares the recovered key with it and reverts
  for:
  - action
  - what
- id: permit-nostub
  call: '0xee45f57dfe5be450bd87835b674ed37bb50b6a38'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000057b0'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '28'
  - '0x1014b48224a87828ffdf6a557fe7f16842c3122e140712264887be2a0fe59021'
  - '0x6f4d08837f8f1b9025efa48e3d151977b537edfd679261732284a51a4caed649'
  reverts_with: '0x4b800e4600000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000057b0'
  says: the same call without that code reverts the same way
  for:
  - notes
- id: approve-direct
  call: '0xee45f57dfe5be450bd87835b674ed37bb50b6a38'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x00000000000000000000000000000000000057b0'
  override:
    '0x00000000000000000000000000000000000057b0':
      code: '0x631626ba7e60e01b5f5260205ff3'
  is: 'true'
  says: an account with code approves a spender by calling approve itself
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
- who: r-0xee45f57d, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only permit (no ERC-1271 branch: a same-call differential with and
    without code at the owner) while the direct approve still works; the card states its live or dormant state from
    guards read; unverified code stays a candidate at bytecode level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and reverts unless signer==owner (ERC20Permit.sol:59-62); stub-with-code owner reverts the same; approve from code works; permit-live shows path live"
  claims: "ea995c259b3e1d88f51904b94e03d35215d19a2dad463536a2e0d9089eabc714"
related: []
---

## What happens

Protocol 53532 lets a holder approve a spender with a signed permit, or by calling approve itself. The permit recovers the signer with ECDSA only and never asks an account with real code through ERC-1271. A holder whose account takes real code can no longer approve by permit; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xee45f57dfe5be450bd87835b674ed37bb50b6a38#code) recovers the signer with ECDSA and reverts unless it equals the owner, with no ERC-1271 branch.

## Reviewer notes

### Mechanism

permit-src: permit takes the deadline, recovers the signer with ECDSA and requires it to equal the owner argument. permit-live: a permit signed by the owner's key runs at the block. permit-stub: an owner with code that answers the ERC-1271 magic value is not asked; the recovered key is compared with it and the call reverts, and permit-nostub shows the same revert without that code. approve-direct: approve runs from an account directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch for owners with code: permit-src shows none and permit-stub shows an owner that answers the magic value is refused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
