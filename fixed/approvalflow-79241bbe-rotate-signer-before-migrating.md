---
id: approvalflow-79241bbe-rotate-signer-before-migrating
format: 2
title: Approval flow refuses role holders who move their accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a role holder moves its account to real code; three holders can replace that key with
  updateRoles first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79241bbe3646d8405849cbe8608e77b82c402892'
  name: ApprovalFlow
  code: bytecode
  code_url: https://etherscan.io/address/0x79241bbe3646d8405849cbe8608e77b82c402892#code
  proxy_of: '0x621dd8d71526d7df51fa1aa8d098f5eaec81c573'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf2a2bee383c2e4d75d9ae5953b3a6cfabb661a47'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace a role holder's key through updateRoles, signed by three holders, before that holder moves its account
  to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x79241bbe3646d8405849cbe8608e77b82c402892'
  fn: contractName()(string)
  is: ApprovalFlow
  says: the flow names itself ApprovalFlow
  for:
  - name
- id: recover
  bytecode: '0x621dd8d71526d7df51fa1aa8d098f5eaec81c573'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code recovers a signature with a staticcall to address 1 that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: hasrole
  bytecode: '0x621dd8d71526d7df51fa1aa8d098f5eaec81c573'
  has: 5b8451610a9a908261071f565b610acc578451604051635c132787
  says: after each recovery the code checks the recovered address holds the rule's role and reverts if not
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x621dd8d71526d7df51fa1aa8d098f5eaec81c573'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x621dd8d71526d7df51fa1aa8d098f5eaec81c573'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: upgrade-policy
  call: '0x79241bbe3646d8405849cbe8608e77b82c402892'
  data: '0xd3c7552a0000000000000000000000004815b8773e6686d0b6ee16191aef1ae6c50d6b779cded26d00000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001054e3ec58d9f2c17143ceee17215c613065b3ef04dd36eafb122c0bb03d8fa090000000000000000000000000000000000000000000000000000000000000003'
  says: the manager's upgrade needs three signatures of role 0x054e3ec5
  for:
  - what
- id: roles-policy
  call: '0x79241bbe3646d8405849cbe8608e77b82c402892'
  data: '0xd3c7552a00000000000000000000000079241bbe3646d8405849cbe8608e77b82c40289244088b1600000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010e1f3dd4be6b486987b39a88b6ac58d40cb73544ec605fd021b875a56c1adc270000000000000000000000000000000000000000000000000000000000000003'
  says: updateRoles on the flow needs three signatures of role 0x0e1f3dd4
  for:
  - action
  - justification
  - what
- id: roles-gated
  call: '0x79241bbe3646d8405849cbe8608e77b82c402892'
  data: '0x44088b160000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xe2517d3f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  says: updateRoles refuses a caller without role 0
  for:
  - action
  - justification
- id: roles-self
  call: '0x79241bbe3646d8405849cbe8608e77b82c402892'
  data: '0x44088b160000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x79241bbe3646d8405849cbe8608e77b82c402892'
  is: 0x
  says: updateRoles runs when the flow calls itself, as execute does
  for:
  - action
  - justification
- id: grant
  bytecode: '0x621dd8d71526d7df51fa1aa8d098f5eaec81c573'
  has: 7f2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d
  says: the code grants roles (RoleGranted event)
  for:
  - action
  - justification
- id: revoke
  bytecode: '0x621dd8d71526d7df51fa1aa8d098f5eaec81c573'
  has: 7ff6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b
  says: the code revokes roles (RoleRevoked event)
  for:
  - action
  - justification
- id: direct-needs-one
  call: '0x79241bbe3646d8405849cbe8608e77b82c402892'
  data: '0x17799dc300000000000000000000000079241bbe3646d8405849cbe8608e77b82c40289200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000000000000444088b1600000000000000000000000000000000000000000000000000000000'
  from: '0x0ab0d32d34aabbf3c90f1f5e2925d3fc89d8be9b'
  reverts_with: '0x1c0f8b8500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001'
  says: a holder's direct call is refused where the policy needs three signatures
  for:
  - what
- id: manager-owner
  call: '0x4815b8773e6686d0b6ee16191aef1ae6c50d6b77'
  fn: owner()(address)
  is: '0x79241bbe3646d8405849cbe8608e77b82c402892'
  says: the deployment manager is owned by this flow
  for:
  - evidence-3
  - what
