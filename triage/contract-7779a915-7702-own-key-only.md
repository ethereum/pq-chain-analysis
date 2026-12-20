---
id: contract-7779a915-7702-own-key-only
format: 2
title: Account's own-key-only delegate logic locks its funds as real code
status: candidate
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the account takes this logic as real code.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-20
block: 26668129
contract:
  address: '0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3#code
  proxy_of: null
  copies: 22
  family: '0x9b627fdf13ad9c5f584f9ba050e19e251eb452360ab80987b8b045b435f5fc3b'
  upgradeable: null
  admin: '0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before giving this account real code.
evidence_level: bytecode
sources:
- who: skylenet:T-01a290a0-3954-721a-811d-75f7ec150eb8, Amazon Ergo
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: impl
  code: '0x3e46b3b413c31dda037ca8a780883495aceac226'
  is: contract
  bytes: 1824
  says: the delegate is a 1,824-byte contract
  for:
  - what
  - evidence-1
- id: deleg
  code: '0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3'
  is: delegation
  target: '0x3e46b3b413c31dda037ca8a780883495aceac226'
  says: the account holds an EIP-7702 delegation to the logic, which EIP-8151 still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cmp
  bytecode: '0x3e46b3b413c31dda037ca8a780883495aceac226'
  has: 6001600160a01b0316300361017257
  says: validateUserOp compares the recovered address with the account's own address and returns 1 (failure) when they differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x3e46b3b413c31dda037ca8a780883495aceac226'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the user operation hash is signed as an Ethereum signed message
  for:
  - evidence-1
  - what
- id: ecall
  bytecode: '0x3e46b3b413c31dda037ca8a780883495aceac226'
  has: 82805260015afa
  says: the signature is recovered by a staticcall to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: epgate
  bytecode: '0x3e46b3b413c31dda037ca8a780883495aceac226'
  has: 337f0000000000000000000000000000000071727de22e5e9d8baf0edac6f37da0326001600160a01b031614
  says: execute and executeBatch compare the caller with the immutable EntryPoint v0.7
  for:
  - evidence-2
  - what
- id: ep
  call: '0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3'
  fn: entryPoint()(address)
  is: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  says: the account's logic trusts EntryPoint v0.7
  for:
  - what
- id: owner
  call: '0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3'
  fn: owner()(address)
  is: '0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3'
  says: owner() returns the account itself
  for:
  - evidence-2
- id: stranger
  call: '0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000007779a9151f5f02b92ff89103f5e0c91bc0b0b1b3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041902ab11c6cf33e4b014ed565648f0ce93a91ece29676412882e932b8c7d90ce8370ff4bc8c5cba706e3c524cff7c5cef6abac2d4202d0c7d669e34b940d3792b1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'a user operation signed by another key is refused: validateUserOp returns 1'
  for:
  - action
  - evidence-1
  - what
- id: own
  call: '0x2e25b7eca7e46b369962bb7d3314a8fd57033a3e'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e25b7eca7e46b369962bb7d3314a8fd57033a3e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041902ab11c6cf33e4b014ed565648f0ce93a91ece29676412882e932b8c7d90ce8370ff4bc8c5cba706e3c524cff7c5cef6abac2d4202d0c7d669e34b940d3792b1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x2e25b7eca7e46b369962bb7d3314a8fd57033a3e':
      code: '0xef01003e46b3b413c31dda037ca8a780883495aceac226'
  says: 'an account delegated to this logic accepts a user operation signed by its own key: validateUserOp returns 0'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: notep
  call: '0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000007779a9151f5f02b92ff89103f5e0c91bc0b0b1b3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041902ab11c6cf33e4b014ed565648f0ce93a91ece29676412882e932b8c7d90ce8370ff4bc8c5cba706e3c524cff7c5cef6abac2d4202d0c7d669e34b940d3792b1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: not entrypoint
  says: validateUserOp refuses a caller other than the EntryPoint
  for:
  - what
- id: selfexec
  call: '0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3'
  from: '0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3'
  data: '0xb61d27f60000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: not entrypoint
  says: execute refuses the account itself as caller
  for:
  - evidence-2
  - what
