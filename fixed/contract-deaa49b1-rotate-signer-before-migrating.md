---
id: contract-deaa49b1-rotate-signer-before-migrating
format: 2
title: A paymaster's owner must rotate its signer before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until signer 0xcb64...ee84 moves to real code; the live owner can install another signer with
  one call first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdeaa49b13cbde5a8d1af1f2f382b45bb48cf34df'
  code: decompiled
  code_url: code/0x178915d5d6a0b54db3e869c121b0cfbb844ba5899197e47366d124846b2f4866.sol
  copies: 6
  family: b8537f4487ffd2b5bed78832fe9276d3
  upgradeable: 'no'
  admin: '0x10e67b755905ba0a276e08596c79c64858d70595'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 101
impact: liveness
action: Install a new verifying signer with the owner's setter (0x05b1737e) before 0xcb64...ee84 moves its account
  to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xdeaa49b13cbde5a8d1af1f2f382b45bb48cf34df'
  fn: verifyingSigner()(address)
  is: '0xcb64eb4486cebd2f8b4de16dfcf5c0e589eaee84'
  says: the verifying signer is 0xcb64...ee84
  for:
  - justification
  - what
- id: slot1
  storage: '0xdeaa49b13cbde5a8d1af1f2f382b45bb48cf34df'
  slot: '0x1'
  is: '0x000000000000000000000000cb64eb4486cebd2f8b4de16dfcf5c0e589eaee84'
  says: the signer sits in storage slot 1
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0xdeaa49b13cbde5a8d1af1f2f382b45bb48cf34df'
  has: 611034611198565b7fffffffffffffffffffffffff0000000000000000000000000000000000000000600154161760015580f3
  says: 0x05b1737e passes the owner check at 0x1198 and writes the new address into slot 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setowner
  call: '0xdeaa49b13cbde5a8d1af1f2f382b45bb48cf34df'
  data: '0x05b1737e000000000000000000000000cb64eb4486cebd2f8b4de16dfcf5c0e589eaee84'
  from: '0x10e67b755905ba0a276e08596c79c64858d70595'
  is: 0x
  says: the owner can call the signer setter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setother
  call: '0xdeaa49b13cbde5a8d1af1f2f382b45bb48cf34df'
  data: '0x05b1737e000000000000000000000000cb64eb4486cebd2f8b4de16dfcf5c0e589eaee84'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - evidence-1
  - justification
- id: owner
  call: '0xdeaa49b13cbde5a8d1af1f2f382b45bb48cf34df'
  fn: owner()(address)
  is: '0x10e67b755905ba0a276e08596c79c64858d70595'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x10e67b755905ba0a276e08596c79c64858d70595'
  min: 2
  says: the owner is a live account
  for:
  - justification
- id: no1271
  bytecode: '0xdeaa49b13cbde5a8d1af1f2f382b45bb48cf34df'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: deposit
  call: '0xdeaa49b13cbde5a8d1af1f2f382b45bb48cf34df'
  fn: getDeposit()(uint256)
  is: '781887044748838517'
  says: the paymaster's EntryPoint deposit is 0.78 ETH
  for:
  - whose
- id: withdraw
  call: '0xdeaa49b13cbde5a8d1af1f2f382b45bb48cf34df'
  fn: withdrawTo(address,uint256)()
  args:
  - '0x10e67b755905ba0a276e08596c79c64858d70595'
  - '781887044748838517'
  from: '0x10e67b755905ba0a276e08596c79c64858d70595'
  is: ''
  says: the owner withdraws the whole deposit without a signature
  for:
  - whose
- id: withcode
  replay: '0xe8dc66c591c4cd64eabcc0ee82069de3edcd01aa8632f4bd533ad4c1ca39b722'
  run: eip8151_signer_code
  ok: false
  says: the sponsored operation fails with real code at the signer
  for:
  - evidence-2
  - what
- id: today
  replay: '0xe8dc66c591c4cd64eabcc0ee82069de3edcd01aa8632f4bd533ad4c1ca39b722'
  run: today
  ok: true
  says: the same operation succeeds today
  for:
  - evidence-2
  - what
- id: owner-gate
  bytecode: '0xdeaa49b13cbde5a8d1af1f2f382b45bb48cf34df'
  has: '73ffffffffffffffffffffffffffffffffffffffff6000541633036111b957'
  says: the guard at 0x1198 compares the caller with the owner in slot 0 and reverts otherwise; it recovers no signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-deaa49b1, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified paymaster: the signer sits in slot 1 and the live owner''s setter 0x05b1737e rewrites
    it; the owner withdraws the EntryPoint deposit without a signature. Moved to rotate-signer-before-migrating,
    INFORMATIONAL. Refuter agreed.'
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner 0x10e6...0595, a live account (owner, ownernonce), calls 0x05b1737e directly; the function passes a plain caller check against the owner in slot 0 and writes the new verifying signer into slot 1 without any signature being recovered (setter, owner-gate, setowner, setother)."
related: []
---

## What happens

This ERC-4337 paymaster sponsors user operations only when they carry a signature recovered to its stored signer 0xcb64...ee84. If that account takes real code, sponsorship stops (an EIP-7702 delegation keeps working); the owner can replace the signer first.

## Evidence

- The [runtime code](https://etherscan.io/address/0xdeaa49b13cbde5a8d1af1f2f382b45bb48cf34df#code) stores the signer in slot 1; an owner-only function (0x05b1737e) rewrites it.
- A replay of [a sponsored operation](https://etherscan.io/tx/0xe8dc66c591c4cd64eabcc0ee82069de3edcd01aa8632f4bd533ad4c1ca39b722) fails with real code at the signer and passes with a delegation.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly and the decompiler. verifyingSigner() returns slot 1 (0xcb64eb4486cebd2f8b4de16dfcf5c0e589eaee84, no code, nonce 0). The paymaster's validation recovers the operation's paymaster signature with a staticcall to address 1 and compares it with that signer; the traced window shows every recovery returned 0xcb64...ee84. Function 0x05b1737e(address) checks the owner (internal 0x1198, 'Ownable: caller is not the owner') and then writes the low 20 bytes of slot 1 (bytes at 0x1034-0x105d: mask, SLOAD slot 1, OR, SSTORE slot 1). The owner 0x10e6...0595 is an EIP-7702 delegated account with nonce 2. The deposit at the EntryPoint (0.78 ETH) is withdrawn by the owner without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: A signer fixed in the code: it is stored in slot 1 and the owner-only 0x05b1737e rewrites it (simulated from the owner it succeeds, from another address it reverts).
- Ruled out: An ERC-1271 route for a signer with code: no 0x1626ba7e selector in the code.
- Ruled out: Locked funds: the EntryPoint deposit is the operator's; withdrawTo is owner-only and needs no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: 0x05b1737e replaces the key by a direct caller-checked call.
