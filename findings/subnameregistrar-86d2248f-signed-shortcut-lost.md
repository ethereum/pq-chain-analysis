---
id: subnameregistrar-86d2248f-signed-shortcut-lost
format: 2
title: Subname owners lose signed subname actions if their account takes code
status: confirmed
severity: INFORMATIONAL
justification: The relayed create and delete need the owner's signature; the direct calls stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x86d2248fb5f3b14a1ca3904978314ad5450d4dc9"
  name: "SubnameRegistrar"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x86d2248fb5f3b14a1ca3904978314ad5450d4dc9#code
  proxy_of: "0x3d87365b23a2bc01cd9134d4202c762b6f506f30"
  copies: 1
  family: "0x360b66f40d8efe0c82b9eda6cc45c658d2cd6c9338ae271071d347bfbac9ec66"
  upgradeable: "yes"
  admin: "0xb34158488b213ed5a157a45da665e7561237cee1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Create or delete subnames with the direct calls once the owner's account takes code.
evidence_level: source
checks:
- id: withsig-src
  source: "0x3d87365b23a2bc01cd9134d4202c762b6f506f30"
  file: project/contracts/simplex/SubnameRegistrar.sol
  lines: [192, 208]
  has: "function createSubnameWithSig("
  says: createSubnameWithSig relays the parent owner's intent on an EIP-712 signature checked through SignatureChecker
  for: [what, evidence-1, justification]
- id: direct-src
  source: "0x3d87365b23a2bc01cd9134d4202c762b6f506f30"
  file: project/contracts/simplex/SubnameRegistrar.sol
  lines: [182, 187]
  has: "function createSubname("
  says: createSubname registers for the caller as parent owner by direct call, no signature
  for: [justification, action, evidence-2]
- id: consume-src
  source: "0x3d87365b23a2bc01cd9134d4202c762b6f506f30"
  file: project/contracts/simplex/SubnameRegistrar.sol
  lines: [330, 331]
  has: "if (!SignatureChecker.isValidSignatureNow(owner, digest, sig))"
  says: the signed path recovers the parent owner with ecrecover, ERC-1271 only as a fallback
  for: [what]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: createSubnameWithSig relays on the parent owner's EIP-712 signature (withsig-src, consume-src); createSubname registers for the caller directly (direct-src)"
  claims: "3dd670b2c982c84c33246a8c1daba0e4eea4aaa02e693a75808d58d73ae6f2e1"
related: []
---

## What happens

This SubnameRegistrar instance lets a parent name's owner create or delete subnames through a relayer with the owner's EIP-712 signature. An owner whose account takes real code stops recovering in the *WithSig paths; the direct createSubname and deleteSubname stay.

## Evidence

- [createSubnameWithSig](https://etherscan.io/address/0x3d87365b23a2bc01cd9134d4202c762b6f506f30#code) checks the parent owner's signature through SignatureChecker.isValidSignatureNow.
- [createSubname](https://etherscan.io/address/0x3d87365b23a2bc01cd9134d4202c762b6f506f30#code) requires only that the caller is the parent owner.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy of SubnameRegistrar 0x3d87365b23a2bc01cd9134d4202c762b6f506f30. _consumeIntent (lines 303-341) recovers the parent owner's signature over the intent typehash (with the nonce and deadline) through SignatureChecker.isValidSignatureNow — ecrecover first, ERC-1271 only against an owner that already has code. createSubnameWithSig and deleteSubnameWithSig relay on it; createSubname (lines 182-187) and deleteSubname (lines 256-260) do the same acts by direct call from the owner. An owner whose account takes real code loses the signed paths and keeps the direct ones; nothing is locked.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
