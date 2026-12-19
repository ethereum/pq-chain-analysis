---
id: alephvault-9477df93-rotate-signer-before-migrating
format: 2
title: Deposits and settlements stop if the vault's auth signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the auth signer's account takes real code; the factory's multisig can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9477df934574d47f240e18cd232e013118666690'
  name: AlephVault
  code: verified
  code_url: https://etherscan.io/address/0x4e633aee3e1ca8f8f6b3442c4cae45938ab6cb4f#code
  proxy_of: '0x4e633aee3e1ca8f8f6b3442c4cae45938ab6cb4f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1e8d0483a7e48948abb96d1874b6985547bcd28a'
value:
  usd: 13522
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the auth signer with the factory's setAuthSigner before the account holding its key moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x1156e75455197c7054ed6ec9136197b51a00d98e'
  file: src/libraries/AuthLibrary.sol
  line: 149
  has: address _signer = _hash.toEthSignedMessageHash().recover(_authSignature.authSignature);
  says: the auth signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1156e75455197c7054ed6ec9136197b51a00d98e'
  file: src/libraries/AuthLibrary.sol
  lines:
  - 150
  - 152
  has: revert InvalidAuthSignature();
  says: the call reverts unless the recovered address is the auth signer
  for:
  - evidence-1
  - justification
  - what
- id: deposit-check
  source: '0x1156e75455197c7054ed6ec9136197b51a00d98e'
  file: src/modules/AlephVaultDeposit.sol
  lines:
  - 261
  - 265
  has: _requestDepositParams.classId, _sd.authSigner, _requestDepositParams.authSignature
  says: deposit validation checks the auth signature against the stored auth signer while deposit auth is enabled
  for:
  - evidence-1
  - what
- id: request-path
  source: '0x1156e75455197c7054ed6ec9136197b51a00d98e'
  file: src/modules/AlephVaultDeposit.sol
  lines:
  - 301
  - 306
  has: _validateDeposit(_sd, _shareClass, _requestDepositParams);
  says: requestDeposit's internal path runs the deposit validation
  for:
  - what
- id: sync-path
  source: '0x1156e75455197c7054ed6ec9136197b51a00d98e'
  file: src/modules/AlephVaultDeposit.sol
  line: 364
  has: _validateDeposit(_sd, _shareClass, _requestDepositParams);
  says: syncDeposit's internal path runs the same deposit validation
  for:
  - what
- id: settle-deposit
  source: '0x1c9327f8698860e4b57e1c4ffa43b292bc6a930b'
  file: src/modules/AlephVaultSettlement.sol
  lines:
  - 108
  - 117
  has: _sd.authSigner,
  says: deposit settlement checks the auth signature against the stored auth signer while settlement auth is enabled
  for:
  - evidence-1
  - what
- id: settle-redeem
  source: '0x1c9327f8698860e4b57e1c4ffa43b292bc6a930b'
  file: src/modules/AlephVaultSettlement.sol
  lines:
  - 261
  - 270
  has: AuthLibrary.SETTLE_REDEEM,
  says: redeem settlement checks the auth signature against the stored auth signer while settlement auth is enabled
  for:
  - evidence-1
  - what
- id: mod-deposit
  storage: '0x9477df934574d47f240e18cd232e013118666690'
  slot: '0x3637386784c633d4d3586585d6c727e24c40f25b65288b8375a668156a19969e'
  is: '0x0000000000000000000000001156e75455197c7054ed6ec9136197b51a00d98e'
  says: the vault's deposit module is 0x1156e754
  for:
  - evidence-1
- id: mod-settle
  storage: '0x9477df934574d47f240e18cd232e013118666690'
  slot: '0xc205c8184a3292aabb0728f46063dad4c71ef57f0e3ab442eddf93f22d887abe'
  is: '0x0000000000000000000000001c9327f8698860e4b57e1c4ffa43b292bc6a930b'
  says: the vault's settlement module is 0x1c9327f8
  for:
  - evidence-1
- id: mod-migrate
  storage: '0x9477df934574d47f240e18cd232e013118666690'
  slot: '0x9aa2a092c8618ef8d1bd299787bf6fc4dc8c8f20aa29f2aa834c16097b230a3b'
  is: '0x0000000000000000000000002d93e7baf7237744e50af9bf0bc53ddbe453531e'
  says: the vault's migration module is 0x2d93e7ba
  for:
  - evidence-2
- id: signer
  call: '0x9477df934574d47f240e18cd232e013118666690'
  fn: authSigner()(address)
  is: '0x3f4055ea9036bbbdcf15f4446b5173bea398866e'
  says: the vault's auth signer is 0x3f4055ea9036bbbdcf15f4446b5173bea398866e
  for:
  - action
  - what
