---
id: stablecointemplatev3-c650b79c-signed-shortcut-lost
format: 2
title: Bottle Caps permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the signer with ECDSA only; approve still works, so holders can approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc650b79c0389647b724d4c5dcb1603bc1194e2cc'
  name: StablecoinTemplateV3
  code: verified
  code_url: https://etherscan.io/address/0x133a34f16d3ba94ab72abccc8dd85b902b64e703#code
  proxy_of: '0x133a34f16d3ba94ab72abccc8dd85b902b64e703'
  copies: 1
  upgradeable: 'yes'
  admin: '0x70bf872940afd3b3f6d40cf3628369c81190be65'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve directly instead of signing permit once their account takes real code.
evidence_level: onchain
checks:
- id: recover
  source: '0x133a34f16d3ba94ab72abccc8dd85b902b64e703'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0xc650b79c0389647b724d4c5dcb1603bc1194e2cc'
  fn: name()(string)
  is: Bottle Caps
  says: the token's name
  for:
  - notes
- id: paused
  call: '0xc650b79c0389647b724d4c5dcb1603bc1194e2cc'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: supply
  call: '0xc650b79c0389647b724d4c5dcb1603bc1194e2cc'
  fn: totalSupply()(uint256)
  is: 8000000
  says: supply is 8,000,000, so holders exist
  for:
  - what
- id: good
  call: '0xc650b79c0389647b724d4c5dcb1603bc1194e2cc'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000567800000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bc05607823f7616d4ab77845fcbc872b74128f3c584a52f403675efbdb30faf9c370f3bfe101e869ca05bf3c54e495600dc6b3493e2549c565a7d8d575bac52f3'
  is: 0x
  says: permit accepts a valid signature of its owner
  for:
  - what
- id: bad
  call: '0xc650b79c0389647b724d4c5dcb1603bc1194e2cc'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000567800000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001ba642dddf8e9b7d003edd1d45a7bf1c5f6d5d4081baa08ecebdbf243348a489f306a30f7dbf43234acaf6ffe4f23c9e22b5314fff395b725f6823070fa6b80753'
  reverts_with: '0x4b800e460000000000000000000000001563915e194d8cfba1943570603f7606a311550800000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: permit refuses another key's signature (ERC2612InvalidSigner)
  for:
  - what
- id: stub
  call: '0xc650b79c0389647b724d4c5dcb1603bc1194e2cc'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000567800000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001ba642dddf8e9b7d003edd1d45a7bf1c5f6d5d4081baa08ecebdbf243348a489f306a30f7dbf43234acaf6ffe4f23c9e22b5314fff395b725f6823070fa6b80753'
  reverts_with: '0x4b800e460000000000000000000000001563915e194d8cfba1943570603f7606a311550800000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'an owner with code that answers the ERC-1271 magic value is still refused: no ERC-1271 call'
  for:
  - justification
  - what
- id: approve
  call: '0xc650b79c0389647b724d4c5dcb1603bc1194e2cc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000005678'
  - '1000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve works from an account with code
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c650b79c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Token proxy whose permit recovers with ECDSA only, no ERC-1271 branch (stub differential); approve
    works; not paused, supply 8,000,000, a valid signature accepted: live. The proxy owner is an EIP-7702-delegated
    account; the card claims nothing on who can upgrade. PQ-19, INFORMATIONAL (was LOW). No reader corrections;
    refuter agreed, no objections.'
- who: "reader-64"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer==owner (ERC20PermitUpgradeable.sol:66-69); stub shows no ERC-1271 call; approve works from code; path live (paused false, supply 8M, good ok)."
  claims: "365845a06425a63b26a2367e8efc753aa747b995f27aad46ac608c350d657382"
related: []
---

## What happens

The permit function accepts a holder's ECDSA signature and never asks an account with code through ERC-1271. Holders whose accounts take real code can no longer use permit, while approve still works. The path is live: not paused, supply is 8,000,000, and a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x133a34f16d3ba94ab72abccc8dd85b902b64e703#code) recovers the signer with ECDSA and compares it with the owner, with no ERC-1271 branch.

## Reviewer notes

### Mechanism

recover shows permit recovers with ECDSA and compares to owner. stub shows an owner with code that answers the ERC-1271 magic value is still refused. good and bad show a valid signature is accepted and a wrong one refused. approve shows the direct call works from an account with code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stub: an ERC-1271 branch for signers with code does not exist, since a stub that answers the magic value is refused.
- Ruled out: paused and supply show the path is not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
