---
id: immutablesigner-cff469e5-rotate-signer-before-migrating
format: 2
title: Signed bundles fail if this signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code, and the signer admin can install
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  name: ImmutableSigner
  project: immutable
  code: verified
  code_url: https://etherscan.io/address/0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 233
impact: liveness
action: Call updateSigner(newKey) from the signer admin 0x3af5…1c49 before the current signer's account takes real
  code.
evidence_level: source
checks:
- id: signer
  call: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  fn: primarySigner()(address)
  is: '0x71639470d21d69456d6e98e7cc877aba671ab7fa'
  says: the key the wallet compares every recovery with, stored in its slot 1
  for:
  - what
- id: signercode
  code: '0x71639470d21d69456d6e98e7cc877aba671ab7fa'
  is: empty
  says: the stored signer is an account without code, a plain key
  for:
  - justification
- id: signernonce
  nonce: '0x71639470d21d69456d6e98e7cc877aba671ab7fa'
  is: 0
  says: the stored signer has never sent a transaction
  for:
  - notes
- id: rollover
  call: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  fn: rolloverSigner()(address,uint256)
  is:
  - '0x0000000000000000000000000000000000000000'
  - 0
  says: the rollover slot is empty, so the previous-key window is closed at the block
  for:
  - evidence-1
- id: recover
  source: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  file: contracts/utils/SignatureValidator.sol
  line: 76
  has: signer = ecrecover(_hash, v, r, s);
  says: the signature is recovered with ecrecover, a pre-quantum scheme
  for:
  - evidence-1
  - what
- id: zero
  source: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  file: contracts/utils/SignatureValidator.sol
  lines:
  - 97
  - 100
  has: signer != address(0x0)
  says: a recovery that returns nothing reverts on the zero-address guard
  for:
  - what
