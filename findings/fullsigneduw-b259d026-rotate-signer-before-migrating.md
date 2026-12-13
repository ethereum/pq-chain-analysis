---
id: fullsigneduw-b259d026-rotate-signer-before-migrating
format: 2
title: Ensuro policy quotes stop if a pricing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a pricing key's account takes real code; the admin can grant its role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb259d0267cdf1852714f6a3037551fd577170cf0'
  name: FullSignedUW
  project: ensuro
  label: 'deployed by Ensuro: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xb259d0267cdf1852714f6a3037551fd577170cf0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1080
impact: liveness
action: Grant the pricing role to a new key in the access manager before moving a pricing signer's account to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb259d0267cdf1852714f6a3037551fd577170cf0'
  file: contracts/underwriters/FullSignedUW.sol
  lines:
  - 68
  - 69
  has: address signer = ECDSA.recover(inputHash, inputData[inputSize:inputLength]);
  says: the quote's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: perm
  source: '0xb259d0267cdf1852714f6a3037551fd577170cf0'
  file: contracts/underwriters/FullSignedUW.sol
  lines:
  - 72
  - 73
  has: (bool immediate, ) = AccessManagedProxy(payable(rm)).ACCESS_MANAGER().canCall(signer, rm, requiredRole);
    require(immediate, UnauthorizedSigner(signer, requiredRole));
  says: the recovered signer must be allowed by the risk module's access manager, or the call reverts
  for:
  - action
  - evidence-1
  - what
- id: zero
  source: '0xb259d0267cdf1852714f6a3037551fd577170cf0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0));
  says: an empty recovery is turned into an InvalidSignature error, which recover reverts on
  for:
  - justification
  - what
- id: grant
  source: '0xb259d0267cdf1852714f6a3037551fd577170cf0'
  file: '@openzeppelin/contracts/access/manager/IAccessManager.sol'
  lines:
  - 219
  - 224
  has: the caller must be an admin for the role (see {getRoleAdmin})
  says: a role's admin adds an account to the role with grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0xb259d0267cdf1852714f6a3037551fd577170cf0'
  file: contracts/underwriters/FullSignedUW.sol
  line: 14
  has: '@author Ensuro'
  says: the verified source names Ensuro as its author
  for:
  - project
  - what
- id: uw1
  call: '0x95ec92ee7539d2fe38f68d593f1451fa88452891'
  fn: underwriter()(address)
  is: '0xb259d0267cdf1852714f6a3037551fd577170cf0'
  says: risk module 0x95ec92ee uses this contract as its underwriter
  for:
  - what
- id: uw2
  call: '0xd51002dc3617e9e5c91d414a9f630b4165c4f9bb'
  fn: underwriter()(address)
  is: '0xb259d0267cdf1852714f6a3037551fd577170cf0'
  says: risk module 0xd51002dc uses this contract as its underwriter
  for:
  - what
- id: am1
  call: '0x95ec92ee7539d2fe38f68d593f1451fa88452891'
  fn: ACCESS_MANAGER()(address)
  is: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  says: risk module 0x95ec92ee's access manager is 0x367a03ac
  for:
  - notes
- id: am2
  call: '0xd51002dc3617e9e5c91d414a9f630b4165c4f9bb'
  fn: ACCESS_MANAGER()(address)
  is: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  says: risk module 0xd51002dc's access manager is 0x367a03ac
  for:
  - notes
- id: can1
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0x269b8ab2d764fe44edbcc593e1253d87bc7c3a10'
  - '0x95ec92ee7539d2fe38f68d593f1451fa88452891'
  - '0x4568705d'
  is:
  - true
  - 0
  says: signer 0x269b8ab2 may price new policies for risk module 0x95ec92ee
  for:
  - what
- id: can2
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0xf7233dd351ee9d7963e1adbcf56192b99d4c4f0d'
  - '0xd51002dc3617e9e5c91d414a9f630b4165c4f9bb'
  - '0x4568705d'
  is:
  - true
  - 0
  says: signer 0xf7233dd3 may price new policies for risk module 0xd51002dc
  for:
  - what
