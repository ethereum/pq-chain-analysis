---
id: contract-cb32b54f-rotate-signer-before-migrating
format: 2
title: A two-step owner validator stops validating once its owner's account takes code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the stored owner''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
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
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.8 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The stored owner signs for its own account, which trusts EntryPoint v0.8; it can send handleOps itself, so its wallet vouches first: covered."
  claims: "46d5b953c4ab335bf947f65115c535da9e48f400dabe89b1a03a422aa1bdf055"
related: []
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
- id: "entrypoint"
  call: "0x5c295c94f9e9c879536cd1fd9aa9f681eee58490"
  fn: "entryPoint()(address)"
  is: "0x4337084d9e255ff0702461cf8895ce9e3b5ff108"
  says: "the account trusts EntryPoint v0.8"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x4337084d9e255ff0702461cf8895ce9e3b5ff108"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.8 takes handleOps from a caller with code"
  for:
  - what
  - justification
- id: "amended"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
---
## What happens

Accounts install this validator so one stored owner key signs their operations; a two-step handover changes it. Validation accepts only that owner's ECDSA signature. An owner whose account takes real code can send its operation itself through EntryPoint v0.8, so its wallet runs first and vouches.

## Evidence

- The [decompiled code](code/05ec9c6b09825b24317935387d33958726212ced71289dc24f68d06818769916.sol) recovers with the ecrecover precompile and accepts only the key stored for the calling account; the deployed bytes are on [Etherscan](https://etherscan.io/address/0xcb32b54f5e88d4188ec3a2a0521ddc177992d997#code).

## Reviewer notes

### Mechanism

validateUserOp (selector 0x97003203) requires `msg.sender == userOp.sender`, reads a 20-byte owner from storage for
the calling account, then recovers `ecrecover(userOpHash, v, r, s)` (the single staticcall in the runtime code) and
accepts only the stored owner; the same comparison serves the module's ERC-1271 answer (selector 0xf551e2ee returns
the magic value only for the stored owner). The owner changes by proposeOwner (from the account) and acceptOwner
(from the proposed owner), so the handover needs both sides before the old owner migrates. The owner can send handleOps itself on EntryPoint v0.8, so its own wallet runs first and vouches for its signature. A second address runs the same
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
- 2026-12-24: #5006: re-judged by the owner's self-bundling ruling of 2026-12-23 and moved to fixed/: the owner signs the operation and can send EntryPoint v0.8 handleOps itself, so its own wallet runs first and vouches.