- id: compare
  source: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  file: contracts/signer/ImmutableSigner.sol
  lines:
  - 101
  - 113
  has: if (recoverSigner(_hash, _signature) == primarySigner)
  says: the magic value is returned only when the recovered address is the stored primary signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  file: contracts/signer/ImmutableSigner.sol
  line: 62
  has: function updateSigner(address _newSigner) public onlyRole(SIGNER_ADMIN_ROLE)
  says: updateSigner replaces the stored signer and is open to the signer admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rolloversetter
  source: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  file: contracts/signer/ImmutableSigner.sol
  lines:
  - 79
  - 82
  has: function updateSignerWithRolloverPeriod(
  says: the signer admin can also keep the previous key for a rollover period
  for:
  - notes
- id: grant
  source: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  file: contracts/signer/ImmutableSigner.sol
  line: 54
  has: function grantSignerRole(address _signerAdmin) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the default admin grants the signer admin role
  for:
  - notes
- id: roleadmin
  call: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x6f82f19233637990cc5fee2a338f11530b99de438ca6f1e3226d1410814c055e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers SIGNER_ADMIN_ROLE
  for:
  - notes
- id: signeradmin
  call: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x6f82f19233637990cc5fee2a338f11530b99de438ca6f1e3226d1410814c055e'
  - '0x3af5de2846ab3195bcd7b8880483e63d21261c49'
  is: true
  says: 0x3af5…1c49 holds SIGNER_ADMIN_ROLE at the block and can call updateSigner
  for:
  - action
  - justification
- id: signeradmineoa
  code: '0x3af5de2846ab3195bcd7b8880483e63d21261c49'
  is: empty
  says: the signer admin is an account without code
  for:
  - notes
- id: defaultadmin
  call: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0e2d55943f4ef07c336c12a85d083c20ff189182'
  is: true
  says: 0x0e2d…9182 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - notes
- id: defaultadmineoa
  code: '0x0e2d55943f4ef07c336c12a85d083c20ff189182'
  is: empty
  says: the default admin is an account without code
  for:
  - notes
- id: granteddefault
  logs: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000e2d55943f4ef07c336c12a85d083c20ff189182'
  from: 21176664
  to: 21176664
  count: 1
  says: the constructor granted DEFAULT_ADMIN_ROLE to 0x0e2d…9182 at deployment
  for:
  - evidence-3
- id: grantedsigner
  logs: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x6f82f19233637990cc5fee2a338f11530b99de438ca6f1e3226d1410814c055e'
  - '0x0000000000000000000000003af5de2846ab3195bcd7b8880483e63d21261c49'
  from: 21176664
  to: 21176664
  count: 1
  says: the constructor granted SIGNER_ADMIN_ROLE to 0x3af5…1c49 at deployment
  for:
  - evidence-3
- id: team
  source: '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  file: contracts/signer/ImmutableSigner.sol
  line: 1
  has: Copyright Immutable Pty Ltd 2023
  says: the verified source of this wallet is Immutable's
  for:
  - project
- id: relayer
  source: '0x9129211efecaf4a1cd76104f5a4082220a783078'
  file: contracts/MultiCallDeploy.sol
  line: 55
  has: function deployAndExecute(address cfa
  says: the relayer's deployAndExecute takes the user's wallet, its calls and its signature
  for:
  - what
- id: relayerpass
  source: '0x9129211efecaf4a1cd76104f5a4082220a783078'
  file: contracts/MultiCallDeploy.sol
  line: 69
  has: IModuleCalls(cfa).execute(_txs, _nonce, _signature);
  says: the relayer passes the calls and the signature to the user's wallet
  for:
  - what
- id: realtx
  tx: '0xea8d49317855f5afc66a977c0d69c5a56c4cf9bd387199c5d36723aef21c0e95'
  to: '0x9129211efecaf4a1cd76104f5a4082220a783078'
  ok: true
  says: the relayer's transaction with this signed bundle succeeded
  for:
  - evidence-2
- id: live
  call: '0x9129211efecaf4a1cd76104f5a4082220a783078'
  data: '0x92b2e91b00000000000000000000000058c20fe41c23e2034ff0a498076ac7dc3457f2c80000000000000000000000008fd900677aabcbb368e0a27566ccd0c7435f19263bfcfd23df6247e1f218a8d91090ae20bc54ba345b35636e1ed5e08e5b8db0820000000000000000000000008fa5088df65855e0daf87fa6591659893b24871d00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000474873cc9bef6aaa15cc98d006bbabd00d97e34c00000000000000000000000000000000000000000000000000000000003d09000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a1000200017f1542be6a7db8dd7b258ea7a04bc7e44e15951f45de340340783deb8db1de5b2fe5f5b52324775dd39b930258e4b9cac55d6123732918abd7d9b6a85c1051ac1b020201cff469e561d9dce5b1185cd2ac1fa961f8fbde610043d60cead37605bed07c5d2524057e7cf58c0c4b5d0ddf1312e071d67ed71c48b9497034b898f887ddbf6aae1d849c69b5ec5cdca7c4c7793332e54b05ea7f76e11b020300000000000000000000000000000000000000000000000000000000000000'
  from: '0xa45a81ea5ae3ad978c176a6e54e41df1cff4df3a'
  at: 26412348
  is: 0x
  says: the same bundle passes at the block before its transaction, with this wallet's signer in place
  for:
  - evidence-2
- id: depends
  call: '0x9129211efecaf4a1cd76104f5a4082220a783078'
  data: '0x92b2e91b00000000000000000000000058c20fe41c23e2034ff0a498076ac7dc3457f2c80000000000000000000000008fd900677aabcbb368e0a27566ccd0c7435f19263bfcfd23df6247e1f218a8d91090ae20bc54ba345b35636e1ed5e08e5b8db0820000000000000000000000008fa5088df65855e0daf87fa6591659893b24871d00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000474873cc9bef6aaa15cc98d006bbabd00d97e34c00000000000000000000000000000000000000000000000000000000003d09000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a1000200017f1542be6a7db8dd7b258ea7a04bc7e44e15951f45de340340783deb8db1de5b2fe5f5b52324775dd39b930258e4b9cac55d6123732918abd7d9b6a85c1051ac1b020201cff469e561d9dce5b1185cd2ac1fa961f8fbde610043d60cead37605bed07c5d2524057e7cf58c0c4b5d0ddf1312e071d67ed71c48b9497034b898f887ddbf6aae1d849c69b5ec5cdca7c4c7793332e54b05ea7f76e11b020300000000000000000000000000000000000000000000000000000000000000'
  from: '0xa45a81ea5ae3ad978c176a6e54e41df1cff4df3a'
  at: 26412348
  override:
    '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: 'ModuleAuth#_signatureValidation: INVALID_SIGNATURE'
  says: the same call fails when this wallet's stored signer is another address, so the bundle needs this wallet's
    answer
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61'
  is: 0
  says: the wallet holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cff469e5r, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL: ImmutableSigner is an ERC-1271 wallet whose only trust is one stored ECDSA
    key, primarySigner 0x71639470d21d69456d6e98e7cc877aba671ab7fa (no code, nonce 0, so presumed live). updateSigner
    replaces it under SIGNER_ADMIN_ROLE, held at the block by 0x3af5...1c49, and DEFAULT_ADMIN_ROLE 0x0e2d...9182
    can grant that role; updateSignerWithRolloverPeriod also sets a rollover signer, but the rollover slot reads
    (0x0, 0) at the block, so no previous key is accepted today. The path is live: a real signature validates through
    isValidSignature (ImmutableSigner.sol 96-116), and the wallet is in use because the router 0x9129211efEcAf4A1cD76104f5A4082220a783078
    consults it for the bundles it executes. The fix is for the signer''s holder: call updateSigner with a new key
    before the signer''s account takes real code, which SIGNER_ADMIN_ROLE can send. The refuter agreed with no objection
    and re-ran the roles, the signer, the rollover and a real signature itself. The project is named from the verified
    source''s copyright line (Immutable Pty Ltd); the role holders are EOAs and are not shown to be that team''s.'
- who: "reader-63"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: primarySigner 0x71639470 is one stored ECDSA key (empty code, nonce 0), isValidSignature recovers with ecrecover and returns the magic value only when the recovered address is that key, the rollover slot is (0x0, 0), updateSigner replaces it under SIGNER_ADMIN_ROLE held by 0x3af5de28 and granted by DEFAULT_ADMIN_ROLE, and the relayer's bundle call reverts when the stored signer is replaced."
  claims: "dfd0ccea4eb0a508bc38daf3fdc2afb75a51c9ddc7888034d9d552071034df6e"
related: []
---

## What happens

This wallet approves bundles of calls that a relayer executes for a user's wallet. It trusts the key stored as its primary signer, which a signer admin can replace. If that key's account takes real code, its signatures stop counting and the relayer's bundles fail until the key is replaced.

## Evidence

- [Verified source](https://etherscan.io/address/0xcff469e561d9dce5b1185cd2ac1fa961f8fbde61#code) recovers each signature with ecrecover and answers the magic value when the recovered address is the stored primary signer; the rollover slot is empty at the block.
- The relayer's [transaction](https://etherscan.io/tx/0xea8d49317855f5afc66a977c0d69c5a56c4cf9bd387199c5d36723aef21c0e95) executes a signed bundle; the same call reverts when this wallet's stored signer is another address.
- Its [creation](https://etherscan.io/tx/0x67c3e68fd043f0c853a4c161c713edc1d54818083957843bb6df23393cdad53e) granted the default admin role to 0x0e2d…9182 and the signer admin role to 0x3af5…1c49, which hold them at the block; the signer admin can replace the key.

## Reviewer notes

### Mechanism

isValidSignature (contracts/signer/ImmutableSigner.sol lines 101-113) recovers the signer with ecrecover (contracts/utils/SignatureValidator.sol lines 76, 80) and returns 0x1626ba7e only when the recovered address is primarySigner; while block.timestamp <= rolloverSigner.validUntil it also accepts the rollover signer, whose slot is (0x0, 0) at the block. updateSigner (line 62) and updateSignerWithRolloverPeriod (lines 79-91) replace it, both onlyRole(SIGNER_ADMIN_ROLE), which DEFAULT_ADMIN_ROLE administers and can grant (grantSignerRole, line 54). The constructor granted the roles to 0x0e2d…9182 and 0x3af5…1c49 (RoleGranted at block 21,176,664). The relayer MultiCallDeploy (0x9129…3078) passes a user wallet's calls and signature to it: the call reverts with ModuleAuth#_signatureValidation: INVALID_SIGNATURE when this wallet's primarySigner is another address, and passes when this wallet's code is a stub returning the magic value. A signer with real code makes ecrecover return zero, and recoverSigner reverts on its zero-address guard (lines 97-100).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: isValidSignature calls recoverSigner directly (lines 101-113); the inherited internal helper with the ERC-1271 branch (SignatureValidator.sol lines 112-145) is never called.
- Ruled out: The key is unset or already a contract: primarySigner is 0x7163…b7fa, an account with no code and nonce 0, and it is the value compared with the recovery.
- Ruled out: Nobody can send the rotation: hasRole(SIGNER_ADMIN_ROLE, 0x3af5…1c49) and hasRole(DEFAULT_ADMIN_ROLE, 0x0e2d…9182) are both true, and both are accounts without code; the default admin can grant itself the signer role and rotate.
- Ruled out: The path is closed: the relayer's real bundle passes at block 26,412,348 and reverts only when this wallet's stored signer is changed; 28 recoveries to 0x7163…b7fa are in the study's two-week window.
- Ruled out: Something breaks by itself: the family replay of 0xea8d…0e95 fails under EIP-8151, but with no account migrated this wallet answers the same (its signer has no code; its ecrecover calls are plain builtin calls given all remaining gas), so that is the relayer sender's tight gas limit, which has its own row; the published replay record does not list this transaction, so no replay check is cited.
- Ruled out: Signature-rechecked rather than a notice: the relayer checks the signature in the same call that executes the bundle.
- Ruled out: Value: this address holds no ETH at the block; the bundle moves a token transfer from the user's wallet, not funds of this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
