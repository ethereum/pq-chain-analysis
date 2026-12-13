---
id: wsbswap-d6a7c497-signed-shortcut-lost
format: 2
title: Wsbswap permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6a7c49776e5e637e04771ef6e748209bc217404'
  name: Wsbswap
  code: bytecode
  code_url: https://etherscan.io/address/0xd6a7c49776e5e637e04771ef6e748209bc217404#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xd6a7c49776e5e637e04771ef6e748209bc217404'
  fn: name()(string)
  is: Wsbswap
  says: the token's name() returns Wsbswap
  for:
  - name
  - what
- id: supply
  call: '0xd6a7c49776e5e637e04771ef6e748209bc217404'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is not zero
  for:
  - what
- id: permit-ok
  call: '0xd6a7c49776e5e637e04771ef6e748209bc217404'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '99999999999'
  - '28'
  - '0x7b5a9cade56f3149a554e88a1c455b923abc2988fe009edce9f7ac0d8f85a90c'
  - '0x46f2328ae190731bdb7a5b48e9a8f89395ce06451a1ae0a36decf9fa1320430c'
  is: ''
  says: permit with a valid signature by the owner's key runs without reverting
  for:
  - evidence-1
  - what
  - whose
- id: permit-wrong
  call: '0xd6a7c49776e5e637e04771ef6e748209bc217404'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '99999999999'
  - '28'
  - '0xca8946a7dc5c2add061c602b912a79deab51e90dd4d598fafe5eb26d8b795604'
  - '0x6eb225ea94ec5ecd92d0228df7259c0acbc01ece876049869350cb8bb720e03a'
  reverts_with: 'Wsb::permit: unauthorized'
  says: permit with a signature by another key for the same owner reverts
  for:
  - evidence-1
  - justification
  - what
- id: permit-stub
  call: '0xd6a7c49776e5e637e04771ef6e748209bc217404'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000055aa'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '99999999999'
  - '28'
  - '0xde5274cb7c3525f81a59a59a7024f9cf44f60d09c17f78ccf411d136dad6f85c'
  - '0x4232c61a5f188975d45c467c061aa84983d7e92df2c92ed4c128017a617059e4'
  override:
    '0x00000000000000000000000000000000000055aa':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'Wsb::permit: unauthorized'
  says: permit for an owner that has code answering the ERC-1271 magic value, with another key's signature, still
    reverts
  for:
  - evidence-2
  - what
- id: stub-answers
  call: '0x00000000000000000000000000000000000055aa'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  override:
    '0x00000000000000000000000000000000000055aa':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e'
  says: the stub owner answers the ERC-1271 magic value
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0xd6a7c49776e5e637e04771ef6e748209bc217404'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-pause
  selector: '0xd6a7c49776e5e637e04771ef6e748209bc217404'
  fn: paused()
  absent: true
  says: the contract has no paused function
  for:
  - notes
- id: direct
  call: '0xd6a7c49776e5e637e04771ef6e748209bc217404'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  from: '0x00000000000000000000000000000000000055aa'
  override:
    '0x00000000000000000000000000000000000055aa':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve called by an account with code succeeds
  for:
  - action
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d6a7c497, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19, INFORMATIONAL (was LOW): Wsbswap permit stops working for holders whose accounts take
    real code. Permit/signed path recovers with ECDSA only (no ERC-1271 branch: a stub owner answering the magic
    value is refused; the holder''s direct call still works); path state as the card states it from the guards read:
    A holder whose account takes real code can still call approve itself. Evidence: bytecode evidence (unverified
    code), a candidate. No reader corrections; the refuter agreed.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-wrong/permit-stub/stub-answers/direct read the live owner-only permit refusing an ERC-1271 owner while approve works; no-pause shows it is live."
  claims: "14400d864b9d11ec81a23ead115625f1556db51090e694de758fcecbcfb1fc5a"
related: []
---

## What happens

Wsbswap's permit accepts an approval only when the signature recovers to the owner's own address, and it runs today. It has no ERC-1271 path: an owner with real code that answers the ERC-1271 magic value is still refused. A holder whose account takes real code can still call approve itself.

## Evidence

- [Contract code](https://etherscan.io/address/0xd6a7c49776e5e637e04771ef6e748209bc217404#code): permit accepts the owner's valid signature and reverts for another key's.
- [Contract code](https://etherscan.io/address/0xd6a7c49776e5e637e04771ef6e748209bc217404#code): an owner with real code answering the ERC-1271 magic value is refused the same way.

## Reviewer notes

### Mechanism

permit-ok: a signature by the owner's key is accepted. permit-wrong: a signature by another key for that owner reverts. permit-stub and stub-answers: an owner with real code that answers the ERC-1271 magic value is still refused. no1271 and no-pause: the ERC-1271 selector and a pause function are absent. direct: approve from an account with real code succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for owners with real code: permit-stub and no1271 show there is none.
- Ruled out: Permit closed: permit-ok accepts a valid signature at the block and supply is not zero, and no-pause shows no pause function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
