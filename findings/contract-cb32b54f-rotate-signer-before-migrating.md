---
id: contract-cb32b54f-rotate-signer-before-migrating
format: 2
title: A two-step owner validator stops validating once its owner's account takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when the stored owner's account takes real code; the owner can hand over first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xcb32b54f5e88d4188ec3a2a0521ddc177992d997'
  name:
  project:
  label:
  code: decompiled
  code_url: code/05ec9c6b09825b24317935387d33958726212ced71289dc24f68d06818769916.sol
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
action: Propose a new owner and have it accept before the old owner's account takes real code.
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
  claims: "33f560ce53ced779a194d73ab80b35f4e5ce2864b13f01698c1104382d4bea17"
related: []
unfixed: no-vouch
checks:
- id: installed
  call: "0x5c295c94f9e9c879536cd1fd9aa9f681eee58490"
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args: [1, "0xcb32b54f5e88d4188ec3a2a0521ddc177992d997", "0x"]
  is: true
  says: account 0x5c29…8490 has this module installed as a validator at the block
  for: [notes]
- id: recover
  bytecode: '0xcb32b54f5e88d4188ec3a2a0521ddc177992d997'
  has: 60015afa
  says: validation calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL) and accepts only the stored
    owner
  for:
  - what
  - evidence-1
  - justification
- id: selector-validate
  selector: '0xcb32b54f5e88d4188ec3a2a0521ddc177992d997'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: validateUserOp is in the deployed code, so the check runs in the account's user-operation validation
  for:
  - what
  - notes
- id: selector-propose
  selector: '0xcb32b54f5e88d4188ec3a2a0521ddc177992d997'
  fn: proposeOwner(address)
  says: the two-step owner change starts with proposeOwner
  for:
  - action
  - justification
- id: selector-accept
  selector: '0xcb32b54f5e88d4188ec3a2a0521ddc177992d997'
  fn: acceptOwner(address)
  says: the proposed owner completes the change with acceptOwner
  for:
  - action
  - justification
- id: selector-owner
  selector: '0xcb32b54f5e88d4188ec3a2a0521ddc177992d997'
  fn: ownerOf(address)
  says: the stored owner per account is readable
  for:
  - notes
---
## What happens

Accounts install this minimal validator so one stored owner key signs their user operations; the owner changes only by a two-step handover. Validation recovers the signature with plain ECDSA and accepts only the stored owner. Once that owner's account takes real code, the account stops validating.

## Evidence

- The [decompiled code](code/05ec9c6b09825b24317935387d33958726212ced71289dc24f68d06818769916.sol) recovers with the ecrecover precompile and accepts only the key stored for the calling account; the deployed bytes are on [Etherscan](https://etherscan.io/address/0xcb32b54f5e88d4188ec3a2a0521ddc177992d997#code).

## Reviewer notes

### Mechanism

validateUserOp (selector 0x97003203) requires `msg.sender == userOp.sender`, reads a 20-byte owner from storage for
the calling account, then recovers `ecrecover(userOpHash, v, r, s)` (the single staticcall in the runtime code) and
accepts only the stored owner; the same comparison serves the module's ERC-1271 answer (selector 0xf551e2ee returns
the magic value only for the stored owner). The owner changes by proposeOwner (from the account) and acceptOwner
(from the proposed owner), so the handover needs both sides before the old owner migrates. The check runs where the
owner's code cannot have run first, so no vouch helps (`unfixed: no-vouch`). A second address runs the same
runtime bytes and is carded separately (contract-e7f8264a).

### Checks

- eth_getCode at block 26,660,000: 1,938 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0xcb32b54f5e88d4188ec3a2a0521ddc177992d997: not verified; heimdall 0.9.2
  decompilation added under code/
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- ruled out: a second staticcall; the runtime code makes exactly one (the ecrecover call)

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845, read in #3855 (installed on 18 accounts by the block,
  XATU logs).
- 2026-12-20: confirmed by a second reader (#3908): every fact and check re-run at block 26,660,000; the module is installed as a validator on account 0x5c295c94f9e9c879536cd1fd9aa9f681eee58490 (isModuleInstalled); its recovery runs in validateUserOp, where no vouch can be set.