- id: proxyadmin-owner
  call: '0xf2a2bee383c2e4d75d9ae5953b3a6cfabb661a47'
  fn: owner()(address)
  is: '0x4815b8773e6686d0b6ee16191aef1ae6c50d6b77'
  says: the flow's proxy admin is owned by the deployment manager
  for:
  - evidence-3
- id: tx
  tx: '0xec91ba06540249c14f9891f87b0a00a3dae9718df5bf2bd47b268321455787a8'
  to: '0x79241bbe3646d8405849cbe8608e77b82c402892'
  ok: true
  says: the flow's latest call, an execute with three signatures, succeeded
  for:
  - evidence-2
- id: sig-1
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9fdb612986d7f48812760c7348958ccee466957f8ac967d69a80e16a41076009000000000000000000000000000000000000000000000000000000000000001c309a888bd8e00a1de3a57f91120ee8cf2393f7724a3e77127e0425f2bc0558e870d7761199241dc489beb2f48c72990da75c662532e6ca7c5b1f452179062fca'
  is: '0x0000000000000000000000000ab0d32d34aabbf3c90f1f5e2925d3fc89d8be9b'
  says: the first signature of that call recovers to 0x0ab0d32d over its EIP-712 digest
  for:
  - evidence-2
- id: sig-2
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9fdb612986d7f48812760c7348958ccee466957f8ac967d69a80e16a41076009000000000000000000000000000000000000000000000000000000000000001c6ed808f0ef74cfd0eecfcadeab234f029224a0addc55f69ebd005387fd40e238306a58d9abdf4e1d05b35e070a5be5352a515b82c4b67cf1b8d483b070539d65'
  is: '0x000000000000000000000000c445f12c7a97674672403a04f007ff8356e08451'
  says: the second signature of that call recovers to 0xc445f12c
  for:
  - evidence-2
- id: sig-3
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9fdb612986d7f48812760c7348958ccee466957f8ac967d69a80e16a41076009000000000000000000000000000000000000000000000000000000000000001cff8ae393263380a80206543a3c4a7a72c080dcf7eb277adc54b77ae4fbaabbe928ed875462b9f20f4425fa09542c9f51db4447bd4e74bac5fc902e72cfac4dc1'
  is: '0x000000000000000000000000e12427ff1f642611b7ecd9b3ed7e7440440cf5e5'
  says: the third signature of that call recovers to 0xe12427ff
  for:
  - evidence-2
- id: code-1
  code: '0x0ab0d32d34aabbf3c90f1f5e2925d3fc89d8be9b'
  is: empty
  says: the first signer has no code
  for:
  - evidence-2
- id: code-2
  code: '0xc445f12c7a97674672403a04f007ff8356e08451'
  is: empty
  says: the second signer has no code
  for:
  - evidence-2
- id: code-3
  code: '0xe12427ff1f642611b7ecd9b3ed7e7440440cf5e5'
  is: empty
  says: the third signer has no code
  for:
  - evidence-2
- id: up-1
  call: '0x79241bbe3646d8405849cbe8608e77b82c402892'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x054e3ec58d9f2c17143ceee17215c613065b3ef04dd36eafb122c0bb03d8fa09'
  - '0x0ab0d32d34aabbf3c90f1f5e2925d3fc89d8be9b'
  is: true
  says: the first signer holds the upgrade role
  for:
  - evidence-2
- id: up-2
  call: '0x79241bbe3646d8405849cbe8608e77b82c402892'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x054e3ec58d9f2c17143ceee17215c613065b3ef04dd36eafb122c0bb03d8fa09'
  - '0xc445f12c7a97674672403a04f007ff8356e08451'
  is: true
  says: the second signer holds the upgrade role
  for:
  - evidence-2
- id: up-3
  call: '0x79241bbe3646d8405849cbe8608e77b82c402892'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x054e3ec58d9f2c17143ceee17215c613065b3ef04dd36eafb122c0bb03d8fa09'
  - '0xe12427ff1f642611b7ecd9b3ed7e7440440cf5e5'
  is: true
  says: the third signer holds the upgrade role
  for:
  - evidence-2
- id: rr-1
  call: '0x79241bbe3646d8405849cbe8608e77b82c402892'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0e1f3dd4be6b486987b39a88b6ac58d40cb73544ec605fd021b875a56c1adc27'
  - '0x0ab0d32d34aabbf3c90f1f5e2925d3fc89d8be9b'
  is: true
  says: the first signer holds the role that approves role changes
  for:
  - evidence-2
