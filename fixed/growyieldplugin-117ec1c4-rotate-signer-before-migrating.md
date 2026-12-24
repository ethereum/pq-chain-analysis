---
id: growyieldplugin-117ec1c4-rotate-signer-before-migrating
format: 2
title: Grow yield plugin refuses a policy owner that moves to real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if an owner's account takes real code; it can send the operation itself, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x117ec1c4ffb8e7a5102725b90185cede4054142f'
  name: GrowYieldPlugin
  project: grow
  code: verified
  code_url: https://etherscan.io/address/0x117ec1c4ffb8e7a5102725b90185cede4054142f#code
  copies: 2
  family: 5710028b0e099bf93867b99404ef4ede
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Have each account uninstall and reinstall the plugin with a new owner list before an owner's account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x117ec1c4ffb8e7a5102725b90185cede4054142f'
  file: src/GrowYieldPlugin.sol
  lines:
  - 201
  - 203
  has: ECDSA.tryRecoverCalldata(digest, userOp.signature);
  says: the user operation's signature is recovered with ECDSA and the address must be an owner of the sending account
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: isowner
  source: '0x117ec1c4ffb8e7a5102725b90185cede4054142f'
  file: src/GrowYieldPlugin.sol
  lines:
  - 136
  - 143
  has: function isOwner(address account, address owner) public view returns (bool) {
  says: owners are a stored list per account
  for:
  - evidence-1
  - what
- id: add
  source: '0x117ec1c4ffb8e7a5102725b90185cede4054142f'
  file: src/GrowYieldPlugin.sol
  lines:
  - 112
  - 115
  has: _addOwner(msg.sender, owner);
  says: the account adds an owner to its own list
  for:
  - justification
- id: remove
  source: '0x117ec1c4ffb8e7a5102725b90185cede4054142f'
  file: src/GrowYieldPlugin.sol
  lines:
  - 117
  - 134
  has: function removeOwner(address owner) external {
  says: the account removes an owner from its own list
  for:
  - justification
- id: no1271
  source: '0x117ec1c4ffb8e7a5102725b90185cede4054142f'
  file: src/GrowYieldPlugin.sol
  line: 238
  has: return ERC1271_INVALID;
  says: validateSignature always refuses
  for:
  - what
- id: no1271a
  bytecode: '0x117ec1c4ffb8e7a5102725b90185cede4054142f'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: no1271b
  bytecode: '0x117ec1c4ffb8e7a5102725b90185cede4054142f'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is not in the code
  for:
  - what
- id: entity
  call: '0x117ec1c4ffb8e7a5102725b90185cede4054142f'
  fn: policyEntityId(address)(uint32)
  args:
  - '0xa4e133ebbb8b459875dba55410d1b3a9a839c1b6'
  is: '1'
  says: the account has the policy installed
  for:
  - what
- id: owner0
  call: '0x117ec1c4ffb8e7a5102725b90185cede4054142f'
  fn: ownerCount(address)(uint8)
  args:
  - '0xa4e133ebbb8b459875dba55410d1b3a9a839c1b6'
  is: '1'
  says: the account has one policy owner
  for:
  - what
- id: ownerat
  call: '0x117ec1c4ffb8e7a5102725b90185cede4054142f'
  fn: ownerAt(address,uint256)(address)
  args:
  - '0xa4e133ebbb8b459875dba55410d1b3a9a839c1b6'
  - '0'
  is: '0x5F6694c633DfB3f8Dc46791CF34A70643515422D'
  says: the account's policy owner
  for:
  - what
- id: ownercode
  code: '0x5f6694c633dfb3f8dc46791cf34a70643515422d'
  is: empty
  says: the account's policy owner has no code
  for:
  - what
- id: team
  source: '0x117ec1c4ffb8e7a5102725b90185cede4054142f'
  file: src/GrowYieldPlugin.sol
  line: 37
  has: security@getgrowapp.co
  says: the verified source names Grow as its team
  for:
  - project
- id: exec-denied
  call: '0xa4e133ebbb8b459875dba55410d1b3a9a839c1b6'
  data: '0xb61d27f6000000000000000000000000117ec1c4ffb8e7a5102725b90185cede4054142f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000247065cb48000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000'
  from: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  reverts_with: '0xfa06f06e000000000000000000000000117ec1c4ffb8e7a5102725b90185cede4054142f'
  says: the account's execute, called by its EntryPoint, refuses to call addOwner on the plugin (PluginCallDenied)
  for:
  - action
  - evidence-2
- id: remove-denied
  call: '0xa4e133ebbb8b459875dba55410d1b3a9a839c1b6'
  data: '0xb61d27f6000000000000000000000000117ec1c4ffb8e7a5102725b90185cede4054142f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000024173825d90000000000000000000000005f6694c633dfb3f8dc46791cf34a70643515422d00000000000000000000000000000000000000000000000000000000'
  from: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  reverts_with: '0xfa06f06e000000000000000000000000117ec1c4ffb8e7a5102725b90185cede4054142f'
  says: the account's execute refuses to call removeOwner on the plugin (PluginCallDenied)
  for:
  - action
  - evidence-2
- id: batch-denied
  call: '0xa4e133ebbb8b459875dba55410d1b3a9a839c1b6'
  data: '0x34fcd5be000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000117ec1c4ffb8e7a5102725b90185cede4054142f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000247065cb48000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000'
  from: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  reverts_with: '0xfa06f06e000000000000000000000000117ec1c4ffb8e7a5102725b90185cede4054142f'
  says: the account's executeBatch also refuses to call the plugin (PluginCallDenied)
  for:
  - evidence-2
- id: reinstall
  tx: '0x6f26997c1206a5948b889b0ffbf5e89b07e943e7ffc426eebd3ca21a16a3def0'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: the account's user operation installing the plugin with its owner list succeeded
  for:
  - action
  - evidence-2
- id: src-install
  source: '0x117ec1c4ffb8e7a5102725b90185cede4054142f'
  file: src/GrowYieldPlugin.sol
  lines:
  - 251
  - 253
  has: _addOwner(msg.sender, initialOwners[i]);
  says: onInstall sets the installing account's owner list
  for:
  - action
  - evidence-2
- id: src-uninstall
  source: '0x117ec1c4ffb8e7a5102725b90185cede4054142f'
  file: src/GrowYieldPlugin.sol
  line: 259
  has: _clearAccountConfig(msg.sender);
  says: onUninstall clears the account's owners
  for:
  - action
  - evidence-2
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0xa4e133ebbb8b459875dba55410d1b3a9a839c1b6'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: "account 0xa4e133eb..., whose operations this module validates, trusts EntryPoint v0.6"
  for: [what]
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-117ec1c4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action and evidence-2: the account in use cannot call addOwner/removeOwner (its execute and executeBatch
    revert PluginCallDenied for the plugin); the card should tell the account to uninstall the plugin and install
    it again with the new owner list (the card was edited after this answer)'
- who: reader-74, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GrowYieldPlugin (verified): validateUserOp accepts a user operation only when ECDSA recovers
    one of the account''s stored owners (lines 201-203); validateSignature always returns 0xffffffff and no ERC-1271
    selector in either form. Migration notice under PQ-17, INFORMATIONAL (re-rated from the study''s LOW). The refuter
    objected that the account in use cannot call addOwner or removeOwner (its execute and executeBatch revert PluginCallDenied,
    read twice); I rewrote the action and evidence-2 to reinstalling the plugin with a new owner list (onInstall
    lines 251-253, onUninstall 259, and the account''s successful install transaction) and added the refuter''s
    checks. project grow rests on the verified source''s security contact.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp (GrowYieldPlugin.sol:201-203) recovers with ECDSA against stored per-account owners; validateSignature returns 0xffffffff; owners change by reinstall"
  claims: "d844505314e5c494ca1ceb00c6e91ef563147c8b8b8ecfaab967f9c189f35b2c"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "b2832cdab9d050a4c6a66bd574bed284f27d072a27643fab71437ce3c1a57f78"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "b456d08da5472fd04aa0a7951a2bbfc290bd17a1228023de075e565c2f905e5d"
related: []
---

## What happens

This plugin lets a smart account run yield operations when one of its policy owners signs them with ECDSA. If an owner's account takes real code, it can send the operation to EntryPoint v0.6 itself, so its wallet runs first and vouches. The account can also reinstall the plugin with new owners.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x117ec1c4ffb8e7a5102725b90185cede4054142f#code) recovers the signature with ECDSA and accepts it only if the address is one of the account's owners.
- [onInstall](https://etherscan.io/address/0x117ec1c4ffb8e7a5102725b90185cede4054142f#code) sets an account's owners; the account in use cannot call addOwner or removeOwner, so it changes them by reinstalling the plugin.

## Reviewer notes

### Mechanism

validateUserOp (GrowYieldPlugin.sol lines 177-207) and the legacy userOpValidationFunction (266-291) check the policy, then recover the signature over an EIP-712 digest with ECDSA.tryRecoverCalldata and accept it only if isOwner(account, recovered). Owners are stored per account (up to 8). addOwner (112-115) and removeOwner (117-134) key on msg.sender, but the account in use (a modular account) refuses to call a plugin: its execute and executeBatch revert PluginCallDenied. It changes owners by onUninstall (259) and onInstall with a new list (251-253), as its install transaction did. validateSignature always returns 0xffffffff (232-239), so the plugin has no ERC-1271 path. At the block, account 0xa4e133ebbb8b459875dba55410d1b3a9a839c1b6 has entity id 1 and one owner, 0x5f6694c633dfb3f8dc46791cf34a70643515422d, which has no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: validateSignature returns 0xffffffff, and neither 0x1626ba7e nor 0b135d3f is in the runtime code.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ecrecover call that forwards all gas; no replay of this address fails under EIP-8151 in the dossier.
- Ruled out: the plugin locking funds: it holds no ETH, and the account keeps its own validation to act or uninstall the plugin.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
