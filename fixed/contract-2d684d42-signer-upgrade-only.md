---
id: contract-2d684d42-signer-upgrade-only
format: 2
title: Smart account's owner must upgrade it before moving its key to real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d684d42b6fa8d1d6aac9b8a5ed2742c86f33203'
  code: bytecode
  code_url: https://etherscan.io/address/0x2d684d42b6fa8d1d6aac9b8a5ed2742c86f33203#code
  proxy_of: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Upgrade the account to code that accepts a new owner, or move its funds out, before the owner key's account
  takes real code.
evidence_level: bytecode
checks:
- id: proxy
  storage: '0x2d684d42b6fa8d1d6aac9b8a5ed2742c86f33203'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000056d3544eb3aa0b4520b2985b45f8b78317b9c747'
  says: the address is an EIP-1967 proxy to implementation 0x56d3544e
  for:
  - notes
- id: owner
  storage: '0x2d684d42b6fa8d1d6aac9b8a5ed2742c86f33203'
  slot: '0x1'
  is: '0x00000000000000000000538bbcc960d952edc17a5c7d3cfd00e35b08144c0001'
  says: slot 1 holds the owner 0x538bbcc9 above the initialized flag (1)
  for:
  - justification
  - what
  - whose
- id: compare
  bytecode: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  has: 60015462010000900473ffffffffffffffffffffffffffffffffffffffff908116911614
  says: the recovered address is compared with the owner read from slot 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a static call to precompile 1 with all remaining gas
  for:
  - what
- id: ep-only
  bytecode: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  has: 3373ffffffffffffffffffffffffffffffffffffffff7f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d27891614
  says: the account requires the EntryPoint v0.6 as caller
  for:
  - what
- id: ep-msg
  bytecode: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  has: 6163636f756e743a206e6f742066726f6d20456e747279506f696e74
  says: 'the revert text ''account: not from EntryPoint'' is in the code'
  for:
  - notes
- id: self-upgrade
  bytecode: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  has: '333014'
  says: the account's own functions (upgrade included) require the account itself as caller
  for:
  - action
  - justification
- id: upgrade-sel
  selector: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  fn: upgradeTo(address)
  says: the implementation has an upgrade function
  for:
  - action
- id: only-init-sets-owner
  selector: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  fn: initialize(address)
  says: the owner is set by initialize, which slot 1 shows already done
  for:
  - evidence-1
  - justification
- id: no-transfer-ownership
  selector: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  fn: transferOwnership(address)
  absent: true
  says: the code has no owner transfer function
  for:
  - evidence-1
- id: no-1271
  selector: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account does not answer ERC-1271
  for:
  - notes
- id: owner-eoa
  code: '0x538bbcc960d952edc17a5c7d3cfd00e35b08144c'
  is: empty
  says: the owner key's account has no code today
  for:
  - what
  - whose
- id: owner-nonce
  nonce: '0x538bbcc960d952edc17a5c7d3cfd00e35b08144c'
  is: 0
  says: the owner key has never sent a transaction itself; it signs user operations
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2d684d42b6fa8d1d6aac9b8a5ed2742c86f33203'
  is: 6878962940049
  says: the account holds about 0.0000069 ETH
  for:
  - what
  - whose
- id: split-owner
  call: '0x2d684d42b6fa8d1d6aac9b8a5ed2742c86f33203'
  fn: getSplitPay(address)(uint256)
  args:
  - '0x538bbcc960d952edc17a5c7d3cfd00e35b08144c'
  is: 0
  says: the owner has no split-pay allowance to pull from
  for:
  - notes
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x2d684d42b6fa8d1d6aac9b8a5ed2742c86f33203'
  - 0
  is: 6
  says: the EntryPoint has run six user operations of this account
  for:
  - evidence-2
- id: tx
  tx: '0x3f43b6cec1e10afc3e039ba3142ab1170adb68292e73b1c262cf451fe56ca3d0'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: the transaction of 17 December 2025 went to the EntryPoint and succeeded
  for:
  - evidence-2
