---
id: contract-ad5ed6c0-7702-own-key-only
format: 2
title: "Account's claim-and-sweep logic stops if it takes that logic as real code"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-28
block: 26726393
contract:
  address: "0xad5ed6c064ab7cc91eae43afd2e0b3a30e2fee11"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xad5ed6c064ab7cc91eae43afd2e0b3a30e2fee11#code
  proxy_of:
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
impact: liveness
action: "Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code."
evidence_level: bytecode
checks:
- id: deleg
  code: "0xad5ed6c064ab7cc91eae43afd2e0b3a30e2fee11"
  is: "delegation"
  target: "0xe804eb63547ec966733c30cff0861a2016f6bf3b"
  says: "the account's code is an EIP-7702 delegation to the sweep logic"
  for: [what, evidence-2, justification, action]
- id: own
  bytecode: "0xe804eb63547ec966733c30cff0861a2016f6bf3b"
  has: "60015afa1561058a5730905f511603610553"
  says: "the signer is recovered by the 0x01 precompile and compared with the address the code runs at"
  for: [what, evidence-1, justification]
- id: good
  call: "0xad5ed6c064ab7cc91eae43afd2e0b3a30e2fee11"
  data: "0x1583c9040000000000000000000000009a15bb3a8fec8d0d810691bafe36f6e5d42360f700000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000007c69bd8f81761565c8d142c256b9a88217e54ca3000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000044e71d92d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ccb365d2e11ae4d6d74715c680f56cf58bf4bf100000000000000000000000000000000000000000000000000000000000000041530174d6b402e485d2cc7e284958ad02fe30e7b8cf3cfe8d618ed5240ec90a62015dfc9888ad7216c6139991295dadd962583b72ad20287450ac748f1e6faf5e1b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Claim call failed"
  from: "0x8888888888888888888888888888888888888888"
  says: "the account's own signature passes: the call gets as far as the claim, which was already made"
  for: [what, evidence-1]
- id: bad
  call: "0xad5ed6c064ab7cc91eae43afd2e0b3a30e2fee11"
  data: "0x1583c9040000000000000000000000009a15bb3a8fec8d0d810691bafe36f6e5d42360f700000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000007c69bd8f81761565c8d142c256b9a88217e54ca3000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000044e71d92d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ccb365d2e11ae4d6d74715c680f56cf58bf4bf100000000000000000000000000000000000000000000000000000000000000041530174d7b402e485d2cc7e284958ad02fe30e7b8cf3cfe8d618ed5240ec90a62015dfc9888ad7216c6139991295dadd962583b72ad20287450ac748f1e6faf5e1b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Unauthorized safe"
  from: "0x8888888888888888888888888888888888888888"
  says: "the same call with one byte of the signature changed is refused"
  for: [what, evidence-1, justification]
- id: no1271
  selector: "0xe804eb63547ec966733c30cff0861a2016f6bf3b"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the logic has no ERC-1271 function"
  for: [what, notes]
- id: used
  tx: "0x577f2ad9a1e1de3aa84c3847e12b9b28a21585e244f342c7cf5de7b5d148f51b"
  to: "0xad5ed6c064ab7cc91eae43afd2e0b3a30e2fee11"
  ok: true
  says: "the transaction that delegated the account and claimed for it succeeded"
  for: [evidence-2, notes]
- id: nonce
  nonce: "0xad5ed6c064ab7cc91eae43afd2e0b3a30e2fee11"
  is: 89
  says: "the account has used 89 nonces"
  for: [notes]
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xad5ed6c064ab7cc91eae43afd2e0b3a30e2fee11"]
  is: 0
  says: "the account holds no ETH"
  for: [notes]
- id: eip
  ref: "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"
  says: "ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers"
  for: [what, justification, action]
- id: eip3607
  ref: "https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md"
  says: "an account with real code cannot send transactions"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs logic through an EIP-7702 delegation that claims tokens for it and sends them on. Anyone can submit the call, but only with a signature that recovers to the account itself. If the account takes this logic as real code, that signature stops counting and what is there can't be moved.

## Evidence

- The [logic](https://etherscan.io/address/0xe804eb63547ec966733c30cff0861a2016f6bf3b#code) compares the recovered signer with the account's own address. A changed signature is refused with "Unauthorized safe".
- This [account](https://etherscan.io/address/0xad5ed6c064ab7cc91eae43afd2e0b3a30e2fee11) delegates to that logic and [used it](https://etherscan.io/tx/0x577f2ad9a1e1de3aa84c3847e12b9b28a21585e244f342c7cf5de7b5d148f51b) once.

## Reviewer notes

### Mechanism

The logic (1,678 bytes, no verified source) has two entry points, 0x1583c904 (a claim call to a named target, then token transfers) and 0xc9695854 (sends the ETH balance). Both end in one signature check: a staticcall to 0x01, and the result compared with ADDRESS. It reads no storage and never compares the caller, so no stored key or recovery address stands beside it. With real code the recovery returns nothing, and EIP-3607 stops the account's own transactions.

One account delegates to it. It holds no ETH.

### Checks

- eth_getCode at block 26,726,393: 23 bytes (an EIP-7702 delegation to 0xe804eb63547ec966733c30cff0861a2016f6bf3b)
- the delegate 0xe804eb63547ec966733c30cff0861a2016f6bf3b is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,726,393: no answer
- Sourcify and Etherscan for 0xad5ed6c064ab7cc91eae43afd2e0b3a30e2fee11: not verified
- Sourcify and Etherscan for 0xe804eb63547ec966733c30cff0861a2016f6bf3b: not verified
- value at block 26,726,393: 0.00 ETH + 0 priced tokens = $0
- Read from a disassembly of the logic: no SLOAD, and CALLER only in the metadata.
- Accounts on the delegate: one, from every EIP-7702 authorization to it between blocks 26,680,000 and the block (Xatu).
- Ruled out: the delegate's own address as the subject: nothing uses it as an account.
- Read from a disassembly of the logic: no SLOAD, and CALLER only in the metadata.
- Accounts on the delegate: one, from every EIP-7702 authorization to it between blocks 26,680,000 and the block (Xatu).
- Ruled out: the delegate's own address as the subject: nothing uses it as an account.

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726393.
- 2026-12-28: #5973: filed as a candidate, from code created between blocks 26,720,600 and 26,726,393.
