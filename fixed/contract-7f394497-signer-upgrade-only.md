---
id: contract-7f394497-signer-upgrade-only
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
  address: '0x7f3944979596c3e5d8500e56e8a5cb2d835bd8af'
  code: bytecode
  code_url: https://etherscan.io/address/0x7f3944979596c3e5d8500e56e8a5cb2d835bd8af#code
  proxy_of: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Upgrade the account to code that accepts a new owner, or move its funds out, before the owner key's account
  takes real code.
evidence_level: bytecode
checks:
- id: proxy
  storage: '0x7f3944979596c3e5d8500e56e8a5cb2d835bd8af'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000056d3544eb3aa0b4520b2985b45f8b78317b9c747'
  says: the address is an EIP-1967 proxy to implementation 0x56d3544e
  for:
  - notes
- id: owner
  storage: '0x7f3944979596c3e5d8500e56e8a5cb2d835bd8af'
  slot: '0x1'
  is: '0x0000000000000000000095445c00a12bdc69ff892afdfd33882a6a574f7d0001'
  says: slot 1 holds the owner 0x95445c00 above the initialized flag (1)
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
- id: exec-owner
  call: '0x7f3944979596c3e5d8500e56e8a5cb2d835bd8af'
  from: '0x95445c00a12bdc69ff892afdfd33882a6a574f7d'
  data: '0xb61d27f600000000000000000000000095445c00a12bdc69ff892afdfd33882a6a574f7d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x7ea4b59f'
  says: execute called directly by the owner key reverts (not from EntryPoint)
  for:
  - evidence-2
  - what
- id: upgrade-owner
  call: '0x7f3944979596c3e5d8500e56e8a5cb2d835bd8af'
  from: '0x95445c00a12bdc69ff892afdfd33882a6a574f7d'
  data: '0x3659cfe600000000000000000000000056d3544eb3aa0b4520b2985b45f8b78317b9c747'
  reverts_with: '0xedccfee7'
  says: upgradeTo called directly by the owner key reverts; only the account itself may upgrade
  for:
  - action
  - evidence-2
  - justification
- id: upgrade-sel
  selector: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  fn: upgradeTo(address)
  says: the implementation has an upgrade function
  for:
  - action
- id: init-done
  call: '0x7f3944979596c3e5d8500e56e8a5cb2d835bd8af'
  from: '0x95445c00a12bdc69ff892afdfd33882a6a574f7d'
  fn: initialize(address)()
  args:
  - '0x95445c00a12bdc69ff892afdfd33882a6a574f7d'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize, which sets the owner, can no longer run
  for:
  - evidence-1
  - justification
- id: no-transfer
  selector: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  fn: transferOwnership(address)
  absent: true
  says: the code has no owner transfer function
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account does not answer ERC-1271
  for:
  - what
- id: owner-eoa
  code: '0x95445c00a12bdc69ff892afdfd33882a6a574f7d'
  is: empty
  says: the owner key's account has no code today
  for:
  - what
  - whose
- id: owner-nonce
  nonce: '0x95445c00a12bdc69ff892afdfd33882a6a574f7d'
  is: 0
  says: the owner key has never sent a transaction itself; it signs user operations
  for:
  - notes
- id: epnonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x7f3944979596c3e5d8500e56e8a5cb2d835bd8af'
  - 0
  is: 3
  says: the EntryPoint has validated three user operations of this account
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7f3944979596c3e5d8500e56e8a5cb2d835bd8af'
  is: 293246425164854
  says: the account holds about 0.000293 ETH
  for:
  - whose
- id: validate-sel
  bytecode: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: entrypoint-used
  call: '0x7f3944979596c3e5d8500e56e8a5cb2d835bd8af'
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
- who: r11-7f394497, the row's refuter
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
  claims: "6c4eadcbe966dcbf3f77f7a0d6c21492d5f54c3cabde330423d4aec5395ab5ee"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "67df9c640062a0b7520904b5483d9cf2f943f644fc8f749b26a02d40d8213307"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block. validateUserOp (EntryPoint-only) recovers the owner's ECDSA signature and compares it with the stored owner; no ERC-1271 selector, execute is EntryPoint-only, upgradeTo self-only, no owner setter, so the key is never recovered where the owner's code could have run first and no vouch can be set: unfixed no-vouch holds."
  claims: "96af9153daa6df5ee368a5544c4df8abf7c24e9a4d10e633e68ce60abc4b048b"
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
- The [account](https://etherscan.io/address/0x7f3944979596c3e5d8500e56e8a5cb2d835bd8af) refuses a direct call of execute or upgradeTo from its owner key.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (same proxy code as other accounts of this family) to unverified implementation 0x56d3544e. validateUserOp recovers the signature with the ecrecover precompile forwarding all gas and compares the result with the owner kept in slot 1 above the Initializable flags (bytes at 0x17a9); a mismatch returns 1 (signature failed). execute reverts with ACCOUNT__NOTENTRYPOINT (0x7ea4b59f) for any caller but EntryPoint v0.6, including the owner. The only write of the owner field (0x1bb1) is reached from initialize, guarded by Initializable; initialize now reverts 'already initialized'. upgradeTo from the owner key reverts with ACCOUNT__NOTOWNER (0xedccfee7): it needs the account itself as caller, so an upgrade runs only from an owner-signed user operation. The owner 0x95445c00 has no code and nonce 0: a key that signs user operations. The EntryPoint nonce of this account (key 0) is 3. The proxy holds about 0.000293 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: isValidSignature (0x1626ba7e) is absent from the implementation.
- Ruled out: a direct path for the owner: execute and upgradeTo called from the owner key revert at the block.
- Ruled out: a setter for the owner: transferOwnership, transferOwner, setOwner, changeOwner are absent; the only write of the owner field is in initialize, already done. The other functions (auto-saving, split pay, a token deposit at 0x98c23c3b) do not write slot 1's owner field.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: unused: this address is the proxy, initialized with an owner, holding ETH, and its EntryPoint nonce is 3; filed card contract-e13df91f-signer-upgrade-only covers another proxy of the same implementation.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
