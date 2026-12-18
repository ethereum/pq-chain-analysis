---
id: contract-f11dbdb5-rotate-signer-before-migrating
format: 2
title: Eligibility signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Signatures stop counting if the signer's account takes real code; the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd'
  code: bytecode
  code_url: https://etherscan.io/address/0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x843819e77947e2ca4f198dfa9c32cf49b598ef4b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setEligibilitySigner with a new key before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 0x01 (ecrecover) and forwards all gas
  for:
  - evidence-1
  - justification
  - what
- id: sigread
  bytecode: '0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd'
  has: 600f547f19457468657265756d205369676e6564204d6573736167653a0a3332000000005f908152601c839052603c90
  says: the signer slot is read next to the eth_sign message prefix that is hashed for recovery
  for:
  - notes
- id: compare
  bytecode: '0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd'
  has: 5b6001600160a01b031614
  says: the recovered address is compared for equality with the stored address
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call selector
  for:
  - evidence-1
  - what
- id: spin
  bytecode: '0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd'
  has: 63ca656a1a14610696
  says: the dispatcher routes selector 0xca656a1a to the entry routine
  for:
  - what
- id: elig
  bytecode: '0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd'
  has: 5b806115a257506115a2338686611ee7565b61160057604051
  says: the entry routine passes if a holder check is true or the signature routine (0x1ee7) returns true
  for:
  - what
- id: allowed
  bytecode: '0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd'
  has: 6370a0823160e01b8152
  says: the holder check calls balanceOf (0x70a08231) on stored collections
  for:
  - what
- id: signer
  call: '0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd'
  fn: eligibilitySigner()(address)
  is: '0x7d47e0484ea71be8ab551454f0d1e92811ee05ec'
  says: the stored signer is set
  for:
  - action
  - what
- id: signer-code
  code: '0x7d47e0484ea71be8ab551454f0d1e92811ee05ec'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: setter
  bytecode: '0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd'
  has: 63018f090a1461026d57
  says: setEligibilitySigner(address) (0x018f090a) is dispatched
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-body
  bytecode: '0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd'
  has: 5b610801611b52565b600f80546001600160a01b0319166001600160a01b039290921691909117905556
  says: the setter runs the owner check, then writes slot 15
  for:
  - notes
- id: owner-check
  bytecode: '0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd'
  has: 5b5f546001600160a01b03163314610f9857
  says: the owner check compares slot 0 with msg.sender
  for:
  - notes
- id: owner
  call: '0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd'
  fn: owner()(address)
  is: '0x843819e77947e2ca4f198dfa9c32cf49b598ef4b'
  says: the owner is this account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowed-n
  storage: '0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd'
  slot: '0x5'
  is: 1
  says: one allowed collection is stored
  for:
  - what
- id: owner-code
  code: '0x843819e77947e2ca4f198dfa9c32cf49b598ef4b'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner account holds an EIP-7702 delegation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f11dbdb5, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Eligibility signer must rotate its key before moving to real code. A caller passes the entry check
    if it holds an NFT of one allowed collection, or shows a signature from a stored signer key. A signer account
    that takes real code stops counting; an EIP-7702 delegation keeps working. The signer has no code today and
    the owner can replace it. Call setEligibilitySigner with a new key before the current signer''s account moves
    to real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

A caller passes the entry check if it holds an NFT of one allowed collection, or shows a signature from a stored signer key. A signer account that takes real code stops counting; an EIP-7702 delegation keeps working. The signer has no code today and the owner can replace it.

## Evidence

- [The code](https://etherscan.io/address/0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd#code) recovers the signature with ecrecover and compares it with the stored signer; it has no ERC-1271 call.
- [setEligibilitySigner](https://etherscan.io/address/0xf11dbdb5139664d1cb92b5315fbbc53269f5e4bd#code) replaces the signer and only the owner can call it.

## Reviewer notes

### Mechanism

The function behind selector 0xca656a1a (spin entry) runs a routine that takes a fee and then requires either a balanceOf>0 on an allowed collection (loop at 0x1217, slot 5 holds one collection) or the signature routine at 0x1ee7. That routine returns false if the signer (slot 15) is zero or the signature empty; otherwise it hashes chain id, this address and call data under the eth_sign prefix, calls ecrecover (0x21e9, all gas forwarded) and compares the result with slot 15 (EQ at 0x1ff0). No ERC-1271 path. The setter at 0x07f9 passes the owner check at 0x1b52 (slot 0 == CALLER) and then writes slot 15. Read from disassembly of unverified code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent, the recovery result is compared directly.
- Ruled out: Fixed gas: the recovery call forwards all gas (GAS before STATICCALL), so PQ-14 does not apply.
- Ruled out: Owner path: the owner is checked by msg.sender, not a signature; its EIP-7702 delegation does not change that.
- Ruled out: Direct path: a caller that holds an NFT of the allowed collection passes without any signature; slot 5 holds one collection.
- Ruled out: Dormancy: the signer is set (non-zero) at the block; no pause function was found.

### Questions

- Who holds the signer key (the owner or a separate service) is not shown by the chain; the action is addressed to the owner who controls the setter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