- id: role1
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x95ec92ee7539d2fe38f68d593f1451fa88452891'
  - '0x4568705d'
  is: 9459744076479805899
  says: the pricing selector of risk module 0x95ec92ee maps to role 9459744076479805899
  for:
  - notes
- id: role2
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0xd51002dc3617e9e5c91d414a9f630b4165c4f9bb'
  - '0x4568705d'
  is: 9473465223561830637
  says: the pricing selector of risk module 0xd51002dc maps to role 9473465223561830637
  for:
  - notes
- id: admin1
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: getRoleAdmin(uint64)(uint64)
  args:
  - 9459744076479805899
  is: 0
  says: the first pricing role is administered by ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin2
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: getRoleAdmin(uint64)(uint64)
  args:
  - 9473465223561830637
  is: 0
  says: the second pricing role is administered by ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: delay1
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: getRoleGrantDelay(uint64)(uint32)
  args:
  - 9459744076479805899
  is: 0
  says: a grant of the first pricing role takes effect at once
  for:
  - evidence-2
- id: delay2
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: getRoleGrantDelay(uint64)(uint32)
  args:
  - 9473465223561830637
  is: 0
  says: a grant of the second pricing role takes effect at once
  for:
  - evidence-2
- id: has1
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - 9459744076479805899
  - '0x269b8ab2d764fe44edbcc593e1253d87bc7c3a10'
  is:
  - true
  - 0
  says: signer 0x269b8ab2 holds the first pricing role
  for:
  - notes
- id: has2
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - 9473465223561830637
  - '0xf7233dd351ee9d7963e1adbcf56192b99d4c4f0d'
  is:
  - true
  - 0
  says: signer 0xf7233dd3 holds the second pricing role
  for:
  - notes
- id: code1
  code: '0x269b8ab2d764fe44edbcc593e1253d87bc7c3a10'
  is: empty
  says: signer 0x269b8ab2 has no code at the block
  for:
  - notes
- id: code2
  code: '0xf7233dd351ee9d7963e1adbcf56192b99d4c4f0d'
  is: empty
  says: signer 0xf7233dd3 has no code at the block
  for:
  - notes
- id: third1
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0x27acc21082db93b54015281585b8813881f8dc14'
  - '0x95ec92ee7539d2fe38f68d593f1451fa88452891'
  - '0x4568705d'
  is:
  - false
  - 0
  says: address 0x27acc210 may not price for risk module 0x95ec92ee
  for:
  - notes
- id: third2
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0x27acc21082db93b54015281585b8813881f8dc14'
  - '0xd51002dc3617e9e5c91d414a9f630b4165c4f9bb'
  - '0x4568705d'
  is:
  - false
  - 0
  says: address 0x27acc210 may not price for risk module 0xd51002dc
  for:
  - notes
- id: rep1
  replay: '0xb89f3ed9206eddf09aa09ea127c82ba77dbb788945ae97317dce0b95587231b0'
  run: eip8151
  ok: true
  says: a real transaction through this contract still succeeds under EIP-8151 alone
  for:
  - notes
- id: rep2
  replay: '0x24ab86e87b42346f9853e92de763e20db83cbaadad69cd6d25857e1e30c0a325'
  run: eip8151
  ok: true
  says: a second real transaction through this contract still succeeds under EIP-8151 alone
  for:
  - notes
- id: admin-safe
  call: '0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - 0
  - '0xb809c75914c62da604b1f6f1c4300bac91797aa1'
  is:
  - true
  - 345600
  says: the Safe 0xb809...7aa1 holds the access manager's admin role, with a four-day delay
  for:
  - action
  - evidence-2
- id: admin-threshold
  call: '0xb809c75914c62da604b1f6f1c4300bac91797aa1'
  fn: getThreshold()(uint256)
  is: 3
  says: the admin Safe needs 3 signatures
  for:
  - evidence-2
