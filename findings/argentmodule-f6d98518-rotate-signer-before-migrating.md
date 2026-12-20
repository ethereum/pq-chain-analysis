---
id: argentmodule-f6d98518-rotate-signer-before-migrating
format: 2
title: Older Argent module refuses owner or guardian keys that move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner or guardian moves to real code; the role can be handed to another key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  name: "ArgentModule"
  project: argent
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf6d9851893c315ae6f4916e1e29a72dfb39612ac#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell owners and guardians to hand their role to another key before their account takes real code; EIP-7702 keeps working.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/common/Utils.sol
  has: address recoveredAddress = ecrecover(_signedHash, v, r, s);
  says: each signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
  line: 56
- id: owner-first
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/RelayerManager.sol
  has: // First signer must be owner if (_isOwner(_wallet, signer)) {
  says: when the owner is required the first recovered signer must be the wallet's owner
  for:
  - evidence-1
  - what
  lines:
  - 273
  - 281
- id: is-owner
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/common/BaseModule.sol
  has: return IWallet(_wallet).owner() == _addr;
  says: the owner is the address the wallet stores
  for:
  - evidence-1
  - what
  line: 149
- id: guardian-match
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/RelayerManager.sol
  has: (isGuardian, guardians) = Utils.isGuardianOrGuardianSigner(guardians, signer); if (!isGuardian) { return false;
  says: the other recovered signers must be guardians of the wallet
  for:
  - evidence-1
  - what
  lines:
  - 291
  - 298
- id: session
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/RelayerManager.sol
  has: return (signer == session.key && session.expires >= block.timestamp);
  says: a session call must be signed by the stored session key
  for:
  - what
  lines:
  - 313
  - 314
- id: multicall-self
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/TransactionManager.sol
  has: function multiCall( address _wallet, Call[] calldata _transactions ) external onlySelf()
  says: transfers run only when the module calls itself, from a signed relayed call
  for:
  - evidence-2
  - what
  lines:
  - 67
  - 73
- id: sig-owner
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/ArgentModule.sol
  has: return (1, OwnerSignature.Required);
  says: multiCall and guardian changes by relay need the owner's signature
  for:
  - evidence-2
  lines:
  - 74
  - 86
- id: sig-transfer-owner
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/ArgentModule.sol
  has: methodId == SecurityManager.transferOwnership.selector) { // owner + majority of guardians
  says: transferOwnership needs the owner and a majority of guardians
  for:
  - evidence-2
  lines:
  - 99
  - 106
- id: transfer-owner
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/SecurityManager.sol
  has: IWallet(_wallet).setOwner(_newOwner);
  says: transferOwnership sets a new owner on the wallet
  for:
  - action
  - justification
  lines:
  - 172
  - 174
- id: recovery-sigs
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/ArgentModule.sol
  has: return (numberOfSignaturesRequired, OwnerSignature.Disallowed);
  says: executeRecovery needs a majority of guardians and no owner signature
  for:
  - evidence-2
  - what
  lines:
  - 91
  - 95
- id: finalize
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/SecurityManager.sol
  has: 'require(uint64(block.timestamp) > config.executeAfter, "SM: ongoing recovery period");'
  says: finalizeRecovery sets the recovery owner after the recovery period
  for:
  - evidence-2
  - what
  lines:
  - 134
  - 142
- id: direct-modifier
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/common/BaseModule.sol
  has: 'require(_isSelf(msg.sender) || _isOwner(_wallet, msg.sender), "BM: must be wallet owner/self");'
  says: functions with this modifier accept a direct call from the owner
  for:
  - what
  lines:
  - 103
  - 104
- id: add-guardian
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/SecurityManager.sol
  has: function addGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrSelf(_wallet) onlyWhenUnlocked(_wallet)
    {
  says: the owner can request a new guardian by a direct call
  for:
  - action
  - justification
  - what
  line: 236
- id: revoke-guardian
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/SecurityManager.sol
  has: function revokeGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrSelf(_wallet) {
  says: the owner can request a guardian's removal by a direct call
  for:
  - action
  - justification
  - what
  line: 290
- id: confirm-addition
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/SecurityManager.sol
  has: function confirmGuardianAddition(address _wallet, address _guardian) external onlyWhenUnlocked(_wallet) {
  says: anyone confirms a pending guardian after the security period
  for:
  - what
  line: 260
- id: whose
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/TransactionManager.sol
  has: Makes the target wallet execute a sequence of transactions authorised by the wallet owner.
  says: the money moved is the users' wallets' own
  for:
  - whose
  line: 62
- id: team
  source: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  file: contracts/modules/ArgentModule.sol
  has: Argent Labs Ltd.
  says: the verified source names Argent Labs
  for:
  - project
  line: 1
- id: code-size
  code: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  is: contract
  bytes: 24505
  says: the module's runtime code is 24,505 bytes at the block
  for:
  - notes
- id: module-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  is: 0
  says: the module itself holds no ETH; the value at stake is the wallets' own
  for:
  - notes
  - whose
- id: relayed-tx
  tx: '0xc8dbc9a013b0c0961cbe5ef843a9d935216ca9016bdaa0481f151acb2e5c6ad6'
  to: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  ok: true
  says: "a relayed execute for wallet 0x753a\u20265fb3 through this module succeeded at block 26,601,270"
  for:
  - notes
- id: wallet-auth
  call: '0x753ab52a92673f30ea5c541fd88ae63a97135fb3'
  fn: authorised(address)(bool)
  args:
  - '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  is: true
  says: the wallet has this module enabled
  for:
  - evidence-3
- id: wallet-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x753ab52a92673f30ea5c541fd88ae63a97135fb3'
  is: 780357478388949
  says: the wallet holds 0.00078 ETH
  for:
  - evidence-3
  - whose
- id: wallet-guardians
  call: '0xf6d9851893c315ae6f4916e1e29a72dfb39612ac'
  fn: guardianCount(address)(uint256)
  args:
  - '0x753ab52a92673f30ea5c541fd88ae63a97135fb3'
  is: 1
  says: the wallet has one guardian
  for:
  - evidence-3
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2921f-f403-7672-a523-2c11a6ffb962, Amazon Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only owner/guardian checks; the owner rotates guardians by direct call and guardians can set a new owner; wallet 0x753a\u20265fb3 has the module enabled and a relayed execute succeeded at 26,601,270."
  claims: "27854cab2626b22461e95fc6c4b94eeb2e9bb5524a6e5f437db8f48681d29661"
related:
- argentmodule-9d587793-rotate-signer-before-migrating
---

## What happens

Argent wallets act through this module on ECDSA signatures of their owner, guardians or a session key. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can still replace guardians by a direct call, and guardians can then set a new owner.

## Evidence

- [validateSignatures](https://etherscan.io/address/0xf6d9851893c315ae6f4916e1e29a72dfb39612ac#code) recovers each signature with ECDSA and compares it with the wallet's owner, then its guardians.
- In the [verified source](https://etherscan.io/address/0xf6d9851893c315ae6f4916e1e29a72dfb39612ac#code), this module's transfers need a signed relayed call; a new owner needs the owner and most guardians, or most guardians and a delay.
- Wallets still use it: [0x753a…5fb3](https://etherscan.io/address/0x753ab52a92673f30ea5c541fd88ae63a97135fb3) has this module enabled and one guardian.

## Reviewer notes

### Mechanism

This is an older deployment of the module of argentmodule-9d587793: the verified source files are identical, the runtime code differs (code hash 0xb9b731d1 against 0xcb453cd0). execute (RelayerManager) asks getRequiredSignatures how many signatures a relayed call needs; validateSignatures recovers each with ecrecover (Utils.recoverSigner). The first must be the wallet's owner when required; the rest guardians, or the owner() of a guardian that is a contract. multiCall, transferOwnership and executeRecovery are onlySelf. executeRecovery needs a majority of guardians; finalizeRecovery sets the new owner after the recovery period. addGuardian and revokeGuardian are onlyWalletOwnerOrSelf, so an owner whose account took real code can still call them directly, and anyone confirms after the security period. Nothing is locked, but relayed transfers stop until then.

### Checks

- Runtime code at the block: 24,505 bytes (code-size).
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone.
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector.
- owner() and admin() at block 26,660,000: no answer.
- Sourcify/Blockscout/Routescan for 0xf6d9851893c315ae6f4916e1e29a72dfb39612ac: verified, name ArgentModule.
- The module itself holds no ETH (module-eth); the wallets hold the value (wallet-eth, whose).
- Same source as argentmodule-9d587793: every source file of the two verified contracts is byte-identical; the runtime code hashes differ.
- At block 26,660,000, wallet 0x753a…5fb3 authorises this module and has one guardian (wallet-auth, wallet-guardians); its relayed execute succeeded at block 26,601,270 (relayed-tx).

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the guardian-recovery scan of #3828; filed as its own card on the lead's ruling (an older build of argentmodule-9d587793).
- 2026-12-20: confirmed in #3909; the module's source, its wallet 0x753a…5fb3 and the relayed execute at block 26,601,270 were re-read.
