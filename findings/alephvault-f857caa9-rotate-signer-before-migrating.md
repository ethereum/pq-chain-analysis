---
id: alephvault-f857caa9-rotate-signer-before-migrating
format: 2
title: Deposits and settlements stop if the vault's auth signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the auth signer's account takes real code; the factory's multisig can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  name: AlephVault
  code: verified
  code_url: https://etherscan.io/address/0x4e633aee3e1ca8f8f6b3442c4cae45938ab6cb4f#code
  proxy_of: '0x4e633aee3e1ca8f8f6b3442c4cae45938ab6cb4f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1e8d0483a7e48948abb96d1874b6985547bcd28a'
value:
  usd: 19663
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
  storage: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  slot: '0x3637386784c633d4d3586585d6c727e24c40f25b65288b8375a668156a19969e'
  is: '0x0000000000000000000000001156e75455197c7054ed6ec9136197b51a00d98e'
  says: the vault's deposit module is 0x1156e754
  for:
  - evidence-1
- id: mod-settle
  storage: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  slot: '0xc205c8184a3292aabb0728f46063dad4c71ef57f0e3ab442eddf93f22d887abe'
  is: '0x0000000000000000000000001c9327f8698860e4b57e1c4ffa43b292bc6a930b'
  says: the vault's settlement module is 0x1c9327f8
  for:
  - evidence-1
- id: mod-migrate
  storage: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  slot: '0x9aa2a092c8618ef8d1bd299787bf6fc4dc8c8f20aa29f2aa834c16097b230a3b'
  is: '0x0000000000000000000000002d93e7baf7237744e50af9bf0bc53ddbe453531e'
  says: the vault's migration module is 0x2d93e7ba
  for:
  - evidence-2
- id: signer
  call: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  fn: authSigner()(address)
  is: '0x3f4055ea9036bbbdcf15f4446b5173bea398866e'
  says: the vault's auth signer is 0x3f4055ea9036bbbdcf15f4446b5173bea398866e
  for:
  - action
  - what
- id: signer-slot
  storage: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  slot: '0x3d1e5f51efa8cabd4cf445e0982847423b1c423c67383c2c836bd5705388c8b1'
  is: '0x0000000000000000000000003f4055ea9036bbbdcf15f4446b5173bea398866e'
  says: the storage field the modules read as authSigner holds 0x3f4055ea
  for:
  - notes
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
  call: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  fn: isDepositAuthEnabled()(bool)
  is: true
  says: deposit auth is enabled at the block
  for:
  - what
- id: set-enabled
  call: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  fn: isSettlementAuthEnabled()(bool)
  is: true
  says: settlement auth is enabled at the block
  for:
  - what
- id: p-dep
  call: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  fn: isFlowPaused(bytes4)(bool)
  args:
  - '0xa2b3ff6a'
  is: false
  says: the deposit request flow is not paused
  for:
  - what
- id: p-sdep
  call: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  fn: isFlowPaused(bytes4)(bool)
  args:
  - '0xa95e007c'
  is: false
  says: the settle deposit flow is not paused
  for:
  - what
- id: p-sred
  call: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  fn: isFlowPaused(bytes4)(bool)
  args:
  - '0xab76b85c'
  is: false
  says: the settle redeem flow is not paused
  for:
  - what
- id: oracle-role
  call: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x352d05fe00000000000000000000000000000000000000000000000000000000'
  - '0xbbc8d524f505e14c6b31294d11e85bd311259ac4'
  is: true
  says: 0xbbc8d524 holds the vault's ORACLE role, which may settle
  for:
  - notes
- id: oracle-nonce
  nonce: '0xbbc8d524f505e14c6b31294d11e85bd311259ac4'
  is: 61
  says: the oracle account has sent 61 transactions
  for:
  - notes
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
  - '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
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
  call: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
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
  call: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xaf290d8600000000000000000000000000000000000000000000000000000000'
  - '0xa6def809c4ad9fee782a9d072046a4e67710fd69'
  is: true
  says: 0xa6def809 holds the vault's MANAGER role
  for:
  - what
- id: sim-dep-off
  call: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  data: '0x78aa48c10000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa6def809c4ad9fee782a9d072046a4e67710fd69'
  is: 0x
  says: the manager turning deposit auth off succeeds at the block
  for:
  - what
- id: sim-set-off
  call: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  data: '0x1b8411180000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa6def809c4ad9fee782a9d072046a4e67710fd69'
  is: 0x
  says: the manager turning settlement auth off succeeds at the block
  for:
  - what
- id: nonmgr-off
  call: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  data: '0x78aa48c10000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xe2517d3f0000000000000000000000000000000000000000000000000000000000000001af290d8600000000000000000000000000000000000000000000000000000000'
  says: the same call from an account without the MANAGER role reverts with the missing-role error
  for:
  - notes
