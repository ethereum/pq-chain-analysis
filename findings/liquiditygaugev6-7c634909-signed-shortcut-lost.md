---
id: liquiditygaugev6-7c634909-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit works only through ecrecover; a holder whose account takes real code can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c634909ddbfd5c6eed7ccf3611e8c4f3643635d'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x7c634909ddbfd5c6eed7ccf3611e8c4f3643635d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by calling approve directly, before moving the account to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: decl
  source: '0x7c634909ddbfd5c6eed7ccf3611e8c4f3643635d'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the function is called permit
  for:
  - evidence-1
- id: ecr
  source: '0x7c634909ddbfd5c6eed7ccf3611e8c4f3643635d'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the ecrecover result with the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x7c634909ddbfd5c6eed7ccf3611e8c4f3643635d'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x7c634909ddbfd5c6eed7ccf3611e8c4f3643635d'
  fn: is_killed()(bool)
  is: true
  says: the killed flag reads true
  for:
  - what
- id: valid
  call: '0x7c634909ddbfd5c6eed7ccf3611e8c4f3643635d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x000000000000000000000000000000000000dead'
  - 1000
  - 57896044618658097711785492504343953926634992332820282019728792003956564819968
  - 27
  - '0xd47293662e306076fa56f3d706c26ef9b49cc02d59836f7a084f87d63aa70124'
  - '0x6500d09ec43e800def08e54382642d8c2f6283fb96fbfaadd4c62314f2b3862a'
  is: true
  says: a valid owner signature is accepted
  for:
  - action
  - justification
  - what
- id: magic
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 0x
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e'
  says: the stub answers the ERC-1271 magic value
  for:
  - notes
- id: stub
  call: '0x7c634909ddbfd5c6eed7ccf3611e8c4f3643635d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x000000000000000000000000000000000000dead'
  - 1000
  - 57896044618658097711785492504343953926634992332820282019728792003956564819968
  - 27
  - '0xd47293662e306076fa56f3d706c26ef9b49cc02d59836f7a084f87d63aa70124'
  - '0xd47293662e306076fa56f3d706c26ef9b49cc02d59836f7a084f87d63aa70124'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with an owner answering the magic value, a bad signature still reverts
  for:
  - justification
  - what
- id: approve
  call: '0x7c634909ddbfd5c6eed7ccf3611e8c4f3643635d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1000
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: true
  says: the holder's direct approve works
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
- who: r-0x7c634909, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); stub reverts despite ERC-1271 magic; approve works; supply 0 and is_killed true read."
  claims: "a6e3921a7ce0c6fa8d1c3586d2c7882e504fc7d26e6be84d13526632db82734b"
related: []
---

## What happens

Total supply is 0 and the killed flag reads true. permit accepts a valid ECDSA signature and does not ask an owner whose code answers ERC-1271. An owner whose account takes real code is not recovered, so permit fails; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x7c634909ddbfd5c6eed7ccf3611e8c4f3643635d#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

ecr shows permit recovers the signer with ecrecover and compares it to the owner. valid shows a valid signature is accepted for an owner without code; stub shows the same call with an owner whose code returns the ERC-1271 magic value (magic) and a bad signature reverts. approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: stub reverts for an owner answering the magic value (magic).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
