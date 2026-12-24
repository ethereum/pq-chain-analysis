---
id: contract-daa2a8a5-signer-upgrade-only
format: 2
title: This smart account locks if its one owner key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdaa2a8a513b57c2dbebf8d50e707aa46316f1b56'
  code: bytecode
  code_url: https://etherscan.io/address/0xdaa2a8a513b57c2dbebf8d50e707aa46316f1b56#code
  proxy_of: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  copies: 1
  upgradeable: 'yes'
  admin: '0x613107758a8bcce54adf0f893e6362a588640b59'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Before the owner's account takes real code, sign an upgrade to logic that accepts another key, or move the
  ETH out.
evidence_level: bytecode
checks:
- id: slot1
  storage: '0xdaa2a8a513b57c2dbebf8d50e707aa46316f1b56'
  slot: '0x1'
  is: '0x00000000000000000000613107758a8bcce54adf0f893e6362a588640b590001'
  says: slot 1 holds the owner 0x6131...0b59 above the two Initializable bytes (initialized once)
  for:
  - admin
  - evidence-1
  - what
  - whose
- id: owner-cmp
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: '600154620100009004'
  says: the validation loads slot 1 and shifts out two bytes to get the owner it compares the recovered address
    with
  for:
  - admin
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-setowner
  selector: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  fn: transferOwnership(address)
  absent: true
  says: the implementation has no transferOwnership
  for:
  - notes
- id: no-setowner2
  selector: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  fn: setOwner(address)
  absent: true
  says: the implementation has no setOwner
  for:
  - notes
- id: exec-owner
  call: '0xdaa2a8a513b57c2dbebf8d50e707aa46316f1b56'
  data: '0xb61d27f60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x613107758a8bcce54adf0f893e6362a588640b59'
  reverts_with: '0x7ea4b59f'
  says: execute called directly by the owner reverts ACCOUNT__NOTENTRYPOINT
  for:
  - action
  - evidence-2
  - what
- id: exec-ep
  call: '0xdaa2a8a513b57c2dbebf8d50e707aa46316f1b56'
  data: '0xb61d27f60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: 0x
  says: execute succeeds when the EntryPoint calls it
  for:
  - evidence-2
  - what
- id: upg-owner
  call: '0xdaa2a8a513b57c2dbebf8d50e707aa46316f1b56'
  fn: upgradeTo(address)()
  args:
  - '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  from: '0x613107758a8bcce54adf0f893e6362a588640b59'
  reverts_with: '0xedccfee7'
  says: upgradeTo called directly by the owner reverts ACCOUNT__NOTOWNER
  for:
  - admin
  - evidence-2
  - justification
- id: upg-self
  call: '0xdaa2a8a513b57c2dbebf8d50e707aa46316f1b56'
  fn: upgradeTo(address)()
  args:
  - '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  from: '0xdaa2a8a513b57c2dbebf8d50e707aa46316f1b56'
  is: 0x
  says: upgradeTo succeeds when the account calls itself
  for:
  - action
  - admin
  - evidence-2
- id: exec-upgrade
  call: '0xdaa2a8a513b57c2dbebf8d50e707aa46316f1b56'
  data: '0xb61d27f6000000000000000000000000daa2a8a513b57c2dbebf8d50e707aa46316f1b560000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000c19640f7f8c8df37df43894a38cf87c3dc97f0ec00000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: 0x
  says: 'a user operation can upgrade the account: execute from the EntryPoint calling upgradeTo on the account
    itself succeeds'
  for:
  - action
  - admin
  - justification
- id: owner-code
  code: '0x613107758a8bcce54adf0f893e6362a588640b59'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x613107758a8bcce54adf0f893e6362a588640b59'
  is: 0
  says: the owner has sent no transaction itself; it signs user operations
  for:
  - notes
- id: ep-nonce
  call: '0xdaa2a8a513b57c2dbebf8d50e707aa46316f1b56'
  fn: getNonce()(uint256)
  is: '4'
  says: the EntryPoint has run 4 user operations for this account
  for:
  - evidence-3
- id: entrypoint
  call: '0xdaa2a8a513b57c2dbebf8d50e707aa46316f1b56'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account trusts EntryPoint v0.6
  for:
  - notes
