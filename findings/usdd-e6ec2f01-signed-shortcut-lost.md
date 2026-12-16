---
id: usdd-e6ec2f01-signed-shortcut-lost
format: 2
title: USDD holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA signature; a holder that takes real code loses it but can still call
  approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6ec2f01348067e7b064a0503a47b93e038cce9f'
  name: USDD
  code: bytecode
  code_url: https://etherscan.io/address/0xe6ec2f01348067e7b064a0503a47b93e038cce9f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not permit, once a holder account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xe6ec2f01348067e7b064a0503a47b93e038cce9f'
  fn: name()(string)
  is: USDD
  says: the token's name() returns USDD
  for:
  - name
- id: symbol
  call: '0xe6ec2f01348067e7b064a0503a47b93e038cce9f'
  fn: symbol()(string)
  is: USDD
  says: the token's symbol() returns USDD
  for:
  - what
- id: sel-permit
  selector: '0xe6ec2f01348067e7b064a0503a47b93e038cce9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code dispatches the EIP-2612 permit function
  for:
  - what
- id: sel-approve
  selector: '0xe6ec2f01348067e7b064a0503a47b93e038cce9f'
  fn: approve(address,uint256)
  says: the runtime code dispatches approve
  for:
  - evidence-2
- id: no-1271
  selector: '0xe6ec2f01348067e7b064a0503a47b93e038cce9f'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never calls ERC-1271 isValidSignature
  for:
  - justification
  - what
- id: revert-text
  bytecode: '0xe6ec2f01348067e7b064a0503a47b93e038cce9f'
  has: 555344443a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert reason USDD: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: permit-ok
  call: '0xe6ec2f01348067e7b064a0503a47b93e038cce9f'
  data: '0xd505accf000000000000000000000000634466fe39905350633437bf8ff233b529a48481000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b559c8e6a4e3842438cd9e18da95c76cd58069f13f354151def533a59456be26b5789506a9c3ff2c68328a2d24d009fd94c23fca59d57b1e708d168cdb8a78f6e'
  is: 0x
  says: a permit ECDSA-signed by a fresh key for value 1000 succeeds at the block
  for:
  - justification
  - what
- id: permit-bad
  call: '0xe6ec2f01348067e7b064a0503a47b93e038cce9f'
  data: '0xd505accf000000000000000000000000634466fe39905350633437bf8ff233b529a48481000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e9ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b559c8e6a4e3842438cd9e18da95c76cd58069f13f354151def533a59456be26b5789506a9c3ff2c68328a2d24d009fd94c23fca59d57b1e708d168cdb8a78f6e'
  reverts_with: 'USDD: INVALID_SIGNATURE'
  says: the same signature over value 1001 recovers another address and reverts
  for:
  - evidence-1
- id: stub-1271
  call: '0xe6ec2f01348067e7b064a0503a47b93e038cce9f'
  data: '0xd505accf000000000000000000000000634466fe39905350633437bf8ff233b529a48481000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e9ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b559c8e6a4e3842438cd9e18da95c76cd58069f13f354151def533a59456be26b5789506a9c3ff2c68328a2d24d009fd94c23fca59d57b1e708d168cdb8a78f6e'
  override:
    '0x634466fe39905350633437bf8ff233b529a48481':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'USDD: INVALID_SIGNATURE'
  says: with owner code answering ERC-1271 magic to any call, a wrong signature still reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xe6ec2f01348067e7b064a0503a47b93e038cce9f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x89ba504e163f7429cbca7bc4f85bcc32adaa110b'
  is: true
  says: a holder's direct approve call returns true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: holder
  call: '0xe6ec2f01348067e7b064a0503a47b93e038cce9f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89ba504e163f7429cbca7bc4f85bcc32adaa110b'
  is: 13021223
  says: account 0x89ba504e holds 13,021,223 base units of USDD
  for:
  - what
- id: holder-eoa
  code: '0x89ba504e163f7429cbca7bc4f85bcc32adaa110b'
  is: empty
  says: that holder's account has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e6ec2f01, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path, direct approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only and live (fresh signed permit passes, ERC-1271 stub ignored, no 1626ba7e/20c13b0b in code) while approve from an EOA holder returns true"
  claims: "31905c51d94af800178eecba76850d735a037062de71bdd255430eb3e1d86670"
related: []
---

## What happens

This USDD token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. The signed path is live: accounts hold USDD and a fresh signed permit passes. Permit never asks ERC-1271, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xe6ec2f01348067e7b064a0503a47b93e038cce9f#code) reverts with USDD: INVALID_SIGNATURE on a wrong signature, even when the owner answers ERC-1271.
- [approve](https://etherscan.io/address/0xe6ec2f01348067e7b064a0503a47b93e038cce9f#code) sets a holder's allowance from a direct call, with no signature.

## Reviewer notes

### Mechanism

The code is unverified. permit (selector 0xd505accf) builds the EIP-712 digest from the stored domain separator and the standard permit typehash, recovers the signer with the ecrecover precompile and requires a nonzero result equal to the owner argument, else it reverts with USDD: INVALID_SIGNATURE. A permit signed by a fresh key at the block succeeds; the same signature over another value reverts, also when the owner address is given code that answers the ERC-1271 magic value for any call. approve (0x095ea7b3) sets the caller's allowance with no signature, and a call from a holder returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the isValidSignature(bytes32,bytes) selector is absent, and an owner stub answering ERC-1271 does not rescue a wrong signature.
- Ruled out: a dormant path: an account with no code holds USDD at the block, and a fresh permit succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