- id: admin-owners
  call: '0xb809c75914c62da604b1f6f1c4300bac91797aa1'
  fn: getOwners()(address[])
  is:
  - '0x4d68cf31d613070b18e406afd6a42719a62a0785'
  - '0x2557fe0959934f3814c6ee72ab46e6687b81b8ca'
  - '0x312c023dbe836cabb0d647f8d39cc067cd98f157'
  - '0xc52707295a2f9762915ede36a3b7592d42dedd0f'
  says: the admin Safe has four owners
  for:
  - notes
- id: admin-live
  call: '0xb809c75914c62da604b1f6f1c4300bac91797aa1'
  fn: nonce()(uint256)
  is: 45
  says: the admin Safe has executed 45 transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b259d026, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-58, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ensuro FullSignedUW: quotes count only if their ECDSA signer holds a pricing role in the access
    manager; the admin can grant it to a new key. PQ-17 INFORMATIONAL. Corrections by the reader: answered the author''s
    question with checks (admin role held by the Safe 0xb809, 3 of 4, 45 transactions, four-day delay; earlier holders
    revoked per XATU logs), and after the refuter noted the delay, evidence 2 now says the Safe''s calls wait four
    days.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source recovers quote signers with OZ ECDSA and asks the access manager for the pricing role; the admin role is held by a live 3-of-4 Safe with a four-day delay, stated. PQ-17 INFORMATIONAL fits. Traces refused by the gateway; replays cover them."
  claims: "232fc10443de3f6c8e946fdca7a1bfcb8c97238282b245f92dbc785cde346fc1"
related: []
---

## What happens

This contract checks ECDSA-signed policy quotes for two Ensuro risk modules. Each quote counts only if its signer holds the pricing role in the module's access manager. If that signer's account takes real code, its quotes revert until another key gets the role; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xb259d0267cdf1852714f6a3037551fd577170cf0#code) recovers each quote's signer with ECDSA and asks the risk module's access manager if it may price.
- The [access manager](https://etherscan.io/address/0x367a03acd2f4df96871b891c0bad32b9f2f3a9d4) lets its admin, a 3-of-4 Safe, grant both pricing roles; the Safe's calls wait four days.

## Reviewer notes

### Mechanism

priceNewPolicy, pricePolicyReplacement and pricePolicyCancellation (FullSignedUW.sol lines 77-157) each call _checkSignature (lines 62-74): it recovers the signer of the payload with OpenZeppelin ECDSA.recover, which reverts when ecrecover returns the zero address (ECDSA.sol lines 190-192, 276-277), then requires ACCESS_MANAGER().canCall(signer, rm, FULL_PRICE_*) of the calling risk module to be immediate. Risk modules 0x95ec92ee... and 0xd51002dc... both return this address from underwriter() and share access manager 0x367a03ac.... Their FULL_PRICE_* selectors map to roles 9459744076479805899 and 9473465223561830637; signer 0x269b8ab2... holds the first, 0xf7233dd3... the second, both with empty code at the block. Both roles have admin role 0 (ADMIN_ROLE) and grant delay 0, so an ADMIN_ROLE holder can grant a role to a new key with grantRole. Under EIP-8151 a signer whose account has real code recovers nothing, the call reverts and the module cannot price, replace or cancel policies with that key. The access manager's admin role (role 0) is held by the Safe 0xb809...7aa1 (3 of 4 owners, 45 transactions) with a four-day execution delay; earlier holders 0x119f... and 0x3385... were revoked (RoleRevoked logs, read by the reader in XATU). Answered by the reader after the author left it as a question.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: _checkSignature has none (lines 62-74).
- Ruled out: breaks with nobody migrating: two real transactions replayed under EIP-8151 alone still succeed (0xb89f3ed9..., 0x24ab86e8...); the signer-with-code run of 0x24ab86e8... is not cited because the bundle carries other signed steps.
- Ruled out: an unused implementation: the address is not a proxy implementation; both risk modules name it as their underwriter at the block.
- Ruled out: a third recovered address 0x27acc210... holds neither pricing role (canCall false on both modules); it was not read further.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
