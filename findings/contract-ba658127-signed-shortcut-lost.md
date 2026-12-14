---
id: contract-ba658127-signed-shortcut-lost
format: 2
title: Featheral Gold permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: holders keep approve, so nothing is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba658127d93b17e577e1b8e8995cab3ae7d7c665'
  code: bytecode
  code_url: https://etherscan.io/address/0xba658127d93b17e577e1b8e8995cab3ae7d7c665#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that approve still works.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0xba658127d93b17e577e1b8e8995cab3ae7d7c665'
  data: '0xd505accf000000000000000000000000e11605f272564534605bb83fc1a9caf4fa8e07fc00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b998acfb619bbaab9136f2e0f6c581de08b0a4cd60eb2019daf93fb3d88c79f040ec6b2048628295e1acbd3e87728f5ae300bd3df2e12b211e14018b1c733a011'
  is: 0x
  says: a permit signed by a test holder's key for itself is accepted at the block
  for:
  - what
- id: permit-bad
  call: '0xba658127d93b17e577e1b8e8995cab3ae7d7c665'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b998acfb619bbaab9136f2e0f6c581de08b0a4cd60eb2019daf93fb3d88c79f040ec6b2048628295e1acbd3e87728f5ae300bd3df2e12b211e14018b1c733a011'
  reverts_with: '0x4b800e46'
  says: 'the same signature naming another holder reverts with ERC2612InvalidSigner: the recovered address must
    equal the holder'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xba658127d93b17e577e1b8e8995cab3ae7d7c665'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xba658127d93b17e577e1b8e8995cab3ae7d7c665'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call
  for:
  - evidence-1
  - what
- id: code-ignored
  call: '0xba658127d93b17e577e1b8e8995cab3ae7d7c665'
  data: '0xd505accf000000000000000000000000e11605f272564534605bb83fc1a9caf4fa8e07fc00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b998acfb619bbaab9136f2e0f6c581de08b0a4cd60eb2019daf93fb3d88c79f040ec6b2048628295e1acbd3e87728f5ae300bd3df2e12b211e14018b1c733a011'
  is: 0x
  override:
    '0xe11605f272564534605bb83fc1a9caf4fa8e07fc':
      code: '0x00'
  says: 'with code placed at the holder the permit still passes: the contract never asks the holder''s account'
  for:
  - what
- id: approve
  call: '0xba658127d93b17e577e1b8e8995cab3ae7d7c665'
  fn: approve(address,uint256)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - 1000
  from: '0xe11605f272564534605bb83fc1a9caf4fa8e07fc'
  is: true
  says: the holder sets an allowance directly with approve, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xba658127d93b17e577e1b8e8995cab3ae7d7c665'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: pause-slot
  call: '0xba658127d93b17e577e1b8e8995cab3ae7d7c665'
  fn: paused()(bool)
  is: true
  override:
    '0xba658127d93b17e577e1b8e8995cab3ae7d7c665':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: storage slot 9 holds the pause flag
  for:
  - what
- id: permit-paused
  call: '0xba658127d93b17e577e1b8e8995cab3ae7d7c665'
  data: '0xd505accf000000000000000000000000e11605f272564534605bb83fc1a9caf4fa8e07fc00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b998acfb619bbaab9136f2e0f6c581de08b0a4cd60eb2019daf93fb3d88c79f040ec6b2048628295e1acbd3e87728f5ae300bd3df2e12b211e14018b1c733a011'
  is: 0x
  override:
    '0xba658127d93b17e577e1b8e8995cab3ae7d7c665':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the pause flag set, permit still passes
  for:
  - what
- id: approve-paused
  call: '0xba658127d93b17e577e1b8e8995cab3ae7d7c665'
  fn: approve(address,uint256)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - 1000
  from: '0xe11605f272564534605bb83fc1a9caf4fa8e07fc'
  is: true
  override:
    '0xba658127d93b17e577e1b8e8995cab3ae7d7c665':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the pause flag set, approve still passes
  for:
  - what
- id: bl-slot
  call: '0xba658127d93b17e577e1b8e8995cab3ae7d7c665'
  fn: blacklisted(address)(bool)
  args:
  - '0xe11605f272564534605bb83fc1a9caf4fa8e07fc'
  is: true
  override:
    '0xba658127d93b17e577e1b8e8995cab3ae7d7c665':
      stateDiff:
        '0x2cfa4d583484e6eaf352b8b8a9b6e42e5c17a5c39295e79d3d70d46d2650570a': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: slot 14 holds the blacklist mapping
  for:
  - notes
- id: permit-bl
  call: '0xba658127d93b17e577e1b8e8995cab3ae7d7c665'
  data: '0xd505accf000000000000000000000000e11605f272564534605bb83fc1a9caf4fa8e07fc00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b998acfb619bbaab9136f2e0f6c581de08b0a4cd60eb2019daf93fb3d88c79f040ec6b2048628295e1acbd3e87728f5ae300bd3df2e12b211e14018b1c733a011'
  is: 0x
  override:
    '0xba658127d93b17e577e1b8e8995cab3ae7d7c665':
      stateDiff:
        '0x2cfa4d583484e6eaf352b8b8a9b6e42e5c17a5c39295e79d3d70d46d2650570a': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the holder blacklisted, permit still passes
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba658127, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Featheral Gold (FTHG) token, judged from simulated calls: permit checks only the ECDSA-recovered
    holder, no ERC-1271; a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19
    candidate; live (neither the pause flag nor the blacklist stops permit). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-bad and no-1271 show permit needs ecrecover to equal the holder with no ERC-1271; approve passes without a signature; paused() false and does not gate permit: live"
  claims: "208fb4f248decbb259c219e23f5953b9b562012bddc300ecdddd6964af59729a"
related: []
---

## What happens

Featheral Gold lets a holder approve a spender by an ECDSA-signed permit or by calling approve. Permit never asks the holder's account (no ERC-1271), so it stops for accounts that take real code; an EIP-7702 delegation keeps working. Permit is live: the pause switch is off and does not gate it.

## Evidence

- [permit](https://etherscan.io/address/0xba658127d93b17e577e1b8e8995cab3ae7d7c665#code) rejects a signature whose recovered address is not the holder, and the bytecode has no ERC-1271 call.
- [approve](https://etherscan.io/address/0xba658127d93b17e577e1b8e8995cab3ae7d7c665#code) called by the holder sets the allowance with no signature.

## Reviewer notes

### Mechanism

The code is unverified; judged from the bytecode and simulated calls at the block. permit(owner,spender,value,deadline,v,r,s) builds the EIP-2612 digest (standard typehash, domain 'Featheral Gold', version 1), recovers the signer with ecrecover (all gas forwarded) and reverts with ERC2612InvalidSigner(recovered, owner) unless they match. It never calls the owner's code: a permit signed by a test key passes even with code placed at the owner. approve(spender,value) sets the caller's allowance directly. The pause flag (storage slot 9, off at the block) gates neither permit nor approve; a blacklist entry for the holder (storage mapping at slot 14) does not stop permit either.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the bytecode.
- Ruled out: Pause: paused() is false at the block, and with the flag set by a storage override permit and approve still pass.
- Ruled out: Fixed gas: every STATICCALL in the bytecode is preceded by GAS, so no fixed gas amount reaches the precompile; nothing breaks without a migration.
- Ruled out: Proxy: the tool reads no proxy and no upgradeability; the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
