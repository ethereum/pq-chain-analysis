---
id: contract-eeaf27ab-signer-quorum
format: 2
title: "USDT pool's signed withdrawals rest on keys an attacker can derive"
status: confirmed
severity: MEDIUM
justification: "Forged keys take the pool's USDT; the admin can take the upgrade role and replace the code."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55#code
  proxy_of: "0xa7a35b2519f8dd49677d0a36ec5b2216c4b299c7"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1"
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the pool to check post-quantum signatures and to call it from a post-quantum account."
evidence_level: executed
checks:
- id: "val0"
  call: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  data: "0x5a70e2070000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000a7d481de927de6053836974c74205d3bb8cf3493"
  says: "validator 0 stored in the pool is 0xa7d481de927de6053836974c74205d3bb8cf3493"
  for: [evidence-1]
- id: "val1"
  call: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  data: "0x5a70e2070000000000000000000000000000000000000000000000000000000000000001"
  is: "0x000000000000000000000000bbe4686eb544cf2a023ab53397855405d2de9d7d"
  says: "validator 1 stored in the pool is 0xbbe4686eb544cf2a023ab53397855405d2de9d7d"
  for: [evidence-1]
- id: "val2"
  call: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  data: "0x5a70e2070000000000000000000000000000000000000000000000000000000000000002"
  is: "0x000000000000000000000000204d156cd111774c4ea84aa90db223d6b9480281"
  says: "validator 2 stored in the pool is 0x204d156cd111774c4ea84aa90db223d6b9480281"
  for: [evidence-1]
- id: "wd-outsider"
  call: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  from: "0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1"
  data: "0xfda6d0650000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041e426b176737ada8705df0c6efe405dbe9a0a6f8b83a7e8c519af7654e856f0473a27da77cfea807eb8b83e498992d635c67931fa7d1ee147894073ea8b40cb201b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041450aae930da75abc2ff42d8301c69305b025a23a9a10434aedae0f288de6ce645ea95ef3d411591b89bc06e8f4ed053c8bbf5c8c8481144e57f9182e9846da161c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "LiquidityPoolV2: invalid multisig"
  says: "a signed admin withdrawal with valid signatures of non-validator keys is refused: recovered signers must be stored validators"
  for: [what, evidence-1]
- id: "wd-sim"
  call: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  from: "0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1"
  data: "0xfda6d0650000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041e426b176737ada8705df0c6efe405dbe9a0a6f8b83a7e8c519af7654e856f0473a27da77cfea807eb8b83e498992d635c67931fa7d1ee147894073ea8b40cb201b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041450aae930da75abc2ff42d8301c69305b025a23a9a10434aedae0f288de6ce645ea95ef3d411591b89bc06e8f4ed053c8bbf5c8c8481144e57f9182e9846da161c00000000000000000000000000000000000000000000000000000000000000"
  override: {"0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000006": "0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266", "0x0000000000000000000000000000000000000000000000000000000000000007": "0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8"}}}
  is: "0x"
  says: "the same withdrawal succeeds once two stored validators are the signing keys (override of slots 6 and 7)"
  for: [what, evidence-1, justification]
- id: "rot-other"
  call: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  from: "0x1111111111111111111111111111111111111111"
  data: "0x35450f1d0000000000000000000000000000000000000000000000000000000000000aaa0000000000000000000000000000000000000000000000000000000000000bbb0000000000000000000000000000000000000000000000000000000000000ccc00000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041c110e478cf6b5fb13cab3dc4472f44cb57b02e69dc4e796e720ee67ce3fd13174b62422123753dd3695dd1fe4f4c3c5b9f57832834dd7fd5802e5138e02ced9c1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041338a14a68166d7fce3e1f4a45fc298e9606553356adcad5b06776163383ef77e5039c1f2e136c77cc9f83391bdd77a08e2d147ae3179cc200938caea78905bfd1c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "LiquidityPool: not admin"
  says: "the validator update refuses a caller without the admin role"
  for: [notes]
- id: "rot-ecdsa"
  call: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  from: "0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1"
  data: "0x35450f1d0000000000000000000000000000000000000000000000000000000000000aaa0000000000000000000000000000000000000000000000000000000000000bbb0000000000000000000000000000000000000000000000000000000000000ccc00000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xf645eedf"
  says: "the validator update recovers its signatures with ECDSA (ECDSAInvalidSignature on a malformed one) after the admin check"
  for: [notes]
- id: "role-default"
  call: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1"]
  is: true
  says: "the admin account holds DEFAULT_ADMIN_ROLE"
  for: [evidence-2, justification, admin]
- id: "role-admin"
  call: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1"]
  is: true
  says: "the admin account holds ADMIN_ROLE, which the signed withdrawal and the validator update require of the caller"
  for: [what, evidence-1]
- id: "admin-slot"
  call: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  fn: "admin()(address)"
  is: "0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1"
  says: "the pool's stored admin is this account"
  for: [evidence-2, admin, admin]
- id: "bridge-of"
  call: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "BRIDGE_ROLE is granted by DEFAULT_ADMIN_ROLE"
  for: [evidence-2, what]
- id: "system-of"
  call: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x5719df9ef2c4678b547f89e4f5ae410dbf400fc51cf3ded434c55f6adea2c43f"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "SYSTEM_ROLE, which upgrades require, is granted by DEFAULT_ADMIN_ROLE"
  for: [evidence-2, justification, action, upgradeable, admin]