- id: selfbatch
  call: '0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3'
  from: '0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3'
  data: '0x47e1da2a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: not entrypoint
  says: executeBatch refuses the account itself as caller
  for:
  - evidence-2
  - what
- id: epexec
  call: '0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0xb61d27f60000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the EntryPoint can run execute on the account
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0x3e46b3b413c31dda037ca8a780883495aceac226'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - notes
- id: nonce
  nonce: '0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3'
  is: 3
  says: the account has nonce 3
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3'
  is: 0
  says: the account holds no ETH
  for:
  - evidence-3
- id: deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3'
  is: 0
  says: the account has no deposit at the EntryPoint
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
---

## What happens

This account delegates through EIP-7702 to logic that accepts only the account's own key. As a delegation it keeps working. As real code the account can no longer authorise anything and, with code, it cannot send transactions, so its activity stops.

## Evidence

- [The logic](https://etherscan.io/address/0x3e46b3b413c31dda037ca8a780883495aceac226#code) approves a user operation only when ECDSA returns the account's own address; another key's signature fails.
- [execute and executeBatch](https://etherscan.io/address/0x3e46b3b413c31dda037ca8a780883495aceac226#code) accept calls only from the EntryPoint, not even from the account itself; owner() returns the account.
- [The account](https://etherscan.io/address/0x7779a9151f5f02b92ff89103f5e0c91bc0b0b1b3) delegates to this logic, has nonce 3, and holds no ETH, no priced tokens and no EntryPoint deposit.

## Reviewer notes

### Mechanism

The account holds an EIP-7702 delegation to 0x3e46b3b413c31dda037ca8a780883495aceac226 (1,824 bytes, unverified; its disassembly has no SLOAD, SSTORE or TSTORE). Its functions: validateUserOp (19822f7c, ERC-4337 v0.7 packed user operation), execute (b61d27f6), executeBatch (47e1da2a), owner() (returns ADDRESS) and entryPoint() (an immutable, EntryPoint v0.7 0x0000000071727de22e5e9d8baf0edac6f37da032); empty calldata is accepted, any other call reverts. validateUserOp requires the caller to be the EntryPoint (revert 'not entrypoint'), wraps userOpHash as an Ethereum signed message, recovers the user operation's signature with OpenZeppelin's ECDSA.recover (65 bytes, low s, a staticcall to the precompile with all remaining gas; a zero result reverts), returns 0 when the result equals ADDRESS and 1 otherwise, then pays any missing prefund to the caller. execute and executeBatch also require the caller to be the EntryPoint. So the only route through this logic is an EntryPoint user operation signed by the account's own key. If the account took this logic as real code, EIP-8151 would return no address for its key, ECDSA.recover would revert and no user operation would validate; the logic writes no transient storage, so the amended text's vouch does not apply.

### Checks

- At block 26,668,129: the account's code is an EIP-7702 delegation to 0x3e46b3b413c31dda037ca8a780883495aceac226; the delegate's runtime code is 1,824 bytes. The account has nonce 3 and holds 0 ETH, 0 priced tokens and no EntryPoint deposit.
- Accounts on this delegate: 22 distinct authorities from public Xatu type-4 authorizations since Pectra, across full history; all 22 still delegate at the block. One (0x06a8379de0868b95de1491007c928ef038c30ef3) already has a card, an entry or a row and is left as it is.
- The family is the hash of 0xef0100 plus the delegate's address.
- Ruled out: an ERC-1271 path or a stored key: the logic has no isValidSignature selector, owner() returns the account itself, and a stranger's signature makes validateUserOp return 1.
- Ruled out: a direct call to execute or executeBatch: both revert 'not entrypoint', from the account itself too; only the EntryPoint runs them.

### History

- 2026-12-20: found by task #3867 from public Xatu type-4 authorizations since Pectra, across full history; scaffolded by tools/new_finding.py at block 26,668,129; the logic is read from the earlier account card contract-06a8379d-7702-own-key-only.
