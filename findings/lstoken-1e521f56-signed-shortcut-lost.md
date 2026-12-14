---
id: lstoken-1e521f56-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA signature; a holder with real code can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e521f5628e5ef18552b0fcf45326959f3b3b779'
  name: LSToken
  code: verified
  code_url: https://etherscan.io/address/0x312c0a7d85c184a4b5ca006a1d7fb8f30916d086#code
  proxy_of: '0x312c0a7d85c184a4b5ca006a1d7fb8f30916d086'
  copies: 12
  family: 9bd090c8b2429105175e26ee29d8dbb3
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: onchain
checks:
- id: recover
  source: '0x312c0a7d85c184a4b5ca006a1d7fb8f30916d086'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: require(signer == owner
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x1e521f5628e5ef18552b0fcf45326959f3b3b779'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cf9ae1b08f4b9a663656052845687b9d1fc601c0722b49e184d647985cc4c72510745b9ff1a86b45e303751e083bf00eb7c11deb9dcf528c3734562755cd10930'
  is: 0x
  says: a permit signed by the owner's own key, an account with no code, executes
  for:
  - justification
  - what
- id: badstub
  call: '0x1e521f5628e5ef18552b0fcf45326959f3b3b779'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b7ab1d8c3373de1cde2db0f0595e3cf76295725a06f1f1a18f3f23071ae9eeaf974a5eb1f048999eedff43cd88d1ee778bfe0dcaf8fbeccd3a5df49eaa14dee26'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: with ERC-1271-answering code at the owner, a permit signed by another key is still refused
  for:
  - justification
  - what
- id: approve
  call: '0x1e521f5628e5ef18552b0fcf45326959f3b3b779'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: 'true'
  says: the same account calls approve directly and it succeeds
  for:
  - justification
  - what
- id: supply
  call: '0x1e521f5628e5ef18552b0fcf45326959f3b3b779'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x1e521f56, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0, a valid signature accepted; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSAUpgradeable.recover and requires signer == owner (ERC20PermitUpgradeable.sol:71-72); badstub shows a 1271-answering owner is still refused; approve works directly."
  claims: "3cf9681cd542750ec9f41556276c46df11c3d0e05de1758391404dd706fe7ca6"
related: []
---

## What happens

The permit function recovers the signer with ECDSA and requires it to equal the owner; it never asks the owner's account. A holder whose account takes real code can no longer sign a permit, but can still call approve itself. Total supply is 0 at the block; a valid signature still executes.

## Evidence

- [permit](https://etherscan.io/address/0x1e521f5628e5ef18552b0fcf45326959f3b3b779#code) recovers the signer with ECDSA and compares it to the owner.

## Reviewer notes

### Mechanism

recover: permit recovers with ECDSA and requires signer == owner. badstub: an owner with code that answers the ERC-1271 magic value, and a signature by another key, is refused. valid: a valid signature of a key with no code is accepted. approve: a direct approve from that account works. supply: total supply reads 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: An ERC-1271 branch: badstub shows an owner whose code answers the magic value is still refused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