- id: "upgrade-role"
  call: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  from: "0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1"
  fn: "upgradeToAndCall(address,bytes)()"
  args: ["0xa7a35b2519f8dd49677d0a36ec5b2216c4b299c7", "0x"]
  reverts_with: "LiquidityPool: not admin"
  says: "the admin cannot upgrade directly today: the upgrade checks SYSTEM_ROLE, which it does not hold"
  for: [notes]
- id: "release-nobridge"
  call: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  from: "0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1"
  data: "0x7abaf4f9000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000f4240"
  reverts_with: "LiquidityPool: not bridge"
  says: "releaseAssets is refused to a caller without BRIDGE_ROLE"
  for: [evidence-2]
- id: "release-bridge"
  call: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  from: "0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1"
  data: "0x7abaf4f9000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000f4240"
  override: {"0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55": {"stateDiff": {"0xff71bbb5cbd00e30efdd684ef46c6970cb600f1c118fd744a7d0309d698c0e90": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "releaseAssets of 1 USDT succeeds for the admin once it holds BRIDGE_ROLE (state override of its role slot), with no validator signature"
  for: [what, evidence-2, justification]
- id: "usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"]
  is: 2000000
  says: "the pool holds 2 USDT"
  for: [what]
- id: "recover"
  bytecode: "0xa7a35b2519f8dd49677d0a36ec5b2216c4b299c7"
  has: "60015afa"
  says: "the implementation calls the recovery precompile (address 1) with all remaining gas"
  for: [what, evidence-1, action]
- id: "bridge-holder"
  call: "0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f", "0x0d17fabaf8f220158d0a8e5958c9c5739ea95ba8"]
  is: true
  says: "contract 0x0d17faba holds BRIDGE_ROLE at the block"
  for: [notes]
- id: "release-tx"
  tx: "0x22aacc80e4035cde2f109819e67f7bc7ae8911e0e00370af79a22ea6c9c5c855"
  to: "0x0d17fabaf8f220158d0a8e5958c9c5739ea95ba8"
  ok: true
  says: "a call to 0x0d17faba in block 24,735,241 paid 1 USDT out of the pool"
  for: [notes]
- id: "first-in"
  tx: "0x0201308a8665ea5856b46fde32e549a07dd800f3fc28db51aa6c941a264dee55"
  to: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  ok: true
  says: "the pool's first USDT, 10 USDT in block 24,733,756, came by a plain transfer from 0xfd3ab35c"
  for: [notes]
- id: "last-in"
  tx: "0x3ff0cee0481a20dae49876c25835b0f848ff9db22e16d9ce480deac4705fe309"
  to: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  says: "all 8 USDT inflows (66 USDT, last 50 USDT here) came from operator 0xfd3ab35c, so the 2 USDT left is the operator's"
  for: [whose, notes]
- id: "bridge-impl"
  storage: "0x0d17fabaf8f220158d0a8e5958c9c5739ea95ba8"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000a37c24740d76d8edbfd6290bf20b6c98e23a9ebb"
  says: "at the block, BRIDGE_ROLE contract 0x0d17faba runs upgraded code 0xa37c2474 (replacing the earlier relay-only code)"
  for: [notes]
- id: "bridge-paused"
  call: "0x0d17fabaf8f220158d0a8e5958c9c5739ea95ba8"
  fn: "paused()(bool)"
  is: true
  says: "0x0d17faba is paused at the block, while 0xeeaf27ab's own 2-of-3 validator withdrawByAdmin remains live"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader-5242, Grok"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified all proxy, role, and archive-node checks at block 26,700,000; confirmed all USDT inflows came from operator 0xfd3ab35c (whose: operator) and that BRIDGE_ROLE contract 0x0d17faba runs upgraded code 0xa37c2474 and is paused while 0xeeaf27ab withdrawByAdmin remains live. MEDIUM holds."
  claims: "d87ca4d3f3b1d02e0bf784e20e53568ad5d955513e0855e6faa4c47fedaadff9"
related:
- contract-eeaf27ab-rotate-signer-before-migrating
---

## What happens

This USDT pool pays an admin withdrawal when two of its three stored validators sign it with ECDSA. The admin key can also grant itself a role that needs no signature. A quantum attacker who derives the admin's key, or it and two validators' keys, can take the USDT.

## Evidence

- [Withdrawals by the admin](https://etherscan.io/address/0xa7a35b2519f8dd49677d0a36ec5b2216c4b299c7#code) are refused unless two of the three stored validators sign them with ECDSA.
- The [admin](https://etherscan.io/address/0x5b8db861c219edb3173ee62571e6a6b66cd7b8f1), one key, can grant itself the bridge role, which moves funds without a signature, and the upgrade role.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0xa7a35b25. withdrawByAdmin, the signed depositByAdmin and the validator update need ADMIN_ROLE of the caller and two ECDSA signatures of the validators in slots 6 to 8. releaseAssets and withdraw need only BRIDGE_ROLE, upgradeToAndCall SYSTEM_ROLE; the admin holds DEFAULT_ADMIN_ROLE, which grants both. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by the admin.

### Checks

- eth_getCode at block 26,700,000: 132 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xa7a35b2519f8dd49677d0a36ec5b2216c4b299c7
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify for 0xeeaf27ab9c201fd299a2be4ac266707ef91a5b55: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0xa7a35b2519f8dd49677d0a36ec5b2216c4b299c7: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $2
- Ruled out: a withdrawal by anyone with two validator signatures: the caller needs ADMIN_ROLE.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at block 26,700,000 by siriusthemaster:reader-5242 (#5242); set whose to operator (all USDT inflows came from operator 0xfd3ab35c) and verified 0x0d17faba runs 0xa37c2474 and is paused at the block.