- id: impl-init
  storage: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  slot: '0x1'
  is: '0x00000000000000000000000000000000000000000000000000000000000000ff'
  says: the implementation's initializers are disabled, so it is not used alone
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdaa2a8a513b57c2dbebf8d50e707aa46316f1b56'
  is: '50292023674965'
  says: the account holds 0.00005 ETH
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: validate-sel
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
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
- who: r-daa2a8a5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC-4337 account proxy (unverified implementation 0xc196...f0ec, bytecode): runs operations only
    via the EntryPoint after ECDSA recovers its one owner (slot 1), no ERC-1271, no owner setter (initialize used);
    only a self-call upgrade signed by the owner changes it; direct owner calls revert. 0.00005 ETH locked if the
    owner migrates unprepared. Candidate. PQ-17, INFORMATIONAL. Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 account proxy (unverified implementation 0xc196...f0ec, bytecode): runs operations only via the EntryPoint after ECDSA recovers its one owner (slot 1), no ERC-1271, no owner setter (initia..."
  claims: "e2cbeff8f9e0e4f651498f112d17299bf57f012d82b7dc49584bd817075385c2"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "a647d8cd4b52de6eddc2e736a1beb1b3e67fc451f2f5209542084b902926a576"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block (the one skip is the pinned ref on ecrecover behaviour, a written record by design). validateUserOp (EntryPoint-only) recovers the owner's ECDSA signature and compares it with the owner in slot 1; no ERC-1271 selector, execute refuses the owner, upgrades and settings take only the account itself, the owner write sits in the spent initializer, so the key is never recovered where the owner's code could have run first and no vouch can be set: unfixed no-vouch holds."
  claims: "b7b33808239580ed1b97a42d0af9d3c2b261416acc4fb27acccead5858488cf6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.6 itself; its own wallet runs first in that transaction and vouches for its signature."
related: []
---

## What happens

This smart account runs calls only from the EntryPoint after ECDSA recovers its one stored owner. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6, so its wallet runs first and vouches; a wallet that can't vouch leaves the ETH locked.

## Evidence

- The [implementation](https://etherscan.io/address/0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec#code) recovers the signer with ECDSA and compares it to the owner stored in slot 1; it has no ERC-1271 selector.
- [execute](https://etherscan.io/address/0xdaa2a8a513b57c2dbebf8d50e707aa46316f1b56#code) refuses a direct call from the owner and accepts the EntryPoint; upgradeTo answers only the account itself.
- The [account](https://etherscan.io/address/0xdaa2a8a513b57c2dbebf8d50e707aa46316f1b56) holds 0.00005 ETH and has run 4 operations; its [owner](https://etherscan.io/address/0x613107758a8bcce54adf0f893e6362a588640b59) has no code.

## Reviewer notes

### Mechanism

The address is an 833-byte ERC-1967 proxy whose implementation slot names 0xc196...f0ec (unverified, 13,611 bytes, UUPS, read from its disassembly with a decompiler as a lead). validateUserOp (0x3a871cdd) requires msg.sender to be EntryPoint v0.6 (0x5ff1...2789), hashes the userOpHash as an Ethereum signed message, recovers it with OpenZeppelin ECDSA (precompile 1 called with all remaining gas, offset 0x2a48), then loads slot 1, shifts out the two Initializable bytes, and returns 1 (failure) unless the recovered address equals that owner (offset 0x233a). Slot 1 holds owner 0x6131...0b59. execute and executeBatch revert ACCOUNT__NOTENTRYPOINT for any other caller, the owner included. upgradeTo and upgradeToAndCall, like the savings and split-pay settings, require msg.sender == address(this) (ACCOUNT__NOTOWNER otherwise), so the owner reaches them only through a signed user operation calling execute on the account itself. No function writes the owner after initialize; only an upgrade to other logic replaces it. Once the owner's account has real code, ecrecover returns nothing, validation fails, and nothing moves the account's ETH or its EntryPoint deposit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first path for an owner with code: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the implementation's code.
- Ruled out: a setter for the owner (PQ-17 rotate): transferOwnership, setOwner and changeOwner selectors are absent, and initialize is spent (slot 1 initialized flag 1); only upgradeTo replaces the logic.
- Ruled out: a direct path (PQ-19): execute from the owner reverts ACCOUNT__NOTENTRYPOINT at the block; upgradeTo from the owner reverts ACCOUNT__NOTOWNER.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (5a fa at 0x2a47).
- Ruled out: the implementation used alone: its own slot 1 is 0xff (initializers disabled); this proxy is the address in use, with EntryPoint nonce 4.
- Ruled out: a closed path: no pause or flag guards validateUserOp; the owner has no code and nonce 0 (it signs user operations, which do not raise its nonce), so it is presumed live.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: the other-proxies question answered: five filed cards run the same implementation 0xc19640f7 (contract-e62bfa51, contract-119c7f36, contract-28d7df6b, contract-5799e3b8, contract-f896021a), each its own row.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
