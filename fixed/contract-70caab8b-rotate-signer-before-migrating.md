---
id: contract-70caab8b-rotate-signer-before-migrating
format: 2
title: Signing keys must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: A signature counts when its key address holds a role; grantRole and revokeRole change who does.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70caab8b34b17bb00bef7d9f45196d94272f22fa'
  code: bytecode
  code_url: https://etherscan.io/address/0x70caab8b34b17bb00bef7d9f45196d94272f22fa#code
  proxy_of: '0x5e89ccd6002c2782498156a34f090a033f12b869'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: impl
  storage: '0x70caab8b34b17bb00bef7d9f45196d94272f22fa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x5e89ccd6002c2782498156a34f090a033f12b869'
  says: the address holds the implementation address in its EIP-1967 implementation slot
  for:
  - evidence-1
- id: attest-sel
  selector: '0x5e89ccd6002c2782498156a34f090a033f12b869'
  fn: attest((uint256,uint8,bytes32,uint64,uint64,uint256),bytes[])()
  says: the implementation's code carries the selector of attest with these argument types
  for:
  - evidence-2
- id: grant-sel
  selector: '0x5e89ccd6002c2782498156a34f090a033f12b869'
  fn: grantRole(bytes32,address)()
  says: the implementation's code carries the selector of grantRole(bytes32,address)
  for:
  - evidence-2
  - justification
- id: revoke-sel
  selector: '0x5e89ccd6002c2782498156a34f090a033f12b869'
  fn: revokeRole(bytes32,address)()
  says: the implementation's code carries the selector of revokeRole(bytes32,address)
  for:
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x5e89ccd6002c2782498156a34f090a033f12b869'
  has: 1626ba7e
  absent: true
  says: the implementation's code does not carry the ERC-1271 isValidSignature selector
  for:
  - what
- id: signed-ok
  call: '0x70caab8b34b17bb00bef7d9f45196d94272f22fa'
  data: '0xa23c287e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0f4b000000000000000000000000000000000000000000000000000000006afd1d9700000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041ab8a17d6cec6eb6fb18f6760461b2d4dac33ed13a95d344a0087f51423fa64593c29f2ab4eb4b1bfe5c8e816cd009c7d9b4bbc8dea694e200bbf8565c2bb656c1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x70caab8b34b17bb00bef7d9f45196d94272f22fa':
      stateDiff:
        '0xb42a8edad5f0f8fab9ebc65965dfbdcb5ebd3afb0b0690211120fc3a50bdd32e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: attest returns when the signature of a key whose address holds the role is given and the payload is unchanged
  for:
  - justification
  - what
- id: signed-norole
  call: '0x70caab8b34b17bb00bef7d9f45196d94272f22fa'
  data: '0xa23c287e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0f4b000000000000000000000000000000000000000000000000000000006afd1d9700000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041ab8a17d6cec6eb6fb18f6760461b2d4dac33ed13a95d344a0087f51423fa64593c29f2ab4eb4b1bfe5c8e816cd009c7d9b4bbc8dea694e200bbf8565c2bb656c1b00000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: the same attest call reverts when the key's address holds no role (no override)
  for:
  - justification
  - what
- id: signed-changed
  call: '0x70caab8b34b17bb00bef7d9f45196d94272f22fa'
  data: '0xa23c287e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0f4b000000000000000000000000000000000000000000000000000000006afd1d9700000000000000000000000000000000000000000000000000000000000003e900000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041ab8a17d6cec6eb6fb18f6760461b2d4dac33ed13a95d344a0087f51423fa64593c29f2ab4eb4b1bfe5c8e816cd009c7d9b4bbc8dea694e200bbf8565c2bb656c1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x70caab8b34b17bb00bef7d9f45196d94272f22fa':
      stateDiff:
        '0xb42a8edad5f0f8fab9ebc65965dfbdcb5ebd3afb0b0690211120fc3a50bdd32e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same call with the role granted reverts when one argument of the payload (the last number) is changed,
    the signature kept
  for:
  - what
