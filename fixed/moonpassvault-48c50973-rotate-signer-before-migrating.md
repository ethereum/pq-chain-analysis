---
id: moonpassvault-48c50973-rotate-signer-before-migrating
format: 2
title: Moonpass vault trustee must hand over its role before moving to real code
status: candidate
severity: INFORMATIONAL
justification: "Withdrawals stop if the trustee key moves to real code; a live Safe can grant the role to another key first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48c509737af25c9b14efdb9c5835e44920eae59b'
  name: MoonpassVault
  code: verified
  code_url: https://etherscan.io/address/0xe8bd11a4748411b9d84c52efa8fef399a44d0225#code
  proxy_of: '0xe8bd11a4748411b9d84c52efa8fef399a44d0225'
  copies: 4
  family: 1ebb8ee6f3906d1f745a257d5aaf1163
  upgradeable: 'yes'
  admin: '0x4d774f9af460b8662770e27120720cdbcfbd7a14'
value:
  usd: 55
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: "Have the Safe 0xf6a5689f grant the trustee role to another key before 0x4d774f9a's account moves to real code."
evidence_level: source
checks:
- id: ecdsa
  source: '0xe8bd11a4748411b9d84c52efa8fef399a44d0225'
  file: src/MoonpassContract.sol
  line: 140
  has: return _hashTypedDataV4(keccak256(data)).recover(signature.v, signature.r, signature.s);
  says: the signer of a request is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: trustee-native
  source: '0xe8bd11a4748411b9d84c52efa8fef399a44d0225'
  file: src/finance/MoonpassVault.sol
  line: 51
  has: _checkRole(MoonpassRoles.VAULT_TRUSTEE_ROLE, _signerFrom(data, signature));
  says: an ETH withdrawal requires the recovered signer to hold the vault trustee role
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: trustee-token
  source: '0xe8bd11a4748411b9d84c52efa8fef399a44d0225'
  file: src/finance/MoonpassVault.sol
  line: 72
  has: _checkRole(MoonpassRoles.VAULT_TRUSTEE_ROLE, _signerFrom(data, signature));
  says: a token withdrawal requires the recovered signer to hold the vault trustee role
  for:
  - what
- id: authz
  source: '0xe8bd11a4748411b9d84c52efa8fef399a44d0225'
  file: src/MoonpassContract.sol
  line: 184
  has: return IAccessControl(authorizer()).hasRole(role, account);
  says: roles are looked up in the authorizer contract
  for:
  - what
- id: authorizer
  call: '0x48c509737af25c9b14efdb9c5835e44920eae59b'
  fn: authorizer()(address)
  is: '0x7a7b47fdbee3317bd45e13fa1d5a18a767724144'
  says: the vault's authorizer at the block
  for:
  - notes
- id: not-paused
  call: '0x48c509737af25c9b14efdb9c5835e44920eae59b'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused at the block
  for:
  - notes
- id: has-trustee
  call: '0x7a7b47fdbee3317bd45e13fa1d5a18a767724144'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x74665faf06b8658682dc40fd2301b8639f9682574511fcbf31f52477b20fe57f'
  - '0x4d774f9af460b8662770e27120720cdbcfbd7a14'
  is: 'true'
  says: 0x4d774f9a holds VAULT_TRUSTEE_ROLE in the authorizer
  for:
  - what
- id: eoa
  code: '0x4d774f9af460b8662770e27120720cdbcfbd7a14'
  is: empty
  says: the trustee account has no code at the block
  for:
  - what
- id: roleadmin
  call: '0x7a7b47fdbee3317bd45e13fa1d5a18a767724144'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x74665faf06b8658682dc40fd2301b8639f9682574511fcbf31f52477b20fe57f'
  is: '0x90794ad57a47c5bb689aeef1810b4536a117b23bb0b1555bd61926244775db86'
  says: AUTH_MASTER_ROLE administers the vault trustee role
  for:
  - action
  - justification
