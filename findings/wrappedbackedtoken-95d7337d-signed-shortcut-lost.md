---
id: wrappedbackedtoken-95d7337d-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that takes real code loses permit but can still approve itself, so this is a notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95d7337d43340e2721960dc402d9b9117f0d81a2'
  name: WrappedBackedToken
  code: verified
  code_url: https://etherscan.io/address/0xdedc63ee95563316c09f1a42e2f550d466606cf3#code
  proxy_of: '0xdedc63ee95563316c09f1a42e2f550d466606cf3'
  copies: 3
  family: beac0314f2a1bbdb3242fe81f1304993
  upgradeable: 'yes'
  admin: '0x8235a3c027c3adc19a4efbcd34b990b643b6f94c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts may take real code to call approve themselves instead of signing a permit.
evidence_level: source
checks:
- id: sup
  call: '0x95d7337d43340e2721960dc402d9b9117f0d81a2'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: pau
  call: '0x95d7337d43340e2721960dc402d9b9117f0d81a2'
  fn: paused()(bool)
  is: false
  says: the paused flag reads false
  for:
  - what
- id: perm
  source: '0xdedc63ee95563316c09f1a42e2f550d466606cf3'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: ecrec
  source: '0xdedc63ee95563316c09f1a42e2f550d466606cf3'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA recovery uses ecrecover
  for:
  - what
- id: ok
  call: '0x95d7337d43340e2721960dc402d9b9117f0d81a2'
  data: '0xd505accf000000000000000000000000dbea128ce9641171be2c7a4daa32f851a5ca5ca500000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b87b92353af3c8c1d28b61e703d2e0caa099b0ff06b5569fbaa2bd219cf46151b7241a30acf911f9438d9b8e5302752eab54eee016260f5136695abc026ed4342'
  is: 0x
  says: a permit signed by the key of an owner address with no code is accepted
  for:
  - justification
  - what
- id: okstub
  call: '0x95d7337d43340e2721960dc402d9b9117f0d81a2'
  data: '0xd505accf000000000000000000000000dbea128ce9641171be2c7a4daa32f851a5ca5ca500000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b87b92353af3c8c1d28b61e703d2e0caa099b0ff06b5569fbaa2bd219cf46151b7241a30acf911f9438d9b8e5302752eab54eee016260f5136695abc026ed4342'
  override:
    '0xdbea128ce9641171be2c7a4daa32f851a5ca5ca5':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 0x
  says: the same permit is accepted when the owner address holds code that answers the ERC-1271 magic value
  for:
  - notes
- id: bad
  call: '0x95d7337d43340e2721960dc402d9b9117f0d81a2'
  data: '0xd505accf000000000000000000000000dbea128ce9641171be2c7a4daa32f851a5ca5ca500000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c44d050d9219c414c3fd21609e0ca1f9bd9cf55563c8bc8f42be0a8ff2a185224665ffa20009b0dc938495f52fb7ad2955e393d1b6361115f3183627c5a64e720'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit signed by another key reverts as an invalid signature
  for:
  - evidence-2
  - what
- id: badstub
  call: '0x95d7337d43340e2721960dc402d9b9117f0d81a2'
  data: '0xd505accf000000000000000000000000dbea128ce9641171be2c7a4daa32f851a5ca5ca500000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c44d050d9219c414c3fd21609e0ca1f9bd9cf55563c8bc8f42be0a8ff2a185224665ffa20009b0dc938495f52fb7ad2955e393d1b6361115f3183627c5a64e720'
  override:
    '0xdbea128ce9641171be2c7a4daa32f851a5ca5ca5':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same bad signature still reverts when the owner address holds code that answers the ERC-1271 magic value
  for:
  - evidence-2
  - what
- id: stubans
  call: '0xdbea128ce9641171be2c7a4daa32f851a5ca5ca5'
  data: '0x1626ba7e'
  override:
    '0xdbea128ce9641171be2c7a4daa32f851a5ca5ca5':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the stub code returns the ERC-1271 magic value
  for:
  - evidence-2
- id: appr
  call: '0x95d7337d43340e2721960dc402d9b9117f0d81a2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  from: '0xdbea128ce9641171be2c7a4daa32f851a5ca5ca5'
  override:
    '0xdbea128ce9641171be2c7a4daa32f851a5ca5ca5':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve called by a holder address that has code returns true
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
- who: r-0x95d7337d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:71-72) recovers via ecrecover and requires signer==owner; bad/badstub revert with ERC-1271 stub; approve works; supply 0, paused false state read."
  claims: "698d494f29d3def4682d91b49322a126fe8432c0715b719448e5e0fa93eac0f1"
related: []
---

## What happens

Permit recovers the signer with ECDSA and the owner's own code is never asked. A holder whose account takes real code can no longer sign a permit, but approve from the holder still works. Total supply reads 0 and the paused flag reads false; a valid permit is accepted.

## Evidence

- [permit](https://etherscan.io/address/0xdedc63ee95563316c09f1a42e2f550d466606cf3#code) recovers the signer with ECDSA and requires it to equal the owner.
- [Code](https://etherscan.io/address/0xdedc63ee95563316c09f1a42e2f550d466606cf3#code): a permit signed by another key reverts even when the owner address holds code that answers the ERC-1271 magic value.

## Reviewer notes

### Mechanism

perm and ecrec: permit recovers the signer with ecrecover. ok and okstub: a valid permit is accepted. bad and badstub: a permit signed by another key reverts with or without owner code that answers the magic value (stubans). appr: approve from a holder with code returns true.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 branch: bad and badstub revert the same with and without owner code that answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
