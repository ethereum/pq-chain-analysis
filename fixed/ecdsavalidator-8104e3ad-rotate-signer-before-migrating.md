---
id: ecdsavalidator-8104e3ad-rotate-signer-before-migrating
format: 2
title: Kernel owners must replace their key here before moving to real code
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8104e3ad430ea6d354d013a6789fdfc71e671c43'
  name: ECDSAValidator
  code: verified
  code_url: https://etherscan.io/address/0x8104e3ad430ea6d354d013a6789fdfc71e671c43#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Tell Kernel owners to change their account's root validator or owner before moving their own accounts to
  real code.
evidence_level: source
checks:
- id: store
  source: '0x8104e3ad430ea6d354d013a6789fdfc71e671c43'
  file: src/validator/ECDSAValidator.sol
  line: 56
  has: address owner = ecdsaValidatorStorage[msg.sender].owner;
  says: validateUserOp reads the owner stored for the calling account
  for:
  - what
  - whose
- id: recover-op
  source: '0x8104e3ad430ea6d354d013a6789fdfc71e671c43'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 56
  - 66
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: validateUserOp accepts only when ECDSA recovers the stored owner from the hash or its eth-signed form
  for:
  - evidence-1
  - justification
  - what
- id: recover-sig
  source: '0x8104e3ad430ea6d354d013a6789fdfc71e671c43'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 75
  - 84
  has: if (owner == ECDSA.recover(hash, sig)) {
  says: isValidSignatureWithSender accepts only when ECDSA recovers the stored owner
  for:
  - evidence-1
  - what
- id: install
  source: '0x8104e3ad430ea6d354d013a6789fdfc71e671c43'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 26
  - 31
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  says: onInstall stores the owner the calling account gives
  for:
  - action
  - justification
- id: uninstall
  source: '0x8104e3ad430ea6d354d013a6789fdfc71e671c43'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 33
  - 36
  has: delete ecdsaValidatorStorage[msg.sender];
  says: onUninstall deletes the calling account's owner, so a new one can be installed
  for:
  - action
  - justification
- id: rotate-root
  selector: '0xd830d15d3dc0c269f3dbaa0f3e8626d33cfdabe1'
  fn: changeRootValidator(bytes21,address,bytes,bytes)
  says: the Kernel implementation has changeRootValidator
  for:
  - action
  - justification
- id: root
  call: '0x77c96623065dcdb53e8bc629a624a0dd1d4db643'
  fn: rootValidator()(bytes21)
  is: '0x018104e3ad430ea6d354d013a6789fdfc71e671c43'
  says: the Kernel account's root validator is this module
  for:
  - evidence-2
- id: owner
  call: '0x8104e3ad430ea6d354d013a6789fdfc71e671c43'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0x77c96623065dcdb53e8bc629a624a0dd1d4db643'
  is: '0x2b6e03a177563bdc625a6557200b7922e0b25cec'
  says: the owner stored for that account
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x77c96623065dcdb53e8bc629a624a0dd1d4db643'
  is: '127087105328393673'
  says: the Kernel account holds 0.127 ETH; the module holds none
  for:
  - evidence-2
  - whose
- id: direct-owner
  call: '0x77c96623065dcdb53e8bc629a624a0dd1d4db643'
  data: '0xe9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000034000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2b6e03a177563bdc625a6557200b7922e0b25cec'
  reverts: true
  says: the owner's direct call to execute (a plain call, no value) reverts
  for:
  - evidence-2
  - what
- id: direct-other
  call: '0x77c96623065dcdb53e8bc629a624a0dd1d4db643'
  data: '0xe9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000034000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'ECDSAValidator: sender is not owner'
  says: the same call from another sender is refused by this module's preCheck
  for:
  - evidence-2
- id: direct-self
  call: '0x77c96623065dcdb53e8bc629a624a0dd1d4db643'
  data: '0xe9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000034000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x77c96623065dcdb53e8bc629a624a0dd1d4db643'
  is: 0x
  says: the same execute call succeeds when the account calls itself, so the call data is valid
  for:
  - evidence-2
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: "account-code"
  storage: "0x77c96623065dcdb53e8bc629a624a0dd1d4db643"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d830d15d3dc0c269f3dbaa0f3e8626d33cfdabe1"
  says: "that Kernel account runs the code at 0xd830d15d"
  for:
  - notes
- id: "trusted-entrypoint"
  bytecode: "0xd830d15d3dc0c269f3dbaa0f3e8626d33cfdabe1"
  has: "71727de22e5e9d8baf0edac6f37da032"
  says: "the account's code names EntryPoint v0.7"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.7 takes handleOps from a caller with code"
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8104e3ad, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: an owner that migrates unprepared leaves its Kernel account with no working path (userOps
    and ERC-1271 need its ECDSA signature, its direct execute reverts), so impact should be funds-locked, not liveness'
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ZeroDev ECDSAValidator: a Kernel account''s operations and ERC-1271 signatures pass only when ECDSA
    recovers the owner stored for that account. PQ-17, INFORMATIONAL: the owner changes its owner or root validator
    before its account takes real code. The refuter agreed on every part but impact: it argues funds-locked, because
    on the live Kernel 0x77c96623 the owner''s direct execute reverts and the account holds 0.127 ETH. That turns
    on the card''s open question, whether the account has another validator installed, which no allowed read settles;
    the card stays a candidate with that question and impact liveness until it is answered.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp and isValidSignatureWithSender accept only ECDSA.recover == stored owner (ECDSAValidator.sol:56-84); owner's direct execute reverts on the node; onUninstall/onInstall rotate"
  claims: "0ecd82b71916bf6238ec79b0cb46c55806ce1bf3b0e1a3bc2d5196621b53cda2"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover-op and recover-sig re-read at the block: both functions accept only ECDSA.recover == the stored owner, and the live-Kernel checks (root, owner, direct reverts) all matched"
  claims: "0ecd82b71916bf6238ec79b0cb46c55806ce1bf3b0e1a3bc2d5196621b53cda2"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the module's validateUserOp recovers the stored owner; the owner is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "b6b5f7049bad9a0e602c44f165c2062b2e6c635fcc1e658f71e2a5ee28ae710a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner signs for its own account and can send handleOps itself on EntryPoint v0.7, so its wallet vouches first: covered."
  claims: "05a76ef24854ce611a5deb79e56c6a69cd9ab7c3608eb33804761f39f2a896ba"
related: []
---

## What happens

This module approves a Kernel account's operations and signatures only when ECDSA recovers the owner it stores for that account. An owner whose account takes real code can send its operation itself through EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x8104e3ad430ea6d354d013a6789fdfc71e671c43#code) and isValidSignatureWithSender accept only when ECDSA recovers the account's stored owner.
- [A Kernel account](https://etherscan.io/address/0x77c96623065dcdb53e8bc629a624a0dd1d4db643) that holds ETH uses it as root validator, and refuses its owner's direct call to execute.

## Reviewer notes

### Mechanism

onInstall (lines 26-31) stores the owner the calling account gives, once; onUninstall (lines 33-36) deletes it. validateUserOp (lines 50-67) and isValidSignatureWithSender (lines 69-85) recover the raw hash and then its eth-signed form with solady ECDSA.recover, which reverts when the precompile returns nothing, and accept only the stored owner; there is no ERC-1271 branch. Kernel 0.3.2 account 0x77c96623065dcdb53e8bc629a624a0dd1d4db643 (implementation 0xd830d15d3dc0c269f3dbaa0f3e8626d33cfdabe1) has this module as root validator and the empty account 0x2b6e03a177563bdc625a6557200b7922e0b25cec as owner, and holds 0.127 ETH. At the block, preCheck called from that account with the owner as sender returns, yet the owner's direct execute on the account reverts with empty data, while another sender gets 'ECDSAValidator: sender is not owner'; this module's postCheck takes (bytes,bool,bytes), a selector the Kernel implementation does not contain, which is the likely cause. So an owner that takes real code acts only through operations its wallet vouches for. The account can rotate first through a user operation the owner signs: changeRootValidator, installValidations or uninstallValidation on the Kernel, and onUninstall then onInstall here with a new owner. The owner can send handleOps itself on EntryPoint v0.7, which takes a caller with code, so its own wallet runs first and vouches for its signature: covered by the amended text.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct-call path (a signed shortcut): the owner's execute on account 0x77c96623... reverts at the block, so the preCheck hook does not keep the owner in.
- Ruled out: an ERC-1271 path for an owner with code: validateUserOp and isValidSignatureWithSender only compare ECDSA recoveries (lines 50-85).
- Ruled out: a break with nobody migrating: the replay of 0xf8664ebe... succeeds under EIP-8151 alone; its signer_code run put code at 0xcecb69f8..., which is the raw-hash recovery, not the stored owner 0x2b6e03a1..., so that revert is not cited.
- Ruled out: funds held by the module: it holds nothing; the Kernel accounts hold them.
- Ruled out: unused code: the module is called directly as the root validator of a live Kernel account (EntryPoint transaction 0xf8664ebe..., block 26,416,258).

### Questions

- Does account 0x77c96623065dcdb53e8bc629a624a0dd1d4db643 have any validator besides this root module (Kernel validator install logs)? If none, an owner that moves to real code unprepared locks its ETH, and impact should be funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
