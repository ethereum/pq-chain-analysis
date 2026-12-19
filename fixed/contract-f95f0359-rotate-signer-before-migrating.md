---
id: contract-f95f0359-rotate-signer-before-migrating
format: 2
title: Release signers must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Releases stop only if enough signers move their accounts to real code; nothing breaks before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf95f0359704a66db38d159e5a99721f069f30d9c'
  code: bytecode
  code_url: https://etherscan.io/address/0xf95f0359704a66db38d159e5a99721f069f30d9c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 78031
  basis: held
activity:
  txs_90d: 18
impact: liveness
evidence_level: bytecode
checks:
- id: thr
  call: '0xf95f0359704a66db38d159e5a99721f069f30d9c'
  fn: releaseThreshold()(uint256)
  args: []
  is: '2'
  says: two signatures are needed for a release
  for:
  - justification
  - what
- id: list
  call: '0xf95f0359704a66db38d159e5a99721f069f30d9c'
  data: '0xb4ff37de'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000007000000000000000000000000f3f2f289f5b4698a9aa57c530174157430ef932500000000000000000000000015c39a3c937b06da2be9ff4c533dd253b085bbcc00000000000000000000000067dbe4a22215607dc71b21ffc540eb6089fc455d000000000000000000000000b29ae6cd54f572bc6c0c363094ac4e604adafe96000000000000000000000000753553071c45bfd953862a96c31a2aa4184dc05b00000000000000000000000098e86bf8f703b98151e03379f01911fd168991ea00000000000000000000000002f1b31db486a97beeb3ef7a89fed19cfebc41ff'
  says: the stored signer list holds seven addresses
  for:
  - what
- id: s1
  call: '0xf95f0359704a66db38d159e5a99721f069f30d9c'
  data: '0x34afc73f000000000000000000000000753553071c45bfd953862a96c31a2aa4184dc05b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a key recovered in a release is a stored signer
  for:
  - evidence-1
  - what
- id: s3
  code: '0x753553071c45bfd953862a96c31a2aa4184dc05b'
  is: empty
  says: that signer has no code at the block
  for:
  - evidence-1
- id: mos
  call: '0xf95f0359704a66db38d159e5a99721f069f30d9c'
  fn: mos()(address)
  args: []
  is: '0x0000317Bec33Af037b5fAb2028f52d14658F6A56'
  says: the relay contract releases go through
  for:
  - what
- id: rel
  bytecode: '0xf95f0359704a66db38d159e5a99721f069f30d9c'
  has: 63a3034506
  says: the release entry point is in the code
  for:
  - justification
  - what
- id: add
  bytecode: '0xf95f0359704a66db38d159e5a99721f069f30d9c'
  has: 6322ba7bbe
  says: the signer-adding function is in the code
  for:
  - notes
- id: addrole
  call: '0xccc7b6cb4be1e57787e76ab8989f4c34726aeccc'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0xf95f0359704a66db38d159e5a99721f069f30d9c'
  - '0x22ba7bbe'
  is: '0'
  says: adding a signer is restricted to the AccessManager's admin role
  for:
  - notes
- id: no1271
  bytecode: '0xf95f0359704a66db38d159e5a99721f069f30d9c'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 call
  for:
  - what
- id: tx1
  tx: '0x0796d366d2b38b58e6e3c43e1f8eba47073404cad6bba3bdc660d64ed1447c8a'
  to: '0x0000317Bec33Af037b5fAb2028f52d14658F6A56'
  ok: true
  says: a release through the relay succeeded
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified token vault: its release function (0xa3034506) accepts calls only from the relay
    stored as mos(), needs releaseThreshold (2) signatures, each recovered with ecrecover and required to be one
    of seven stored signers, then pays the relay. A signer whose account moves to real code stops counting: a migration
    notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, a candidate on decompiled evidence. The refuter
    was unsure that 0x22ba7bbe adds signers, which only the decompilation shows; the reader agreed and corrected
    the card: the justification no longer claims a setter, and a question now names 0x22ba7bbe, its gate (AccessManager
    role 0, held at the block by 0xaaaaee75 and 0xff0d7803 per the RoleGranted logs) and what is unproven. Action
    and whose stay empty.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The code's one ecrecover (OZ tryRecover at 0x24cd) is reached from the 0xa3034506 release handler only; tx 0x0796d366 moved tokens from the vault to the relay; threshold 2, 7 signers."
  claims: "40b35637a4ac63a247252ae7189ebe952d0d878fe9bda15876eac621e1e4501a"
related: []
---

## What happens

This token vault releases tokens to its relay contract only when at least two of seven stored signer keys sign with ECDSA. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [A release](https://etherscan.io/tx/0x0796d366d2b38b58e6e3c43e1f8eba47073404cad6bba3bdc660d64ed1447c8a) through the relay contract recovered stored signers of this vault.

## Reviewer notes

### Mechanism

Unverified bytecode, read from a decompilation. The function with selector 0xa3034506 accepts calls only from the relay address stored as mos() (0x0000317bec33af037b5fab2028f52d14658f6a56); it requires the signature count to reach releaseThreshold (2 at the block), recovers each signature with ecrecover over an EIP-712 digest, requires each recovered address to be a stored signer (selector 0x34afc73f, true for three recovered keys), then transfers the token to the relay. The signer list (selector 0xb4ff37de) holds seven addresses. Function 0x22ba7bbe (adds an address to the signer set, per the decompilation) and 0x53446f19 are restricted through the AccessManager at authority() 0xccc7b6cb...; 0x22ba7bbe needs role 0 (ADMIN), 0x53446f19 role 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: the recovered signers in the trace window (0x7535..., 0xb29a..., 0x98e8...) have no code at the block.

### Questions

- Which function replaces a signer key? 0x22ba7bbe is gated to AccessManager 0xccc7b6cb's ADMIN role (role 0, held at the block by 0xaaaaee75 and 0xff0d7803 per its RoleGranted logs), but that it adds a release signer rests only on a decompiler's reading of unverified code.
- Who holds the signer keys and whose tokens the vault holds (bridge users or the operator)? The code is unverified and no team is named on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
