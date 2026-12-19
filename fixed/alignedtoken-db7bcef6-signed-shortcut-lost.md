---
id: alignedtoken-db7bcef6-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account moves to real code can no longer use permit, but still approves directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb7bcef68f1b6a7344722ce41c9dedb4400781b4'
  name: AlignedToken
  code: verified
  code_url: https://etherscan.io/address/0x76d1bfe5deaf3e283bfba417ae262db858f5fe01#code
  proxy_of: '0x76d1bfe5deaf3e283bfba417ae262db858f5fe01'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6b9a776340bfb81371543f4e7edac6afa962910a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve with the direct call, not a permit signature, before moving the holder's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x76d1bfe5deaf3e283bfba417ae262db858f5fe01'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  source: '0x76d1bfe5deaf3e283bfba417ae262db858f5fe01'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: permit refuses when the recovered signer is not the owner
  for:
  - evidence-1
  - justification
  - what
- id: cname
  source: '0x76d1bfe5deaf3e283bfba417ae262db858f5fe01'
  file: src/AlignedToken.sol
  line: 13
  has: contract AlignedToken is
  says: the implementation contract is named AlignedToken
  for:
  - name
- id: supply
  call: '0xdb7bcef68f1b6a7344722ce41c9dedb4400781b4'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: total supply read at the block
  for:
  - what
- id: live
  call: '0xdb7bcef68f1b6a7344722ce41c9dedb4400781b4'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c1774f58611c80035b7f27559a9b531c12c5d0f0a2ec2fd58b88625cfb700d71f00939cb60e7936d2bce9f288c4d6fb80e883a80d4f19d8d4d1ee300e3b5d5c32'
  is: 0x
  says: permit with a valid signature by the owner's key runs without reverting
  for:
  - what
- id: stub-refused
  call: '0xdb7bcef68f1b6a7344722ce41c9dedb4400781b4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 2000000000
  - 28
  - '0x1774f58611c80035b7f27559a9b531c12c5d0f0a2ec2fd58b88625cfb700d71f'
  - '0x00939cb60e7936d2bce9f288c4d6fb80e883a80d4f19d8d4d1ee300e3b5d5c32'
  reverts_with: '0x4b800e46'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with real code at the owner that answers the ERC-1271 magic value, permit still refuses with the invalid-signer
    error
  for:
  - action
  - justification
  - what
- id: direct
  call: '0xdb7bcef68f1b6a7344722ce41c9dedb4400781b4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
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
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works. The refuter was unsure only about the EIP-8151 replay and noted the stub
    differential needs a code override; the whole-code absence of an ERC-1271 selector is checked too; no claim
    was objected to.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer == owner (ERC20PermitUpgradeable.sol:66-67); stub-refused shows an ERC-1271 stub owner is refused; approve works directly; permit live at block."
  claims: "0a8b784406981409afcb3cb07f75ef5237c3cf4c50299145e63a6438879f9a0d"
related: []
---

## What happens

The token's permit recovers the signer with ECDSA and compares it with the owner. An owner whose account takes real code is not asked through ERC-1271. Total supply reads 10000000000000000000000000000 and a valid permit passes; approve works directly.

## Evidence

- [permit](https://etherscan.io/address/0xdb7bcef68f1b6a7344722ce41c9dedb4400781b4#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

recover and owner-eq show permit's only signature check is ECDSA against the owner. stub-refused shows an owner with code answering the ERC-1271 magic value is still refused. live and direct show the signed and direct paths run.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: the source check recover shows ECDSA.recover alone and stub-refused shows the refusal.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