- id: vault-name
  call: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  fn: name()(string)
  is: stETH Prime
  says: the vault's name is stETH Prime
  for:
  - notes
- id: underlying
  call: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  fn: underlyingToken()(address)
  is: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  says: the vault's underlying token is stETH
  for:
  - notes
- id: steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  is: 10949044882505518284
  says: the vault holds 10.95 stETH at the block
  for:
  - notes
- id: total-assets
  call: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  fn: totalAssets()(uint256)
  is: 193728004123052188439
  says: the vault accounts for 193.73 stETH of assets
  for:
  - notes
- id: pending-dep
  storage: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  slot: '0x3d1e5f51efa8cabd4cf445e0982847423b1c423c67383c2c836bd5705388c8b5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: totalAmountToDeposit is zero at the block
  for:
  - notes
- id: pending-wd
  storage: '0xf857caa91ea4007ec26aee2d039e870eb0fa91bf'
  slot: '0x3d1e5f51efa8cabd4cf445e0982847423b1c423c67383c2c836bd5705388c8b6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: totalAmountToWithdraw is zero at the block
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
- who: r-f857caa9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Aleph stETH Prime vault (added from settlement module 0x1c9327f8): deposits and settlements need
    an ECDSA signature of its auth signer 0x3f4055ea (no code, nonce 0), no ERC-1271; the factory multisig can replace
    it with setAuthSigner and the manager can turn the checks off (simulated calls succeed). Path live. Migration
    notice, PQ-17, INFORMATIONAL; a candidate because whose money its 10.95 stETH is stays open. Refuter agreed;
    no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AuthLibrary 149-152 compares ECDSA.recover with _sd.authSigner; both auth flags true and flows unpaused at the block; setAuthSigner and manager toggles simulate ok"
  claims: "2340660c1d629ea9cd7fa85dc1ef65dc42f8be119e050b8316a58b112bab7963"
related: []
---

## What happens

This vault needs an ECDSA signature from its stored auth signer to accept deposits and to settle deposits and redemptions; both checks are on. If that account moves to real code, they stop until the factory sets a new signer or the manager turns the checks off; an EIP-7702 delegation keeps working.

## Evidence

- The [deposit](https://etherscan.io/address/0x1156e75455197c7054ed6ec9136197b51a00d98e#code) and [settlement](https://etherscan.io/address/0x1c9327f8698860e4b57e1c4ffa43b292bc6a930b#code) code revert unless the signature recovers to the auth signer.
- [setAuthSigner](https://etherscan.io/address/0xd7d4cefdc1f50afb3460901abcdd25e12be4219d#code) lets the factory's multisig, with a threshold of 2, replace the signer in this vault.

## Reviewer notes

### Mechanism

The beacon proxy (name stETH Prime, underlying stETH) runs AlephVault 0x4e633aee, which delegate-calls modules named in its storage: deposit 0x1156e754, settlement 0x1c9327f8, migration 0x2d93e7ba. requestDeposit and syncDeposit call _validateDeposit, which while isDepositAuthEnabled checks the auth signature against _sd.authSigner; settleDeposit and settleRedeem (ORACLE only) do the same while isSettlementAuthEnabled. AuthLibrary recovers with ECDSA.recover and reverts InvalidAuthSignature on mismatch. At block 26,438,999 both flags are true, the deposit and settlement flows are unpaused, the oracle role is held by an account with nonce 61, and authSigner is 0x3f4055ea, no code, nonce 0. The factory 0x7a9aa939 lists this vault and holds VAULT_FACTORY on it; setAuthSigner (OPERATIONS_MULTISIG, held by Safe 0x1e8d0483, threshold 2) calls migrateAuthSigner on every listed vault; a simulated call succeeds. The manager 0xa6def809 can turn either check off; simulated calls succeed, and the same call from another address reverts. The signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the auth check compares only the ECDSA-recovered address (AuthLibrary lines 149-152); no ERC-1271 or code-size branch.
- Ruled out: key-state: authSigner is set (getter and storage slot agree) and its account has no code and nonce 0, so it is presumed live.
- Ruled out: unused-implementation: this is the initialized beacon proxy itself, name stETH Prime, totalAssets 193.73 stETH, current batch 305.
- Ruled out: path-closed: deposit, settle-deposit and settle-redeem flows are unpaused and both auth flags are true at the block.
- Ruled out: breaks-by-itself: ECDSA.recover forwards all gas; no fixed gas amount. No transactions or replays are listed for this address.
- Ruled out: rechecked-later: a deposit approval is used in the transaction that checks it; a settlement signature is checked when the oracle submits it.
- Ruled out: copies: rETH Prime 0x9477df93 has its own card; osETH Prime 0x6cbcc646 is its own row and is not described here.

### Questions

- Whose is the 10.95 stETH the vault holds? Pending deposits and pending withdrawals are both zero in storage at the block, so it is not owed to queued users; a funding check (stETH transfers into the vault) is needed before value.whose is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