- id: rr-2
  call: '0x79241bbe3646d8405849cbe8608e77b82c402892'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0e1f3dd4be6b486987b39a88b6ac58d40cb73544ec605fd021b875a56c1adc27'
  - '0xc445f12c7a97674672403a04f007ff8356e08451'
  is: true
  says: the second signer holds the role that approves role changes
  for:
  - evidence-2
- id: rr-3
  call: '0x79241bbe3646d8405849cbe8608e77b82c402892'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0e1f3dd4be6b486987b39a88b6ac58d40cb73544ec605fd021b875a56c1adc27'
  - '0xe12427ff1f642611b7ecd9b3ed7e7440440cf5e5'
  is: true
  says: the third signer holds the role that approves role changes
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-79241bbe, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ApprovalFlow proxy (unverified): an action runs only with three ECDSA signatures from holders
    of the role its policy names; a holder whose account takes real code stops counting until updateRoles, run by
    the flow itself with three signatures, swaps its key. Re-rated from LOW to INFORMATIONAL PQ-17 on the same root
    issue; five accounts without code hold the role that approves role changes. The refuter agreed; it holds $0
    and whose funds stays unset.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover, hasrole and no1271 checks show ECDSA-only role checks; upgrade-policy and roles-policy need three holders, and the latest call's three code-less signers hold both roles"
  claims: "bb317dab741301d6837b6260c6b11ea629e4dfc706390a88baa271b8c1b2ba4f"
related: []
---

## What happens

This approval flow runs upgrades through its deployment manager, and changes its own roles, when three holders of the role a policy names sign with ECDSA. A holder whose account takes real code stops counting until its key is replaced; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation code](https://etherscan.io/address/0x621dd8d71526d7df51fa1aa8d098f5eaec81c573#code) recovers each signature with ECDSA and requires the signer to hold the policy's role; it never asks the signer's code.
- Its [latest call](https://etherscan.io/tx/0xec91ba06540249c14f9891f87b0a00a3dae9718df5bf2bd47b268321455787a8) carried three signatures that recover to accounts without code, each holding both roles.
- Its [deployment manager](https://etherscan.io/address/0x4815b8773e6686d0b6ee16191aef1ae6c50d6b77) is owned by this flow and owns the flow's own proxy admin.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code named ApprovalFlow. execute(target, data, validAfter, validBefore, nonce, signatures) marks the nonce used, checks the time window, builds an EIP-712 digest of those fields and reads the policy stored for the target and the data's selector: a list of (role, count). The number of signatures must equal the sum of the counts. For each rule it recovers count signatures with ECDSA (OpenZeppelin tryRecover, a staticcall to address 1 with all remaining gas), requires the recovered addresses in ascending order and requires each to hold the rule's role (hasRole), then calls the target. The direct path (selector 0x17799dc3) runs a call for a role holder without a signature, but only when the policy needs one approval. At the block the deployment manager's upgrade needs three holders of role 0x054e3ec5..., and updateRoles and setPolicies on the flow itself need three holders of role 0x0e1f3dd4.... updateRoles(revoke[], grant[]) requires role 0, which the initializer gives the flow itself, so it runs through execute; it revokes and grants role members (RoleRevoked, RoleGranted). The deployment manager owns the proxy admin of this flow and is owned by this flow, so an upgrade of the flow also needs three signatures. The latest call's three signatures recover, over the EIP-712 digest rebuilt from its calldata, to 0x0ab0d32d..., 0xc445f12c... and 0xe12427ff..., which hold both roles and have no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the implementation holds neither 0x1626ba7e nor 0x20c13b0b, and its only EXTCODESIZE is the initializer's own check.
- Ruled out: the direct path for a holder with code: it reverts with 0x1c0f8b85(3, 1) for a three-signature policy, and execute does not count the caller.
- Ruled out: a fixed gas amount: the recovery staticcall forwards all remaining gas; the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: a signature others relied on before the check: execute checks the signatures in the same call that uses them.
- Ruled out: an unused address: the latest call succeeded at block 26,174,819 and the flow holds role 0 itself.

### Questions

- How many accounts hold roles 0x054e3ec58d9f2c17143ceee17215c613065b3ef04dd36eafb122c0bb03d8fa09 and 0x0e1f3dd4be6b486987b39a88b6ac58d40cb73544ec605fd021b875a56c1adc27 at block 26,438,999 (RoleGranted 0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d and RoleRevoked 0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b logs of 0x79241bbe3646d8405849cbe8608e77b82c402892)? With exactly three, one holder that moves to real code without rotating blocks role changes, policy changes and upgrades of this flow and its deployment manager for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
