---
id: contract-eeaf27ab-rotate-signer-before-migrating
format: 2
title: Pool validators must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless validators move to real code, and the admin with two validators can replace
  them first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  code: bytecode
  code_url: https://etherscan.io/address/0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55#code
  proxy_of: '0xa7a35b2519f8dd49677d0a36ec5b2216c4b299c7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1'
value:
  usd: 2
  basis: held
activity: {}
impact: liveness
action: Replace a validator through the validator update, signed by two current validators, before its account takes
  real code.
evidence_level: bytecode
checks:
- id: val0
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  data: '0x5a70e2070000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000a7d481de927de6053836974c74205d3bb8cf3493'
  says: validator 0 stored in the pool is 0xa7d481de927de6053836974c74205d3bb8cf3493
  for:
  - evidence-1
  - what
- id: valcode0
  code: '0xa7d481de927de6053836974c74205d3bb8cf3493'
  is: empty
  says: validator 0's account has no code at the block
  for:
  - what
- id: val1
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  data: '0x5a70e2070000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000bbe4686eb544cf2a023ab53397855405d2de9d7d'
  says: validator 1 stored in the pool is 0xbbe4686eb544cf2a023ab53397855405d2de9d7d
  for:
  - evidence-1
  - what
- id: valcode1
  code: '0xbbe4686eb544cf2a023ab53397855405d2de9d7d'
  is: empty
  says: validator 1's account has no code at the block
  for:
  - what
- id: val2
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  data: '0x5a70e2070000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000204d156cd111774c4ea84aa90db223d6b9480281'
  says: validator 2 stored in the pool is 0x204d156cd111774c4ea84aa90db223d6b9480281
  for:
  - evidence-1
  - what
- id: valcode2
  code: '0x204d156cd111774c4ea84aa90db223d6b9480281'
  is: empty
  says: validator 2's account has no code at the block
  for:
  - what
- id: wd-outsider
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  from: '0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1'
  data: '0xfda6d0650000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041e426b176737ada8705df0c6efe405dbe9a0a6f8b83a7e8c519af7654e856f0473a27da77cfea807eb8b83e498992d635c67931fa7d1ee147894073ea8b40cb201b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041450aae930da75abc2ff42d8301c69305b025a23a9a10434aedae0f288de6ce645ea95ef3d411591b89bc06e8f4ed053c8bbf5c8c8481144e57f9182e9846da161c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'LiquidityPoolV2: invalid multisig'
  says: 'a signed admin withdrawal with valid signatures of non-validator keys is refused: recovered signers must
    be stored validators'
  for:
  - evidence-1
  - what
- id: wd-sim
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  from: '0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1'
  data: '0xfda6d0650000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041e426b176737ada8705df0c6efe405dbe9a0a6f8b83a7e8c519af7654e856f0473a27da77cfea807eb8b83e498992d635c67931fa7d1ee147894073ea8b40cb201b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041450aae930da75abc2ff42d8301c69305b025a23a9a10434aedae0f288de6ce645ea95ef3d411591b89bc06e8f4ed053c8bbf5c8c8481144e57f9182e9846da161c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: the same withdrawal succeeds once two stored validators are the signing keys (override of slots 6 and 7)
  for:
  - evidence-1
  - justification
  - what
- id: rot-ecdsa
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  from: '0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1'
  data: '0x35450f1d0000000000000000000000000000000000000000000000000000000000000aaa0000000000000000000000000000000000000000000000000000000000000bbb0000000000000000000000000000000000000000000000000000000000000ccc00000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: the validator update recovers its signatures with ECDSA (ECDSAInvalidSignature on a malformed one) after
    the admin check
  for:
  - what
- id: rot-other
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x35450f1d0000000000000000000000000000000000000000000000000000000000000aaa0000000000000000000000000000000000000000000000000000000000000bbb0000000000000000000000000000000000000000000000000000000000000ccc00000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041c110e478cf6b5fb13cab3dc4472f44cb57b02e69dc4e796e720ee67ce3fd13174b62422123753dd3695dd1fe4f4c3c5b9f57832834dd7fd5802e5138e02ced9c1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041338a14a68166d7fce3e1f4a45fc298e9606553356adcad5b06776163383ef77e5039c1f2e136c77cc9f83391bdd77a08e2d147ae3179cc200938caea78905bfd1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'LiquidityPool: not admin'
  says: the validator update refuses a caller without the admin role
  for:
  - evidence-2