- id: authz-impl
  storage: '0x7a7b47fdbee3317bd45e13fa1d5a18a767724144'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000097815e2e7ce55d3178f04064920d4ef0876edeb0'
  says: the authorizer runs implementation 0x97815e2e
  for:
  - notes
- id: grant
  selector: '0x97815e2e7ce55d3178f04064920d4ef0876edeb0'
  fn: grantRole(bytes32,address)
  says: the authorizer's implementation has grantRole
  for:
  - action
  - justification
- id: upgrader-src
  source: '0xe8bd11a4748411b9d84c52efa8fef399a44d0225'
  file: src/MoonpassContract.sol
  line: 226
  has: onlyRole(MoonpassRoles.UPGRADER_ROLE)
  says: upgrading the vault requires UPGRADER_ROLE
  for:
  - action
  - justification
- id: sender-check
  source: '0xe8bd11a4748411b9d84c52efa8fef399a44d0225'
  file: src/MoonpassContract.sol
  line: 193
  has: _checkRole(role, _msgSender());
  says: the role guard checks the caller itself, with no signature
  for:
  - action
- id: upgrader-held
  call: '0x7a7b47fdbee3317bd45e13fa1d5a18a767724144'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x4d774f9af460b8662770e27120720cdbcfbd7a14'
  is: 'true'
  says: the trustee account also holds UPGRADER_ROLE
  for:
  - action
  - justification
- id: tx-withdraw
  tx: '0x699af4c1225e37fb9f376962401184b15a6c963ca2623877d5acf0c23d50cfbc'
  to: '0x48c509737af25c9b14efdb9c5835e44920eae59b'
  ok: true
  says: a signed withdrawal from this vault succeeded
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x48c509737af25c9b14efdb9c5835e44920eae59b'
  is: '30687784795162625'
  says: the vault holds about 0.0307 ETH
  for:
  - notes
- id: parent
  storage: '0x7a7b47fdbee3317bd45e13fa1d5a18a767724144'
  slot: '0xb4631d79838b5f9d9784961d891b692d2dcc39d66c971d73daa17465c4e83d67'
  is: '0x00000000000000000000000040ac6207b1fffc94bcbd9a67a57f4e5a5fe1d22a'
  says: the authorizer's parent is 0x40ac6207
  for: [justification, action, notes]
- id: inherits
  source: '0x97815e2e7ce55d3178f04064920d4ef0876edeb0'
  file: src/auth/MoonpassHierarchicalAuthorizer.sol
  line: 62
  has: return IMoonpassAuthorizer(parent).hasRole(role, account);
  says: a role the authorizer doesn't set itself comes from its parent
  for: [justification, action, notes]
- id: safe-grants
  call: '0x7a7b47fdbee3317bd45e13fa1d5a18a767724144'
  data: '0x2f2ff15d74665faf06b8658682dc40fd2301b8639f9682574511fcbf31f52477b20fe57f0000000000000000000000007e57000000000000000000000000000000000abc'
  from: '0xf6a5689fb09da6736e2f7d739585e2d8d666fe0c'
  is: '0x'
  says: the Safe 0xf6a5689f can grant the trustee role to another key
  for: [justification, action, notes]
- id: safe-grants-other
  call: '0x7a7b47fdbee3317bd45e13fa1d5a18a767724144'
  data: '0x2f2ff15d74665faf06b8658682dc40fd2301b8639f9682574511fcbf31f52477b20fe57f0000000000000000000000007e57000000000000000000000000000000000abc'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: an account without the role can't
  for: [justification, notes]
- id: safe-threshold
  call: '0xf6a5689fb09da6736e2f7d739585e2d8d666fe0c'
  fn: getThreshold()(uint256)
  is: 2
  says: that Safe acts on two signatures
  for: [justification, action, notes]
- id: safe-owners
  call: '0xf6a5689fb09da6736e2f7d739585e2d8d666fe0c'
  fn: getOwners()(address[])
  is: ['0x4d774f9af460b8662770e27120720cdbcfbd7a14', '0x340955a859aaeea8462e752735d885e7cef93741', '0xa20bc170801b0b52f41260758821b82442a9f26b']
  says: it has three owners, the trustee among them, so the other two can act without it
  for: [justification, action, notes]
