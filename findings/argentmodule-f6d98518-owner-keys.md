---
id: argentmodule-f6d98518-owner-keys
format: 2
title: "Argent wallets act on their owner's and guardians' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Forged keys take a wallet; its owner can remove ECDSA guardians and move out by a direct call."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  name: "ArgentModule"
  project:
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
impact: funds-loss
action: "Move funds to a wallet with post-quantum owners, and drop guardians that are ECDSA keys."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  file: "contracts/modules/common/Utils.sol"
  has: "address recoveredAddress = ecrecover(_signedHash, v, r, s);"
  says: "each signature is recovered with ECDSA"
  for: [evidence-1, what, justification, action, notes]
  line: 56
- id: "owner-first"
  source: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  file: "contracts/modules/RelayerManager.sol"
  has: "// First signer must be owner if (_isOwner(_wallet, signer)) {"
  says: "when the owner is required the first recovered signer must be the wallet's owner"
  for: [evidence-1, what, notes]
  lines: [273, 281]
- id: "is-owner"
  source: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  file: "contracts/modules/common/BaseModule.sol"
  has: "return IWallet(_wallet).owner() == _addr;"
  says: "the owner is the address the wallet stores"
  for: [evidence-1, what, notes]
  line: 149
- id: "guardian-match"
  source: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  file: "contracts/modules/RelayerManager.sol"
  has: "(isGuardian, guardians) = Utils.isGuardianOrGuardianSigner(guardians, signer); if (!isGuardian) { return false;"
  says: "the other recovered signers must be guardians of the wallet"
  for: [evidence-1, what, justification, action, notes]
  lines: [291, 298]
- id: "session"
  source: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  file: "contracts/modules/RelayerManager.sol"
  has: "return (signer == session.key && session.expires >= block.timestamp);"
  says: "a session call must be signed by the stored session key"
  for: [what, notes]
  lines: [313, 314]
- id: "multicall-self"
  source: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  file: "contracts/modules/TransactionManager.sol"
  has: "function multiCall( address _wallet, Call[] calldata _transactions ) external onlySelf()"
  says: "transfers run only when the module calls itself, from a signed relayed call"
  for: [evidence-2, what, notes]
  lines: [67, 73]
- id: "sig-owner"
  source: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  file: "contracts/modules/ArgentModule.sol"
  has: "return (1, OwnerSignature.Required);"
  says: "multiCall and guardian changes by relay need the owner's signature"
  for: [evidence-2, notes]
  lines: [74, 86]
- id: "sig-transfer-owner"
  source: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  file: "contracts/modules/ArgentModule.sol"
  has: "methodId == SecurityManager.transferOwnership.selector) { // owner + majority of guardians"
  says: "transferOwnership needs the owner and a majority of guardians"
  for: [evidence-2]
  lines: [99, 106]
- id: "transfer-owner"
  source: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  file: "contracts/modules/SecurityManager.sol"
  has: "IWallet(_wallet).setOwner(_newOwner);"
  says: "transferOwnership sets a new owner on the wallet"
  for: [justification]
  lines: [172, 174]
- id: "recovery-sigs"
  source: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  file: "contracts/modules/ArgentModule.sol"
  has: "return (numberOfSignaturesRequired, OwnerSignature.Disallowed);"
  says: "executeRecovery needs a majority of guardians and no owner signature"
  for: [evidence-2, what, notes]
  lines: [91, 95]
- id: "finalize"
  source: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  file: "contracts/modules/SecurityManager.sol"
  has: "require(uint64(block.timestamp) > config.executeAfter, \"SM: ongoing recovery period\");"
  says: "finalizeRecovery sets the recovery owner after the recovery period"
  for: [evidence-2, what, notes]
  lines: [134, 142]
