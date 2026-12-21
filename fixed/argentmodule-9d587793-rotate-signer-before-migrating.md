---
id: argentmodule-9d587793-rotate-signer-before-migrating
format: 2
title: Argent wallets refuse owner or guardian keys whose accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner or guardian moves to real code; the role can be handed to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  name: ArgentModule
  project: argent
  label: 'Argent: Argent Module'
  code: verified
  code_url: https://etherscan.io/address/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1#code
  copies: 2
  family: 47e240776c35d767c057c558e132ca49
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1699
impact: liveness
action: Tell owners and guardians to hand their role to another key before their account takes real code; EIP-7702
  keeps working.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/common/Utils.sol
  line: 56
  has: address recoveredAddress = ecrecover(_signedHash, v, r, s);
  says: each signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-first
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/RelayerManager.sol
  lines:
  - 276
  - 284
  has: // First signer must be owner if (_isOwner(_wallet, signer)) {
  says: when the owner is required the first recovered signer must be the wallet's owner
  for:
  - evidence-1
  - what
- id: is-owner
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/common/BaseModule.sol
  line: 149
  has: return IWallet(_wallet).owner() == _addr;
  says: the owner is the address the wallet stores
  for:
  - evidence-1
  - what
- id: guardian-match
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/RelayerManager.sol
  lines:
  - 292
  - 299
  has: (isGuardian, guardians) = Utils.isGuardianOrGuardianSigner(guardians, signer); if (!isGuardian) { return
    false;
  says: the other recovered signers must be guardians of the wallet
  for:
  - evidence-1
  - what
- id: session
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/RelayerManager.sol
  lines:
  - 313
  - 314
  has: return (signer == session.key && session.expires >= block.timestamp);
  says: a session call must be signed by the stored session key
  for:
  - what
- id: multicall-self
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/TransactionManager.sol
  lines:
  - 68
  - 74
  has: function multiCall( address _wallet, Call[] calldata _transactions ) external onlySelf()
  says: transfers run only when the module calls itself, from a signed relayed call
  for:
  - evidence-2
  - what
- id: sig-owner
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/ArgentModule.sol
  lines:
  - 74
  - 86
  has: return (1, OwnerSignature.Required);
  says: multiCall and guardian changes by relay need the owner's signature
  for:
  - evidence-2
- id: sig-transfer-owner
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/ArgentModule.sol
  lines:
  - 102
  - 109
  has: methodId == SecurityManager.transferOwnership.selector) { // owner + majority of guardians
  says: transferOwnership needs the owner and a majority of guardians
  for:
  - evidence-2
- id: transfer-owner
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/SecurityManager.sol
  lines:
  - 172
  - 174
  has: IWallet(_wallet).setOwner(_newOwner);
  says: transferOwnership sets a new owner on the wallet
  for:
  - action
  - justification
- id: recovery-sigs
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/ArgentModule.sol
  lines:
  - 91
  - 95
  has: return (numberOfSignaturesRequired, OwnerSignature.Disallowed);
  says: executeRecovery needs a majority of guardians and no owner signature
  for:
  - evidence-2
  - what
- id: finalize
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/SecurityManager.sol
  lines:
  - 140
  - 148
  has: 'require(uint64(block.timestamp) > config.executeAfter, "SM: ongoing recovery period");'
  says: finalizeRecovery sets the recovery owner after the recovery period
  for:
  - evidence-2
  - what
- id: direct-modifier
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/common/BaseModule.sol
  lines:
  - 103
  - 104
  has: 'require(_isSelf(msg.sender) || _isOwner(_wallet, msg.sender), "BM: must be wallet owner/self");'
  says: functions with this modifier accept a direct call from the owner
  for:
  - what
- id: add-guardian
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/SecurityManager.sol
  line: 236
  has: function addGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrSelf(_wallet) onlyWhenUnlocked(_wallet)
    {
  says: the owner can request a new guardian by a direct call
  for:
  - action
  - justification
  - what
- id: revoke-guardian
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/SecurityManager.sol
  line: 290
  has: function revokeGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrSelf(_wallet) {
  says: the owner can request a guardian's removal by a direct call
  for:
  - action
  - justification
  - what
- id: confirm-addition
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/SecurityManager.sol
  line: 260
  has: function confirmGuardianAddition(address _wallet, address _guardian) external onlyWhenUnlocked(_wallet) {
  says: anyone confirms a pending guardian after the security period
  for:
  - what
- id: whose
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/TransactionManager.sol
  line: 62
  has: Makes the target wallet execute a sequence of transactions authorised by the wallet owner.
  says: the money moved is the users' wallets' own
  for:
  - whose
- id: team
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/ArgentModule.sol
  line: 1
  has: Argent Labs Ltd.
  says: the verified source names Argent Labs
  for:
  - project
- id: relayed-tx
  tx: '0xf09a3b6f694e226233753c7a798ef649fef6971c9146b4f488f92c4d6a578d08'
  to: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  ok: true
  says: a relayed call for wallet 0xde82…6e21 through this module succeeded at block 26,424,891
  for:
  - notes
- id: wallet-auth
  call: '0xde822989db60f24d10eecb366c6ce7d3fa2d6e21'
  fn: authorised(address)(bool)
  args:
  - '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  is: true
  says: the wallet has this module enabled
  for:
  - evidence-3
- id: wallet-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xde822989db60f24d10eecb366c6ce7d3fa2d6e21'
  is: 28993550375181275961
  says: the wallet holds 28.99 ETH
  for:
  - evidence-3
  - whose
- id: wallet-guardians
  call: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  fn: guardianCount(address)(uint256)
  args:
  - '0xde822989db60f24d10eecb366c6ce7d3fa2d6e21'
  is: 4
  says: the wallet has four guardians
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-9d587793, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Argent wallet module: relayed actions accept only ECDSA signatures from the wallet''s stored
    owner, guardians or session key (the module''s isValidSignature also needs the owner''s ECDSA key, so no other
    way in). A signer moving to real code stops counting, but the owner can swap guardians by direct call and guardians
    can set a new owner, so nothing is locked; no fixed gas. Re-rated LOW to INFORMATIONAL, PQ-17. Example wallet
    0xde82...6e21 (28.99 ETH, 4 guardians); how many wallets use the module is not measured. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateSignatures recovers with ecrecover against owner then guardians; owner swaps guardians by direct call; example wallet uses the module (live)"
  claims: "bdb79a006d95252a3037ae3338cb3f9bbd3a7a16c132c612a19187360ae11ffc"
related: []
---

## What happens

Argent wallets act through this module on ECDSA signatures of their owner, guardians or a session key. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can still replace guardians by a direct call, and guardians can then set a new owner.

## Evidence

- [validateSignatures](https://etherscan.io/address/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1#code) recovers each signature with ECDSA and compares it with the wallet's owner, then its guardians.
- In the [verified source](https://etherscan.io/address/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1#code), this module's transfers need a signed relayed call; a new owner needs the owner and most guardians, or most guardians and a delay.
- Wallets rely on it: [0xde82…6e21](https://etherscan.io/address/0xde822989db60f24d10eecb366c6ce7d3fa2d6e21) holds 28.99 ETH, has this module enabled and four guardians.

## Reviewer notes

### Mechanism

execute (RelayerManager) asks getRequiredSignatures (ArgentModule) how many signatures a relayed call needs, then validateSignatures recovers each 65-byte signature with ecrecover (Utils.recoverSigner). The first must be the wallet's owner (IWallet.owner()) when the owner is required; the rest must be guardians from GuardianStorage, or the owner() of a guardian that is a contract. Session calls compare the recovered key with the stored session key. multiCall, multiCallWithGuardians, multiCallWithSession, transferOwnership and executeRecovery are onlySelf, so they run only through execute. transferOwnership needs the owner plus a majority of guardians; executeRecovery needs a majority of guardians, and finalizeRecovery sets the new owner after the recovery period. addGuardian and revokeGuardian are onlyWalletOwnerOrSelf, so an owner whose account took real code can still call them directly, and anyone confirms after the security period; new guardians can then run a recovery to a new ECDSA owner. Nothing is locked, but relayed transfers stop until then.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners or guardians with real code: validateSignatures and isGuardianOrGuardianSigner compare recovered addresses only (RelayerManager lines 263-302, Utils lines 134-181); a guardian contract counts through its owner() key, which is again recovered with ECDSA.
- Ruled out: a direct path for transfers: multiCall and the other multiCall functions are onlySelf (TransactionManager lines 68-145), so a wallet's owner cannot spend by a direct call to this module.
- Ruled out: a gas amount fixed in the code: recoverSigner uses Solidity's ecrecover with all gas; the 25,000-gas staticcall in isGuardianOwner calls a guardian's owner(), not the precompile. The dossier lists no replay, so whether relayers' gas limits leave room for the higher price was not tested.
- Ruled out: the module's isValidSignature (ERC-1271 for the wallet) also recovers only the owner's ECDSA key; that is a signed path a migrated owner loses, not a separate key here.
- Ruled out: the dossier lists one other address with the same code; it is not part of this card.
- Ruled out: other modules a wallet may have enabled were not examined; the card speaks of this module's paths only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
