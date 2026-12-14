---
id: contract-09c65cfa-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; approve from the holder still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09c65cfae3e8b612f1c5ae96c53e72046acba7ae'
  code: bytecode
  code_url: https://etherscan.io/address/0x09c65cfae3e8b612f1c5ae96c53e72046acba7ae#code
  proxy_of: '0x64a7fb0a2fff835ab1fce103c5f5cbe86364f68b'
  copies: 19
  family: 5c080fb87400bdb53c83f07d365f12dd
  upgradeable: 'no'
  admin: '0xa34567b01b6d4419a82b9654fd04323771e9d672'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: supply
  call: '0x09c65cfae3e8b612f1c5ae96c53e72046acba7ae'
  fn: totalSupply()(uint256)
  is: 5000000000000000000
  says: the token has a supply
  for:
  - what
- id: valid
  call: '0x09c65cfae3e8b612f1c5ae96c53e72046acba7ae'
  says: a valid signature by a throwaway key is accepted
  data: '0xd505accf000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c55e81ab2edb43b7f9db635095473f6b0e0cb6b2d984a62ca41db81105f00f58b0cbe6b09409023051cfa59ce1de49128ae3b08ff5a0d43eaa7ddf38640d63fd2'
  is: 0x
  for:
  - evidence-1
  - justification
  - what
- id: nostub
  call: '0x09c65cfae3e8b612f1c5ae96c53e72046acba7ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  - '99999999999'
  - '28'
  - '0x55e81ab2edb43b7f9db635095473f6b0e0cb6b2d984a62ca41db81105f00f58b'
  - '0x0cbe6b09409023051cfa59ce1de49128ae3b08ff5a0d43eaa7ddf38640d63fd2'
  says: the same signature for another spender is refused with no code at the owner
  reverts: true
  for:
  - justification
  - what
- id: stub
  call: '0x09c65cfae3e8b612f1c5ae96c53e72046acba7ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  - '99999999999'
  - '28'
  - '0x55e81ab2edb43b7f9db635095473f6b0e0cb6b2d984a62ca41db81105f00f58b'
  - '0x0cbe6b09409023051cfa59ce1de49128ae3b08ff5a0d43eaa7ddf38640d63fd2'
  says: the same refused call stays refused when the owner's code answers the ERC-1271 magic value
  reverts: true
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x09c65cfae3e8b612f1c5ae96c53e72046acba7ae'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b1'
  - '1'
  from: '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  is: true
  says: approve from the holder is accepted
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
- who: r-0x09c65cfa, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified clone code): the permit accepts
    only a valid ECDSA signature and a stub owner answering ERC-1271 changes nothing, approve works; live (supply
    nonzero); refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: valid permit passes, same call with another spender reverts, also with ERC-1271 stub at owner; approve from owner returns true; permit runs at the block, so path is live"
  claims: "318208a57684ae64ce6eaadcf053110f1e7e5e1d78017fa92e4fe12a27ee8028"
related: []
---

## What happens

The token accepts a permit only when the signature recovers to the owner; an owner whose code answers ERC-1271 does not make another's signature pass. A holder whose account takes real code can no longer sign a permit; approve from the holder still works. The token has a supply: the path is live.

## Evidence

- [Contract page](https://etherscan.io/address/0x09c65cfae3e8b612f1c5ae96c53e72046acba7ae#code): a permit with a valid signature passes, and one with another signer's is refused even when the owner's code answers ERC-1271.

## Reviewer notes

### Mechanism

valid: a signature by a throwaway key is accepted. nostub: the same call with another spender, so the signature recovers to a different address, is refused. stub: the same refused call stays refused when the owner's code answers the magic value. approve: approve from the owner is accepted. supply: total supply is read.

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: an ERC-1271 path: stub shows an owner whose code answers the magic value does not make the refused call pass.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
