---
id: contract-3b3a835e-signer-upgrade-only
format: 2
title: Smart account's owner must upgrade it before moving its key to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner key's account takes real code; only an upgrade the owner signs can change that
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b3a835e9aa876843780a676def9478381f64a1c'
  code: bytecode
  code_url: https://etherscan.io/address/0x3b3a835e9aa876843780a676def9478381f64a1c#code
  proxy_of: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 3
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Upgrade the account to code that accepts a new owner, or move its funds out, before the owner key's account
  takes real code.
evidence_level: bytecode
checks:
- id: proxy
  storage: '0x3b3a835e9aa876843780a676def9478381f64a1c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000056d3544eb3aa0b4520b2985b45f8b78317b9c747'
  says: the address is an EIP-1967 proxy to implementation 0x56d3544e
  for:
  - proxy_of
  - upgradeable
- id: owner
  storage: '0x3b3a835e9aa876843780a676def9478381f64a1c'
  slot: '0x1'
  is: '0x00000000000000000000e7e28d1a37f7059d81079bd3df37fab0503876ed0001'
  says: slot 1 holds the owner 0xe7e28d1a above the initialized flag (1)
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
- id: self-upgrade
  bytecode: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  has: '333014'
  says: the account's own functions (upgrade included) require the account itself as caller
  for:
  - action
  - justification
  - upgradeable
- id: upgrade-sel
  selector: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  fn: upgradeTo(address)
  says: the implementation has an upgrade function
  for:
  - action
  - upgradeable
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
  code: '0xe7e28d1a37f7059d81079bd3df37fab0503876ed'
  is: empty
  says: the owner key's account has no code today
  for:
  - what
  - whose
- id: owner-nonce
  nonce: '0xe7e28d1a37f7059d81079bd3df37fab0503876ed'
  is: 0
  says: the owner key has never sent a transaction itself; it signs user operations
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3b3a835e9aa876843780a676def9478381f64a1c'
  is: 1906688173272012
  says: the account holds about 0.0019 ETH
  for:
  - what
  - whose
- id: split-owner
  call: '0x3b3a835e9aa876843780a676def9478381f64a1c'
  fn: getSplitPay(address)(uint256)
  args:
  - '0xe7e28d1a37f7059d81079bd3df37fab0503876ed'
  is: 0
  says: the owner has no split-pay allowance to pull from
  for:
  - notes
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x3b3a835e9aa876843780a676def9478381f64a1c'
  - 0
  is: 1
  says: the EntryPoint has run one user operation of this account
  for:
  - evidence-2
- id: tx
  tx: '0x4040e69dc97b6563f8a77d4fcb875d2525ad49321f61278887b4e3c4eeb2f47a'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: the transaction of 3 March 2026 went to the EntryPoint and succeeded
  for:
  - evidence-2
- id: userop
  logs: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - null
  - '0x0000000000000000000000003b3a835e9aa876843780a676def9478381f64a1c'
  from: 24576609
  to: 24576609
  count: 1
  has: '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: the EntryPoint logged one successful user operation (nonce 0) of this account in block 24,576,609
  for:
  - evidence-2
- id: validate-sel
  bytecode: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r11-3b3a835e, the row's refuter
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
  claims: "d62e57448150d3e5d5b7db4b54b5c6f98c3d8ce14c8ee2cdce6948b59b329fa8"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "ed2ab733075bbf86078b28b81fa5535270cc44541a210147e6a75493ec2d9e85"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block, including the cited operation whose recovery returns the stored owner. validateUserOp (EntryPoint-only) recovers the owner's ECDSA signature and compares it with the stored owner; no ERC-1271 selector, execute is EntryPoint-only, upgradeTo self-only, no owner setter, so the key is never recovered where the owner's code could have run first and no vouch can be set: unfixed no-vouch holds."
  claims: "ab9bd937ea6591f449dcaf40b3bc6b474ec4b7b6306642a07078435f7149aa47"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "ab9bd937ea6591f449dcaf40b3bc6b474ec4b7b6306642a07078435f7149aa47"
related: []
---

## What happens

This ERC-4337 smart account runs calls only through the EntryPoint when ECDSA recovers its stored owner key. If the owner's account takes real code, the owner cannot move the account's funds; validateUserOp runs where the owner's code cannot run first, so no vouch can be set.

## Evidence

- The account's [code](https://etherscan.io/address/0x56d3544eb3aa0b4520b2985b45f8b78317b9c747#code) compares the recovered signer with the stored owner, and has no function that replaces the owner.
- A user [operation](https://etherscan.io/tx/0x4040e69dc97b6563f8a77d4fcb875d2525ad49321f61278887b4e3c4eeb2f47a) of this account succeeded through the EntryPoint on 3 March 2026.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified implementation 0x56d3544e. validateUserOp is callable only by EntryPoint v0.6 (0x5ff137d4), recovers the signature with the ecrecover precompile forwarding all gas, and compares the result with the owner kept in slot 1 above the Initializable flag; a mismatch returns signature failure. execute and executeBatch require the EntryPoint as caller (revert 'account: not from EntryPoint'). The owner is written only in initialize; slot 1 shows initialized=1 and owner 0xe7e28d1a. upgradeTo and upgradeToAndCall require msg.sender == address(this), so an upgrade runs only from an owner-signed user operation. The owner 0xe7e28d1a has no code and nonce 0: a key that signs user operations. The proxy holds about 0.0019 ETH; its EntryPoint nonce is 1, from one successful user operation (nonce 0) in block 24,576,609.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation.
- Ruled out: a direct path for the owner: execute and executeBatch accept only the EntryPoint as caller; no owner-call branch is in the code.
- Ruled out: a setter for the owner: no transferOwnership (0xf2fde38b); the only write of the owner is in initialize, already done.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: split-pay: the owner's own split-pay allowance is 0; payees the account approved cannot be listed without logs.
- Ruled out: unused implementation: this address is the proxy, initialized with an owner, holding ETH, and ran a successful user operation on 3 March 2026; the implementation 0x56d3544e is shared with filed card contract-e13df91f-signer-upgrade-only and other proxies, each its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

