---
id: smartwalletvault-d8acb677-signed-shortcut-lost
format: 2
title: Whitelist admins lose signed shortcuts once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist admins lose only the relayed signed add functions once their accounts take real code; direct
  calls stay open.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660'
  name: SmartWalletVault
  project: ember-fund
  code: verified
  code_url: https://etherscan.io/address/0x307944642a7772be3420c3e063dcc981d3202626#code
  proxy_of: '0x307944642a7772be3420c3e063dcc981d3202626'
  copies: 1
value:
  usd: 2
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell whitelist admins to call addWhitelisted and addWhitelistAdmin directly after moving their accounts
  to real code.
evidence_level: source
checks:
- id: clone-code
  code: '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660'
  is: contract
  bytes: 45
  says: the address is a 45-byte contract
  for:
  - evidence-2
- id: clone-impl
  bytecode: '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660'
  has: 73307944642a7772be3420c3e063dcc981d3202626
  says: the clone runtime embeds implementation 0x307944642a7772be3420c3e063dcc981d3202626
  for:
  - evidence-2
- id: slot0
  storage: '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660'
  slot: '0x0'
  is: 1
  says: 'the clone is initialized: slot 0 is 1'
  for:
  - notes
- id: admin-is
  call: '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf'
  is: true
  says: 0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf is a whitelist admin at the block
  for:
  - evidence-2
- id: admin-code
  code: '0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf'
  is: empty
  says: the admin account has no code at the block
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf'
  min: 151
  says: the admin account is a live account (nonce 151)
  for:
  - notes
- id: admin-logs
  logs: '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660'
  topic: '0x22380c05984257a1cb900161c713dd71d39e74820f1aea43bd3f1bdd20961299'
  from: 10911789
  to: 10913788
  count: 1
  has: '0x000000000000000000000000259f872a24bcc095ba1d9798b9c2c52423ca9bcf'
  says: the clone's creation-block log adds 0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf as a whitelist admin
  for:
  - evidence-2
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660'
  is: 2000000
  says: the clone holds 2,000,000 USDT units (2 USDT) at the block
  for:
  - whose
- id: owned
  source: '0x307944642a7772be3420c3e063dcc981d3202626'
  file: SmartWalletVault.sol
  lines:
  - 1180
  - 1181
  has: The smart wallet is owned by an EOA that can white list accounts facilitating the management of any ERC20
    tokens stored in the smart wallet.
  says: the smart wallet and its stored tokens belong to its owner
  for:
  - whose
- id: team
  source: '0x307944642a7772be3420c3e063dcc981d3202626'
  file: SmartWalletVault.sol
  line: 1180
  has: Implementation of the Ember Fund smart wallet
  says: the verified source names Ember Fund
  for:
  - project
- id: owner-withdraw
  source: '0x307944642a7772be3420c3e063dcc981d3202626'
  file: SmartWalletVault.sol
  line: 1280
  has: require(this.isWhitelistAdmin(_to), "You can only withdraw to an owner address");
  says: withdrawals go only to an owner address
  for:
  - whose
- id: ecdsa
  source: '0x307944642a7772be3420c3e063dcc981d3202626'
  file: SmartWalletVault.sol
  line: 126
  has: return ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x307944642a7772be3420c3e063dcc981d3202626'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x307944642a7772be3420c3e063dcc981d3202626'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy ERC-1271 selector
  for:
  - notes
- id: check-replay-guard
  source: '0x307944642a7772be3420c3e063dcc981d3202626'
  file: SmartWalletVault.sol
  lines:
  - 1302
  - 1306
  has: function _checkReplayAttack( uint256 _nonce ) private nonReentrant
  says: _checkReplayAttack is itself nonReentrant
  for:
  - notes
