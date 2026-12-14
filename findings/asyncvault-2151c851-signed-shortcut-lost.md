---
id: asyncvault-2151c851-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the signer with ECDSA only; a holder whose account takes real code loses it but can
  still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2151c851c1808c6609f24535dd77d8216f17118f'
  name: AsyncVault
  code: verified
  code_url: https://etherscan.io/address/0xa9b80eee38cb7e2a2a9f5395ee1e0dda4724852f#code
  proxy_of: '0xa9b80eee38cb7e2a2a9f5395ee1e0dda4724852f'
  copies: 3
  family: 117e02d2e5399c2db9d4a4daab059fe2
  upgradeable: 'yes'
  admin: '0x58dd133cdc4c411c5ab115a414b7dd823ae6feb3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts take real code to call approve themselves instead of signing a permit.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa9b80eee38cb7e2a2a9f5395ee1e0dda4724852f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
- id: live
  call: '0x2151c851c1808c6609f24535dd77d8216f17118f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xA2f3eAe5cE324bBD9998859429842D5FC8B3018f'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 1000000000000
  - 27
  - '0xf2594c2c495907ffa93a73341194e7cd0bf754814d20108a9dcef223797e144f'
  - '0x748a1b32ea2999a2d1505766a5ef150f0a77409ca32f2b59714b50e469492de2'
  says: a valid signature of a throwaway owner passes permit
  is: []
  for:
  - what
- id: okcode
  call: '0x2151c851c1808c6609f24535dd77d8216f17118f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xA2f3eAe5cE324bBD9998859429842D5FC8B3018f'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 1000000000000
  - 27
  - '0xf2594c2c495907ffa93a73341194e7cd0bf754814d20108a9dcef223797e144f'
  - '0x748a1b32ea2999a2d1505766a5ef150f0a77409ca32f2b59714b50e469492de2'
  says: the same call passes with the stub code at the owner (today)
  override:
    '0xa2f3eae5ce324bbd9998859429842d5fc8b3018f':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: []
  for:
  - notes
- id: not1271
  call: '0x2151c851c1808c6609f24535dd77d8216f17118f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 1000000000000
  - 27
  - '0xf2594c2c495907ffa93a73341194e7cd0bf754814d20108a9dcef223797e144f'
  - '0x748a1b32ea2999a2d1505766a5ef150f0a77409ca32f2b59714b50e469492de2'
  says: with the stub at the named owner and a signature that is not that owner's, permit reverts
  override:
    '0x000000000000000000000000000000000000dead':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46000000000000000000000000b84e4dd42e4241df008e31ae8d21165869277e60000000000000000000000000000000000000000000000000000000000000dead'
  for:
  - justification
  - what
- id: control
  call: '0x2151c851c1808c6609f24535dd77d8216f17118f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 1000000000000
  - 27
  - '0xf2594c2c495907ffa93a73341194e7cd0bf754814d20108a9dcef223797e144f'
  - '0x748a1b32ea2999a2d1505766a5ef150f0a77409ca32f2b59714b50e469492de2'
  says: the same call without the stub reverts the same way
  reverts_with: '0x4b800e46000000000000000000000000b84e4dd42e4241df008e31ae8d21165869277e60000000000000000000000000000000000000000000000000000000000000dead'
  for:
  - what
- id: approve
  call: '0x2151c851c1808c6609f24535dd77d8216f17118f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0xA2f3eAe5cE324bBD9998859429842D5FC8B3018f'
  override:
    '0xa2f3eae5ce324bbd9998859429842d5fc8b3018f':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: a holder with the stub code at its account can call approve directly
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
- who: r-0x2151c851, the row's refuter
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
    refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the signer with ECDSA and reverts unless it is the owner (ERC20PermitUpgradeable.sol:66-69); a stub answering the ERC-1271 magic value changes nothing; approve works with the stub."
  claims: "696c9eb88328874758da0ebb9ab9b163ef53a21288edf39824e4602e4794b016"
related: []
---

## What happens

Holders can approve a spender with a signed permit, checked by recovering the signer with ECDSA and comparing it with the owner. It never asks the owner's own code, even when that code answers the ERC-1271 magic value. A holder whose account takes real code can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0xa9b80eee38cb7e2a2a9f5395ee1e0dda4724852f#code) recovers the signer with ECDSA and reverts unless it equals the owner.

## Reviewer notes

### Mechanism

ecdsa shows permit recovering the signer and comparing it with the owner. live shows a valid signature passing; live and okcode show it passing at the same owner with or without the stub code; not1271 and control show the same revert with or without the stub when the signature is not the owner's. approve shows the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: not1271 reverts with a stub that answers the magic value, the same as control.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
