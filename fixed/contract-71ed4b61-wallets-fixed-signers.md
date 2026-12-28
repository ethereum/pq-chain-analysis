---
id: contract-71ed4b61-wallets-fixed-signers
format: 2
title: "Smart wallet stops obeying its fixed key once that account takes real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the key's account takes real code; it can send its own operation, so its wallet vouches first."
category: "migration-notice"
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-26
block: 26716000
contract:
  address: "0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa2263e0aad3dac5e974ee07e81396030b7c72f31"
value:
  usd: 0
  whose: "users"
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Move the wallet's funds out before the key's account takes code that can't vouch for its signatures."
evidence_level: "executed"
checks:
- id: owner-slot
  storage: "0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6"
  slot: "0x0"
  is: "0x000000000000000000000000a2263e0aad3dac5e974ee07e81396030b7c72f31"
  says: slot 0 holds the owner, the wallet's only signer
  for: [what, evidence-1]
- id: owner
  call: "0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6"
  fn: owner()(address)
  is: "0xa2263e0aad3dac5e974ee07e81396030b7c72f31"
  says: the wallet's owner is 0xa2263e0a
  for: [what, evidence-1]
- id: test-owner
  call: "0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6"
  data: "0x19822f7c00000000000000000000000000000000000000000000000000000000000000600101010101010101010101010101010101010101010101010101010101010101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000071ed4b6158aa715a99b5f3b5bea561021fb37bb60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410423e555dc33b1cb11d673c8c4c4d47794c539862c27fb4ad27d9be66724f0677830a7478583ea4b49429d7df48b9a22c9b9dbfc63a3b01dffd2dd21365414201b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  override:
    "0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000001563915e194d8cfba1943570603f7606a3115508"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: with a test key as owner, that key's ECDSA signature is accepted (0 is valid)
  for: [what, evidence-2, justification]
- id: wrong-key
  call: "0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6"
  data: "0x19822f7c00000000000000000000000000000000000000000000000000000000000000600101010101010101010101010101010101010101010101010101010101010101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000071ed4b6158aa715a99b5f3b5bea561021fb37bb60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410423e555dc33b1cb11d673c8c4c4d47794c539862c27fb4ad27d9be66724f0677830a7478583ea4b49429d7df48b9a22c9b9dbfc63a3b01dffd2dd21365414201b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  reverts_with: bad sig
  says: the same signature is refused while the real owner is set
  for: [evidence-2, notes]
- id: v28
  call: "0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6"
  data: "0x19822f7c00000000000000000000000000000000000000000000000000000000000000600202020202020202020202020202020202020202020202020202020202020202000000000000000000000000000000000000000000000000000000000000000000000000000000000000000071ed4b6158aa715a99b5f3b5bea561021fb37bb6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041758058e0c0910aeec6a598ee4fae13c23148472ee2374694d77d38ceed4d96ea6e17dede9727b551891699ecdb50f0892de7a6a6f19ef5c6f9225eb248624f0b1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  override:
    "0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000001563915e194d8cfba1943570603f7606a3115508"
  reverts_with: bad sig
  says: a valid signature with v 28 is refused even from the owner in place
  for: [notes]
- id: exec-guard
  call: "0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6"
  data: "0xb61d27f60000000000000000000000001563915e194d8cfba1943570603f7606a3115508000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1563915e194d8cfba1943570603f7606a3115508"
  reverts: true
  says: nobody but the EntryPoint can make it act
  for: [what, notes]
- id: exec-count
  call: "0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6"
  fn: execCount()(uint256)
  is: 0
  says: the wallet has run no operation
  for: [whose, notes]
- id: no-setter-transfer
  selector: "0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6"
  fn: transferOwnership(address)
  absent: true
  says: there is no transferOwnership function to change the owner
  for: [action, justification, evidence-3]
- id: no-setter-setowner
  selector: "0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6"
  fn: setOwner(address)
  absent: true
  says: there is no setOwner function to change the owner
  for: [action, justification, evidence-3]
- id: no-setter-initialize
  selector: "0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6"
  fn: initialize(address)
  absent: true
  says: there is no initialize function to change the owner
  for: [action, justification, evidence-3]
- id: no-setter-upgrade
  selector: "0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: there is no upgradeToAndCall function to change the owner
  for: [action, justification, evidence-3]
- id: handleops-open
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: this EntryPoint runs a bundle sent by a caller with code, so the owner can send its own operation
  for: [what, justification]
- id: no-deposit
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  fn: balanceOf(address)(uint256)
  args: ["0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6"]
  is: 0
  says: the wallet has no deposit in EntryPoint v0.7
  for: [notes]
sources:
- study: ecrecover-caller-census
  who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: wallet takes only EntryPoint v0.7, whose handleOps accepts a caller with code, so the owner vouches first (covered); owner has only a 7702 delegation; funds-locked if unprepared"
  claims: "5cc2c97195351cf27130fc50bcee599f260521afebe3b46c77764e60158abc39"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner in slot 0 is the only signer, no setter; EntryPoint v0.7 takes handleOps from a caller with code, so the owner vouches; no deposit, ETH or token: liveness."
  claims: "580c042258b2631ab1616bb7e50ea8d92a11b0dd36e8aa4adbd87b8b85c8ef4a"
related: []
---

## What happens

This ERC-4337 smart wallet runs an operation only when its owner signed it with ECDSA, and no function replaces that owner. If the owner's account takes real code, it can still send its own operation, so its wallet vouches first. One that can't vouch loses the wallet.

## Evidence

- The [wallet](https://etherscan.io/address/0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6#code) stores one address in its first slot, its owner, and checks every operation against it.
- In a simulation on [its code](https://etherscan.io/address/0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6#code), a test key put in its place signs an operation and the wallet accepts it; with the real owner set, it refuses.
- [The code](https://etherscan.io/address/0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6#code) has six functions, and none of them changes the owner or the code.

## Reviewer notes

### Mechanism

Unverified, 1,794 bytes, no proxy. validateUserOp takes only EntryPoint v0.7, recovers a 65-byte signature over the operation's hash, first as it is and then as a personal message, and compares the signer with slot 0. It reads v from the wrong byte, always gets 0 and uses 27, so only signatures with v 27 pass. execute takes only the EntryPoint.

### Checks

- eth_getCode at block 26,716,000: 1,794 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,716,000: 0xa2263e0aad3dac5e974ee07e81396030b7c72f31
- Sourcify and Etherscan for 0x71ed4b6158aa715a99b5f3b5bea561021fb37bb6: not verified
- value at block 26,716,000: 0.00 ETH + 0 priced tokens = $0
- Copies: 0x363c2eb9 has the same code. The owner 0xa2263e0a is an EIP-7702 account, which still recovers.
- Its one use is a validation in a trace of tx 0xc88b2ee9; the operation around it reverted.
- Nothing at stake: the wallet holds no ETH or priced token, has no EntryPoint deposit and has run no operation, so its impact is liveness.
- Covered by the amended EIP-8151: the owner can send its own operation to EntryPoint v0.7, which takes handleOps from a caller with code, and the wallet's code never reads the transaction's origin.

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26716000.
- 2026-12-26: read for #5655; the review could not read it at its own block, where it had no code yet.
- 2026-12-27: sorted for #5758: covered by the vouch, the owner sends its own operation; impact funds-locked to liveness, as nothing is at stake (check no-deposit).