- id: rot-outsider
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  from: '0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1'
  data: '0x35450f1d0000000000000000000000000000000000000000000000000000000000000aaa0000000000000000000000000000000000000000000000000000000000000bbb0000000000000000000000000000000000000000000000000000000000000ccc00000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041c110e478cf6b5fb13cab3dc4472f44cb57b02e69dc4e796e720ee67ce3fd13174b62422123753dd3695dd1fe4f4c3c5b9f57832834dd7fd5802e5138e02ced9c1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041338a14a68166d7fce3e1f4a45fc298e9606553356adcad5b06776163383ef77e5039c1f2e136c77cc9f83391bdd77a08e2d147ae3179cc200938caea78905bfd1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'LiquidityPoolV2: invalid multisig'
  says: the validator update refuses signatures from keys that are not current validators
  for:
  - evidence-2
  - what
- id: rot-sim
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  from: '0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1'
  data: '0x35450f1d0000000000000000000000000000000000000000000000000000000000000aaa0000000000000000000000000000000000000000000000000000000000000bbb0000000000000000000000000000000000000000000000000000000000000ccc00000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041c110e478cf6b5fb13cab3dc4472f44cb57b02e69dc4e796e720ee67ce3fd13174b62422123753dd3695dd1fe4f4c3c5b9f57832834dd7fd5802e5138e02ced9c1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041338a14a68166d7fce3e1f4a45fc298e9606553356adcad5b06776163383ef77e5039c1f2e136c77cc9f83391bdd77a08e2d147ae3179cc200938caea78905bfd1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: the validator update succeeds when the admin calls it with signatures of two current validators (state override
    of slots 6 and 7)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sst
  bytecode: '0xa7a35b2519f8dd49677d0a36ec5b2216c4b299c7'
  has: '60065416176006551692838560075416176007551680936008541617600855'
  says: the implementation writes the three validator slots 6, 7 and 8 together, in the validator update
  for:
  - evidence-2
- id: role-default
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1'
  is: true
  says: the admin account holds DEFAULT_ADMIN_ROLE
  for:
  - admin
  - evidence-3
- id: role-admin
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1'
  is: true
  says: the admin account holds ADMIN_ROLE, which the signed withdrawal and the validator update require of the
    caller
  for:
  - action
- id: admin-slot
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  fn: admin()(address)
  is: '0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1'
  says: the pool's stored admin is this account
  for:
  - admin
- id: admin-nonce
  nonce: '0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1'
  is: 1
  says: the admin is an account that has sent one transaction
  for:
  - notes
- id: admin-code
  code: '0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1'
  is: empty
  says: the admin account has no code
  for:
  - notes
- id: bridge-of
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: BRIDGE_ROLE is granted by DEFAULT_ADMIN_ROLE
  for:
  - evidence-3
- id: system-of
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x5719df9ef2c4678b547f89e4f5ae410dbf400fc51cf3ded434c55f6adea2c43f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SYSTEM_ROLE, which upgrades require, is granted by DEFAULT_ADMIN_ROLE
  for:
  - admin
  - evidence-3
- id: upgrade-role
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  from: '0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0xa7a35b2519f8dd49677d0a36ec5b2216c4b299c7'
  - 0x
  reverts_with: 'LiquidityPool: not admin'
  says: 'the admin cannot upgrade directly today: the upgrade checks SYSTEM_ROLE, which it does not hold'
  for:
  - evidence-3
- id: system-admin
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5719df9ef2c4678b547f89e4f5ae410dbf400fc51cf3ded434c55f6adea2c43f'
  - '0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1'
  is: false
  says: the admin account does not hold SYSTEM_ROLE
  for:
  - notes
- id: release-nobridge
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  from: '0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1'
  data: '0x7abaf4f9000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000f4240'
  reverts_with: 'LiquidityPool: not bridge'
  says: releaseAssets is refused to a caller without BRIDGE_ROLE
  for:
  - evidence-3
- id: release-bridge
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  from: '0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1'
  data: '0x7abaf4f9000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000f4240'
  override:
    '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55':
      stateDiff:
        '0xff71bbb5cbd00e30efdd684ef46c6970cb600f1c118fd744a7d0309d698c0e90': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: releaseAssets of 1 USDT succeeds for the admin once it holds BRIDGE_ROLE (state override of its role slot),
    with no validator signature
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  is: 2000000
  says: the pool holds 2 USDT
  for:
  - notes
