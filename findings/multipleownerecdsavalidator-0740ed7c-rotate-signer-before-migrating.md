---
id: multipleownerecdsavalidator-0740ed7c-rotate-signer-before-migrating
format: 2
title: Etherspot wallet owners must add a key before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A migrated owner stops counting here; it can first add a new owner to its wallet by a direct call.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0740ed7c11b9da33d9c80bd76b826e4e90cc1906'
  name: MultipleOwnerECDSAValidator
  project: etherspot
  code: verified
  code_url: https://etherscan.io/address/0x0740ed7c11b9da33d9c80bd76b826e4e90cc1906#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Have each wallet owner add a new owner key with addOwner before moving that owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0740ed7c11b9da33d9c80bd76b826e4e90cc1906'
  file: src/modular-etherspot-wallet/modules/validators/MultipleOwnerECDSAValidator.sol
  line: 49
  has: address signer = hash.recover(userOp.signature);
  says: validateUserOp recovers the user operation's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0x0740ed7c11b9da33d9c80bd76b826e4e90cc1906'
  file: src/modular-etherspot-wallet/modules/validators/MultipleOwnerECDSAValidator.sol
  lines:
  - 50
  - 55
  has: '!ModularEtherspotWallet(payable(msg.sender)).isOwner(signer)'
  says: validation fails unless the recovered address is an owner of the calling wallet
  for:
  - evidence-1
  - justification
  - what
- id: msgsig
  source: '0x0740ed7c11b9da33d9c80bd76b826e4e90cc1906'
  file: src/modular-etherspot-wallet/modules/validators/MultipleOwnerECDSAValidator.sol
  lines:
  - 78
  - 89
  has: address recoveredOwner = ECDSA.recover(hash, data);
  says: signed messages are checked by ECDSA recovery against the wallet's owners
  for:
  - what
- id: solady
  source: '0x0740ed7c11b9da33d9c80bd76b826e4e90cc1906'
  file: node_modules/solady/src/utils/ECDSA.sol
  lines:
  - 60
  - 75
  has: gas(), // Amount of gas left for the transaction.
  says: recover calls the precompile with all remaining gas and reverts when it returns nothing
  for:
  - what
