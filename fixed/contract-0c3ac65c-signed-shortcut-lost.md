---
id: contract-0c3ac65c-signed-shortcut-lost
format: 2
title: Smart account's admin loses signed operations if its key account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the admin's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c3ac65c049e8d0fe8357df6d659f75972e8d718'
  code: bytecode
  code_url: https://etherscan.io/address/0x0c3ac65c049e8d0fe8357df6d659f75972e8d718#code
  proxy_of: '0x0f8705688ac8cf7829c1387331bf048e9af65c6c'
  copies: 35
  family: 58e131b579dcd834526685594e32c136
value:
  usd: 154
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the account directly once the admin takes real code, or send its signed operations from a wallet that vouches.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x0f8705688ac8cf7829c1387331bf048e9af65c6c'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the implementation recovers signatures with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: validate
  selector: '0x0f8705688ac8cf7829c1387331bf048e9af65c6c'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the code has ERC-4337 validateUserOp
  for:
  - what
- id: erc1271
  selector: '0x0f8705688ac8cf7829c1387331bf048e9af65c6c'
  fn: isValidSignature(bytes32,bytes)
  says: the code answers ERC-1271 isValidSignature
  for:
  - what
- id: exec
  selector: '0x0f8705688ac8cf7829c1387331bf048e9af65c6c'
  fn: execute(address,uint256,bytes)
  says: the code has execute
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec-msg
  bytecode: '0x0f8705688ac8cf7829c1387331bf048e9af65c6c'
  has: 4163636f756e743a206e6f742061646d696e206f7220456e747279506f696e74
  says: execute accepts an admin or the entry point as caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ep
  call: '0x0c3ac65c049e8d0fe8357df6d659f75972e8d718'
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the account uses the ERC-4337 v0.6 entry point
  for:
  - action
  - what
- id: admins
  call: '0x0c3ac65c049e8d0fe8357df6d659f75972e8d718'
  fn: getAllAdmins()(address[])
  is:
  - '0x766d98c1fdd49e260f23202841ce54b1352dcbf7'
  says: the account has one admin
  for:
  - justification
  - what
- id: validate-sel
  bytecode: '0x0f8705688ac8cf7829c1387331bf048e9af65c6c'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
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
- who: r-0c3ac65c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: 45-byte clone of an unverified thirdweb-style smart account (0x0f870568): its one admin (an EOA,
    nonce 0) signs user operations and ERC-1271 answers by ECDSA, but execute also takes the admin''s direct call,
    so an admin with real code loses only the signed shortcut: moved from rotate-signer-before-migrating to signed-shortcut-lost,
    INFORMATIONAL PQ-19. Holds 0.085 ETH. Stays a candidate (decompiled). The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that pass on the node: ECDSA recovery, validateUserOp, isValidSignature, execute open to an admin or the entry point, the v0.6 entry point and one admin with no code (getAllSigners is empty). A signed path is lost while the admin can still call execute directly, so PQ-19 as an INFORMATIONAL migration notice with impact liveness is correct."
  claims: "dfc5817a6d9cacceca52d94161f4ffb57aeb9c970102382d57a80f004a5abc15"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the admin by plain ECDSA in the bundler's transaction; the admin's code cannot run first, so no vouch can be set; unfixed no-vouch holds."
  claims: "00c00360263228889251662c2c142d86feaabb5a3aea0c690ba5f550a6ec062b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "600be407808601b4ea4487f61228f5a08b64a7f6d679278342708095d8713f6e"
related: []
---

## What happens

This smart account accepts entry-point operations and signature checks for apps when ECDSA recovers its admin, who can also call execute directly. If the admin's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- [Account code](https://etherscan.io/address/0x0f8705688ac8cf7829c1387331bf048e9af65c6c#code) recovers signatures with ECDSA and lets an admin or the entry point call execute.

## Reviewer notes

### Mechanism

Minimal clone of an unverified thirdweb-style account implementation. validateUserOp (0x3a871cdd) and isValidSignature (0x1626ba7e) recover the signer with OpenZeppelin ECDSA (revert string 'ECDSA: invalid signature') and accept it when it is an admin or an active signer. At the block the account has one admin and no signers (getAllAdmins, getAllSigners). execute (0xb61d27f6) accepts the entry point or an admin as msg.sender ('Account: not admin or EntryPoint.'), and setAdmin (0x4b0bddd2) is callable by an admin directly ('AccountPermissions: caller is not an admin').

### Checks

- Header facts: this address alone, at block 26,438,999; 35 addresses run this code.
- Ruled out: ERC-1271 for an admin with code: the decompiled isValidSignature and validateUserOp make no call to the recovered address.
- Ruled out: A fixed gas for the recovery: the scanner records no constant gas for this code.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
