---
id: contract-3d453c2c-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for holders with real code; approve sets the same allowance, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d453c2c855fa91e7e09b2257c19594bb15ebca0'
  code: bytecode
  code_url: https://etherscan.io/address/0x3d453c2c855fa91e7e09b2257c19594bb15ebca0#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call approve from the holder's own account instead of signing a permit once that account takes real code.
evidence_level: bytecode
checks:
- id: inuse
  code: '0x3d453c2c855fa91e7e09b2257c19594bb15ebca0'
  is: contract
  bytes: 12290
  says: the address holds 12,290 bytes of real contract code at the block
  for:
  - notes
- id: permit
  selector: '0x3d453c2c855fa91e7e09b2257c19594bb15ebca0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: false
  says: the code dispatches the EIP-2612 permit selector
  for:
  - what
- id: approve
  selector: '0x3d453c2c855fa91e7e09b2257c19594bb15ebca0'
  fn: approve(address,uint256)
  absent: false
  says: the code dispatches the approve selector, a direct twin of permit
  for:
  - action
  - what
- id: erc1271
  bytecode: '0x3d453c2c855fa91e7e09b2257c19594bb15ebca0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so no signer with code is asked
  for:
  - what
- id: recover
  bytecode: '0x3d453c2c855fa91e7e09b2257c19594bb15ebca0'
  has: 600060018686868660405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the recovery calls the precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x3d453c2c855fa91e7e09b2257c19594bb15ebca0'
  has: 6118ae828787876124b1565b9050896001600160a01b0316816001600160a01b031614611916
  says: permit compares the recovered address with the owner argument and reverts on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: approvebody
  bytecode: '0x3d453c2c855fa91e7e09b2257c19594bb15ebca0'
  has: 610b5c610b556119f2565b84846119f6565b5060015b
  says: approve runs the same internal approval as permit, with the caller as owner
  for:
  - action
  - justification
  - what
- id: init
  storage: '0x3d453c2c855fa91e7e09b2257c19594bb15ebca0'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the initializer flag in slot 0 is set, so this address was initialized
  for:
  - what
- id: supply
  call: '0x3d453c2c855fa91e7e09b2257c19594bb15ebca0'
  fn: totalSupply()(uint256)
  is: '258498693019069996455928086'
  says: the token has a supply of about 258.5 million tokens at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3d453c2c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token, read from its bytes: initialized, with a supply; permit recovers with ECDSA
    and must match the owner, beside approve for the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration
    notice; a candidate at bytecode level. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytes show permit comparing the recovered signer with the owner (recover, compare); approve is direct (approvebody); initialized with supply (init, supply)"
  claims: "4fef427b86e277f5005eeb0d30479f449a2aece11d8218e39af50bc3e719bc1c"
related: []
---

## What happens

This initialized token has a supply at the block. Its permit sets an allowance only when the recovered ECDSA signer is the named owner. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. approve still works by a direct call.

## Evidence

- The [runtime code](https://etherscan.io/address/0x3d453c2c855fa91e7e09b2257c19594bb15ebca0#code) compares the recovered signer with the owner and reverts with "invalid signature" otherwise.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. permit (selector 0xd505accf, entry 0x17a9) reverts after the deadline, hashes the EIP-712 message with the owner's nonce, and calls the internal recover at 0x24b1, which checks s and v and calls the precompile at address 1 with all remaining gas (STATICCALL at 0x25ad) and reverts on a zero result. At 0x18b1 the recovered address is compared with the owner argument; a mismatch reverts with 'ERC20Permit: invalid signature'. On a match the owner's nonce is increased and the internal approve at 0x19f6 runs. approve (0x095ea7b3, entry 0x0b48) calls the same internal approve with the caller as owner, so the allowance stays settable by a direct call. Slot 0 holds the initializer flag set to 1, and totalSupply() returns 258,498,693.02 tokens of 18 decimals at the block, so this address is a token in use.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards all remaining gas (GAS opcode at 0x25ac).
- Ruled out: a delegatecall the scanner counted: the disassembly holds no DELEGATECALL opcode; the f4 bytes sit in push data and strings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
