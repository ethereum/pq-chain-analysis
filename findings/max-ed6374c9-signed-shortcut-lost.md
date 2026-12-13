---
id: max-ed6374c9-signed-shortcut-lost
format: 2
title: Token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit asks no ERC-1271 contract, so signing holders must use approve once their account takes real
  code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed6374c9ccb4d4abdf3516a72225f3f885c5976e'
  name: Max
  code: verified
  code_url: https://etherscan.io/address/0x113f04518d4f27bc518ca8e947907aa41ea4261a#code
  proxy_of: '0x113f04518d4f27bc518ca8e947907aa41ea4261a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbf80433ccfa0a21e5e12ba21fa459854d08ec667'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly, not sign permits, before their account takes real code.
evidence_level: onchain
checks:
- id: ecdsa
  source: '0x113f04518d4f27bc518ca8e947907aa41ea4261a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x113f04518d4f27bc518ca8e947907aa41ea4261a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - what
- id: supply
  call: '0xed6374c9ccb4d4abdf3516a72225f3f885c5976e'
  fn: totalSupply()(uint256)
  is: 3330000000000000000
  says: the token has supply, so holders exist
  for:
  - what
- id: permitok
  call: '0xed6374c9ccb4d4abdf3516a72225f3f885c5976e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5420b37E17b8A1Bc2E1d6e1790f6B8A36fcbaF2d'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 99999999999
  - 27
  - '0x1c243caca2957e8a2d2952a553c4488f05e2de5a36d141005c1a7de73324415a'
  - '0x51c663e26831d070e3e2efb35ab2aba1f7a49736bf0859349cb75980c863803a'
  is: []
  says: a valid ECDSA permit signature of a throwaway owner executes at the block
  for:
  - what
- id: stubbad
  call: '0xed6374c9ccb4d4abdf3516a72225f3f885c5976e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5420b37E17b8A1Bc2E1d6e1790f6B8A36fcbaF2d'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 99999999999
  - 27
  - '0x2acd33112ef82cdd66a66cd3da005a4b643dd65975af20940834b501139275c4'
  - '0x4bda499c8d2f0a5c3d98f2508719b90637f38ef19732662bca5fdb9fd6ed21c1'
  reverts_with: 'ERC20Permit: invalid signature'
  override:
    '0x5420b37e17b8a1bc2e1d6e1790f6b8a36fcbaf2d':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with ERC-1271-answering code at the owner, a signature of another key still reverts
  for:
  - justification
  - what
- id: nostub
  call: '0xed6374c9ccb4d4abdf3516a72225f3f885c5976e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5420b37E17b8A1Bc2E1d6e1790f6B8A36fcbaF2d'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 99999999999
  - 27
  - '0x2acd33112ef82cdd66a66cd3da005a4b643dd65975af20940834b501139275c4'
  - '0x4bda499c8d2f0a5c3d98f2508719b90637f38ef19732662bca5fdb9fd6ed21c1'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call without code at the owner reverts the same way
  for:
  - what
- id: approve
  call: '0xed6374c9ccb4d4abdf3516a72225f3f885c5976e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x5420b37E17b8A1Bc2E1d6e1790f6B8A36fcbaF2d'
  is: true
  says: approve works with no signature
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
- who: r-0xed6374c9, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only permit (no ERC-1271 branch: a same-call differential with and
    without code at the owner) while the direct approve still works; the card states its live or dormant state from
    guards read; refuter agreed; a reviewer''s rejection of a token name no check returned fixed by removing the
    name from the title.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (ERC20PermitUpgradeable.sol:71-72); stub-vs-no-stub differential reverts alike; permitok shows live; approve works."
  claims: "d9a27df36959741cc9275a11a3455129a6293b16c3166d70102732bb4e50477e"
related: []
---

## What happens

Permit recovers the signer with ECDSA and requires it to equal the owner; it never asks an ERC-1271 contract. An owner whose account takes real code can no longer approve by signature; calling approve still works. The path is live: a valid signature passes today.

## Evidence

- [permit](https://etherscan.io/address/0x113f04518d4f27bc518ca8e947907aa41ea4261a#code) recovers with ECDSA and compares the result with the owner.

## Reviewer notes

### Mechanism

ecdsa and cmp show permit recovers and compares to the owner. permitok passes for a signature of a throwaway owner; stubbad and nostub revert the same way for a signature of another key, so an owner stub that answers the ERC-1271 magic value is never asked. approve shows the direct call needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: stubbad and nostub revert alike, with the stub at the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
