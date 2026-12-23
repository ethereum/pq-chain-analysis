---
id: contract-4d1acc6a-fixed-owner-userop-only
format: 2
title: A smart account locks once its fixed ECDSA owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; its signature is checked only in user-operation validation.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x4d1acc6a1c5396852327c3de87784753f939635a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4d1acc6a1c5396852327c3de87784753f939635a#code
  proxy_of: "0xb9d108fdb27adb62672889299b1e51849db565d8"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Move the account's funds out before the owner key's account takes real code; the owner cannot be replaced.
evidence_level: onchain
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a193-6f86-74a7-8cba-0f49b60d53d0, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
unfixed: no-vouch
checks:
- id: owner
  storage: '0x4d1acc6a1c5396852327c3de87784753f939635a'
  slot: '0x0'
  is: '0x000000000000000000000000897d9dcda01563ae17fc3e021709c1c6a49b3dd5'
  says: the account stores one ECDSA owner key in slot 0
  for:
  - what
  - evidence-1
  - notes
- id: owner-live
  nonce: '0x897d9dcda01563ae17fc3e021709c1c6a49b3dd5'
  min: 1
  says: the owner is a live account that has sent transactions
  for:
  - notes
- id: execute-entrypoint-only
  call: '0x4d1acc6a1c5396852327c3de87784753f939635a'
  fn: execute(address,uint256,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0
  - '0x'
  from: '0x897d9dcda01563ae17fc3e021709c1c6a49b3dd5'
  reverts_with: 'account: not from EntryPoint'
  says: the owner cannot call execute directly; only the ERC-4337 entry point can
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: execute-from-entrypoint
  call: '0x4d1acc6a1c5396852327c3de87784753f939635a'
  fn: execute(address,uint256,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0
  - '0x'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: []
  says: the same call from the entry point succeeds
  for:
  - notes
- id: batch-entrypoint-only
  call: '0x4d1acc6a1c5396852327c3de87784753f939635a'
  fn: executeBatch(address[],uint256[],bytes[])()
  args:
  - []
  - []
  - []
  from: '0x897d9dcda01563ae17fc3e021709c1c6a49b3dd5'
  reverts_with: 'account: not from EntryPoint'
  says: the batch call is closed to the owner in the same way
  for:
  - what
  - evidence-2
  - notes
- id: init-closed
  call: '0x4d1acc6a1c5396852327c3de87784753f939635a'
  data: '0x602223eb00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000010'
  from: '0x897d9dcda01563ae17fc3e021709c1c6a49b3dd5'
  reverts_with: already initialized
  says: the initializer that sets the owner is already used, and is the only function that writes it
  for:
  - justification
  - action
  - notes
- id: validate
  selector: '0xb9d108fdb27adb62672889299b1e51849db565d8'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the implementation validates user operations for entry point v0.6
  for:
  - what
  - notes
- id: recover
  bytecode: '0xb9d108fdb27adb62672889299b1e51849db565d8'
  has: 60015afa
  says: the implementation calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL)
  for:
  - what
  - evidence-1
- id: no-upgrade
  selector: '0xb9d108fdb27adb62672889299b1e51849db565d8'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgrade function
  for:
  - action
  - notes
- id: used
  tx: '0x03a6e68a3cba545223c0466de7d9823dcb0a80a4f652b94a6d433c903757dac1'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: the owner sent a user operation of this account through the entry point
  for:
  - evidence-3
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - justification
---

## What happens

This ERC-4337 account stores one ECDSA owner key. It runs calls only for the entry point, after validating a user operation that the owner signed. If the owner's account takes real code, validation fails, and nothing else moves what the account holds.

## Evidence

- The account's [storage](https://etherscan.io/address/0x4d1acc6a1c5396852327c3de87784753f939635a) names one owner key, and its [implementation](https://etherscan.io/address/0xb9d108fdb27adb62672889299b1e51849db565d8#code) recovers it with ecrecover.
- A direct call of execute or executeBatch by the [owner](https://etherscan.io/address/0x897d9dcda01563ae17fc3e021709c1c6a49b3dd5) is refused: only the entry point may call them.
- [A user operation](https://etherscan.io/tx/0x03a6e68a3cba545223c0466de7d9823dcb0a80a4f652b94a6d433c903757dac1) of this account was validated this way.

## Reviewer notes

### Mechanism

The address is an ERC1967Proxy (verified) whose implementation (unverified, 4,319 bytes) is an entry point v0.6 account. Its initializer 0x602223eb stores a "classical signer" in slot 0 with parameters of a one-time hash chain ("hybrid-wots-v1"), and refuses a second call ("already initialized"). validateUserOp (0x3a871cdd) runs only for the entry point and recovers the owner's ECDSA signature with the one precompile call in the code. execute (0xb61d27f6) and executeBatch (0x47e1da2a) accept only the entry point; refreshAuthChain accepts only the account itself. No function writes slot 0 again and there is no upgrade function. The recovery runs inside validation, where the owner's code cannot have run first, so no vouch helps (`unfixed: no-vouch`). An EIP-7702 delegation of the owner keeps working.

### Checks

- eth_getCode at block 26,680,000: 203 bytes
- EIP-1967 implementation slot at block 26,680,000: 0xb9d108fdb27adb62672889299b1e51849db565d8
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0x4d1acc6a1c5396852327c3de87784753f939635a: verified, name ERC1967Proxy
- Sourcify and Routescan for 0xb9d108fdb27adb62672889299b1e51849db565d8: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- read with heimdall 0.9.2 decompilation of the implementation and its disassembly: one STATICCALL to 0x01, no
  EXTCODESIZE, so no ERC-1271 answer is asked of the owner; the 0x1626ba7e in the code is the account's own
  isValidSignature
- execute and executeBatch called by the owner at the block revert "account: not from EntryPoint"; the same call
  from the entry point succeeds
- ruled out: an owner setter, an upgrade, a direct path for the owner

### Questions

- Whether validation also accepts the one-time hash-chain signature alone, without the ECDSA one, is not read
  from the code; the sample user operation carried both.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: set aside earlier as a wallet whose owner sends its own transaction; re-read: the owner's signature
  is checked only in user-operation validation, and the owner cannot call the account directly.
