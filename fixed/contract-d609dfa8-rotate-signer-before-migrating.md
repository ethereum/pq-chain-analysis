---
id: contract-d609dfa8-rotate-signer-before-migrating
format: 2
title: The code signer must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer takes real code; the owner can then replace it with setCodeSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd609dfa8b47783a474d29e3ca1680dec19c5c566'
  code: bytecode
  code_url: https://etherscan.io/address/0xd609dfa8b47783a474d29e3ca1680dec19c5c566#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9cbf88aabfd8bdf13a85a65f8c8716cecda12109'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have the owner call setCodeSigner with a new key before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: sel-set
  selector: '0xd609dfa8b47783a474d29e3ca1680dec19c5c566'
  fn: setCodeSigner(address)
  says: the contract has a function that replaces the code signer
  for:
  - action
  - what
- id: slot7
  bytecode: '0xd609dfa8b47783a474d29e3ca1680dec19c5c566'
  has: 6007546001600160a01b0316
  says: the signed deploy path reads the address stored in slot 7 (codeSigner())
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xd609dfa8b47783a474d29e3ca1680dec19c5c566'
  has: 600092839182805260015afa15
  says: the output buffer is zeroed, then precompile 1 (ecrecover) is called with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xd609dfa8b47783a474d29e3ca1680dec19c5c566'
  has: 5b6001600160a01b03160362000ccd57
  says: the recovered address is compared with the stored one; unequal jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: create2
  bytecode: '0xd609dfa8b47783a474d29e3ca1680dec19c5c566'
  has: 5b80511562000cbb57805189926001600160a01b039290919060200184f516
  says: after the comparison the function creates a contract with CREATE2
  for:
  - what
- id: no1271
  selector: '0xd609dfa8b47783a474d29e3ca1680dec19c5c566'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 isValidSignature
  for:
  - what
- id: signer-now
  call: '0xd609dfa8b47783a474d29e3ca1680dec19c5c566'
  fn: codeSigner()(address)
  is: '0x203e33c5cd7658591a763e7e922dda4733bf11e7'
  says: the stored code signer is this address at the block
  for:
  - evidence-2
- id: signer-eoa
  code: '0x203e33c5cd7658591a763e7e922dda4733bf11e7'
  is: empty
  says: the signer holds no code at the block
  for:
  - what
- id: owner
  call: '0xd609dfa8b47783a474d29e3ca1680dec19c5c566'
  fn: owner()(address)
  is: '0x9cbf88aabfd8bdf13a85a65f8c8716cecda12109'
  says: the owner is this address
  for:
  - notes
- id: owner-eoa
  code: '0x9cbf88aabfd8bdf13a85a65f8c8716cecda12109'
  is: empty
  says: 'the owner holds no code: it is a key'
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x9cbf88aabfd8bdf13a85a65f8c8716cecda12109'
  min: 6
  says: the owner has sent transactions
  for:
  - notes
- id: set-gate
  call: '0xd609dfa8b47783a474d29e3ca1680dec19c5c566'
  fn: setCodeSigner(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0x118cdaa7'
  says: a caller that is not the owner is refused by setCodeSigner (OwnableUnauthorizedAccount)
  for:
  - action
  - justification
  - what
- id: tx-set
  tx: '0xbcca8a549fde802e0125981a2cc017fe12feed26e2aa9c547fa95107066437c2'
  to: '0xd609dfa8b47783a474d29e3ca1680dec19c5c566'
  ok: true
  says: the owner's setCodeSigner transaction succeeded
  for:
  - evidence-2
- id: logs-set
  logs: '0xd609dfa8b47783a474d29e3ca1680dec19c5c566'
  topic: '0x113594a522342f44ceab5891980521d90433839785e8f9a65537899d84f14719'
  from: 26131886
  to: 26131886
  count: 1
  says: that transaction emitted the signer-changed event once
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d609dfa8, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The code signer must be replaced before its account moves to real code. Its signed deploy function
    creates a contract only if an ECDSA signature comes from the stored code signer. If that signer''s account takes
    real code, its signature stops counting; an EIP-7702 delegation keeps working. The owner can replace the signer.
    Have the owner call setCodeSigner with a new key before the current signer''s account moves to real code. INFORMATIONAL
    PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Its signed deploy function creates a contract only if an ECDSA signature comes from the stored code signer. If that signer's account takes real code, its signature stops counting; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [Contract code](https://etherscan.io/address/0xd609dfa8b47783a474d29e3ca1680dec19c5c566#code) reads the stored signer (slot 7), recovers the signature with ecrecover and compares the two.
- [The owner's setCodeSigner call](https://etherscan.io/tx/0xbcca8a549fde802e0125981a2cc017fe12feed26e2aa9c547fa95107066437c2) set the current signer.

## Reviewer notes

### Mechanism

The function with selector 0x3f9a4a34 requires a non-zero signer in storage slot 7, then a deadline, hashes its arguments with the caller, and recovers the signature with an OpenZeppelin-style tryRecover (precompile 1, all remaining gas, output buffer zeroed first). It reverts (error 0x5cd5d233) unless the recovered address equals slot 7, then creates a contract with CREATE2. setCodeSigner(address) (0xae5e424f) is Ownable-gated and writes slot 7. There is no isValidSignature, so a signer with real code is never asked. Judged from the bytecode; the two recovery-related sites were read opcode by opcode.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the code, so a signer with real code is not asked another way.
- Ruled out: Owner dead or unreachable: the owner is an account with no code and 6 transactions; a call from it to setCodeSigner does not revert, from anyone else it reverts with OwnableUnauthorizedAccount.
- Ruled out: Signer unset: slot 7 holds a non-zero address that has no code and has sent nothing.
- Ruled out: Fixed gas: the precompile call passes GAS (all remaining), not a constant; there is no other call to precompile 1.
- Ruled out: Direct path: another function (0xd9292f21) creates a fixed template contract for a fee with no signature; it is not the signed deploy path. It is a lead from a decompiler, not checked here.
- Ruled out: Both of the address's calls in the last 90 days came from the owner; the contract holds no ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
