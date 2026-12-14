---
id: contract-4f19d1f7-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses the signed approval only; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f19d1f7d4263d974e3199f1c2b3036c07f90152'
  code: bytecode
  code_url: https://etherscan.io/address/0x4f19d1f7d4263d974e3199f1c2b3036c07f90152#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd2ab97b4e4c04dfca256ccbb694e11584492e664'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by a direct call, not by a signature, before moving the account to real code.
evidence_level: bytecode
checks:
- id: valid
  call: '0x4f19d1f7d4263d974e3199f1c2b3036c07f90152'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x630c8d194e5464da159ba8880d413e760fdc497dd2ed00dcb0a11b3e5c20dbd4'
  - '0x1b32739047d5d9eee05350179ce8c3e91d9815ae84f6705a7659a8dee4f8a47c'
  says: permit run with a valid signature of a throwaway key over the contract's own domain separator and nonce
    0 is accepted
  is: []
  for:
  - evidence-1
  - justification
  - what
- id: bad
  call: '0x4f19d1f7d4263d974e3199f1c2b3036c07f90152'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000aa'
  - '6'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x630c8d194e5464da159ba8880d413e760fdc497dd2ed00dcb0a11b3e5c20dbd4'
  - '0x1b32739047d5d9eee05350179ce8c3e91d9815ae84f6705a7659a8dee4f8a47c'
  says: the same call with a different value, so the signature no longer matches the owner, reverts
  reverts_with: '0xddafbaef'
  for:
  - what
- id: badstub
  call: '0x4f19d1f7d4263d974e3199f1c2b3036c07f90152'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000aa'
  - '6'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x630c8d194e5464da159ba8880d413e760fdc497dd2ed00dcb0a11b3e5c20dbd4'
  - '0x1b32739047d5d9eee05350179ce8c3e91d9815ae84f6705a7659a8dee4f8a47c'
  says: 'the same bad call reverts when the owner has code that answers the ERC-1271 magic value: no ERC-1271 question
    is asked'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0xddafbaef'
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0x4f19d1f7d4263d974e3199f1c2b3036c07f90152'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '7'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: 'true'
  says: the owner approves a spender by a direct call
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
- who: r-0x4f19d1f7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): a valid permit is accepted,
    an ERC-1271 stub at the owner changes nothing, approve works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: valid permit accepted, changed-value permit reverts 0xddafbaef with and without an ERC-1271-answering stub at the owner, direct approve returns true; path stated live at the block"
  claims: "4f511e51aed7453d1e9d6d23a9b6c238f455b5a325d523fcefd60841f30eb508"
related: []
---

## What happens

The token accepts an approval by signature while the signature is valid for the owner at the block. An owner with real code that answers ERC-1271 is not asked: a signature that does not match still reverts. The owner can still approve by a direct call.

## Evidence

- [Contract code](https://etherscan.io/address/0x4f19d1f7d4263d974e3199f1c2b3036c07f90152#code) is unverified; a differential call shows the signed approval accepts only a matching signature.

## Reviewer notes

### Mechanism

valid: a matching signature is accepted. bad and badstub: a non-matching signature reverts the same with and without ERC-1271-answering code at the owner. direct: approve works from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: badstub shows none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