- id: signer-code
  code: '0x3f4055ea9036bbbdcf15f4446b5173bea398866e'
  is: empty
  says: the auth signer's account has no code at the block
  for:
  - justification
- id: signer-nonce
  nonce: '0x3f4055ea9036bbbdcf15f4446b5173bea398866e'
  is: 0
  says: the auth signer's account has sent no transaction
  for:
  - notes
- id: dep-enabled
  call: '0x9477df934574d47f240e18cd232e013118666690'
  fn: isDepositAuthEnabled()(bool)
  is: true
  says: deposit auth is enabled at the block
  for:
  - what
- id: set-enabled
  call: '0x9477df934574d47f240e18cd232e013118666690'
  fn: isSettlementAuthEnabled()(bool)
  is: true
  says: settlement auth is enabled at the block
  for:
  - what
- id: factory-setter
  source: '0xd7d4cefdc1f50afb3460901abcdd25e12be4219d'
  file: src/factory/AlephVaultFactory.sol
  lines:
  - 152
  - 164
  has: IMigrationManager(_vault).migrateAuthSigner(_authSigner);
  says: setAuthSigner, restricted to the operations multisig role, writes the new signer to every listed vault
  for:
  - action
  - evidence-2
  - justification
  - what
- id: listed
  call: '0x7a9aa939261fb51ddc9491c929224417a8459229'
  fn: isValidVault(address)(bool)
  args:
  - '0x9477df934574d47f240e18cd232e013118666690'
  is: true
  says: the factory lists this vault
  for:
  - action
  - evidence-2
- id: ops-role
  call: '0x7a9aa939261fb51ddc9491c929224417a8459229'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8a8b5c700000000000000000000000000000000000000000000000000000000'
  - '0x1e8d0483a7e48948abb96d1874b6985547bcd28a'
  is: true
  says: the operations multisig holds the factory role that may call setAuthSigner
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0x1e8d0483a7e48948abb96d1874b6985547bcd28a'
  fn: getThreshold()(uint256)
  is: 2
  says: the operations multisig needs two signatures
  for:
  - evidence-2
- id: sim-rotate
  call: '0x7a9aa939261fb51ddc9491c929224417a8459229'
  data: '0x0532bca10000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1e8d0483a7e48948abb96d1874b6985547bcd28a'
  is: 0x
  says: setAuthSigner called by the operations multisig succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: factory-role
  call: '0x9477df934574d47f240e18cd232e013118666690'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x8d43416800000000000000000000000000000000000000000000000000000000'
  - '0x7a9aa939261fb51ddc9491c929224417a8459229'
  is: true
  says: the factory holds the vault's VAULT_FACTORY role, which may call migrateAuthSigner
  for:
  - evidence-2
- id: migrate
  source: '0x2d93e7baf7237744e50af9bf0bc53ddbe453531e'
  file: src/modules/MigrationManager.sol
  lines:
  - 101
  - 108
  has: _sd.authSigner = _newAuthSigner;
  says: migrateAuthSigner writes the new auth signer into the vault's storage
  for:
  - evidence-2
- id: toggles
  source: '0x4e633aee3e1ca8f8f6b3442c4cae45938ab6cb4f'
  file: src/AlephVault.sol
  lines:
  - 502
  - 519
  has: _getStorage().isSettlementAuthEnabled = _isSettlementAuthEnabled;
  says: the manager role can switch deposit and settlement auth on or off
  for:
  - what
- id: manager-role
  call: '0x9477df934574d47f240e18cd232e013118666690'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xaf290d8600000000000000000000000000000000000000000000000000000000'
  - '0xa6def809c4ad9fee782a9d072046a4e67710fd69'
  is: true
  says: 0xa6def809 holds the vault's MANAGER role
  for:
  - what
- id: sim-dep-off
  call: '0x9477df934574d47f240e18cd232e013118666690'
  data: '0x78aa48c10000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa6def809c4ad9fee782a9d072046a4e67710fd69'
  is: 0x
  says: the manager turning deposit auth off succeeds at the block
  for:
  - what
- id: sim-set-off
  call: '0x9477df934574d47f240e18cd232e013118666690'
  data: '0x1b8411180000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa6def809c4ad9fee782a9d072046a4e67710fd69'
  is: 0x
  says: the manager turning settlement auth off succeeds at the block
  for:
  - what
- id: user-transfer
  source: '0x1156e75455197c7054ed6ec9136197b51a00d98e'
  file: src/modules/AlephVaultDeposit.sol
  line: 276
  has: _underlyingToken.safeTransferFrom(msg.sender, address(this), _amount);
  says: deposits are the depositors' own tokens, pulled from them
  for:
  - whose
- id: reth
  call: '0xae78736cd615f374d3085123a210448e74fc6393'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9477df934574d47f240e18cd232e013118666690'
  is: 6373848861829669309
  says: the vault holds 6.37 rETH at the block
  for:
  - whose
