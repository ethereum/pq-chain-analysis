---
id: stealthnameresolver-c143f537-rotate-signer-before-migrating
format: 2
title: Gateway response signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A response signer that moves to real code is no longer recovered; the registry owner can replace
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc143f537b535c604a5e0be31ecccbc8c8dd8ae98'
  name: StealthNameResolver
  code: verified
  code_url: https://etherscan.io/address/0xc143f537b535c604a5e0be31ecccbc8c8dd8ae98#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with setGatewaySigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0xc143f537b535c604a5e0be31ecccbc8c8dd8ae98'
  file: contracts/names/StealthNameResolver.sol
  line: 14
  has: contract StealthNameResolver is
  says: the contract's name
  for:
  - name
- id: recover
  source: '0xc143f537b535c604a5e0be31ecccbc8c8dd8ae98'
  file: contracts/names/StealthNameResolver.sol
  lines:
  - 35
  - 46
  has: address signer = ECDSA.recover(digest, sig);
  says: the callback recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: guard
  source: '0xc143f537b535c604a5e0be31ecccbc8c8dd8ae98'
  file: contracts/names/StealthNameResolver.sol
  line: 43
  has: if (!registry.isGatewaySigner(signer)) revert UntrustedSigner(signer);
  says: the recovered signer must be marked in the registry
  for:
  - evidence-1
  - what
- id: reg
  call: '0xc143f537b535c604a5e0be31ecccbc8c8dd8ae98'
  fn: registry()(address)
  is: '0x13aaC1C7B3D7070458B03590fE2Ec00657124e37'
  says: the registry the resolver asks
  for:
  - what
- id: setter
  source: '0x13aac1c7b3d7070458b03590fe2ec00657124e37'
  file: contracts/names/StealthNameRegistry.sol
  line: 86
  has: function setGatewaySigner(address signer, bool allowed) external onlyOwner {
  says: the registry's setter for gateway signers is owner-only
  for:
  - action
  - justification
- id: owner
  call: '0x13aac1c7b3d7070458b03590fe2ec00657124e37'
  fn: owner()(address)
  is: '0xCdC66e01d3C08855D921EF3fe79030FDdffedd9c'
  says: the registry's owner
  for:
  - action
  - justification
- id: ownercode
  code: '0xcdc66e01d3c08855d921ef3fe79030fddffedd9c'
  is: empty
  says: the owner's account has no code
  for:
  - action
- id: grant
  logs: '0x13aac1c7b3d7070458b03590fe2ec00657124e37'
  topic: '0x18d0fb510b0011277ca33fdd76c55f8b37f632275df801a216d201ff2892d0ad'
  topics:
  - '0x000000000000000000000000cdc66e01d3c08855d921ef3fe79030fddffedd9c'
  from: 26284821
  to: 26284821
  count: 1
  says: the registry logged a gateway signer set for this account
  for:
  - notes
- id: issigner
  call: '0x13aac1c7b3d7070458b03590fe2ec00657124e37'
  fn: isGatewaySigner(address)(bool)
  args:
  - '0xCdC66e01d3C08855D921EF3fe79030FDdffedd9c'
  is: 'true'
  says: that account reads true as a gateway signer
  for:
  - what
- id: scode
  code: '0xcdc66e01d3c08855d921ef3fe79030fddffedd9c'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: snonce
  nonce: '0xcdc66e01d3c08855d921ef3fe79030fddffedd9c'
  is: 46
  says: the signer's account nonce
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xc143f537, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A response signer that moves to real code is no longer recovered; the registry
    owner can replace the key.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: source lines 35-46 and 43 read, registry/isGatewaySigner/owner/code/nonce checks match, setter onlyOwner read at line 86, no ERC-1271 branch in the callback."
  claims: "22d42d6ea284c93250128b7db2c35e05e03ac5cd64c6892587fe11756a87e490"
related: []
---

## What happens

The resolver recovers a response signature with ECDSA and requires that signer to be marked as a gateway signer in its registry. A signer is set to true there; its account has no code and its nonce reads 46.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xc143f537b535c604a5e0be31ecccbc8c8dd8ae98#code) recovers the signer with ECDSA and reverts unless the registry marks it as a gateway signer.

## Reviewer notes

### Mechanism

recover: the callback recovers the signer from the response signature; guard: it reverts unless the registry (reg) marks that signer. setter: the registry's owner-only function sets the flag; owner reads the signer's own address (ownercode: no code). logs: the grant of the current signer; issigner, scode, snonce: its state at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: recover shows the whole callback (lines 35-46) and it has none for signers with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
