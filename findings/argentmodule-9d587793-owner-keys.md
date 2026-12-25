---
id: argentmodule-9d587793-owner-keys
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
  address: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  name: "ArgentModule"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1#code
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
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: "contracts/modules/common/Utils.sol"
  line: 56
  has: "address recoveredAddress = ecrecover(_signedHash, v, r, s);"
  says: "each signature is recovered with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "owner-first"
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: "contracts/modules/RelayerManager.sol"
  lines: [276, 284]
  has: "// First signer must be owner if (_isOwner(_wallet, signer)) {"
  says: "when the owner is required the first recovered signer must be the wallet's owner"
  for: [evidence-1, what, notes]
- id: "is-owner"
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: "contracts/modules/common/BaseModule.sol"
  line: 149
  has: "return IWallet(_wallet).owner() == _addr;"
  says: "the owner is the address the wallet stores"
  for: [evidence-1, what, notes]
- id: "guardian-match"
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: "contracts/modules/RelayerManager.sol"
  lines: [292, 299]
  has: "(isGuardian, guardians) = Utils.isGuardianOrGuardianSigner(guardians, signer); if (!isGuardian) { return false;"
  says: "the other recovered signers must be guardians of the wallet"
  for: [evidence-1, what, justification, action, notes]
- id: "session"
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: "contracts/modules/RelayerManager.sol"
  lines: [313, 314]
  has: "return (signer == session.key && session.expires >= block.timestamp);"
  says: "a session call must be signed by the stored session key"
  for: [what, notes]
- id: "multicall-self"
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: "contracts/modules/TransactionManager.sol"
  lines: [68, 74]
  has: "function multiCall( address _wallet, Call[] calldata _transactions ) external onlySelf()"
  says: "transfers run only when the module calls itself, from a signed relayed call"
  for: [evidence-2, what, notes]
- id: "sig-owner"
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: "contracts/modules/ArgentModule.sol"
  lines: [74, 86]
  has: "return (1, OwnerSignature.Required);"
  says: "multiCall and guardian changes by relay need the owner's signature"
  for: [evidence-2, notes]
- id: "sig-transfer-owner"
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: "contracts/modules/ArgentModule.sol"
  lines: [102, 109]
  has: "methodId == SecurityManager.transferOwnership.selector) { // owner + majority of guardians"
  says: "transferOwnership needs the owner and a majority of guardians"
  for: [evidence-2]
- id: "transfer-owner"
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: "contracts/modules/SecurityManager.sol"
  lines: [172, 174]
  has: "IWallet(_wallet).setOwner(_newOwner);"
  says: "transferOwnership sets a new owner on the wallet"
  for: [justification]
- id: "recovery-sigs"
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: "contracts/modules/ArgentModule.sol"
  lines: [91, 95]
  has: "return (numberOfSignaturesRequired, OwnerSignature.Disallowed);"
  says: "executeRecovery needs a majority of guardians and no owner signature"
  for: [evidence-2, what, notes]
- id: "finalize"
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: "contracts/modules/SecurityManager.sol"
  lines: [140, 148]
  has: "require(uint64(block.timestamp) > config.executeAfter, \"SM: ongoing recovery period\");"
  says: "finalizeRecovery sets the recovery owner after the recovery period"
  for: [evidence-2, what, notes]
- id: "direct-modifier"
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: "contracts/modules/common/BaseModule.sol"
  lines: [103, 104]
  has: "require(_isSelf(msg.sender) || _isOwner(_wallet, msg.sender), \"BM: must be wallet owner/self\");"
  says: "functions with this modifier accept a direct call from the owner"
  for: [what, notes]
- id: "add-guardian"
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: "contracts/modules/SecurityManager.sol"
  line: 236
  has: "function addGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrSelf(_wallet) onlyWhenUnlocked(_wallet) {"
  says: "the owner can request a new guardian by a direct call"
  for: [what, justification, notes]
- id: "revoke-guardian"
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: "contracts/modules/SecurityManager.sol"
  line: 290
  has: "function revokeGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrSelf(_wallet) {"
  says: "the owner can request a guardian's removal by a direct call"
  for: [what, justification, notes]
- id: "confirm-addition"
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: "contracts/modules/SecurityManager.sol"
  line: 260
  has: "function confirmGuardianAddition(address _wallet, address _guardian) external onlyWhenUnlocked(_wallet) {"
  says: "anyone confirms a pending guardian after the security period"
  for: [what]
- id: "wallet-auth"
  call: "0xde822989db60f24d10eecb366c6ce7d3fa2d6e21"
  fn: "authorised(address)(bool)"
  args: ["0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"]
  is: true
  says: "the wallet has this module enabled"
  for: [evidence-3]
- id: "wallet-guardians"
  call: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  fn: "guardianCount(address)(uint256)"
  args: ["0xde822989db60f24d10eecb366c6ce7d3fa2d6e21"]
  is: 4
  says: "the wallet has four guardians"
  for: [evidence-3]
- id: "whose"
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: "contracts/modules/TransactionManager.sol"
  line: 62
  has: "Makes the target wallet execute a sequence of transactions authorised by the wallet owner."
  says: "the money moved is the users' wallets' own"
  for: [whose]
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
  claims: "8cb7b20749692a75298ed5229485fbd668b9d39e2487695371dd4ce04bfdfaff"
related:
- argentmodule-9d587793-rotate-signer-before-migrating
---

## What happens

Argent wallets move funds through this module on ECDSA signatures of their owner. Most of the guardians can also give a wallet a new owner. A quantum attacker who derives the owner's key, or most guardians' keys, can take the wallet.

## Evidence

- [validateSignatures](https://etherscan.io/address/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1#code) recovers each signature with ECDSA and compares it with the wallet's owner, then its guardians.
- In the [verified source](https://etherscan.io/address/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1#code), this module's transfers need a signed relayed call; a new owner needs the owner and most guardians, or most guardians and a delay.
- Wallets rely on it: [0xde82…6e21](https://etherscan.io/address/0xde822989db60f24d10eecb366c6ce7d3fa2d6e21) holds 28.99 ETH, has this module enabled and four guardians.

## Reviewer notes

### Mechanism

execute (RelayerManager) asks getRequiredSignatures, and validateSignatures recovers each signature with ecrecover: the wallet's owner first when needed, then guardians from storage, or the owner of a guardian that is a contract. multiCall transfers need the owner. executeRecovery needs a majority of guardians and not the owner; finalizeRecovery sets the new owner after a delay in which the owner can cancel. So a wallet stays takeable through its guardians after its owner moves. The owner changes guardians and modules by a direct call. Rated MEDIUM (exposure rubric, step 3): each owner acts for its wallet.

### Checks

- eth_getCode at block 26,700,000: 24,505 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1: verified, name ArgentModule
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Ruled out: one guardian of several being enough: a majority is needed.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
