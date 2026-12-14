---
id: daotoken-05bd86a9-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; approve from the holder still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05bd86a99cb79c0aa01f2bbb503e54b041332721'
  name: DAOToken
  code: verified
  code_url: https://etherscan.io/address/0x4516f43c475a4c469367a1afd2998fc30cf8c3b6#code
  proxy_of: '0x4516f43c475a4c469367a1afd2998fc30cf8c3b6'
  copies: 9
  family: 52c05e4eeb9324437b3c432e0218f28f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x4516f43c475a4c469367a1afd2998fc30cf8c3b6'
  file: project/contracts/DAOToken.sol
  line: 56
  has: contract DAOToken is
  says: the contract is named DAOToken
  for:
  - notes
- id: ecrec
  source: '0x4516f43c475a4c469367a1afd2998fc30cf8c3b6'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x05bd86a99cb79c0aa01f2bbb503e54b041332721'
  fn: totalSupply()(uint256)
  says: the token has a nonzero supply
  is: '420696969000000000000000000'
  for:
  - what
- id: valid
  call: '0x05bd86a99cb79c0aa01f2bbb503e54b041332721'
  says: a valid signature by a throwaway key is accepted
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000064ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bec00d939c46aaf0612d58d349547fa658dfec0f7c72914775f52c56584177ace6b61c4bde90b76024269c22af21af6fce5bd85b30758857b641c42a9ef03c5f4'
  is: 0x
  for:
  - justification
  - what
- id: nostub
  call: '0x05bd86a99cb79c0aa01f2bbb503e54b041332721'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  says: a junk signature is refused with no code at the owner
  for:
  - justification
  - what
- id: stub
  call: '0x05bd86a99cb79c0aa01f2bbb503e54b041332721'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x05bd86a99cb79c0aa01f2bbb503e54b041332721'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: approve from the holder itself is accepted
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x05bd86a9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the clone''s permit recovers the signer with ECDSA only, approve works;
    live (the supply is nonzero and a valid signature is accepted); refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and reverts ERC2612InvalidSigner unless signer==owner (ERC20PermitUpgradeable.sol:64-66); stub shows no ERC-1271 path; valid permit runs, so live"
  claims: "310f303ed82415451270db1e416c05bc55c0a3b497ebb2e1294fc98ae3d973ad"
related: []
---

## What happens

The token accepts a permit only when ECDSA recovers the owner; it never asks the owner through ERC-1271. A holder whose account takes real code can no longer sign a permit, but approve from the holder still works. The path is live: the token has supply and a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x05bd86a99cb79c0aa01f2bbb503e54b041332721#code) accepts the signature only if ECDSA recovers the owner.

## Reviewer notes

### Mechanism

ecrec: permit recovers the signer with ECDSA and refuses unless it equals the owner. valid: a signature by a throwaway key is accepted. nostub and stub: the same junk signature is refused with and without ERC-1271-answering code at the owner. approve: the direct call works from the owner. supply: totalSupply is read.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path: stub shows an owner whose code answers the magic value is still refused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