- id: safe-owner-2
  code: '0x340955a859aaeea8462e752735d885e7cef93741'
  is: empty
  says: this owner is a plain account
  for: [notes]
- id: safe-owner-3
  code: '0xa20bc170801b0b52f41260758821b82442a9f26b'
  is: empty
  says: this owner is a plain account
  for: [notes]
- id: safe-switches
  call: '0x48c509737af25c9b14efdb9c5835e44920eae59b'
  data: '0x058a628f00000000000000000000000040ac6207b1fffc94bcbd9a67a57f4e5a5fe1d22a'
  from: '0xf6a5689fb09da6736e2f7d739585e2d8d666fe0c'
  is: '0x'
  says: the Safe can also give the vault another authorizer
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-48c50973, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MoonpassVault: payouts need an ECDSA signature from a vault-trustee account; the trustee 0x4d77
    (no code) also holds the upgrader role and can upgrade by direct call. PQ-17, INFORMATIONAL (re-rated from LOW),
    candidate (open question: AUTH_MASTER_ROLE holders). Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both withdraw functions (MoonpassVault.sol:51,72) require an ECDSA-recovered VAULT_TRUSTEE_ROLE holder (MoonpassContract.sol:140,184); the plain trustee also holds UPGRADER_ROLE, a direct-call upgrade path"
  claims: "e533f4839efd82c3bfff8f4d4874713f7b6d713314297bfa55eb9900f00a7ac6"
related: []
---

## What happens

This vault pays out ETH and tokens only when a request carries an ECDSA signature from an account the trustee role list approves. One trustee is a plain account; if it moves to real code, its signatures stop counting. An EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0xe8bd11a4748411b9d84c52efa8fef399a44d0225#code) recovers the signer with ECDSA and requires it to hold the vault trustee role.
- [A withdrawal](https://etherscan.io/tx/0x699af4c1225e37fb9f376962401184b15a6c963ca2623877d5acf0c23d50cfbc) from this vault with a trustee signature succeeded.

## Reviewer notes

### Mechanism

Both withdraw functions (MoonpassVault.sol lines 51 and 72) build an EIP-712 hash of the request, recover the signer with OpenZeppelin ECDSA.recover (MoonpassContract.sol line 140) and call _checkRole(VAULT_TRUSTEE_ROLE, signer), which asks the authorizer contract 0x7a7b47fd... hasRole (line 184). Under EIP-8151 a trustee whose account has real code recovers nothing, so recover reverts and no withdrawal passes. At the block the vault is not paused, its authorizer is 0x7a7b47fd..., and 0x4d774f9a... (a plain account, owner and deployer) holds the trustee role and the upgrade role. The trustee role's admin role in the authorizer is AUTH_MASTER_ROLE, and the authorizer's implementation has grantRole. The vault's upgrade (line 226) checks UPGRADER_ROLE for msg.sender, so the trustee account can still upgrade the vault by a direct call after migrating. The vault holds 0.0307 ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a trustee with code: _signerFrom uses ECDSA recover only (line 140).
- Ruled out: a direct withdrawal without a signature: both withdraw functions require a recovered trustee; the vault's owner has no withdraw function.
- Ruled out: a pause closing the path: paused() is false at the block.
- Ruled out: a fixed gas amount or a failure under EIP-8151 alone: the recovery uses the ecrecover call of the ECDSA library with all gas; no replay is listed.
- Who can replace the trustee: the 2-of-3 Safe 0xf6a5689f holds AUTH_MASTER_ROLE. The grant was made on the authorizer's parent 0x40ac6207, in transaction 0x74be8a6032a2df9261ed12716a329e6313c0a55656f3d4e9ff692300b2fb737b, so the logs of the authorizer itself don't show it.
- Not established: whether other accounts hold the trustee role. The authorizer can't list them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: the question who can grant the trustee role is answered: a live Safe, through the authorizer's parent (#6181).
