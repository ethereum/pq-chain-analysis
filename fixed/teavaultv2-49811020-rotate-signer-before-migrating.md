---
id: teavaultv2-49811020-rotate-signer-before-migrating
format: 2
title: TeaVaultV2 manager signatures, now off, fail once the manager has real code
status: confirmed
severity: INFORMATIONAL
justification: Manager signatures are off today; if the owner turns them on, they stop counting once the manager
  moves to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49811020c8f25de1d8d03ef2c9cdbe5be8fb07a1'
  name: TeaVaultV2
  label: 'deployed by Teahouse HighTable: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x49811020c8f25de1d8d03ef2c9cdbe5be8fb07a1#code
  copies: 17
  family: 34f84caf0cb0f54809cde04f08abb611
  upgradeable: 'no'
  admin: '0x0392feaa5ace1e5ef5446857b2ccdfc03a626ac0'
value:
  usd: 25045
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace the manager with assignManager, or keep manager signatures off, before the manager's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x49811020c8f25de1d8d03ef2c9cdbe5be8fb07a1'
  file: contracts/TeaVaultV2.sol
  line: 274
  has: ECDSA.tryRecover(_hash, _signature)
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x49811020c8f25de1d8d03ef2c9cdbe5be8fb07a1'
  file: contracts/TeaVaultV2.sol
  lines:
  - 279
  - 280
  has: config.allowManagerSignature && signer == config.manager
  says: the recovered signer must be the owner, or the manager when manager signatures are allowed
  for:
  - evidence-1
  - justification
  - what
- id: allow
  source: '0x49811020c8f25de1d8d03ef2c9cdbe5be8fb07a1'
  file: contracts/TeaVaultV2.sol
  lines:
  - 98
  - 99
  has: config.allowManagerSignature = _allow;
  says: the owner turns manager signatures on or off
  for:
  - action
  - what
- id: assign
  source: '0x49811020c8f25de1d8d03ef2c9cdbe5be8fb07a1'
  file: contracts/TeaVaultV2.sol
  lines:
  - 81
  - 82
  has: config.manager = _manager;
  says: the owner replaces the manager
  for:
  - action
- id: owner
  call: '0x49811020c8f25de1d8d03ef2c9cdbe5be8fb07a1'
  fn: owner()(address)
  is: '0x0392feaa5ace1e5ef5446857b2ccdfc03a626ac0'
  says: the owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0x0392feaa5ace1e5ef5446857b2ccdfc03a626ac0'
  is: contract
  says: the owner is a contract (a Safe proxy), so no signature recovers to it
  for:
  - action
  - what
- id: slot4
  storage: '0x49811020c8f25de1d8d03ef2c9cdbe5be8fb07a1'
  slot: '0x4'
  is: '0x0000000000000000000000008b18ca251b2f2e0da0a7f8daaba31a888d866bd8'
  says: the manager is 0x8b18ca25 and allowManagerSignature (the next byte) is false
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-49811020, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: the manager key need not be replaced while manager signatures are off (as at the block);
    the title should state the condition, e.g. ''TeaVaultV2 manager signatures, now off, fail once the manager has
    code'' (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TeaVaultV2 (one of 17 copies; this address only): its ERC-1271 answer accepts an ECDSA signature
    that recovers to the owner or, when enabled, the manager. The owner is a contract and manager signatures are
    off at the block, so today it accepts none; if the owner turns them on, a manager that takes real code stops
    counting. A migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL. The refuter objected that
    the title asked to replace a key nothing relies on today; the reader agreed and retitled it to state the condition
    (signatures off). The owner Safe''s nonce is 24 at block 25,000,000 and at the block. whose stays empty.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (TeaVaultV2.sol:273-285) accepts the stored manager when the owner-set flag is on; slot 4 shows it off and the owner (a Safe) can turn it on or assignManager"
  claims: "64d161975af44cdf47404dee6f033625da2e505c05162d6e2837c7081bbe39d7"
related: []
---

## What happens

The vault accepts an ECDSA signature for other contracts if it recovers to the owner or, when enabled, the manager. The owner is a contract and manager signatures are off, so today it accepts none. If enabled, a manager that moves to real code stops counting; an EIP-7702 delegation still works.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x49811020c8f25de1d8d03ef2c9cdbe5be8fb07a1#code) recovers the signer with ECDSA and accepts only the owner or the enabled manager.

## Reviewer notes

### Mechanism

isValidSignature (TeaVaultV2.sol 273-285) calls ECDSA.tryRecover and returns the ERC-1271 magic value when the signer equals owner(), or equals config.manager while config.allowManagerSignature is true. At the block owner() is a Safe proxy (real code, so ecrecover never returns it) and storage slot 4 holds the manager with allowManagerSignature false, so no signature is accepted. The owner can switch the flag with setAllowManagerSignature (98-101) and replace the manager with assignManager (81-84). The manager's direct managerCall path uses msg.sender and is not affected.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isValidSignature has none (273-285).
- Ruled out: an upgrade path: the contract is not a proxy.
- Ruled out: 16 other addresses run this code; their owners, managers and flags are their own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
