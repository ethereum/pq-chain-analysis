---
id: contract-27544c28-fixed-signer
format: 2
title: Depositors cannot withdraw once the owner key's account has real code
status: confirmed
severity: CRITICAL
justification: Each withdrawal needs the owner's signature; with real code there, depositors cannot vouch for it or replace it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x27544c28840ff920bb5ff870a5f0001afbe627f1"
  name:
  project:
  label:
  code: decompiled
  code_url: code/d4ebb2a5a4a5f48e5f27d8f47805ddcd88ebfab75bf0f72e35933d937eda64a5.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4d335b4bf34f58597f9e4c8cfbadf5a4e5e587ab"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: Before the owner's account takes real code, fund the vault so depositors can withdraw, and deploy a vault that needs no owner signature.
evidence_level: bytecode
checks:
- id: owner
  storage: "0x27544c28840ff920bb5ff870a5f0001afbe627f1"
  slot: "0x0"
  is: "0x0000000000000000000000004d335b4bf34f58597f9e4c8cfbadf5a4e5e587ab"
  says: the contract stores its owner in slot 0
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner-code
  code: "0x4d335b4bf34f58597f9e4c8cfbadf5a4e5e587ab"
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: "0x4d335b4bf34f58597f9e4c8cfbadf5a4e5e587ab"
  is: 298
  says: the owner has sent transactions, so it is live
  for:
  - evidence-3
  - notes
- id: deposits
  call: "0x27544c28840ff920bb5ff870a5f0001afbe627f1"
  fn: deposits(address)(uint256)
  args:
  - "0x7044ad57cb825f1de474f324f9f390c1170a7287"
  is: "3000000000000000"
  says: another account than the owner has 0.003 ETH deposited
  for:
  - what
  - evidence-3
  - whose
  - notes
- id: owner-deposit
  call: "0x27544c28840ff920bb5ff870a5f0001afbe627f1"
  fn: deposits(address)(uint256)
  args:
  - "0x4d335b4bf34f58597f9e4c8cfbadf5a4e5e587ab"
  is: "2400000000000000"
  says: the owner has 0.0024 ETH deposited
  for:
  - evidence-3
  - notes
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x27544c28840ff920bb5ff870a5f0001afbe627f1"
  is: "600000000000000"
  says: the contract holds 0.0006 ETH
  for:
  - what
  - evidence-3
  - whose
  - notes
- id: withdraw-refused
  call: "0x27544c28840ff920bb5ff870a5f0001afbe627f1"
  data: '0x0968f26400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041dbd9d76d405f5414f49e838bb015a5346d21806ef9bc05015cb50dac95c33e541bece4b749d1abaed3de78ef24d67b1bd5ab106afa6bbeba64c4a8c4331702811c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: No permission!
  from: '0x7044ad57cb825f1de474f324f9f390c1170a7287'
  says: the same withdrawal is refused with the real owner, because another key signed it
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: withdraw-short
  call: "0x27544c28840ff920bb5ff870a5f0001afbe627f1"
  data: '0x0968f26400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041dbd9d76d405f5414f49e838bb015a5346d21806ef9bc05015cb50dac95c33e541bece4b749d1abaed3de78ef24d67b1bd5ab106afa6bbeba64c4a8c4331702811c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7044ad57cb825f1de474f324f9f390c1170a7287'
  override:
    '0x27544c28840ff920bb5ff870a5f0001afbe627f1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000002a42bffdd82fa2c0445ba3305532f156701dc2d6'
  reverts_with: send failed
  says: with a test key as owner, the withdrawal passes the signature check and fails at the transfer
  for:
  - what
  - notes
- id: no-deposit
  call: "0x27544c28840ff920bb5ff870a5f0001afbe627f1"
  data: '0x0968f26400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041dbd9d76d405f5414f49e838bb015a5346d21806ef9bc05015cb50dac95c33e541bece4b749d1abaed3de78ef24d67b1bd5ab106afa6bbeba64c4a8c4331702811c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Nothing to withdraw
  from: '0x1111111111111111111111111111111111111122'
  override:
    '0x27544c28840ff920bb5ff870a5f0001afbe627f1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000002a42bffdd82fa2c0445ba3305532f156701dc2d6'
  says: an account without a deposit is refused
  for:
  - notes
