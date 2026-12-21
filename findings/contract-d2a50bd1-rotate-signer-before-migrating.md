---
id: contract-d2a50bd1-rotate-signer-before-migrating
format: 2
title: A minimal owner validator stops validating once its owner's account takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when the stored owner's account takes real code; the account can install a
  new owner first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xd2a50bd133a8cc66f383788eb83045efe76dc25f'
  name:
  project:
  label:
  code: decompiled
  code_url: code/de219dbf4e31cdd568b8d599cf04d7174a400191fa879af7665f182feaf72d6c.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Install this validator again with a new owner key before the old owner's account takes real code.
evidence_level: bytecode
sources:
- who: skylenet:T-01a29136-bee6-748f-af52-d3fa5856667e
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: module installed as a validator on a live account (isModuleInstalled true at the block); the key is recovered with plain ECDSA inside validateUserOp, where no vouch can be set (unfixed: no-vouch); every check re-ran ok on the node; INFORMATIONAL migration notice per the protocol-change rubric; no duplicate card for this address and pattern"
  claims: "7d8cacd06c598d6b88789bdbd96e75ded856fee383cba1a5c004d8710c711a03"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: module installed as a validator on a live account (installed); the key is recovered with plain ECDSA inside validateUserOp, where no vouch can be set (unfixed: no-vouch); the account can uninstall it and install it again with a new key (reinstall, uninstall), which backs the action; every check re-ran ok; INFORMATIONAL migration notice"
  claims: "54c0c0955696a943cf204aa8a77439ff0696c7a9d1db91544a8cad2081daabe5"
related: []
unfixed: no-vouch
checks:
- id: installed
  call: "0xcc271c421761664a3ba3afa63a7faf2668f7c852"
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args: [1, "0xd2a50bd133a8cc66f383788eb83045efe76dc25f", "0x"]
  is: true
  says: account 0xcc27…c852 has this module installed as a validator at the block
  for: [notes]
- id: recover
  bytecode: '0xd2a50bd133a8cc66f383788eb83045efe76dc25f'
  has: 60015afa
  says: validation calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL) and accepts only the stored
    owner
  for:
  - what
  - evidence-1
  - justification
- id: validate-selector
  selector: '0xd2a50bd133a8cc66f383788eb83045efe76dc25f'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: validateUserOp is in the deployed code, so the check runs in the account's user-operation validation
  for:
  - what
  - notes
- id: storage-view
  selector: '0xd2a50bd133a8cc66f383788eb83045efe76dc25f'
  fn: ecdsaValidatorStorage(address)
  says: the stored owner per account is readable, under the same storage name as the Kernel-style validators
  for:
  - what
  - notes
- id: reinstall
  selector: '0xd2a50bd133a8cc66f383788eb83045efe76dc25f'
  fn: onInstall(bytes)
  says: the validator takes a new owner key when an account installs it again (onInstall)
  for:
  - action
- id: uninstall
  selector: '0xd2a50bd133a8cc66f383788eb83045efe76dc25f'
  fn: onUninstall(bytes)
  says: an account can uninstall the validator to clear its old key (onUninstall)
  for:
  - action
---
## What happens

Accounts install this minimal validator so one stored owner key signs their user operations. Validation recovers the signature with plain ECDSA and accepts only the owner stored for the calling account. Once that owner's account takes real code, the account stops validating.

## Evidence

- The [decompiled code](code/de219dbf4e31cdd568b8d599cf04d7174a400191fa879af7665f182feaf72d6c.sol) recovers with the ecrecover precompile and accepts only the key stored for the calling account; the deployed bytes are on [Etherscan](https://etherscan.io/address/0xd2a50bd133a8cc66f383788eb83045efe76dc25f#code).

## Reviewer notes

### Mechanism

validateUserOp (selector 0x97003203) recovers `ecrecover(userOpHash, v, r, s)` (the one staticcall in the 1,635-byte
runtime code) and accepts only when the recovered address equals `ecdsaValidatorStorage[msg.sender]`, the same
storage name the Kernel-style validators use; a helper reverts with "not owner" on a mismatch. The module's
ERC-1271 answer (selector 0xf551e2ee) makes the same plain comparison. onInstall sets the owner for the calling
account and onUninstall clears it, so the account replaces the owner by uninstalling and installing again. The
check runs where the owner's code cannot have run first, so no vouch helps (`unfixed: no-vouch`).

### Checks

- eth_getCode at block 26,660,000: 1,635 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0xd2a50bd133a8cc66f383788eb83045efe76dc25f: not verified; heimdall 0.9.2
  decompilation added under code/
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- ruled out: a second staticcall; the runtime code makes exactly one (the ecrecover call)

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845, read in #3855 (installed on 3 accounts by the block,
  XATU logs).
- 2026-12-20: confirmed by a second reader (#3908): every fact and check re-run at block 26,660,000; the module is installed as a validator on account 0xcc271c421761664a3ba3afa63a7faf2668f7c852 (isModuleInstalled); its recovery runs in validateUserOp, where no vouch can be set.
