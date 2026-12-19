---
id: contract-f0b9e575-signed-shortcut-lost
format: 2
title: Multisig owners whose accounts take real code lose signed confirmations
status: candidate
severity: INFORMATIONAL
justification: An owner with real code loses only the signed confirmation; it still confirms by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0b9e57528c1ebc2e104c7eb877a2af0fae7ae61'
  code: bytecode
  code_url: https://etherscan.io/address/0xf0b9e57528c1ebc2e104c7eb877a2af0fae7ae61#code
  copies: 265
  family: c7875b7458d9f9c3b2dd2ca7ce9c8807
value:
  usd: 902
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Confirm with confirm or execute from the owner's own account once that account takes real code.
evidence_level: bytecode
checks:
- id: forwarder
  bytecode: '0xf0b9e57528c1ebc2e104c7eb877a2af0fae7ae61'
  has: 73ef67af99564d229893145c73e1ce00c0462a612460325a03f4
  says: the address delegate-calls the fixed library 0xef67af99 with all gas
  for:
  - what
- id: ecrecover
  bytecode: '0xef67af99564d229893145c73e1ce00c0462a6124'
  has: 60018a8386866040518085815260
  says: the signature routine pushes address 1 (ecrecover) as the call target with r, s, v and the hash
  for:
  - evidence-1
  - justification
  - what
- id: sig-len
  bytecode: '0xef67af99564d229893145c73e1ce00c0462a6124'
  has: '604114611728'
  says: each signature must be 65 bytes
  for:
  - evidence-1
- id: signed-confirm
  bytecode: '0xef67af99564d229893145c73e1ce00c0462a6124'
  has: 60405151905061169c8a826101cd56
  says: the recovered address is passed to the owner confirmation routine at 0x01ce
  for:
  - evidence-1
  - justification
  - what
- id: direct-confirm
  bytecode: '0xef67af99564d229893145c73e1ce00c0462a6124'
  has: 600061145682335b600160a060020a038116600090815261010260205260408120
  says: the confirmation routine looks up the owner index of the caller (CALLER) in the same mapping
  for:
  - action
  - evidence-2
  - justification
  - what
- id: confirm-fn
  selector: '0xef67af99564d229893145c73e1ce00c0462a6124'
  fn: confirm(bytes32)
  says: owners can confirm a pending operation by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execute-fn
  selector: '0xef67af99564d229893145c73e1ce00c0462a6124'
  fn: execute(address,uint256,bytes)
  says: an owner can propose and confirm an operation by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: required
  call: '0xf0b9e57528c1ebc2e104c7eb877a2af0fae7ae61'
  fn: m_required()(uint256)
  is: '2'
  says: two confirmations are required
  for:
  - what
- id: owner-1
  call: '0xf0b9e57528c1ebc2e104c7eb877a2af0fae7ae61'
  fn: isOwner(address)(bool)
  args:
  - '0x0f47ea803926926f299b7f1afc8460888d850f47'
  is: 'true'
  says: an owner
  for:
  - what
- id: owner-2
  call: '0xf0b9e57528c1ebc2e104c7eb877a2af0fae7ae61'
  fn: isOwner(address)(bool)
  args:
  - '0x2c78b5621ed7ab70b2d8030abaa8c9c65ca6c95c'
  is: 'true'
  says: an owner
  for:
  - what
- id: owner-3
  call: '0xf0b9e57528c1ebc2e104c7eb877a2af0fae7ae61'
  fn: isOwner(address)(bool)
  args:
  - '0x9dc6fe83b92c358d8c29b8e33a2294bff1667504'
  is: 'true'
  says: an owner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f0b9e575, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Multisig forwarder (delegate-calls fixed library 0xef67af99, unverified): an owner can confirm and
    execute by its own call, and the signed send (0xb945d1f6) checks that the caller is an owner and then recovers
    a 65-byte signature (gas minus 25,050, not fixed; no ERC-1271), so an owner with real code loses only the signed
    shortcut: moved from rotate-signer-before-migrating to signed-shortcut-lost, INFORMATIONAL PQ-19. Holds 0.5
    ETH. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the forwarder to the library, the 65-byte ecrecover path feeding the same owner-confirmation routine that confirm/execute reach with CALLER, and the 2-of-3 owner state; a lost signed path beside a direct call is PQ-19, INFORMATIONAL migration-notice, impact liveness."
  claims: "6b925d238f834bb2de47425199bfd969e063be75d876b71cdf8c0812ef6602de"
related: []
---

## What happens

This 2-of-3 multisig wallet runs a code library that lets an owner submit co-owners' ECDSA signatures as their confirmations. An owner whose account takes real code can no longer confirm by signature; it still confirms by calling the wallet. An EIP-7702 delegation keeps working.

## Evidence

- The [library's bytecode](https://etherscan.io/address/0xef67af99564d229893145c73e1ce00c0462a6124#code) recovers each 65-byte signature with ecrecover and counts the signer as a confirming owner.
- The same [bytecode](https://etherscan.io/address/0xef67af99564d229893145c73e1ce00c0462a6124#code) has confirm and execute, which count the calling owner directly.

## Reviewer notes

### Mechanism

The address is a 47-byte forwarder that delegate-calls the constant library 0xef67af99 (no proxy slot). The library is an Ethereum-wallet style multisig (m_required at slot 0 = 2, m_numOwners at slot 1 = 3, owner index map at slot 0x102). Function 0xb945d1f6 (caller must be an owner) loops over up to ten signatures, requires 65 bytes each, recovers them with a CALL to address 1 forwarding all gas but 25,050, and passes the recovered address to the same internal confirmation routine (0x01ce) that confirm(bytes32) and execute(address,uint256,bytes) reach with CALLER (0x01c6). A co-owner with real code recovers nothing under EIP-8151 and its signature no longer counts, but it confirms the same operation by calling confirm or execute itself. Owners are changed only by the multisig itself (changeOwner, addOwner, removeOwner).

### Checks

- Header facts: this address alone, at block 26,438,999; 265 addresses run this code.
- Ruled out: ERC-1271: the library has no isValidSignature call; the recovered address is matched against the owner index only.
- Ruled out: fixed gas: the recovery forwards GAS minus 25,050, not a constant, so it does not fail for everyone under the new price.
- Ruled out: dormancy: no transaction called the address in the 90 days to the block (dossier lead); the wallet holds 0.5 ETH and its three owners are accounts without code.
- Ruled out: copies: 264 other addresses run the same library with their own owners; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
