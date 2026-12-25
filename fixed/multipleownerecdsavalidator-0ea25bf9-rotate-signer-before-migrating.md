---
id: multipleownerecdsavalidator-0ea25bf9-rotate-signer-before-migrating
format: 2
title: Etherspot wallet owners must add a new key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an owner moves to real code; before that, the owner can add a new key with addOwner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ea25bf9f313344d422b513e1af679484338518e'
  name: MultipleOwnerECDSAValidator
  project: etherspot
  code: verified
  code_url: https://etherscan.io/address/0x0ea25bf9f313344d422b513e1af679484338518e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 146
impact: liveness
action: Have each wallet owner add a new owner key with addOwner before moving that owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0ea25bf9f313344d422b513e1af679484338518e'
  file: src/modules/validators/MultipleOwnerECDSAValidator.sol
  line: 49
  has: address signer = hash.recover(userOp.signature);
  says: validateUserOp recovers the signer of the user operation with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0x0ea25bf9f313344d422b513e1af679484338518e'
  file: src/modules/validators/MultipleOwnerECDSAValidator.sol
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
  source: '0x0ea25bf9f313344d422b513e1af679484338518e'
  file: src/modules/validators/MultipleOwnerECDSAValidator.sol
  lines:
  - 78
  - 89
  has: address recoveredOwner = ECDSA.recover(hash, data);
  says: signed messages are also checked only by ECDSA recovery against the wallet's owners
  for:
  - what
- id: team
  source: '0x0ea25bf9f313344d422b513e1af679484338518e'
  file: src/modules/validators/MultipleOwnerECDSAValidator.sol
  line: 9
  has: import {ModularEtherspotWallet} from "../../wallet/ModularEtherspotWallet.sol";
  says: the verified source is the validator of Etherspot's modular wallet
  for:
  - project
  - what
- id: addowner
  source: '0x0ea25bf9f313344d422b513e1af679484338518e'
  file: src/access/AccessController.sol
  lines:
  - 73
  - 83
  has: function addOwner(address _newOwner) external onlyOwnerOrSelf {
  says: a wallet owner or the wallet itself can add a new owner
  for:
  - action
  - justification
- id: modifier
  source: '0x0ea25bf9f313344d422b513e1af679484338518e'
  file: src/access/AccessController.sol
  lines:
  - 22
  - 27
  has: if (!(isOwner(msg.sender) || msg.sender == address(this))) {
  says: onlyOwnerOrSelf admits an owner calling directly or the wallet
  for:
  - action
  - justification
- id: tx
  tx: '0x2689cc88ba29aa44a5ccb78ebc5226c6969b017c12cb047950d7afd64a916f89'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a user operation sent through the EntryPoint succeeded
  for:
  - evidence-2
- id: used
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  from: 26399047
  to: 26399047
  topics:
  - null
  - '0x000000000000000000000000178c87ef2c225cc3919e789003bcb055b87c8c6a'
  has: 0ea25bf9f313344d422b513e1af679484338518e
  says: the UserOperationEvent of wallet 0x178c...8c6a carries a nonce whose key is this validator
  for:
  - evidence-2
  - whose
- id: inst
  call: '0x0ea25bf9f313344d422b513e1af679484338518e'
  fn: isInitialized(address)(bool)
  args:
  - '0x178c87ef2c225cc3919e789003bcb055b87c8c6a'
  is: true
  says: the module is installed on that wallet
  for:
  - evidence-2
- id: owner
  call: '0x178c87ef2c225cc3919e789003bcb055b87c8c6a'
  fn: isOwner(address)(bool)
  args:
  - '0x12cdbf9c85a77f1a93f630ca879cae895776a25a'
  is: true
  says: the recovered signer is that wallet's owner
  for:
  - evidence-2
  - whose
- id: count
  call: '0x178c87ef2c225cc3919e789003bcb055b87c8c6a'
  fn: ownerCount()(uint256)
  is: 1
  says: the wallet has a single owner
  for:
  - evidence-2
- id: signercode
  code: '0x12cdbf9c85a77f1a93f630ca879cae895776a25a'
  is: empty
  says: that owner's account has no code at the block
  for:
  - evidence-2
- id: walletbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x178c87ef2c225cc3919e789003bcb055b87c8c6a'
  is: 44807776872732
  says: the wallet holds its user's ETH
  for:
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x178c87ef2c225cc3919e789003bcb055b87c8c6a'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: "account 0x178c87ef..., whose operations this module validates, trusts EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ea25bf9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Etherspot MultipleOwnerECDSAValidator: user operations and messages pass only by ECDSA against the
    wallet''s owners; owners add a new key with addOwner (onlyOwnerOrSelf, callable directly even after migrating),
    so INFORMATIONAL PQ-17. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp and message checks recover with ECDSA and require isOwner (MultipleOwnerECDSAValidator.sol 44-71); addOwner is onlyOwnerOrSelf (AccessController.sol 22-27, 73-83)"
  claims: "aacc5e40890e4bc08052a1cd0b4f99b7d102c424fa2cdad4b1fc63796a5365e4"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "8483473662a65733f66290bf8bc19baf16565d4a992c642fc43ca9d7bcabffdd"
related: []
---

## What happens

This module lets Etherspot modular wallets accept a user operation or a signed message when ECDSA recovers one of the wallet's owners. If an owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x0ea25bf9f313344d422b513e1af679484338518e#code) recovers the signer with ECDSA and accepts it only when the wallet's isOwner says yes.
- [A user operation](https://etherscan.io/tx/0x2689cc88ba29aa44a5ccb78ebc5226c6969b017c12cb047950d7afd64a916f89) of a wallet using this module; that wallet has one owner, an account with no code.

## Reviewer notes

### Mechanism

The wallet (ModularEtherspotWallet) picks the validator from the user operation's nonce and calls validateUserOp here. validateUserOp (lines 44-71) recovers the signer of the EIP-191 hash of the userOpHash with solady ECDSA, which forwards all gas to the precompile and reverts when it returns nothing, and fails unless the wallet's isOwner(signer) is true. isValidSignatureWithSender (lines 73-90) does the same for ERC-1271 messages, trying the raw hash then the EIP-191 hash. Owners live in each wallet (AccessController): addOwner and removeOwner (lines 73-97) are callable by an owner directly or by the wallet itself; guardians with at least three members can propose and cosign a new owner (lines 166-226). Under EIP-8151 an owner whose account has real code no longer recovers, so its user operations and messages are refused; the owner must add a new ECDSA or other owner first.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither validateUserOp (lines 44-71) nor isValidSignatureWithSender (lines 73-90) asks the owner; both only recover with ECDSA.
- Ruled out: a fixed gas amount: solady's recover calls the precompile with gas() (ECDSA.sol lines 50-76), so nothing breaks with nobody migrating.
- Ruled out: a direct path to move funds: execute and installModule on the wallet are onlyEntryPointOrSelf, so an owner cannot move funds by a direct call; it can still call addOwner directly because onlyOwnerOrSelf checks msg.sender.
- Ruled out: unused address: the module is installed on wallet 0x178c87ef2c225cc3919e789003bcb055b87c8c6a at the block and validated its user operation in block 26,399,047; the dossier lists no copies and no replays.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
