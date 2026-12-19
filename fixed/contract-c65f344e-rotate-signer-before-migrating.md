---
id: contract-c65f344e-rotate-signer-before-migrating
format: 2
title: One signed function stops if its fee authority moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signatures stop counting only if that key's account takes real code; the owner can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc65f344e8e36c9eb7ec7a3c2a6fc2995df670266'
  code: bytecode
  code_url: https://etherscan.io/address/0xc65f344e8e36c9eb7ec7a3c2a6fc2995df670266#code
  copies: 1
  upgradeable: 'no'
  admin: '0x43d5821a2af8a8aec26dcf2842ba9c2a9f910188'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the fee authority with setFeeAuth before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: sel
  selector: '0xc65f344e8e36c9eb7ec7a3c2a6fc2995df670266'
  fn: sharedUserCollectFees(address,string,bytes)
  says: the contract has a function with selector 0x05b00ee9
  for:
  - what
- id: entry
  bytecode: '0xc65f344e8e36c9eb7ec7a3c2a6fc2995df670266'
  has: 6305b00ee91461020a57
  says: the dispatcher sends selector 0x05b00ee9 to its entry
  for:
  - what
- id: hop
  bytecode: '0xc65f344e8e36c9eb7ec7a3c2a6fc2995df670266'
  has: 5b610772838383611e74565b
  says: that function calls the internal one that checks the signature
  for:
  - what
- id: recover
  bytecode: '0xc65f344e8e36c9eb7ec7a3c2a6fc2995df670266'
  has: 6120088287612a07565b
  says: the internal function recovers the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xc65f344e8e36c9eb7ec7a3c2a6fc2995df670266'
  has: 600e549091506001600160a01b0380831691161461205c
  says: the recovered address must equal the address in storage slot 14, else the call reverts
  for:
  - evidence-1
  - what
- id: slot
  storage: '0xc65f344e8e36c9eb7ec7a3c2a6fc2995df670266'
  slot: 14
  is: '0xf52bf02e0abf594f77b84550165bec005bb51e8a'
  says: slot 14 holds the fee authority address
  for:
  - evidence-1
  - justification
  - what
- id: nocode
  code: '0xf52bf02e0abf594f77b84550165bec005bb51e8a'
  is: empty
  says: the fee authority is an account with no code
  for:
  - what
- id: signernonce
  nonce: '0xf52bf02e0abf594f77b84550165bec005bb51e8a'
  is: 0
  says: the fee authority has sent no transaction
  for:
  - notes
- id: setter
  bytecode: '0xc65f344e8e36c9eb7ec7a3c2a6fc2995df670266'
  has: 5b5f546001600160a01b03163314610c7b5760405162461bcd60e51b8152600401610879906134ca565b600e80546001600160a01b0319166001600160a01b039290921691909117905556
  says: the function writes slot 14 only when the caller equals the slot-0 owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsel
  bytecode: '0xc65f344e8e36c9eb7ec7a3c2a6fc2995df670266'
  has: 63348ef988146103fa57
  says: selector 0x348ef988, setFeeAuth(address), is dispatched to that function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xc65f344e8e36c9eb7ec7a3c2a6fc2995df670266'
  fn: owner()(address)
  is: '0x43d5821a2af8a8aec26dcf2842ba9c2a9f910188'
  says: the owner is this account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x43d5821a2af8a8aec26dcf2842ba9c2a9f910188'
  is: 11
  says: the owner has sent 11 transactions
  for:
  - evidence-2
- id: setentry
  bytecode: '0xc65f344e8e36c9eb7ec7a3c2a6fc2995df670266'
  has: 5b348015610405575f5ffd5b50610229610414366004612fb9565b610c52565b
  says: the setFeeAuth entry jumps to the owner-guarded function
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified fee contract (same signed function 0x05b00ee9 and setFeeAuth as fbd49c66, settled in this
    batch; owner a plain account with 11 transactions; fee authority in slot 14 a plain account with no code; holds
    about 0.0005 ETH): the signed function recovers with OpenZeppelin ECDSA and requires equality with slot 14,
    which only the owner''s setFeeAuth replaces; no ERC-1271 selector: INFORMATIONAL PQ-17 notice, candidate (unverified).
    Refuter unsure: (1) dormancy not stated in the card (header shows 0 transactions in 90 days; same call as on
    ccdea297); (2) collectFees(address) was not traced, so whether an unsigned path does the same act is open; the
    card makes no claim about it (action and whose left empty), and the key holder is the fee authority, not the
    user, so a direct path would not make this PQ-19. (3) path-closed and breaks-by-itself need a trace the refuter
    cannot run; the recovery forwards all gas so nothing is fixed.'
related: []
---

## What happens

One function of this contract needs an ECDSA signature from a stored address, the fee authority. That address is an account without code; if it takes real code its signatures stop counting, while an EIP-7702 delegation keeps working. The owner can replace it with setFeeAuth.

## Evidence

- The [contract bytecode](https://etherscan.io/address/0xc65f344e8e36c9eb7ec7a3c2a6fc2995df670266#code) recovers a signature with ECDSA and requires it to equal the address in storage slot 14.
- setFeeAuth writes that slot and only the [owner](https://etherscan.io/address/0x43d5821a2af8a8aec26dcf2842ba9c2a9f910188), an account that has sent 11 transactions, can call it.

## Reviewer notes

### Mechanism

Selector 0x05b00ee9 (named sharedUserCollectFees(address,string,bytes) in a public signature database, a lead only) jumps to an internal function that, after earlier checks on its arguments (a call with a one-byte signature reverts with 'Share Collect Fees' before the recovery), hashes its arguments with the caller, recovers the signature with the OpenZeppelin ECDSA code (ecrecover precompile, then a revert on a zero result) and requires the recovered address to equal storage slot 14, reverting 'Invalid signature' otherwise. The only write to slot 14 I found in the runtime code is in setFeeAuth (selector 0x348ef988), guarded by the slot-0 owner. Under EIP-8151 a signer account with real code recovers nothing, so the call reverts until the owner sets a new key. The code is not verified; read from bytecode, no decompiled source used.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch for a signer with code: on the path I read, the recovered address is compared by plain equality with slot 14; I found no ERC-1271 call on it (not exhaustively decoded: the code is unverified).
- Ruled out: Signer already has code: slot 14 holds an account with no code and no transactions at the block.
- Ruled out: Owner cannot act: the owner is an account with no code that has sent 11 transactions; renounceOwnership exists (selector 0x715018a6) but the owner is not zero.
- Ruled out: Replays or traces: none in the dossier; the address has had no call in the last 90 days and the signer made no recovery in the study window, so I cite no transaction.
- Ruled out: A rated issue beside the notice: the recovery gets all remaining gas (GAS opcode before STATICCALL), so no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