- id: userop
  logs: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - null
  - '0x0000000000000000000000002d684d42b6fa8d1d6aac9b8a5ed2742c86f33203'
  from: 24034558
  to: 24034558
  count: 1
  has: '00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000'
  says: the EntryPoint logged one validated user operation (nonce 5) of this account in block 24,034,558, with success
    false
  for:
  - evidence-2
- id: validate-sel
  bytecode: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: entrypoint-used
  call: '0x2d684d42b6fa8d1d6aac9b8a5ed2742c86f33203'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: "the account trusts EntryPoint v0.6"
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
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r11-2d684d42, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC-4337 account proxy of 0x56d3544e (unverified), in use: user operations need the owner''s
    ECDSA signature, no ERC-1271, no direct owner execute, no owner setter; only an owner-signed upgrade replaces
    the key. PQ-17 migration notice, INFORMATIONAL from HIGH, funds-locked; bytecode, candidate. Same judgment as
    contract-e13df91f-signer-upgrade-only. Refuter agrees.'
- who: "reader-11"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode validateUserOp recovers the owner, no 1271; owner's direct execute and upgradeTo revert; owner written only by initialize"
  claims: "5a6a6069bef6b5434e1a820b98a53ed0537844a62a9074c721d709c50d7e147c"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "d6302cebe6f70a796d4355a02d2287ab5413336a055eefa968298b704b097aef"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block, including the cited operation whose recovery returns the stored owner. validateUserOp (EntryPoint-only) recovers the owner's ECDSA signature and compares it with the stored owner; no ERC-1271 selector, execute and executeBatch take only the EntryPoint, upgradeTo self-only, no owner setter, so the key is never recovered where the owner's code could have run first and no vouch can be set: unfixed no-vouch holds."
  claims: "976adeb7a7bda2cc63e579bda7a175b34d928d9a2b17611d83d2e9ea5d5e1b3f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.6 itself; its own wallet runs first in that transaction and vouches for its signature."
related: []
---

## What happens

This ERC-4337 smart account runs calls only through the EntryPoint when ECDSA recovers its stored owner. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6, so its wallet runs first and vouches; a wallet that can't vouch leaves the ETH locked.

## Evidence

- The account's [code](https://etherscan.io/address/0x56d3544eb3aa0b4520b2985b45f8b78317b9c747#code) compares the recovered signer with the stored owner, and has no function that replaces the owner.
- The EntryPoint accepted a signed user [operation](https://etherscan.io/tx/0x3f43b6cec1e10afc3e039ba3142ab1170adb68292e73b1c262cf451fe56ca3d0) of this account on 17 December 2025; its call reverted.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified implementation 0x56d3544e. validateUserOp is callable only by EntryPoint v0.6 (0x5ff137d4), recovers the signature with the ecrecover precompile forwarding all gas, and compares the result with the owner kept in slot 1 above the Initializable flags; a mismatch returns signature failure, which the EntryPoint rejects before logging the operation. execute and executeBatch require the EntryPoint as caller. The owner is written only in initialize; slot 1 shows initialized=1 and owner 0x538bbcc9. upgradeTo and upgradeToAndCall require msg.sender == address(this), so an upgrade runs only from an owner-signed user operation. The owner 0x538bbcc9 has no code and nonce 0: a key that signs user operations. The EntryPoint nonce of the account is 6; operations 4 (8 December 2025) and 5 (17 December 2025) passed validation and were logged with success false (their inner calls reverted). The proxy holds 6,878,962,940,049 wei.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the isValidSignature(bytes32,bytes) selector is not in the implementation.
- Ruled out: a direct path for the owner: execute and executeBatch accept only the EntryPoint as caller ('account: not from EntryPoint').
- Ruled out: a setter for the owner: no transferOwnership in the code; the owner is written only by initialize, already done.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: unused address: this proxy is initialized with an owner and its EntryPoint nonce is 6, the last operation on 17 December 2025.
- Ruled out: split-pay: the owner's split-pay allowance is 0; other payees cannot be listed without logs.
- Ruled out: the same implementation runs behind other proxies (a filed card covers 0xe13df91f); each is its own row.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