- id: deposit-guard
  source: '0x307944642a7772be3420c3e063dcc981d3202626'
  file: SmartWalletVault.sol
  lines:
  - 1337
  - 1341
  has: nonReentrant discountChiGasSaver { _checkReplayAttack(_nonce);
  says: vaultDeposit is nonReentrant and calls the nonReentrant _checkReplayAttack
  for:
  - notes
- id: withdraw-guard
  source: '0x307944642a7772be3420c3e063dcc981d3202626'
  file: SmartWalletVault.sol
  lines:
  - 1382
  - 1386
  has: nonReentrant discountChiGasSaver { _checkReplayAttack(_nonce);
  says: vaultWithdraw is nonReentrant and calls the nonReentrant _checkReplayAttack
  for:
  - notes
- id: reentrancy-deposit
  call: '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660'
  fn: vaultDeposit(address,address,uint256,uint256,bytes)()
  args:
  - '0x2f08119C6f07c006695E079AAFc638b8789FAf18'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - 1
  - 123456789
  - '0xa676a9437d531bf473f52cc5e5d466852cb19bf66a3d9c1fc8734f8e8707bb227069dcc4e11fe2083e145fcbb53da08fa2ecb744b83dbf45416cab0deffcc5a81b'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660':
      stateDiff:
        '0x4b734cdefc7f2808965b3396450125a4e24a938ba918c292e425325bd1e32c11': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      code: '0x600160005260206000f3'
    '0x2f08119c6f07c006695e079aafc638b8789faf18':
      code: '0x00'
  reverts_with: 'ReentrancyGuard: reentrant call'
  says: with a valid admin signature and a token that returns true, vaultDeposit reverts in the nested nonReentrant
    guard
  for:
  - notes
- id: reentrancy-withdraw
  call: '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660'
  fn: vaultWithdraw(address,uint256,address,uint256,bytes)()
  args:
  - '0x2f08119C6f07c006695E079AAFc638b8789FAf18'
  - 0
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - 123456790
  - '0x98365c6d3c3e506251ac8f533e8727d80481eb770731591d3889cb71f1a5a0f3133dc5a299efc5ecf78b60460ec2109ddeeb035c7bbc3eb667692dc5d79e98b41c'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660':
      stateDiff:
        '0x4b734cdefc7f2808965b3396450125a4e24a938ba918c292e425325bd1e32c11': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      code: '0x60003560e01c6370a0823114601957600160005260206000f35b5a7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0360005260206000f3'
    '0x2f08119c6f07c006695e079aafc638b8789faf18':
      code: '0x00'
  reverts_with: 'ReentrancyGuard: reentrant call'
  says: with a valid admin signature and a token whose balance rises on the second read, vaultWithdraw reverts in
    the nested nonReentrant guard
  for:
  - notes
- id: usdt-approve
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: approve(address,uint256)()
  args:
  - '0x2f08119C6f07c006695E079AAFc638b8789FAf18'
  - 1
  from: '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660'
  is: 0x
  says: USDT's approve returns no data, which the clone's bool-declared IERC20.approve call cannot decode
  for:
  - notes
- id: deposit-real-usdt
  call: '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660'
  fn: vaultDeposit(address,address,uint256,uint256,bytes)()
  args:
  - '0x2f08119C6f07c006695E079AAFc638b8789FAf18'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - 1
  - 123456789
  - '0xa676a9437d531bf473f52cc5e5d466852cb19bf66a3d9c1fc8734f8e8707bb227069dcc4e11fe2083e145fcbb53da08fa2ecb744b83dbf45416cab0deffcc5a81b'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660':
      stateDiff:
        '0x4b734cdefc7f2808965b3396450125a4e24a938ba918c292e425325bd1e32c11': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x2f08119c6f07c006695e079aafc638b8789faf18':
      code: '0x00'
  reverts: true
  says: with the real USDT and a valid admin signature, vaultDeposit reverts before completing
  for:
  - notes
- id: rotate-admin
  call: '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660'
  fn: addWhitelistAdmin(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf'
  is: 0x
  says: the current admin can add a new admin directly, without a signature
  for:
  - action
  - evidence-3
  - what
- id: rotate-denied
  call: '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660'
  fn: addWhitelistAdmin(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'WhitelistAdminRole: caller does not have the WhitelistAdmin role'
  says: a sender without the whitelist admin role cannot call addWhitelistAdmin
  for:
  - evidence-3
  - what
- id: add-whitelisted-src
  source: '0x307944642a7772be3420c3e063dcc981d3202626'
  file: SmartWalletVault.sol
  line: 301
  has: function addWhitelisted(address account) public onlyWhitelistAdmin {
  says: addWhitelisted is the direct counterpart of addSignedWhitelisted
  for:
  - action
  - evidence-3
  - justification
  - what
- id: add-admin-src
  source: '0x307944642a7772be3420c3e063dcc981d3202626'
  file: SmartWalletVault.sol
  line: 245
  has: function addWhitelistAdmin(address account) public onlyWhitelistAdmin {
  says: addWhitelistAdmin is the direct counterpart of addSignedWhitelistAdmin
  for:
  - action
  - evidence-3
  - justification
  - what
- id: only-admin-src
  source: '0x307944642a7772be3420c3e063dcc981d3202626'
  file: SmartWalletVault.sol
  line: 237
  has: 'require(isWhitelistAdmin(_msgSender()), "WhitelistAdminRole: caller does not have the WhitelistAdmin role");'
  says: only a current whitelist admin (by msg.sender) can call the direct role functions
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-whitelisted-src
  source: '0x307944642a7772be3420c3e063dcc981d3202626'
  file: SmartWalletVault.sol
  lines:
  - 343
  - 348
  has: address signer = getWhitelistedRoleActionSigner('addSignedWhitelisted', account, signature); require(signer
    != address(0), "Invalid signature"); require(isWhitelistAdmin(signer), "signer is not an admin"); _addWhitelisted(account);
  says: addSignedWhitelisted adds a whitelisted account on a current admin's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: signed-admin-src
  source: '0x307944642a7772be3420c3e063dcc981d3202626'
  file: SmartWalletVault.sol
  lines:
  - 350
  - 355
  has: address signer = getWhitelistedRoleActionSigner('addSignedWhitelistAdmin', account, signature); require(signer
    != address(0), "Invalid signature"); require(isWhitelistAdmin(signer), "signer is not an admin"); _addWhitelistAdmin(account);
  says: addSignedWhitelistAdmin adds an admin on a current admin's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: signed-admin-live
  call: '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660'
  fn: addSignedWhitelistAdmin(address,bytes)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x38723462158eb00b4eaa04b7d9e473d645e5d43bf350d71a51a652e211cdad6f5f49ab47705d5eddec91bd58e8ec89ab5fe411da70cc44881f140323752bb5db1b'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xd8acb6772bb9b8bac87cbd9b8a546259cf367660':
      stateDiff:
        '0x4b734cdefc7f2808965b3396450125a4e24a938ba918c292e425325bd1e32c11': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: 'the signed admin-change path is live: an admin''s ECDSA signature adds an admin'
  for:
  - notes
- id: vault-deposit-recover-src
  source: '0x307944642a7772be3420c3e063dcc981d3202626'
  file: SmartWalletVault.sol
  line: 1326
  has: return OpenZeppelinUpgradesECDSA.recover(msgHash, _signature);
  says: the vault deposit signer is recovered from the ECDSA signature
  for:
  - notes
- id: vault-withdraw-recover-src
  source: '0x307944642a7772be3420c3e063dcc981d3202626'
  file: SmartWalletVault.sol
  line: 1371
  has: return OpenZeppelinUpgradesECDSA.recover(msgHash, _signature);
  says: the vault withdrawal signer is recovered from the ECDSA signature
  for:
  - notes
- id: deposit-signer-src
  source: '0x307944642a7772be3420c3e063dcc981d3202626'
  file: SmartWalletVault.sol
  lines:
  - 1343
  - 1345
  has: address signer = getVaultDepositSigner(_vaultAddress, _tokenDepositAddress, _nonce, _signature); require(signer
    != address(0), "Invalid signature"); require(isWhitelistAdmin(signer), "signer is not an admin");
  says: vaultDeposit requires the recovered signer to be a whitelist admin
  for:
  - notes
- id: withdraw-signer-src
  source: '0x307944642a7772be3420c3e063dcc981d3202626'
  file: SmartWalletVault.sol
  lines:
  - 1390
  - 1392
  has: address signer = getVaultWithdrawalSigner(_vaultAddress, _to, _nonce, _signature); require(signer != address(0),
    "Invalid signature"); require(isWhitelistAdmin(signer), "signer is not an admin");
  says: vaultWithdraw requires the recovered signer to be a whitelist admin
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d8acb677, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: vaultDeposit and vaultWithdraw always revert (nested nonReentrant guard; vaultDeposit
    also reverts on USDT''s empty approve return), so the yVault signed paths are closed for good, not live.; pattern:
    the only live signed functions are addSignedWhitelisted and addSignedWhitelistAdmin, signed shortcuts whose
    direct calls addWhitelisted and addWhitelistAdmin stay open, so this is PQ-19 (signed-shortcut-lost), not PQ-17.;
    title, justification and action: a whitelist admin does not stop count (the card was edited after this answer)'
- who: reader-187, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19). Refuter objections resolved by the reader: (1) vaultDeposit
    and vaultWithdraw are nonReentrant and call the nonReentrant _checkReplayAttack, so both revert ReentrancyGuard:
    reentrant call, and vaultDeposit with real USDT reverts on USDT''s empty approve return; these paths are dead
    and were removed from the card. (2) The live signed functions are addSignedWhitelisted and addSignedWhitelistAdmin,
    whose direct counterparts addWhitelisted and addWhitelistAdmin stay open to a whitelist admin behind onlyWhitelistAdmin,
    so the card is PQ-19 with no unfixed. Title, justification, action and evidence rewritten accordingly; draft
    resubmitted --correct (ACCEPTED) and checked with verify_card.py. Author and refuter agree on the rest.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: addSignedWhitelisted and addSignedWhitelistAdmin recover a whitelist admin's ECDSA signature and add the account; the direct addWhitelisted and addWhitelistAdmin calls are onlyWhitelistAdmin (msg.sender) so the admin keeps a direct path before or after migrating; the yVault paths vaultDeposit and vaultWithdraw revert on the nested nonReentrant guard and USDT's empty approve return, so they are dead; no ERC-1271 path; no other card covers this contract."
  claims: "1d7057699f76a6cd9f0fb6994918eb98eca2bf2d6d8bada45e1fc6b98bbab16c"
related: []
---

## What happens

SmartWalletVault's signed add functions accept an ECDSA signature from a whitelist admin. A whitelist admin whose account takes real code loses these relayed shortcuts; direct addWhitelisted and addWhitelistAdmin calls stay open. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x307944642a7772be3420c3e063d981d3202626#code) recovers a whitelist admin's ECDSA signature in addSignedWhitelisted and addSignedWhitelistAdmin.
- The [clone](https://etherscan.io/address/0xd8acb6772bb9b8bac87cbd9b8a546259cf367660) delegates to that code; admin 0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf is a plain account.
- Whitelist admins can call [addWhitelisted and addWhitelistAdmin](https://etherscan.io/address/0x307944642a7772be3420c3e063d981d3202626#code) directly; the current admin's direct call succeeds.

## Reviewer notes

### Mechanism

SmartWalletVault is an EIP-1167 clone of verified implementation 0x30794464 (Ember Fund). The live signed functions are addSignedWhitelisted (SmartWalletVault.sol lines 343-348) and addSignedWhitelistAdmin (350-355): each hashes the action and account, recovers the signer with OpenZeppelinUpgradesECDSA.recover (line 126, ecrecover with all gas), requires signer != address(0) and isWhitelistAdmin(signer) (241-243), then calls _addWhitelisted or _addWhitelistAdmin. The same acts stay open by direct calls addWhitelisted (301-303) and addWhitelistAdmin (245-247), which onlyWhitelistAdmin (236-239) gates on msg.sender, so a whitelist admin whose account takes real code stays an admin and can call them before or after migrating. Under EIP-8151 ecrecover returns nothing for an account with real code, so the signed shortcuts stop; an EIP-7702 delegation still recovers. vaultDeposit (1329-1354) and vaultWithdraw (1374-1410) are nonReentrant and call the nonReentrant _checkReplayAttack (1302-1306), so both always revert 'ReentrancyGuard: reentrant call'; vaultDeposit with USDT also reverts on USDT's empty approve return (IERC20.approve declares bool, line 1143). Those paths are closed for good. No ERC-1271 path exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for signers with real code: none; the only recovery is OpenZeppelinUpgradesECDSA.recover to ecrecover (line 126).
- Ruled out: Re-initialization: slot 0 is 1 at the block, so initialize cannot run again on this clone; its runtime code hard-codes the implementation address.
- Ruled out: The yVault signed paths: vaultDeposit and vaultWithdraw are nonReentrant and call the nonReentrant _checkReplayAttack, so both revert 'ReentrancyGuard: reentrant call'; vaultDeposit with real USDT reverts on USDT's empty approve return. They are dead and not part of this card.
- Ruled out: A path that needs no signature: addWhitelisted and addWhitelistAdmin stay open to a whitelist admin by direct call (onlyWhitelistAdmin checks msg.sender), so the signed shortcuts are not the only way.
- Ruled out: A stored-key rotation: the whitelist admin stays an admin; nothing requires it to rotate before moving to real code.
- Ruled out: No study leads (scan, use, copies) are in the dossier; the row is judged from the verified source and the state at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
