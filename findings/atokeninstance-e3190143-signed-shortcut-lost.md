---
id: atokeninstance-e3190143-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit stops for a holder who moves to real code; the holder's own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3190143eb552456f88464662f0c0c4ac67a77eb'
  name: ATokenInstance
  code: verified
  code_url: https://etherscan.io/address/0x9eb507147b99d3cde32a53bd5cd12bdeeac26e5c#code
  proxy_of: '0x9eb507147b99d3cde32a53bd5cd12bdeeac26e5c'
  copies: 1
value:
  usd: 69628488
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call before moving the holder's account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0xe3190143eb552456f88464662f0c0c4ac67a77eb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009eb507147b99d3cde32a53bd5cd12bdeeac26e5c'
  says: the EIP-1967 implementation slot names the implementation whose source is read
  for:
  - notes
- id: name
  call: '0xe3190143eb552456f88464662f0c0c4ac67a77eb'
  fn: name()(string)
  is: Aave Horizon RWA RLUSD
  says: the token's name
  for:
  - what
- id: supply
  call: '0xe3190143eb552456f88464662f0c0c4ac67a77eb'
  fn: totalSupply()(uint256)
  is: 138201143378955534921745901
  says: the total supply
  for:
  - what
- id: recover
  source: '0x9eb507147b99d3cde32a53bd5cd12bdeeac26e5c'
  file: src/contracts/protocol/tokenization/AToken.sol
  line: 161
  has: require(owner == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: permit compares the owner with the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0xe3190143eb552456f88464662f0c0c4ac67a77eb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xd8c19490769fDD59d93BB6A277314CD0dEFc54A7'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - 18446744073709551616
  - 28
  - '0x33bbc8a0e5e38061271787a836bab2e748a1d6d8ac7ad99a679c93bd18577215'
  - '0x381d3ed89c7db6edb5fdc76087eeb697968925563fc14b2b3c5a34206fb7a664'
  is: []
  says: permit with a correct signature of the owner runs and succeeds
  for:
  - what
- id: bad
  call: '0xe3190143eb552456f88464662f0c0c4ac67a77eb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xd8c19490769fDD59d93BB6A277314CD0dEFc54A7'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - 18446744073709551616
  - 27
  - '0x9b0e2e2b0048f76dd1cef061862e0103356d25070e7a9795dd3b0dcd0c618271'
  - '0x192737d25b5fc65c0b62ec7601dff9d2e542299607c363113732a4cf07f5b227'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023739'
  says: permit with a signature by another key is refused with the invalid signature code
  for:
  - notes
- id: badstub
  call: '0xe3190143eb552456f88464662f0c0c4ac67a77eb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xd8c19490769fDD59d93BB6A277314CD0dEFc54A7'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - 18446744073709551616
  - 27
  - '0x9b0e2e2b0048f76dd1cef061862e0103356d25070e7a9795dd3b0dcd0c618271'
  - '0x192737d25b5fc65c0b62ec7601dff9d2e542299607c363113732a4cf07f5b227'
  override:
    '0xd8c19490769fdd59d93bb6a277314cd0defc54a7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023739'
  says: the same call with code at the owner that answers the ERC-1271 magic value is refused the same way
  for:
  - what
- id: approve
  call: '0xe3190143eb552456f88464662f0c0c4ac67a77eb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1000
  from: '0xd8c19490769fDD59d93BB6A277314CD0dEFc54A7'
  is: true
  says: the holder's direct approve call succeeds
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
- who: r-0xe3190143, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works (candidate, bytecode evidence: unverified code); refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner == ecrecover (AToken.sol:161); valid/bad/badstub show a correct signature accepted and a code-holding owner with ERC-1271 stub still refused; approve works."
  claims: "b2091bbcb5cb4c6bb1d8b611c9df4776456a943720bd495b9b9269402eda4bd0"
related: []
---

## What happens

Total supply is 138201143378955534921745901; the name reads Aave Horizon RWA RLUSD. permit accepts a signature recovering to the owner; an owner holding code that answers the ERC-1271 magic value is still refused. A holder whose account takes real code loses permit; the direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xe3190143eb552456f88464662f0c0c4ac67a77eb#code) requires the owner to equal the ecrecover result.

## Reviewer notes

### Mechanism

recover shows permit comparing the owner with the ecrecover result; valid shows a correct signature accepted; bad and badstub show the same refusal with and without code at the owner; approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: badstub refuses a bad signature for an owner address that holds code answering the magic value, as bad does without code.

### Questions

- Whose money is the value this address holds? No check read here shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