- id: wallet-validate
  source: '0x0740ed7c11b9da33d9c80bd76b826e4e90cc1906'
  file: src/modular-etherspot-wallet/wallet/ModularEtherspotWallet.sol
  lines:
  - 208
  - 237
  has: validSignature = IValidator(validator).validateUserOp(
  says: the wallet's validateUserOp, called by the EntryPoint, hands validation to the module named in the nonce
  for:
  - what
- id: team
  source: '0x0740ed7c11b9da33d9c80bd76b826e4e90cc1906'
  file: src/modular-etherspot-wallet/modules/validators/MultipleOwnerECDSAValidator.sol
  line: 8
  has: import {ModularEtherspotWallet} from "../../wallet/ModularEtherspotWallet.sol";
  says: the verified source is the validator of Etherspot's modular wallet
  for:
  - project
  - what
- id: addowner
  source: '0x0740ed7c11b9da33d9c80bd76b826e4e90cc1906'
  file: src/modular-etherspot-wallet/access/AccessController.sol
  lines:
  - 54
  - 64
  has: function addOwner(address _newOwner) external onlyOwnerOrSelf {
  says: a wallet owner or the wallet itself can add a new owner
  for:
  - action
  - evidence-2
  - justification
- id: modifier
  source: '0x0740ed7c11b9da33d9c80bd76b826e4e90cc1906'
  file: src/modular-etherspot-wallet/access/AccessController.sol
  lines:
  - 23
  - 28
  has: if (!(isOwner(msg.sender) || msg.sender == address(this))) {
  says: onlyOwnerOrSelf admits an owner calling directly or the wallet itself
  for:
  - action
  - evidence-2
  - justification
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
  for:
  - what
- id: sibling
  call: '0x0740ed7c11b9da33d9c80bd76b826e4e90cc1906'
  fn: isInitialized(address)(bool)
  args:
  - '0x178c87ef2c225cc3919e789003bcb055b87c8c6a'
  is: false
  says: the wallet that uses Etherspot's other validator has not installed this one
  for:
  - notes
- id: user
  call: '0x0740ed7c11b9da33d9c80bd76b826e4e90cc1906'
  fn: isInitialized(address)(bool)
  args:
  - '0xcc77681bdbbe8a023221fc0c0ff741acfc6c2e60'
  is: true
  says: wallet 0xcc77681b has this module initialized
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0740ed7c, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-206, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Etherspot validator module; re-labelled from fixed signers to owners a wallet can replace, PQ-17,
    INFORMATIONAL, unfixed: no-vouch, as its siblings 0x8c4496ba and 0x0ea25bf9. The author''s open question is
    answered before the refuter ran: an index of traces lists three wallets that used it, and a check shows it initialized
    on 0xcc77681b. The refuter agreed; no correction.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers with ECDSA and asks the wallet's isOwner (44-71); the wallet's execute refuses direct calls, addOwner takes an owner's; wallet 0xcc77681b has the module."
  claims: "5fcffb77cd0a09f80402c8ced02f7b553e17f8fbce48d83f6a1790a67a8c6d93"
related: []
---

## What happens

This module approves an Etherspot modular wallet's user operations and signed messages when ECDSA recovers one of the wallet's owners. An owner whose account takes real code stops counting: the check runs in validation, before any code of the owner. An EIP-7702 delegation keeps working.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x0740ed7c11b9da33d9c80bd76b826e4e90cc1906#code) recovers the signer with ECDSA and fails unless the wallet's isOwner says yes.
- In the [same source](https://etherscan.io/address/0x0740ed7c11b9da33d9c80bd76b826e4e90cc1906#code), a wallet owner calling directly can add a new owner with addOwner.
- [Wallet 0xcc77681b](https://etherscan.io/address/0xcc77681bdbbe8a023221fc0c0ff741acfc6c2e60) has this module initialized at the block.

## Reviewer notes

### Mechanism

The wallet (ModularEtherspotWallet, whose source is verified with this module) takes the validator from the top 20 bytes of the user operation's nonce and calls validateUserOp here, only from EntryPoint v0.7 (onlyEntryPoint). The module's validateUserOp (lines 44-71) recovers the signer of the EIP-191 hash of the userOpHash with solady ECDSA, which calls the precompile with all remaining gas and reverts when it returns nothing, and returns failure unless the calling wallet's isOwner(signer) is true. isValidSignatureWithSender (lines 73-90) does the same for ERC-1271 messages, on the raw hash then on its EIP-191 form. Owners are stored in each wallet (AccessController): addOwner and removeOwner (lines 54-78) take an owner's direct call or the wallet's own call; three or more guardians can also propose and cosign a new owner (lines 147-208). execute and installModule are onlyEntryPointOrSelf, so an owner moves funds only through a validated user operation. Under the amended EIP-8151 an owner whose account takes real code no longer recovers in validation: the EntryPoint runs validation before any frame of the owner's code, so no vouch can be set there. The module holds no keys of its own: it stores only which wallets installed it. An index of traces lists three wallets that validated through it: 0xcc77681b (22 operations, the last in August 2025), 0x6c66abbd and 0x1f7f28e7.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: solady's recover passes gas() to the precompile (ECDSA.sol lines 60-75), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 or code-size path for owners with code: validateUserOp and isValidSignatureWithSender (lines 44-90) only compare ECDSA recoveries with isOwner.
- Ruled out: a direct path for an owner to move funds: execute is onlyEntryPointOrSelf (ModularEtherspotWallet line 43, AccountBase lines 14-19); addOwner is the direct path that lets an owner add a new key first.
- Ruled out: a fixed owner list (the old root issue): owners are replaceable in each wallet through addOwner, removeOwner and the guardians' proposal.
- Ruled out: the replacement counting as covered at this address: the owner list lives in each wallet, not in this module, and the check runs in ERC-4337 validation.
- Ruled out: the sibling module 0x0ea25bf9f313344d422b513e1af679484338518e (Etherspot's listed mainnet MultipleOwnerECDSAValidator) has its own card; wallet 0x178c87ef2c225cc3919e789003bcb055b87c8c6a uses that one and has not installed this one (isInitialized false here).
- Ruled out: value: the module holds no ETH and no priced token at the block; wallets hold their users' funds.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
