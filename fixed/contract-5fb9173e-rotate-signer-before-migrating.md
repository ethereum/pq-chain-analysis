---
id: contract-5fb9173e-rotate-signer-before-migrating
format: 2
title: Signed operations stop if the trusted signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the trusted key takes real code; the signer contract's owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5fb9173ec3f84a8c055591e46946f2decee3f655'
  code: bytecode
  code_url: https://etherscan.io/address/0x5fb9173ec3f84a8c055591e46946f2decee3f655#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa09b1d25309c1ab148cdd40141ce9ac70b4501dc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the trusted key through 0x969ac7c0 on the signer contract before that key's account takes real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x5fb9173ec3f84a8c055591e46946f2decee3f655'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code bounds s to half the curve order before an ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: signer-src
  bytecode: '0x5fb9173ec3f84a8c055591e46946f2decee3f655'
  has: 7f0000000000000000000000007de11e4488f0e598e3572670c11964f29360b5276001600160a01b031663633465a8
  says: the code asks 0x7de11e44 for an address through its function 0x633465a8
  for:
  - evidence-1
  - justification
  - what
- id: mismatch
  bytecode: '0x5fb9173ec3f84a8c055591e46946f2decee3f655'
  has: 63e75728ef
  says: the code has the error 0xe75728ef raised when the signer address differs
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x5fb9173ec3f84a8c055591e46946f2decee3f655'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - what
- id: key
  call: '0x7de11e4488f0e598e3572670c11964f29360b527'
  data: '0x633465a8'
  is: '0x0000000000000000000000005d43fd96fbb76717b32d831cc1cca149ff9e153f'
  says: the signer contract returns the key 0x5d43fd96
  for:
  - action
  - what
- id: paused
  call: '0x5fb9173ec3f84a8c055591e46946f2decee3f655'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: signer-code
  code: '0x5d43fd96fbb76717b32d831cc1cca149ff9e153f'
  is: empty
  says: the trusted key's account has no code today
  for:
  - what
- id: ctl-code
  code: '0x7de11e4488f0e598e3572670c11964f29360b527'
  is: contract
  bytes: 1450
  says: the signer contract holds 1,450 bytes of code
  for:
  - evidence-2
- id: ctl-get
  bytecode: '0x7de11e4488f0e598e3572670c11964f29360b527'
  has: 63633465a8146100ba
  says: 0x633465a8 jumps to code that returns slot 2 of the signer contract
  for:
  - evidence-2
  - justification
  - what
- id: ctl-get-body
  bytecode: '0x7de11e4488f0e598e3572670c11964f29360b527'
  has: 5b6002546100cd906001600160a01b03168156
  says: that code loads slot 2 and returns it as an address
  for:
  - notes
- id: ctl-set
  bytecode: '0x7de11e4488f0e598e3572670c11964f29360b527'
  has: 5b61024a61035e565b6002546040516001600160a01b038084169216907f55a210d4902c9f4bd46f51a7b728ab3bca1d7e6cfb37eae715d462103222adca905f90a3600280546001600160a01b0319166001600160a01b039290921691909117905556
  says: 0x969ac7c0's body runs the owner check, emits an event and writes the new key to slot 2
  for:
  - action
  - evidence-2
  - justification
- id: ctl-set-disp
  bytecode: '0x7de11e4488f0e598e3572670c11964f29360b527'
  has: 63969ac7c014610107
  says: the selector 0x969ac7c0 is dispatched to the code at 0x0107
  for:
  - action
  - evidence-2
- id: ctl-set-sel
  bytecode: '0x7de11e4488f0e598e3572670c11964f29360b527'
  has: 5b6100ed610115366004610533565b61024256
  says: 0x969ac7c0 decodes its argument and jumps to the slot 2 writer
  for:
  - notes
- id: ctl-only
  bytecode: '0x7de11e4488f0e598e3572670c11964f29360b527'
  has: 5b5f546001600160a01b0316331461038a5760405163118cdaa7
  says: the owner check compares the caller with slot 0 and reverts otherwise
  for:
  - action
  - evidence-2
  - justification
