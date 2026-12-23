---
id: contract-cbf339f9-rotate-signer-before-migrating
format: 2
title: Witness key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed requests count until the witness account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbf339f9d0ca453ad82b1aabaef2d8d36ee2ab01'
  code: bytecode
  code_url: https://etherscan.io/address/0xcbf339f9d0ca453ad82b1aabaef2d8d36ee2ab01#code
  copies: 1
  upgradeable: 'no'
  admin: '0x522002971ed5d51c2c6535083edfb2f6faf8b35e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setWitness with a new key before the account holding the current witness key moves to real code.
evidence_level: bytecode
checks:
- id: prefix
  bytecode: '0xcbf339f9d0ca453ad82b1aabaef2d8d36ee2ab01'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes requests with the Ethereum signed message prefix before recovering a signer
  for:
  - evidence-1
  - justification
  - what
- id: sigfail
  bytecode: '0xcbf339f9d0ca453ad82b1aabaef2d8d36ee2ab01'
  has: 5369676e617475726520766572696679206661696c6564
  says: the code reverts with the text Signature verify failed
  for:
  - evidence-1
  - justification
  - what
- id: witness
  storage: '0xcbf339f9d0ca453ad82b1aabaef2d8d36ee2ab01'
  slot: 2
  is: '0xf9eb4a2d48d8b366714f4f95cf0fdd3e64dc296d'
  says: storage slot 2, the witness the recovered signer is compared with, holds this address
  for:
  - evidence-1
  - justification
  - what
- id: witness-eoa
  code: '0xf9eb4a2d48d8b366714f4f95cf0fdd3e64dc296d'
  is: empty
  says: the witness account has no code at the block
  for:
  - what
- id: setter
  selector: '0xcbf339f9d0ca453ad82b1aabaef2d8d36ee2ab01'
  fn: setWitness(address)
  says: the code has a setWitness(address) function
  for:
  - action
  - justification
  - what
- id: setter-owner
  call: '0xcbf339f9d0ca453ad82b1aabaef2d8d36ee2ab01'
  fn: setWitness(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x522002971ed5d51c2c6535083edfb2f6faf8b35e'
  is: []
  says: a call to setWitness from the owner goes through at the block
  for:
  - action
  - justification
  - what
- id: setter-gated
  call: '0xcbf339f9d0ca453ad82b1aabaef2d8d36ee2ab01'
  fn: setWitness(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: setWitness refuses any caller but the owner
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xcbf339f9d0ca453ad82b1aabaef2d8d36ee2ab01'
  fn: owner()(address)
  is: '0x522002971ed5d51c2c6535083edfb2f6faf8b35e'
  says: the owner is this address
  for:
  - action
  - justification
  - what
- id: owner-eoa
  nonce: '0x522002971ed5d51c2c6535083edfb2f6faf8b35e'
  min: 28
  says: the owner has sent at least 28 transactions, so it is a live key
  for:
  - action
- id: no1271
  selector: '0xcbf339f9d0ca453ad82b1aabaef2d8d36ee2ab01'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not have the ERC-1271 selector
  for:
  - what
- id: no1271-legacy
  selector: '0xcbf339f9d0ca453ad82b1aabaef2d8d36ee2ab01'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code does not have the legacy ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cbf339f9, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Witness key must be replaced before its account moves to real code. Its signed functions pay ETH
    out or pass a call on only when a stored witness key has signed the request with ECDSA. A witness account that
    takes real code stops being recognised, so signed requests fail until the owner sets a new witness; an EIP-7702
    delegation keeps working. Call setWitness with a new key before the account holding the current witness key
    moves to real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Its signed functions pay ETH out or pass a call on only when a stored witness key has signed the request with ECDSA. A witness account that takes real code stops being recognised, so signed requests fail until the owner sets a new witness; an EIP-7702 delegation keeps working.

## Evidence

- [Unverified bytecode](https://etherscan.io/address/0xcbf339f9d0ca453ad82b1aabaef2d8d36ee2ab01#code) hashes the request, recovers the signer and fails with "Signature verify failed" unless it is the stored witness.

## Reviewer notes

### Mechanism

Read from the bytecode (no verified source). The payable function 0xb9ea788d (signed data, amount, expiry, signature) and the prepayment release 0x654b7ef1 (id, expiry, signature) both reach one check: it requires the expiry to be in the future, hashes the request with the Ethereum signed message prefix, recovers the signer with the ecrecover precompile (OpenZeppelin tryRecover shape, all gas forwarded, no ERC-1271 branch) and requires it to equal storage slot 2, else reverts with Signature verify failed. Slot 2 holds 0xf9eb4a2d..., a plain account that has never sent a transaction. setWitness(address) (0x0bc14f8b) is owner-only (slot 0) and overwrites slot 2. After the check, 0xb9ea788d sends the ETH to the payee in slot 3 and calls the contract in slot 1; 0x654b7ef1 releases a recorded prepayment to the payee. If the witness account takes real code, EIP-8151 makes the recovery return nothing, so every signed request fails until the owner replaces the key. The contract holds no ETH at the block. The owner (also the payee) can also pull ETH out through 0x717f24c6. One call in the 90 days to the block (20 October 2026).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a witness with code: the final selector 0x1626ba7e and the legacy 0x20c13b0b are absent from the bytecode, and the only staticcall in the code is the precompile call.
- Ruled out: No owner to replace the key: the owner is a live account (28 transactions, no code) and a call to setWitness from it succeeds at the block.
- Ruled out: A fixed gas amount for the recovery: the precompile call forwards all gas (GAS before STATICCALL), so no fixed-gas-recovery issue.
- Ruled out: A direct path without the witness: none found for the signed functions; the owner's withdrawal function only moves ETH the contract holds (0 at the block).

### Questions

- Who holds the witness key 0xf9eb4a2d48d8b366714f4f95cf0fdd3e64dc296d, the owner or a separate service? The chain shows no link, so whose money is at stake is not stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