- id: sig-97
  call: '0x70caab8b34b17bb00bef7d9f45196d94272f22fa'
  data: '0xa23c287e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0f4b000000000000000000000000000000000000000000000000000000006afd1d9700000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000061ab8a17d6cec6eb6fb18f6760461b2d4dac33ed13a95d344a0087f51423fa64593c29f2ab4eb4b1bfe5c8e816cd009c7d9b4bbc8dea694e200bbf8565c2bb656c1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x70caab8b34b17bb00bef7d9f45196d94272f22fa':
      stateDiff:
        '0xb42a8edad5f0f8fab9ebc65965dfbdcb5ebd3afb0b0690211120fc3a50bdd32e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xfce698f7'
  says: with the role granted, a 97-byte signature reverts with the ECDSAInvalidSignatureLength(uint256) selector
  for:
  - what
- id: grant-guard
  call: '0x70caab8b34b17bb00bef7d9f45196d94272f22fa'
  data: '0x2f2ff15dca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa900000000000000000000000093528f5c54c9338c2ebade3a92db7ad59c1ec9cd'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xe2517d3f'
  says: grantRole from an address with no role reverts with the AccessControlUnauthorizedAccount selector
  for:
  - notes
- id: paused
  call: '0x70caab8b34b17bb00bef7d9f45196d94272f22fa'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: th0
  call: '0x70caab8b34b17bb00bef7d9f45196d94272f22fa'
  fn: threshold(uint8)(uint8)
  args:
  - 0
  is: 1
  says: threshold(0) reads 1
  for:
  - what
- id: th1
  call: '0x70caab8b34b17bb00bef7d9f45196d94272f22fa'
  fn: threshold(uint8)(uint8)
  args:
  - 1
  is: 1
  says: threshold(1) reads 1
  for:
  - what
- id: th2
  call: '0x70caab8b34b17bb00bef7d9f45196d94272f22fa'
  fn: threshold(uint8)(uint8)
  args:
  - 2
  is: 2
  says: threshold(2) reads 2
  for:
  - what
- id: th3
  call: '0x70caab8b34b17bb00bef7d9f45196d94272f22fa'
  fn: threshold(uint8)(uint8)
  args:
  - 3
  is: 2
  says: threshold(3) reads 2
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x70caab8b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signature counts when its key address holds a role; grantRole and revokeRole
    change who does. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence of What happens, Evidence and justification is read by its checks (signed-ok/norole/changed, sig-97, no-1271, selectors, paused, thresholds); role holders and upgradeability stand as open questions."
  claims: "d621463c169cc897c5d7d0ec332fe4c59184c4d727ba9f11682e0bf9bfc8351a"
related: []
---

## What happens

A 65-byte signature passes when its key's address holds a role; without the role or with a changed payload the call reverts. A 97-byte signature reverts; the code has no ERC-1271 selector. Paused reads false; threshold(0) and threshold(1) read 1; threshold(2) and threshold(3) read 2.

## Evidence

- [The address](https://etherscan.io/address/0x70caab8b34b17bb00bef7d9f45196d94272f22fa#code) holds the implementation in its EIP-1967 slot; that code is not verified.
- [The implementation](https://etherscan.io/address/0x5e89ccd6002c2782498156a34f090a033f12b869#code) carries the selectors of attest, grantRole and revokeRole.

## Reviewer notes

### Mechanism

signed-ok, signed-norole and signed-changed differ in one variable each (the role override, the payload); sig-97 and no-1271 show the signature path takes 65-byte signatures; grant-guard shows grantRole is guarded by a role. Unverified code: bytecode level.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271 shows the ERC-1271 selector is absent from the implementation's code.

### Questions

- Which addresses hold the role that attest asks for, who holds its admin role, and whether any of them has real code or has sent a transaction: needs RoleGranted logs, which cannot be read here.
- Is the implementation upgradeable by its role holders (upgradeToAndCall is in its code)? Not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