- id: ctl-renounce
  bytecode: '0x7de11e4488f0e598e3572670c11964f29360b527'
  has: 5b6101e061035e565b6040516389051165
  says: renouncing ownership runs the owner check, then reverts with 0x89051165
  for:
  - notes
- id: ctl-owner
  storage: '0x7de11e4488f0e598e3572670c11964f29360b527'
  slot: '0x0'
  is: '0x000000000000000000000000a09b1d25309c1ab148cdd40141ce9ac70b4501dc'
  says: the signer contract's owner is 0xa09b1d25, also this contract's admin
  for:
  - action
  - evidence-2
  - justification
- id: admin
  storage: '0x5fb9173ec3f84a8c055591e46946f2decee3f655'
  slot: '0x0'
  is: '0x000000000000000000000000a09b1d25309c1ab148cdd40141ce9ac70b4501dc'
  says: slot 0 of this contract, which admin() returns, holds 0xa09b1d25
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5fb9173e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified contract, read from its bytes: it recovers a signature and requires the signer that contract
    0x7de11e44 stores; that contract''s owner can replace the key. Moved from PQ-19 to PQ-17 (rotate-signer-before-migrating),
    INFORMATIONAL; a candidate at bytecode level. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytes show one ECDSA recovery compared with the key the signer contract returns (ecdsa, signer-src, mismatch, key); only its owner can replace it (ctl-set, ctl-only, ctl-owner)"
  claims: "c989aed02ee258c9cbc7a2855a0dcf19864ae80e240e11b6cf128d17943655c8"
related: []
---

## What happens

This contract checks ERC-4337 operations by recovering one ECDSA signature. It accepts only the key that its signer contract stores, today 0x5d43fd96, and it is not paused. If that key's account takes real code, these operations fail; an EIP-7702 delegation keeps working.

## Evidence

- [The deployed code](https://etherscan.io/address/0x5fb9173ec3f84a8c055591e46946f2decee3f655#code) recovers the signer and requires the address its signer contract returns.
- [The signer contract](https://etherscan.io/address/0x7de11e4488f0e598e3572670c11964f29360b527#code) stores that key, and only its owner 0xa09b1d25 can replace it.

## Reviewer notes

### Mechanism

Both contracts are unverified and were read from their bytecode only. Function 0x9b2c81d3 of this contract is a view check of an ERC-4337 operation: its sender must be the caller, its nonce key 0x5253, its gas paid by a paymaster or zero, its hash the one passed in. It recovers one ECDSA signature (s bounded, no ERC-1271 branch) and requires the operation's call data to call this contract's 0xf6f399a4 with the recovered address as third argument. 0xf6f399a4 reverts when paused, when its stored configuration does not match, or when that address differs from what the immutable 0x7de11e44 returns from 0x633465a8 (error 0xe75728ef). In 0x7de11e44, 0x633465a8 returns slot 2; 0x969ac7c0 writes slot 2 and emits an event, after a check that the caller is the owner in slot 0 (error 0x118cdaa7), which is 0xa09b1d25, also this contract's admin. Its owner functions follow a two-step transfer (pending owner in slot 1), and renouncing reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A stored signer in this contract's slot 2 with an ERC-1271 check, as the first draft assumed: isValidSignature and 0x969ac7c0 are not in this contract's code, slot 2 is zero, and the earlier calls reverted.
- Ruled out: A signed shortcut of the key holder: the recovered key is never compared with the caller or a user named in the call.
- Ruled out: A fixed gas amount for the recovery: the precompile call forwards all remaining gas.
- Ruled out: Losing the signer contract's owner by renouncing: that function checks the owner, then always reverts with 0x89051165.
- Ruled out: The real transaction 0xb1f47c4d (handleOps on the entry point 0x0000000071727de22e5e9d8baf0edac6f37da032) calls this contract's 0xf6f399a4 and reverts under EIP-8151 with code at the signer; its other steps were not read, so it is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132. Holds.
