---
id: contract-2c64edc3-rotate-signer-before-migrating
format: 2
title: Owner must hand over ownership before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed relays stop if the owner moves to real code; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c64edc3cbc5e75693eb9e7ba3844d88a0447688'
  code: bytecode
  code_url: https://etherscan.io/address/0x2c64edc3cbc5e75693eb9e7ba3844d88a0447688#code
  copies: 1
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership to a fresh key with setOwner before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x2c64edc3cbc5e75693eb9e7ba3844d88a0447688'
  has: 5afa158015611218573d6000803e3d6000fd5b5050604051601f1901516000546001600160a01b03918216911614
  says: the signature check calls the recovery precompile with all gas, reverts if the call fails, and compares
    the recovered address with slot 0
  for:
  - evidence-1
  - justification
  - what
- id: recaddr
  bytecode: '0x2c64edc3cbc5e75693eb9e7ba3844d88a0447688'
  has: 5b60008060016111ca8761374056
  says: the signature check at 0x11bc puts precompile address 1 on the stack before building the digest
  for:
  - evidence-1
- id: exec
  bytecode: '0x2c64edc3cbc5e75693eb9e7ba3844d88a0447688'
  has: 5b600780546000916060919083611a9383614586565b909155508635148015611ab35750611aad868686866111bc56
  says: the relay bumps the nonce in slot 7, requires the signed nonce to match and runs the signature check
  for:
  - evidence-1
  - justification
  - what
- id: relaycall
  bytecode: '0x2c64edc3cbc5e75693eb9e7ba3844d88a0447688'
  has: 611ac86040870160208801613d31565b6001600160a01b031634611adf604089018961438c565b604051611aed929190614224565b60006040518083038185875af1
  says: after the check, the relay calls the signed target with the sent ETH and the signed data
  for:
  - what
- id: modifier
  bytecode: '0x2c64edc3cbc5e75693eb9e7ba3844d88a0447688'
  has: 5b600080546001600160a01b031633148061125757503330145b
  says: the owner guard lets the caller through when it is slot 0 or the contract itself
  for:
  - evidence-2
  - justification
  - whose
- id: owner-slot
  storage: '0x2c64edc3cbc5e75693eb9e7ba3844d88a0447688'
  slot: 0
  is: '0x04d8b984e8d79c30fe7481b575acc8983f633676'
  says: the stored owner is 0x04d8b984e8d79c30fe7481b575acc8983f633676
  for:
  - evidence-1
  - what
- id: owner-code
  code: '0x04d8b984e8d79c30fe7481b575acc8983f633676'
  is: empty
  says: the owner has no code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x04d8b984e8d79c30fe7481b575acc8983f633676'
  min: 82
  says: the owner key has sent transactions, so it is live
  for:
  - action
  - evidence-2
- id: nonce-zero
  storage: '0x2c64edc3cbc5e75693eb9e7ba3844d88a0447688'
  slot: 7
  is: 0
  says: 'the relay nonce is zero: no signed call has been relayed'
  for:
  - what
- id: setowner-owner
  call: '0x2c64edc3cbc5e75693eb9e7ba3844d88a0447688'
  fn: setOwner(address)(bool)
  args:
  - '0x04d8b984e8d79c30fe7481b575acc8983f633676'
  from: '0x04d8b984e8d79c30fe7481b575acc8983f633676'
  is: true
  says: the owner can call setOwner directly
  for:
  - action
  - evidence-2
  - justification
- id: setowner-other
  call: '0x2c64edc3cbc5e75693eb9e7ba3844d88a0447688'
  fn: setOwner(address)(bool)
  args:
  - '0x04d8b984e8d79c30fe7481b575acc8983f633676'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: not authorized
  says: another caller cannot call setOwner
  for:
  - evidence-2
- id: withdraw-owner
  call: '0x2c64edc3cbc5e75693eb9e7ba3844d88a0447688'
  fn: withdraw(address,uint256)(bool)
  args:
  - '0x04d8b984e8d79c30fe7481b575acc8983f633676'
  - 638091007303632
  from: '0x04d8b984e8d79c30fe7481b575acc8983f633676'
  is: true
  says: the owner can withdraw the contract's ETH directly
  for:
  - whose
- id: no1271
  bytecode: '0x2c64edc3cbc5e75693eb9e7ba3844d88a0447688'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2c64edc3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the signed relay (0xb884495d)
    accepts only an ECDSA signature from the stored owner (a live account); the owner can hand over with setOwner
    and withdraw directly. The relay nonce is 0. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: the signed relay accepts only an ECDSA signature from the stored owner, the relay nonce is 0, and the live owner can hand over with setOwner. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "7bc2975206b9f65a1240d8807c90b30f590bd50d41054f3acd4c7e36f8ea5b04"
related: []
---

## What happens

Anyone can relay a call from this contract to any address, with any data and ETH, once the owner's key signs it with ECDSA; no call has been relayed so far. If the owner's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x2c64edc3cbc5e75693eb9e7ba3844d88a0447688#code) recovers the relay's signer with ECDSA and accepts it only if it equals the stored owner.
- [setOwner](https://etherscan.io/address/0x2c64edc3cbc5e75693eb9e7ba3844d88a0447688#code) replaces the owner; only the owner or the contract itself may call it, and the owner is a key with no code.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0xb884495d (payable) takes a struct (nonce, target, data) and v, r, s. At 0x1a7e it reads the nonce in slot 7, stores it plus one, requires the struct's nonce to equal the old value and calls the check at 0x11bc. That check builds a typed-data digest (a type hash over nonce, target and the data's hash, with the value in slot 8), calls the ecrecover precompile (address 1) with all gas, reverts if the call fails, and returns whether the recovered address equals slot 0, the owner. On success (0x1ab9) the contract CALLs the struct's target with msg.value and the struct's data. Selector 0x7e1f4d5b exposes the same check as a read. The owner functions (setOwner 0x13af4035, withdraw 0xf3fef3a3 and others) use the guard at 0x123e: caller equals slot 0 or the contract itself. So a relayed call can also reach the owner functions. The owner, a key with no code and 82 transactions, can call setOwner directly; an eth_call of setOwner from it returns true, and from another address reverts with 'not authorized'. The relay nonce is 0 at the block, so the signed path has never been used.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the code has no 0x1626ba7e selector, and the check at 0x11bc only compares the recovered address with slot 0.
- Ruled out: a fixed gas amount: the recovery call passes GAS (all remaining gas), so nothing breaks with nobody migrating.
- Ruled out: a direct path for the same act: the arbitrary call with any data is reached only through the signed relay; the owner keeps direct access to the owner functions (setOwner, withdraw), which an owner with real code can still call.
- Ruled out: funds locked: the owner can withdraw the ETH directly (eth_call of withdraw from the owner returns true), so impact is liveness. Token holdings were not read; the card makes no claim about them.
- Ruled out: children: the contract registers child contracts (getChildren lists three); their code is not part of this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