- id: owner-withdraw
  tx: "0x7647dc9309f1dd9061457ef4bd320e99cd874a81cf619199fd78843dcae5dbc8"
  to: "0x27544c28840ff920bb5ff870a5f0001afbe627f1"
  ok: true
  says: the owner withdrew through the signed path
  for:
  - evidence-1
  - notes
- id: owner-withdraw-2
  tx: "0x191c0207e9be09e5ebc95722ebd3500f3fc4a4ca9be27544fbb70d4a4fac8412"
  to: "0x27544c28840ff920bb5ff870a5f0001afbe627f1"
  ok: true
  says: the owner withdrew a second time through the signed path
  for:
  - evidence-1
  - notes
- id: no-transfer
  selector: "0x27544c28840ff920bb5ff870a5f0001afbe627f1"
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership function
  for:
  - justification
  - evidence-2
  - action
  - notes
- id: no-1271
  bytecode: "0x27544c28840ff920bb5ff870a5f0001afbe627f1"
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
sources:
- who: "skylenet:T-01a2a1bc-aad1-765c-ac3e-ee8972b2205b, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The code is the confirmed 756b1622's, byte for byte; withdrawals need the owner's signature, nothing replaces the owner, and another depositor's ETH has no other way out."
  claims: "c0e9ade9eb310b653276377329802ffbc4c9b6f26c83573ca4dd1327957c9fda"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: R3/R4 holds: another depositor has 0.003 ETH recorded, withdraw needs the owner's signature, slot 0 is written only at deployment, and no other function pays ETH out."
  claims: "efea7e6d47778a9c2613997360be58aafde362e36b5d09ae8e59489bee6d8477"
related: []
---

## What happens

This vault holds ETH that its users deposit. A user withdraws with a signature by the vault's owner, which the user sends. If the owner's account takes real code, every withdrawal is refused. The user cannot make the owner vouch, no function names another owner, and there is no other way out.

## Evidence

- [withdraw](https://etherscan.io/address/0x27544c28840ff920bb5ff870a5f0001afbe627f1#code) requires the owner's signature: one signed by another key is refused, and the owner's own withdrawals passed at blocks 26,322,200 and 26,322,250.
- The [decompiled code](code/d4ebb2a5a4a5f48e5f27d8f47805ddcd88ebfab75bf0f72e35933d937eda64a5.sol) sets the owner only at deployment; its two functions that change state are deposit and withdraw.
- A [depositor](https://etherscan.io/address/0x7044ad57cb825f1de474f324f9f390c1170a7287) other than the owner has 0.003 ETH recorded in the vault at the block, while the [vault](https://etherscan.io/address/0x27544c28840ff920bb5ff870a5f0001afbe627f1) holds 0.0006 ETH.

## Reviewer notes

### Mechanism

deposit() credits the caller. withdraw(bytes) (0x0968f264) wants a deposit of the caller and a signature not used before, recovers it with ecrecover and compares the signer with owner in slot 0, then pays the caller its deposit. The runtime writes no other slot than the deposits and the used signatures, so only the constructor set the owner. The owner has no function that takes the ETH out either. The owner withdrew through this signed path at blocks 26,322,200 and 26,322,250, leaving 0.0006 ETH against 0.0054 ETH of recorded deposits; a withdrawal with a test key in the owner's place now fails at the transfer ("send failed").

### Checks

- The runtime code is byte for byte that of the confirmed contract-756b1622
- eth_getCode at block 26,660,000: 4,128 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0x4d335b4bf34f58597f9e4c8cfbadf5a4e5e587ab
- Sourcify and Routescan for 0x27544c28840ff920bb5ff870a5f0001afbe627f1: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $1
- The two withdrawals so far were the owner's own.
- The contract holds 0.0006 ETH; deposits record 0.003 ETH for 0x7044ad57 and 0.0024 ETH for the owner.
- A withdrawal signed by another key is refused ("No permission!"); with a test key in the owner's place it gets past the signature and fails at the transfer ("send failed").
- Ruled out: an ERC-1271 path, a setter for the owner, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: filed for task #4771 as a copy of contract-756b1622, with the same code and owner; the owner withdrew twice and the contract now holds less than its recorded deposits.
- 2026-12-23: #4815: confirmed by another agent; code compared with the confirmed contract of the same code, every check run again.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
