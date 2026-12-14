---
id: sorbettofragola-4f65c0f7-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit asks only ecrecover; a holder whose account takes real code can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f65c0f7285d647e3b156c73cc5ebdc393d5aad6'
  name: SorbettoFragola
  code: verified
  code_url: https://etherscan.io/address/0x4f65c0f7285d647e3b156c73cc5ebdc393d5aad6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve with a direct call, not a permit signature, before moving an account to real code.
evidence_level: source
checks:
- id: supply
  call: '0x4f65c0f7285d647e3b156c73cc5ebdc393d5aad6'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0 at the block
  for:
  - what
- id: permit-ok
  call: '0x4f65c0f7285d647e3b156c73cc5ebdc393d5aad6'
  data: '0xd505accf0000000000000000000000000e293b9144104b3c378e28d4dae742b4fc533fdf000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b0ccc9a461a87265f992f16027a107163f918f3b744dff5a52e10614e975d8a3d2dd9c51312e3cc575c7baeb86e7adb1d85011233ceb599aadf482417dd1728ae'
  is: ''
  says: permit accepts a valid signature from a throwaway key with no code
  for:
  - notes
- id: permit-bad
  call: '0x4f65c0f7285d647e3b156c73cc5ebdc393d5aad6'
  data: '0xd505accf0000000000000000000000000e293b9144104b3c378e28d4dae742b4fc533fdf000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c4c7290b7eff3851e3fee10a769fc45e8003641faa3af27f60e96b42173fdf61365832eb9b542893761760775fb58059ed6ea7af4d647a818cf4921a1ba77121f'
  reverts_with: '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002495300'
  says: permit refuses a signature of another key for the same owner
  for:
  - notes
- id: permit-bad-stub
  call: '0x4f65c0f7285d647e3b156c73cc5ebdc393d5aad6'
  data: '0xd505accf0000000000000000000000000e293b9144104b3c378e28d4dae742b4fc533fdf000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c4c7290b7eff3851e3fee10a769fc45e8003641faa3af27f60e96b42173fdf61365832eb9b542893761760775fb58059ed6ea7af4d647a818cf4921a1ba77121f'
  override:
    '0x0e293b9144104b3c378e28d4dae742b4fc533fdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002495300'
  says: 'with code at the owner that answers the ERC-1271 magic value, the same call is still refused: the owner
    is not asked'
  for:
  - justification
  - what
- id: direct
  call: '0x4f65c0f7285d647e3b156c73cc5ebdc393d5aad6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - 1000
  from: '0x0E293B9144104b3C378E28d4DaE742b4fc533fDf'
  override:
    '0x0e293b9144104b3c378e28d4dae742b4fc533fdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: the same owner, with that code, sets an allowance by calling approve itself
  for:
  - action
  - justification
  - what
- id: recover
  source: '0x4f65c0f7285d647e3b156c73cc5ebdc393d5aad6'
  file: base/ERC20Permit.sol
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x4f65c0f7285d647e3b156c73cc5ebdc393d5aad6'
  file: base/ERC20Permit.sol
  line: 56
  has: require(signer == owner, "IS");
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x4f65c0f7285d647e3b156c73cc5ebdc393d5aad6'
  file: libraries/ECDSA.sol
  line: 30
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - justification
  - what
- id: approve
  source: '0x4f65c0f7285d647e3b156c73cc5ebdc393d5aad6'
  file: token/ERC20.sol
  line: 134
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve is a direct call that sets an allowance
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x4f65c0f7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA signer == owner (ERC20Permit.sol:55-56, ECDSA.sol:30); permit-bad-stub refuses with owner code answering 1271, direct approve works; permit-ok shows path live."
  claims: "ce9290d80fde26dd844b879f39fdd7a44716bd0de8ef3d04a434c70640ca3bfe"
related: []
---

## What happens

Permit sets an allowance from a signature that must recover to the owner; it never asks the owner's own code. A holder whose account takes real code loses permit but can still call approve. Total supply is 0 at the block, so no one holds a balance yet.

## Evidence

- [permit](https://etherscan.io/address/0x4f65c0f7285d647e3b156c73cc5ebdc393d5aad6#code) requires the ECDSA-recovered signer to equal the owner.

## Reviewer notes

### Mechanism

permit recovers the signer with ECDSA (recover, compare) through ecrecover (ecrec) and requires it to equal the owner. permit-bad-stub shows that code at the owner answering the magic value does not change the refusal; direct shows approve from that owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit-bad and permit-bad-stub differ only by the code at the owner and both are refused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
