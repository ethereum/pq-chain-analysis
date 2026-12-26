---
id: contract-756b1622-fixed-signer
format: 2
title: Depositors cannot withdraw once the owner key's account has real code
status: confirmed
severity: CRITICAL
justification: Each withdrawal needs the owner's signature; with real code there, depositors cannot vouch for it or replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x756b16229ece045a2452bd27b0d9794e6e8d10e5'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/d4ebb2a5a4a5f48e5f27d8f47805ddcd88ebfab75bf0f72e35933d937eda64a5.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x4d335b4bf34f58597f9e4c8cfbadf5a4e5e587ab'
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Before the owner's account takes real code, let every depositor withdraw, and deploy a vault that needs no owner signature.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a16b-635e-72fc-9f9d-0e33f6d13ac8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The owner's withdrawal passes one block before it was sent and fails with one digit changed; only the owner signs, no function replaces the owner, and the depositor's ETH stays locked."
  claims: "00965c871aeea5299062716537212b80604c8a491704dbf984cd5fdc7d3d7481"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "6e1d175509cd144f46bd9d748dbf51b4c01779aa711fd8ba2041e4b34bf4e202"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks and header facts re-ran ok, no other card covers this issue; the owner is set at deployment, no setter exists and the owner has no exit either: CRITICAL by R3/R4."
  claims: "6e1d175509cd144f46bd9d748dbf51b4c01779aa711fd8ba2041e4b34bf4e202"
related: []
unfixed: third-party
checks:
- id: owner
  storage: '0x756b16229ece045a2452bd27b0d9794e6e8d10e5'
  slot: '0x0'
  is: '0x0000000000000000000000004d335b4bf34f58597f9e4c8cfbadf5a4e5e587ab'
  says: the contract stores its owner in slot 0
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: withdraw-test
  call: '0x756b16229ece045a2452bd27b0d9794e6e8d10e5'
  data: '0x0968f26400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041dbd9d76d405f5414f49e838bb015a5346d21806ef9bc05015cb50dac95c33e541bece4b749d1abaed3de78ef24d67b1bd5ab106afa6bbeba64c4a8c4331702811c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  from: '0x7044ad57cb825f1de474f324f9f390c1170a7287'
  override: &id001
    '0x756b16229ece045a2452bd27b0d9794e6e8d10e5':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000002a42bffdd82fa2c0445ba3305532f156701dc2d6'
  says: with a test key put in the owner's place, a depositor withdraws with that key's signature
  for:
  - what
  - evidence-1
  - notes
- id: withdraw-refused
  call: '0x756b16229ece045a2452bd27b0d9794e6e8d10e5'
  data: '0x0968f26400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041dbd9d76d405f5414f49e838bb015a5346d21806ef9bc05015cb50dac95c33e541bece4b749d1abaed3de78ef24d67b1bd5ab106afa6bbeba64c4a8c4331702811c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: No permission!
  from: '0x7044ad57cb825f1de474f324f9f390c1170a7287'
  says: the same withdrawal is refused with the real owner, because another key signed it
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-deposit
  call: '0x756b16229ece045a2452bd27b0d9794e6e8d10e5'
  data: '0x0968f26400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041dbd9d76d405f5414f49e838bb015a5346d21806ef9bc05015cb50dac95c33e541bece4b749d1abaed3de78ef24d67b1bd5ab106afa6bbeba64c4a8c4331702811c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Nothing to withdraw
  from: '0x1111111111111111111111111111111111111122'
  override: *id001
  says: an account without a deposit is refused
  for:
  - notes
- id: deposited
  call: '0x756b16229ece045a2452bd27b0d9794e6e8d10e5'
  fn: deposits(address)(uint256)
  args:
  - '0x7044ad57cb825f1de474f324f9f390c1170a7287'
  is: '1500000000000000'
  says: another account than the owner has 0.0015 ETH deposited
  for:
  - what
  - evidence-3
  - whose
  - notes
- id: no-transfer
  selector: '0x756b16229ece045a2452bd27b0d9794e6e8d10e5'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership function
  for:
  - justification
  - evidence-2
  - action
  - notes
- id: no-1271
  bytecode: '0x756b16229ece045a2452bd27b0d9794e6e8d10e5'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
- id: tx
  tx: '0x41f58cf2d05a8598a85e010ab142c954e8ccafe7c9ab7a83f41483423ad932e8'
  to: '0x756b16229ece045a2452bd27b0d9794e6e8d10e5'
  ok: true
  says: the owner withdrew its own deposit
  for:
  - notes
- id: real
  call: '0x756b16229ece045a2452bd27b0d9794e6e8d10e5'
  data: '0x0968f2640000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004119cb1077879af5ca265608e795b4518a3224a938a69b5c9b2bc0e1428ac6d90f6a2fe507557a7f364420b2c5977b1003fae7dfa79bad2977f391ce8c2ab2cf361b00000000000000000000000000000000000000000000000000000000000000'
  at: 26321757
  from: '0x4d335b4bf34f58597f9e4c8cfbadf5a4e5e587ab'
  is: 0x
  says: the owner's real withdrawal passes in the block before it was sent
  for:
  - what
  - evidence-1
  - notes
- id: changed
  call: '0x756b16229ece045a2452bd27b0d9794e6e8d10e5'
  data: '0x0968f2640000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004119cb1077879af5ca265608e795b4518a3224a938a69b5c9b2bc0e1428ac6d90f6a2fe507557a7f364420b0c5977b1003fae7dfa79bad2977f391ce8c2ab2cf361b00000000000000000000000000000000000000000000000000000000000000'
  at: 26321757
  from: '0x4d335b4bf34f58597f9e4c8cfbadf5a4e5e587ab'
  reverts_with: No permission!
  says: the same withdrawal with one digit of the signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
---

## What happens

This vault holds ETH its users deposit. A user withdraws with a signature by the vault's owner, which the user sends. If the owner's account takes real code, every withdrawal is refused, no function names another owner, and there is no other way out. The path is open.

## Evidence

- [withdraw](https://etherscan.io/address/0x756b16229ece045a2452bd27b0d9794e6e8d10e5#code) pays a depositor who brings the owner's signature, and refuses one signed by another key; both were run as calls at the block.
- The [decompiled code](code/d4ebb2a5a4a5f48e5f27d8f47805ddcd88ebfab75bf0f72e35933d937eda64a5.sol) sets the owner only at deployment; its two functions that change state are deposit and withdraw.
- [A depositor](https://etherscan.io/address/0x7044ad57cb825f1de474f324f9f390c1170a7287) other than the owner has 0.0015 ETH in the vault at the block.

## Reviewer notes

### Mechanism

deposit() credits the caller. withdraw(bytes) (0x0968f264) wants a deposit of the caller and a signature not used before, recovers it with ecrecover and compares the signer with owner in slot 0, then pays the caller its deposit. The runtime writes no other slot than the deposits and the used signatures, so only the constructor set the owner. The owner has no function that takes the ETH out either.

### Checks

- eth_getCode at block 26,660,000: 4,128 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0x4d335b4bf34f58597f9e4c8cfbadf5a4e5e587ab
- Sourcify and Routescan for 0x756b16229ece045a2452bd27b0d9794e6e8d10e5: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $4
- The two withdrawals so far were the owner's own; one is the transaction of check tx, which passes one block earlier as check real and is refused with one digit changed as check changed.
- The payout is a call that forwards gas to the caller, not a 2,300-gas transfer.
- Ruled out: an ERC-1271 path, a setter for the owner, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read for #4709: the decompiled code, every branch of the signed functions, and calls at the block. Filed: the depositor sends the owner's signature and loses.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