- id: "direct-modifier"
  source: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  file: "contracts/modules/common/BaseModule.sol"
  has: "require(_isSelf(msg.sender) || _isOwner(_wallet, msg.sender), \"BM: must be wallet owner/self\");"
  says: "functions with this modifier accept a direct call from the owner"
  for: [what, notes]
  lines: [103, 104]
- id: "add-guardian"
  source: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  file: "contracts/modules/SecurityManager.sol"
  has: "function addGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrSelf(_wallet) onlyWhenUnlocked(_wallet) {"
  says: "the owner can request a new guardian by a direct call"
  for: [what, justification, notes]
  line: 236
- id: "revoke-guardian"
  source: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  file: "contracts/modules/SecurityManager.sol"
  has: "function revokeGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrSelf(_wallet) {"
  says: "the owner can request a guardian's removal by a direct call"
  for: [what, justification, notes]
  line: 290
- id: "confirm-addition"
  source: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  file: "contracts/modules/SecurityManager.sol"
  has: "function confirmGuardianAddition(address _wallet, address _guardian) external onlyWhenUnlocked(_wallet) {"
  says: "anyone confirms a pending guardian after the security period"
  for: [what]
  line: 260
- id: "wallet-auth"
  call: "0x753ab52a92673f30ea5c541fd88ae63a97135fb3"
  fn: "authorised(address)(bool)"
  args: ["0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"]
  is: true
  says: "the wallet has this module enabled"
  for: [evidence-3]
- id: "wallet-guardians"
  call: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  fn: "guardianCount(address)(uint256)"
  args: ["0x753ab52a92673f30ea5c541fd88ae63a97135fb3"]
  is: 1
  says: "the wallet has one guardian"
  for: [evidence-3]
- id: "whose"
  source: "0xf6d9851893c315ae6f4916e1e29a72dfb39612ac"
  file: "contracts/modules/TransactionManager.sol"
  has: "Makes the target wallet execute a sequence of transactions authorised by the wallet owner."
  says: "the money moved is the users' wallets' own"
  for: [whose]
  line: 62
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateSignatures recovers the owner, then guardians, with ecrecover; executeRecovery needs most guardians without the owner; a wallet with the module enabled is read; owners change guardians directly"
  claims: "3cbc0295049ca08c1667ee8d4e0e6ae81d974486fe3a49112629f819c8536523"
related:
- argentmodule-f6d98518-rotate-signer-before-migrating
---

## What happens

Argent wallets move funds through this module on ECDSA signatures of their owner. Most of the guardians can also give a wallet a new owner. A quantum attacker who derives the owner's key, or most guardians' keys, can take the wallet.

## Evidence

- [validateSignatures](https://etherscan.io/address/0xf6d9851893c315ae6f4916e1e29a72dfb39612ac#code) recovers each signature with ECDSA and compares it with the wallet's owner, then its guardians.
- In the [verified source](https://etherscan.io/address/0xf6d9851893c315ae6f4916e1e29a72dfb39612ac#code), this module's transfers need a signed relayed call; a new owner needs the owner and most guardians, or most guardians and a delay.
- Wallets still use it: [0x753a…5fb3](https://etherscan.io/address/0x753ab52a92673f30ea5c541fd88ae63a97135fb3) has this module enabled and one guardian.

## Reviewer notes

### Mechanism

execute (RelayerManager) asks getRequiredSignatures, and validateSignatures recovers each signature with ecrecover: the wallet's owner first when needed, then guardians from storage, or the owner of a guardian that is a contract. multiCall transfers need the owner. executeRecovery needs a majority of guardians and not the owner; finalizeRecovery sets the new owner after a delay in which the owner can cancel. So a wallet stays takeable through its guardians after its owner moves. The owner changes guardians and modules by a direct call. Rated MEDIUM (exposure rubric, step 3): each owner acts for its wallet.

### Checks

- eth_getCode at block 26,700,000: 24,505 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xf6d9851893c315ae6f4916e1e29a72dfb39612ac: verified, name ArgentModule
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one guardian of several being enough: a majority is needed.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
