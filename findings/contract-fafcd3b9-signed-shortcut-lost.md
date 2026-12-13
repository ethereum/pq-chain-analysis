---
id: contract-fafcd3b9-signed-shortcut-lost
format: 2
title: Lisan Al Gaib permit and signed delegation stop for holders with real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses two signing shortcuts; approve and delegate sent from
  the account stay.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f'
  code: bytecode
  code_url: https://etherscan.io/address/0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f#code
  copies: 16
  family: c4b182b66c73a689b4f4bd258ecbdc15
  upgradeable: 'no'
  admin: '0xc94ec694e4592ed73f7d3f93229500f53ffe603f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send approve and delegate from the account itself instead of signing, before moving the account to real
  code.
evidence_level: bytecode
checks:
- id: name
  call: '0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f'
  fn: name()(string)
  is: Lisan Al Gaib
  says: the token's own name() answers this name
  for:
  - notes
- id: supply
  call: '0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000000000'
  says: the supply is not zero, so holders exist
  for:
  - whose
- id: paused
  call: '0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f'
  fn: paused()(bool)
  is: false
  says: the token's paused() answers false
  for:
  - what
- id: nonce0
  call: '0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f'
  fn: nonces(address)(uint256)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: '0'
  says: a throwaway account has used no signature yet
  for:
  - what
- id: stub
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e'
  says: with this override the throwaway account has real code that answers the ERC-1271 magic value to any signature
  for:
  - what
- id: no1271
  selector: '0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token's code has no ERC-1271 selector
  for:
  - what
- id: permit-plain
  call: '0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000a10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001be88bec054f1ddb52152a925ef15348e87f8949410716cc21565d616c00e5738e608cc5eb3715b8d6e5f716962a813adb213a165a2ef47ca24a7a5edb488d297e'
  is: 0x
  says: permit with the account's own valid signature executes
  for:
  - what
- id: permit-code
  call: '0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000a10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001be88bec054f1ddb52152a925ef15348e87f8949410716cc21565d616c00e5738e608cc5eb3715b8d6e5f716962a813adb213a165a2ef47ca24a7a5edb488d297e'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 0x
  says: the same permit executes when the signer's account has real code that answers ERC-1271's magic value
  for:
  - evidence-1
  - justification
  - what
- id: permit-wrong-code
  call: '0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000a10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b231805b3ab6a52e2d769e59e279da3588007447448faae63a756e8cce7a661af56f66a306aef419926979a440d1486dbbb4c982edd702a54c74b6b1c93c586a5'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e460000000000000000000000001563915e194d8cfba1943570603f7606a3115508'
  says: a signature of another key is refused even though the account claimed as owner has real code answering the
    magic value
  for:
  - evidence-1
  - what
- id: permit-expired
  call: '0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c50cea7da4587b99cdcc5581f50bd53d9c59d2d99373e9b0a2f32a248d3d2994761f3c4bb7c795a0b8c25d32bce906f686796d1614a220b1278baf5e69f5fb483'
  reverts_with: '0x62791302'
  says: a permit past its deadline is refused
  for:
  - what
- id: sig-plain
  call: '0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f'
  data: '0xc3cda52000000000000000000000000000000000000000000000000000000000000000a10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c9a48543974414e1982c20f475645505a86252de4a2699867d05558ece34ab0df0751867787c597238ba2c4b7c2cff09dea2702c90901f084c8b6bd38becfe516'
  is: 0x
  says: delegation by signature with a valid signature executes
  for:
  - what
- id: sig-code
  call: '0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f'
  data: '0xc3cda52000000000000000000000000000000000000000000000000000000000000000a10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c9a48543974414e1982c20f475645505a86252de4a2699867d05558ece34ab0df0751867787c597238ba2c4b7c2cff09dea2702c90901f084c8b6bd38becfe516'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 0x
  says: the same delegation executes when the account that signed has real code
  for:
  - evidence-2
- id: sig-recovered
  call: '0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f'
  data: '0xc3cda52000000000000000000000000000000000000000000000000000000000000000a10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c39ec1a00a4398ef0cb2268db6c58d8c30d7025af609770d452f3bd6ddafa51bf4e31885cba9aa1ecf6c7207fba387541f55b4425c4151fa866465d07b6d7314b'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x752d88c000000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: with a wrong nonce the refusal names the throwaway account as the signer recovered from the signature, though
    that account has real code
  for:
  - evidence-2
  - justification
  - what
- id: sig-expired
  call: '0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f'
  data: '0xc3cda52000000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b029133ae180659aa8ab6517c14904bd44597810f9cd3c5c635a59131b5c8757e05fce0eb026850ccedc7b9cf506dee16f52418669b61227e0b67a6d9e2da5aa7'
  reverts_with: '0x4683af0e'
  says: a delegation signature past its expiry is refused
  for:
  - what
- id: approve
  call: '0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve sent from an account with real code executes
  for:
  - action
  - justification
  - what
- id: delegate
  call: '0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f'
  data: '0x5c19a95c00000000000000000000000000000000000000000000000000000000000000a1'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 0x
  says: delegate sent from an account with real code executes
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
- who: r-fafcd3b9, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Lisan Al Gaib permit and signed delegation stop for holders with real code.
    Evidence: bytecode evidence (unverified code), a candidate; the card states its path state from the guards read.
    Author, refuter (agree, no objections unless noted) and the reader''s reading of the sheet.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-code and sig-code execute with ERC-1271 code on the signer, permit-wrong-code is refused, no1271 shows no selector, and approve and delegate from the account execute (PQ-19)."
  claims: "5bf67a2177f8381f9c8907a85686ae4f0bb7771d47e5c60b22eeaf9c4a41f092"
related: []
---

## What happens

Permit and delegation by signature both execute for a valid ECDSA signature. The signer's account is never asked, so a holder whose account takes real code loses both. Approve and delegate sent from the account itself keep working.

## Evidence

- [Permit](https://etherscan.io/address/0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f#code) takes an ECDSA signature of an account with real code and refuses a wrong one though that account answers ERC-1271.
- [Delegation by signature](https://etherscan.io/address/0xfafcd3b9f79afce4e4f8d97a0b75c32451ade55f#code) takes the signer from the signature, never from an argument.

## Reviewer notes

### Mechanism

permit-code and sig-code run with the signing account's code replaced; both execute, as without it (permit-plain, sig-plain). permit-wrong-code: a signature of another key is refused though the account answers the ERC-1271 magic value (stub), and no1271 shows the token has no such selector. sig-recovered: the refusal names the account recovered from the signature. approve and delegate execute from the same account (approve, delegate).

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: An ERC-1271 branch: permit-wrong-code and no1271.
- Ruled out: Paused or dormant: paused answers false and supply is not zero; permit-expired and sig-expired show only the deadline guards refuse.
- Ruled out: The effect of EIP-8151 itself is not run here: no check simulates it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
