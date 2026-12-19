---
id: atokeninstance-946281a2-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder's signed permit stops working once the account takes real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x946281a2d0dd6e650d08f74833323d66ae4c8b12'
  name: ATokenInstance
  code: verified
  code_url: https://etherscan.io/address/0x9eb507147b99d3cde32a53bd5cd12bdeeac26e5c#code
  proxy_of: '0x9eb507147b99d3cde32a53bd5cd12bdeeac26e5c'
  copies: 1
value:
  usd: 49425099
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call instead of a signed permit before moving the account to real
  code.
evidence_level: source
checks:
- id: cname
  source: '0x9eb507147b99d3cde32a53bd5cd12bdeeac26e5c'
  file: src/contracts/instances/ATokenInstance.sol
  line: 13
  has: contract ATokenInstance is AToken {
  says: the contract is named ATokenInstance
  for:
  - name
- id: ecr
  source: '0x9eb507147b99d3cde32a53bd5cd12bdeeac26e5c'
  file: src/contracts/protocol/tokenization/AToken.sol
  line: 161
  has: require(owner == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: permit requires the owner to equal the ecrecover result
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x9eb507147b99d3cde32a53bd5cd12bdeeac26e5c'
  file: src/contracts/protocol/tokenization/AToken.sol
  line: 152
  has: require(block.timestamp <= deadline, Errors.INVALID_EXPIRATION);
  says: permit requires an unexpired deadline
  for:
  - what
- id: supply
  call: '0x946281a2d0dd6e650d08f74833323d66ae4c8b12'
  fn: totalSupply()(uint256)
  is: '60131735887070790555961662'
  says: total supply is 60131735887070790555961662
  for:
  - what
- id: permitok
  call: '0x946281a2d0dd6e650d08f74833323d66ae4c8b12'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e800000000000000000000000000000000000000000000000000000000000000001c59b4a9d17a9a67819cdb6f7ac8cfc9199daeb3da1924f5832e1f73bdb92eafa0459b9e87170e4ed52ab09b844f8167a077b212c81cedc13686c6633a9de8de15'
  is: 0x
  says: a permit signed by a throwaway key for its own address is accepted
  for:
  - what
- id: permitbad
  call: '0x946281a2d0dd6e650d08f74833323d66ae4c8b12'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e800000000000000000000000000000000000000000000000000000000000000001c21aeee9d8b5970ad257f7911005cd127807f44bd0166a5337ae7ac3900e9e3f5384293cac9b2cea07891995a639fafc1b8740615b16f6e74a295ddddd3e52f24'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023739000000000000000000000000000000000000000000000000000000000000'
  says: a permit signed by another key is refused
  for:
  - notes
- id: permitbadstub
  call: '0x946281a2d0dd6e650d08f74833323d66ae4c8b12'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e800000000000000000000000000000000000000000000000000000000000000001c21aeee9d8b5970ad257f7911005cd127807f44bd0166a5337ae7ac3900e9e3f5384293cac9b2cea07891995a639fafc1b8740615b16f6e74a295ddddd3e52f24'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023739000000000000000000000000000000000000000000000000000000000000'
  says: the same bad permit is still refused when the owner address holds code that returns the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x946281a2d0dd6e650d08f74833323d66ae4c8b12'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0xb6e05169d405eE156d5dE37Bff534156A313bcF5'
  is: true
  says: a holder calls approve directly and it returns true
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
- who: r-0x946281a2, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: AToken.sol:161 requires owner == ecrecover; permitbadstub shows the bad permit still refused with ERC-1271 stub code; permitok shows the path live; direct approve returns true."
  claims: "0a3fc54ba652298a9469128c5a102a8488f32fb49721ecf3c62f7589e22dcf7b"
related: []
---

## What happens

Total supply is 60131735887070790555961662. The token accepts a permit signed by the holder's key. It recovers the signer with ecrecover and never asks an owner with real code through ERC-1271. The holder's direct approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0x9eb507147b99d3cde32a53bd5cd12bdeeac26e5c#code) requires the owner to equal the ecrecover result.

## Reviewer notes

### Mechanism

ecr cites the owner-equals-ecrecover requirement. permitok accepts a valid permit and permitbad refuses a bad one; permitbadstub gives the owner address ERC-1271-answering code and the bad permit is still refused. approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: permitbadstub refuses with the stub in place.

### Questions

- Whose money does the supply represent (users, operator or mixed)? No check here shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
