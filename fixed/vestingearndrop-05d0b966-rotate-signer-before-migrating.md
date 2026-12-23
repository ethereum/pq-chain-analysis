---
id: vestingearndrop-05d0b966-rotate-signer-before-migrating
format: 2
title: Earndrop signer key must be rotated before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The signer is checked with ECDSA only; the owner can replace it with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05d0b96676586aa882c7d32f7fc83e78042fc400'
  name: VestingEarndrop
  code: verified
  code_url: https://etherscan.io/address/0x05d0b96676586aa882c7d32f7fc83e78042fc400#code
  copies: 2
  family: b751119ea0763e344777b8c7b0254581
  upgradeable: 'no'
  admin: '0x78a6c322fe2b4a8ae7124702d92d3bf954e75e94'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner, called by the owner, before the signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x05d0b96676586aa882c7d32f7fc83e78042fc400'
  file: src/VestingEarndrop/VestingEarndrop.sol
  line: 28
  has: contract VestingEarndrop is
  says: the contract is named VestingEarndrop
  for:
  - name
- id: ecdsa
  source: '0x05d0b96676586aa882c7d32f7fc83e78042fc400'
  file: src/VestingEarndrop/VestingEarndrop.sol
  line: 557
  has: return ECDSA.recover(_hash, _signature) == signer;
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x05d0b96676586aa882c7d32f7fc83e78042fc400'
  file: src/VestingEarndrop/VestingEarndrop.sol
  line: 140
  has: function setSigner(address _signer) external onlyOwner {
  says: setSigner is owner-only
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x05d0b96676586aa882c7d32f7fc83e78042fc400'
  fn: owner()(address)
  is: '0x78a6C322fE2b4a8aE7124702D92d3BF954e75e94'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x05d0b96676586aa882c7d32f7fc83e78042fc400'
  fn: signer()(address)
  is: '0xAa64FA67856f2C89d6456595bc21418237f78024'
  says: the stored signer at the block
  for:
  - action
  - what
- id: signercode
  code: '0xaa64fa67856f2c89d6456595bc21418237f78024'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0xaa64fa67856f2c89d6456595bc21418237f78024'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: none1
  call: '0x05d0b96676586aa882c7d32f7fc83e78042fc400'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: earndrop 1 has all-zero fields
  data: '0xdc886ff10000000000000000000000000000000000000000000000000000000000000001'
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
- who: r-0x05d0b966, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer is checked with ECDSA only; the owner can replace it with setSigner.;
    the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (VestingEarndrop.sol:557) compares ECDSA.recover with signer; setSigner onlyOwner (l.140); signer has no code and nonce 0; earndrops(1) is all zero, so it does not exist."
  claims: "4cb19f3e14e027ce02e9d7b5ff61def15e984fbc4500c913388b10c546278d8e"
related: []
---

## What happens

Earndrop activation and claims need a signature that ECDSA-recovers to the stored signer. The signer account has no code and has sent no transaction; the owner can replace it. Earndrop 1 does not exist at the block.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x05d0b96676586aa882c7d32f7fc83e78042fc400#code) compares the ECDSA-recovered address with the stored signer.

## Reviewer notes

### Mechanism

ecdsa: the recovered address is compared with the stored signer. setter and owner: setSigner is owner-only, and the owner reads as in the owner check.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ecdsa: the check has no ERC-1271 branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
