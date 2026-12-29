---
id: lockedstakingfactory-834cc51f-rotate-signer-before-migrating
format: 2
title: Staking pool creation stops if the factory's signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the manager's owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x834cc51f652e10244adb2f6ae012c9a406874539'
  name: LockedStakingFactory
  code: verified
  code_url: https://etherscan.io/address/0x834cc51f652e10244adb2f6ae012c9a406874539#code
  copies: 2
  family: d7556c3ab327ae75325c23cbeedadc6c
  upgradeable: 'no'
  admin: '0x4bf7015197b519c463fde5698625bfdcd26010e4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner on the staking manager before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x834cc51f652e10244adb2f6ae012c9a406874539'
  file: contracts/staking/LockedStaking/LockedStakingFactory.sol
  line: 130
  has: if (ECDSA.recover(typedHash, signature) != _mycStakingManager.signer())
  says: createPool recovers the request's signature with ECDSA and compares it with the manager's signer
  for:
  - evidence-1
  - justification
  - what
- id: record
  source: '0x834cc51f652e10244adb2f6ae012c9a406874539'
  file: contracts/staking/LockedStaking/LockedStakingFactory.sol
  line: 177
  has: _mycStakingManager.addStakingPool(
  says: each new pool is registered with the staking manager
  for:
  - what
- id: signerfwd
  source: '0x834cc51f652e10244adb2f6ae012c9a406874539'
  file: contracts/staking/LockedStaking/LockedStakingFactory.sol
  line: 56
  has: return _mycStakingManager.signer();
  says: the factory's signer() is the manager's stored signer
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x355f7ce2d876ed5c4b183490c2da9f33f4e9f419'
  file: contracts/staking/MYCStakingManager.sol
  lines:
  - 151
  - 156
  has: _signer = newSigner;
  says: setSigner, onlyOwner, replaces the stored signer with any nonzero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setstatus
  source: '0x355f7ce2d876ed5c4b183490c2da9f33f4e9f419'
  file: contracts/staking/MYCStakingManager.sol
  line: 108
  has: function setFactoryStatus(address factory, bool status) external onlyOwner {
  says: the manager's owner enables or disables a factory
  for:
  - evidence-2
  - what
- id: onlyfactory
  source: '0x355f7ce2d876ed5c4b183490c2da9f33f4e9f419'
  file: contracts/staking/MYCStakingManager.sol
  line: 128
  has: if (!_factoryStatus[msg.sender]) revert OnlyFactories();
  says: addStakingPool reverts for a factory the manager has not enabled
  for:
  - evidence-2
  - what
- id: mgr
  call: '0x834cc51f652e10244adb2f6ae012c9a406874539'
  fn: mycStakingManager()(address)
  args: []
  is: '0x355f7ce2d876ed5c4b183490c2da9f33f4e9f419'
  says: this factory's staking manager
  for:
  - evidence-1
  - what
- id: signer
  call: '0x834cc51f652e10244adb2f6ae012c9a406874539'
  fn: signer()(address)
  args: []
  is: '0x87a7d331520b96886384d09e1b33826afec70c1c'
  says: the signer the manager stores at the block is set
  for:
  - what
- id: signercode
  code: '0x87a7d331520b96886384d09e1b33826afec70c1c'
  is: empty
  says: the signer's account has no code at the block, so its signatures recover today
  for:
  - what
- id: owner
  call: '0x834cc51f652e10244adb2f6ae012c9a406874539'
  fn: owner()(address)
  args: []
  is: '0x4bf7015197b519c463fde5698625bfdcd26010e4'
  says: the manager's owner, who can call setSigner and setFactoryStatus
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x4bf7015197b519c463fde5698625bfdcd26010e4'
  is: empty
  says: the owner is an account without code, a key presumed live
  for:
  - justification
  - what
- id: status
  call: '0x355f7ce2d876ed5c4b183490c2da9f33f4e9f419'
  fn: factoryStatus(address)(bool)
  args:
  - '0x834cc51f652e10244adb2f6ae012c9a406874539'
  is: false
  says: the manager does not accept pools from this factory at the block, so createPool reverts at addStakingPool
  for:
  - evidence-2
  - what
- id: no1271a
  bytecode: '0x834cc51f652e10244adb2f6ae012c9a406874539'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no1271b
  bytecode: '0x834cc51f652e10244adb2f6ae012c9a406874539'
  has: 0b135d3f
  absent: true
  says: the runtime code has no shifted ERC-1271 selector either
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-834cc51f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost (LOW) to rotate-signer-before-migrating, INFORMATIONAL PQ-17 (confirmed):
    LockedStakingFactory creates pools only on a signature from the staking manager''s stored signer, with no ERC-1271
    path. Dormant: the manager has this factory disabled; its owner can re-enable it and replace the signer. The
    refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createPool requires ECDSA.recover == manager signer (LockedStakingFactory.sol:130); setSigner/setFactoryStatus are onlyOwner (MYCStakingManager.sol:108,151-156); factoryStatus false read: dormant"
  claims: "68190759d0b682b6c5423d0416bdefd162034cdc19c9aa6223840b9f2a9ff876"
related: []
---

## What happens

This factory creates staking pools only for requests ECDSA-signed by its manager's signer. The manager has this factory disabled at the block: creation is dormant until its owner enables it. A signer with real code stops it until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [createPool](https://etherscan.io/address/0x834cc51f652e10244adb2f6ae012c9a406874539#code) recovers the request's signature with ECDSA and reverts unless it equals the manager's signer.
- The [staking manager](https://etherscan.io/address/0x355f7ce2d876ed5c4b183490c2da9f33f4e9f419#code) has this factory disabled; its owner can enable it and replace the signer with setSigner.

## Reviewer notes

### Mechanism

createPool (LockedStakingFactory.sol, lines 77-181) checks the pool owner, dates, array lengths and deadline, builds an EIP-712 hash of the pool terms and requires ECDSA.recover of it to equal _mycStakingManager.signer() (line 130). It deploys a LockedStaking pool with CREATE2 salted by the signature's first 32 bytes, moves the rewards and fees from the caller, and calls the manager's addStakingPool (line 177), which reverts unless the manager enables this factory (MYCStakingManager.sol line 128) and the signature is unused (lines 129-130). The manager address is set only in the constructor (line 32). The manager's owner replaces the signer with setSigner (lines 151-156) and toggles factories with setFactoryStatus (line 108). The pools themselves recover no signatures. At the block factoryStatus(this factory) is false, so createPool reverts in addStakingPool: the path is dormant, and the manager's owner (an account without code) can enable it again.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: createPool calls ECDSA.recover directly; neither 1626ba7e nor 0b135d3f is in the runtime code.
- Ruled out: a direct twin (PQ-19): no function of this factory creates a pool without the signature, and the manager records pools only from enabled factories.
- Ruled out: not in use here: this is a factory called directly, not an implementation; the study's runs table lists no proxy or delegate running it.
- Ruled out: closed for good: no, the manager's owner can call setFactoryStatus to enable this factory again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: setSigner is on the staking manager, onlyOwner (check setsigner), not on this factory address the mechanical pass probed; properly gated. Holds.