- id: token
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pool's token is USDT
  for:
  - what
- id: recover
  bytecode: '0xa7a35b2519f8dd49677d0a36ec5b2216c4b299c7'
  has: 60015afa
  says: the implementation calls the recovery precompile (address 1) with all remaining gas
  for:
  - what
- id: init-done
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  from: '0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1'
  fn: initializeV2(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000aaa'
  - '0x0000000000000000000000000000000000000bbb'
  - '0x0000000000000000000000000000000000000ccc'
  reverts_with: '0xf92ee8a9'
  says: initializeV2, the other writer of the validators, cannot run again (InvalidInitialization)
  for:
  - evidence-2
- id: paused
  call: '0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55'
  fn: paused()(bool)
  is: false
  says: the pool is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-eeaf27ab, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17), candidate (bytecode only): the LiquidityPool proxy (added in review) lets
    its admin withdraw, deposit by signature or replace validators only with ECDSA signatures from two of its three
    stored validators (no code, no ERC-1271 path); the validators can be replaced through 0x35450f1d. The old note''s
    grantRole/revokeRole only change roles, not validators. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: the signature check accepts only ECDSA signatures from the expected key or keys with no ERC-1271 path, and the stated alternative (direct approve, or replacing the keys) works. A migration notice at INFORMATIONAL."
  claims: "406241a944c91800ca52b59e377f429484cd0d5d9976667b071989b23bb5cf92"
related: []
---

## What happens

This USDT pool needs ECDSA signatures from two of its three stored validators when its admin withdraws funds or replaces the validators. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [Withdrawals by the admin](https://etherscan.io/address/0xa7a35b2519f8dd49677d0a36ec5b2216c4b299c7#code) are refused unless two of the three stored validators sign them with ECDSA.
- [The validator update](https://etherscan.io/address/0xa7a35b2519f8dd49677d0a36ec5b2216c4b299c7#code) replaces all three validators when the admin calls it with two current validators' signatures.
- The [admin](https://etherscan.io/address/0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1) can grant itself the bridge role, which moves funds out without validator signatures, and the upgrade role.

## Reviewer notes

### Mechanism

The proxy runs unverified implementation 0xa7a35b25 (version 2.0.0). Three validators sit in slots 6-8 (read by selector 0x5a70e207). withdrawByAdmin(to, amount, deadline, sig, sig) (0xfda6d065), depositByAdmin with signatures (0x00ee95db) and the validator update (0x35450f1d: three new addresses, deadline, two signatures) require ADMIN_ROLE of the caller, then recover both signatures with ECDSA over an eth_sign digest, refuse a duplicate signer and require each recovered address to equal one of the stored validators ('invalid multisig'). The validator update then writes slots 6, 7 and 8; initializeV2 also sets them but can no longer run (InvalidInitialization). The recovery calls precompile 1 with all remaining gas. grantRole and revokeRole do not change the validators: they change which callers hold ADMIN_ROLE, BRIDGE_ROLE (releaseAssets and withdraw move USDT with no validator signature) and SYSTEM_ROLE (upgradeToAndCall); DEFAULT_ADMIN_ROLE administers all of them and the admin EOA holds it. If two validators take real code, signed withdrawals, signed deposits and the validator update stop; the admin can still grant itself the bridge role to move funds, or the upgrade role to change the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The old claim that grantRole/revokeRole replaces the trusted key: the roles name callers, not the validators; the validators change only through the validator update (or an upgrade), bytecode SSTORE sites for slots 6-8 read.
- Ruled out: An ERC-1271 path for a validator with code: the recovered address is compared with the stored validator, with no call to the validator (no isValidSignature selector in the implementation).
- Ruled out: A signature another party relies on (PQ-15): signatures here authorise the admin's own withdrawals, deposits and validator changes, submitted at once with a deadline.
- Ruled out: A fixed gas amount to the precompile: the recovery is OpenZeppelin ECDSA through a staticcall with all gas, no constant below 6,100 seen in the disassembly.

### Questions

- Who holds BRIDGE_ROLE and SYSTEM_ROLE at block 26,438,999 (RoleGranted logs of this proxy), and whose money the 2 USDT is (user deposits by requestId or the operator's liquidity)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