- id: reth-name
  call: '0xae78736cd615f374d3085123a210448e74fc6393'
  fn: symbol()(string)
  is: rETH
  says: the vault's underlying token's symbol is rETH
  for:
  - notes
- id: vault-name
  call: '0x9477df934574d47f240e18cd232e013118666690'
  fn: name()(string)
  is: rETH Prime
  says: the vault's name is rETH Prime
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
- who: r-9477df93, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: Aleph rETH Prime vault (beacon proxy from factory 0x7a9aa939). Deposits and settlements,
    in delegate-called modules, need an ECDSA signature from the stored auth signer (no code); no ERC-1271. Nothing
    breaks unless that key holder moves to code: PQ-17 INFORMATIONAL, impact liveness. The operations multisig can
    replace the signer with setAuthSigner and the manager can switch the checks off. Copies osETH Prime 0x6cbcc646…
    and stETH Prime 0xf857caa9… listed on the task. Refuter agrees; no corrections.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; INFORMATIONAL fits a migration notice and the action names a live path."
  claims: "48202819d6b0cb5adab6c487fe453ca92f6d3bd75809d4ff24a02b128d2d8dba"
related: []
---

## What happens

This vault accepts deposits and settles deposits and redemptions only with an ECDSA signature from its stored auth signer. If that account moves to real code, they stop until the factory sets a new signer or the manager turns the checks off; an EIP-7702 delegation keeps working.

## Evidence

- The [deposit](https://etherscan.io/address/0x1156e75455197c7054ed6ec9136197b51a00d98e#code) and [settlement](https://etherscan.io/address/0x1c9327f8698860e4b57e1c4ffa43b292bc6a930b#code) code revert unless the signature recovers to the auth signer.
- [setAuthSigner](https://etherscan.io/address/0xd7d4cefdc1f50afb3460901abcdd25e12be4219d#code) lets the factory's multisig, with a threshold of 2, replace the signer in this vault.

## Reviewer notes

### Mechanism

The beacon proxy runs AlephVault (0x4e633aee), which delegate-calls modules named in its storage (moduleImplementations): deposit 0x1156e754, settlement 0x1c9327f8, migration 0x2d93e7ba. requestDeposit and syncDeposit both call _validateDeposit (AlephVaultDeposit.sol lines 306, 364), which, while isDepositAuthEnabled, calls AuthLibrary.verifyDepositRequestAuthSignature with _sd.authSigner (lines 261-265). _settleDeposit and _settleRedeem (AlephVaultSettlement.sol lines 108-117, 261-270) do the same with verifySettlementAuthSignature while isSettlementAuthEnabled. _verifyAuthSignature (AuthLibrary.sol lines 149-152) recovers with OpenZeppelin ECDSA.recover (ecrecover) and reverts InvalidAuthSignature on mismatch. At block 26,438,999 both flags are true and authSigner is 0x3f4055ea...866e, an account with no code and nonce 0. The factory 0x7a9aa939 lists this vault (isValidVault true) and holds VAULT_FACTORY on it; its setAuthSigner (AlephVaultFactory.sol lines 152-164), restricted to OPERATIONS_MULTISIG, calls migrateAuthSigner on every listed vault, which writes the new signer (MigrationManager.sol lines 101-108). The multisig 0x1e8d0483 holds that role, threshold 2, and a simulated setAuthSigner from it succeeds. The manager 0xa6def809 (an account with nonce 31) holds MANAGER and can turn either check off (AlephVault.sol lines 502-519); simulated calls succeed. Requesting and withdrawing redemptions needs no signature, but redemptions are paid only after a settlement.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: _verifyAuthSignature only compares the ECDSA-recovered address (AuthLibrary.sol lines 149-150); no ERC-1271 or code-size branch.
- Ruled out: key-state: authSigner is set and the account has no code at the block (nonce 0), so the key is presumed live and is the one the modules read (_sd.authSigner).
- Ruled out: unused-implementation: this is the beacon proxy itself, initialized: name() returns 'rETH Prime', totalAssets() 1,062.63 rETH, and it holds 6.37 rETH.
- Ruled out: children: the checks run in module contracts, but by delegate-call on this vault's storage and signer; the factory's own deploy check is a separate card (alephvaultfactory-7a9aa939).
- Ruled out: breaks-by-itself: ECDSA.recover calls ecrecover with all gas forwarded; no fixed gas amount. The dossier lists no transactions or replays for this address.
- Ruled out: rechecked-later: a deposit approval is used by its holder in the transaction that checks it and expires at expiryBlock; a settlement signature is checked when the oracle submits it. No party holds a signature it already acted on.
- Ruled out: copies: osETH Prime 0x6cbcc646... and stETH Prime 0xf857caa9... run the same beacon; they are their own rows and are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
