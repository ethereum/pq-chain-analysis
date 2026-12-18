---
id: contract-c63bf445-rotate-signer-before-migrating
format: 2
title: Bridge escrow signer must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Signed releases work until the signer's account moves to real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc63bf445e59607ae30ab377fae10260ba626bf68'
  code: bytecode
  code_url: https://etherscan.io/address/0xc63bf445e59607ae30ab377fae10260ba626bf68#code
  proxy_of: '0x5c8194fbef33f499b92d8199d1c62cfa5cd4a9bc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5db730b89351f286fe1825b02d68d09c1ba6efc6'
value:
  usd: 4
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with rotateSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: rel-dispatch
  bytecode: '0x5c8194fbef33f499b92d8199d1c62cfa5cd4a9bc'
  has: 6351c2653c1461027957
  says: selector 0x51c2653c (the signed release) dispatches to its entry
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0x5c8194fbef33f499b92d8199d1c62cfa5cd4a9bc'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x5c8194fbef33f499b92d8199d1c62cfa5cd4a9bc'
  has: 5b5f549091506001600160a01b0380831691161461085857604051638baa579f60e01b8152
  says: after recovery the release reverts InvalidSignature unless the recovered address equals the signer stored
    in slot 0
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x5c8194fbef33f499b92d8199d1c62cfa5cd4a9bc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: rot-dispatch
  bytecode: '0x5c8194fbef33f499b92d8199d1c62cfa5cd4a9bc'
  has: 631d06f695146101c257
  says: selector 0x1d06f695 (rotateSigner) dispatches to its entry
  for:
  - evidence-2
- id: rotate
  bytecode: '0x5c8194fbef33f499b92d8199d1c62cfa5cd4a9bc'
  has: 5b610552611129565b6001600160a01b0381166105795760405163d92e233d60e01b815260040160405180910390fd5b5f80546001600160a01b0383166001600160a01b0319600163ffffffff600160a01b8086048216928301918216908102939093166001600160c01b03199095169490941783178555604051909485917fb61c41974dabc4495abe1caba32077386d2a47a704f9e59364629ba91bdfb6a39190a4
  says: rotateSigner checks the owner, refuses zero, writes the new signer into slot 0, increments the epoch and
    emits an event
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rot-owner
  call: '0xc63bf445e59607ae30ab377fae10260ba626bf68'
  data: '0x1d06f6950000000000000000000000001111111111111111111111111111111111111111'
  from: '0x5db730b89351f286fe1825b02d68d09c1ba6efc6'
  is: 0x
  says: the owner's call to rotateSigner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rot-other
  call: '0xc63bf445e59607ae30ab377fae10260ba626bf68'
  fn: rotateSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
  - what
- id: ew-other
  call: '0xc63bf445e59607ae30ab377fae10260ba626bf68'
  fn: emergencyWithdraw(address,address,uint256)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  - 1
  reverts_with: '0x118cdaa7'
  says: emergencyWithdraw is open only to the owner
  for:
  - notes
- id: signer
  call: '0xc63bf445e59607ae30ab377fae10260ba626bf68'
  fn: signer()(address)
  is: '0x5db730b89351f286fe1825b02d68d09c1ba6efc6'
  says: the stored signer at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0xc63bf445e59607ae30ab377fae10260ba626bf68'
  fn: owner()(address)
  is: '0x5db730b89351f286fe1825b02d68d09c1ba6efc6'
  says: the owner is the same account as the signer
  for:
  - evidence-2
  - what
- id: paused
  call: '0xc63bf445e59607ae30ab377fae10260ba626bf68'
  fn: paused()(bool)
  is: false
  says: releases are not paused at the block
  for:
  - what
- id: epoch
  call: '0xc63bf445e59607ae30ab377fae10260ba626bf68'
  fn: currentEpoch()(uint256)
  is: 1
  says: the signer epoch at the block
  for:
  - notes
- id: eoa
  code: '0x5db730b89351f286fe1825b02d68d09c1ba6efc6'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - notes
- id: live
  nonce: '0x5db730b89351f286fe1825b02d68d09c1ba6efc6'
  min: 27
  says: the signer and owner account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c63bf445, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UUPS proxy (unverified implementation 0x5c8194fb): signed token release recovers one stored ECDSA
    signer (slot 0), no ERC-1271; the owner (same no-code account) replaces it with rotateSigner, which also bumps
    the signer epoch. PQ-17, candidate on bytecode. INFORMATIONAL (re-rated from LOW). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show release compares ecrecover with slot-0 signer, no 1271; rotateSigner is owner-only and works for owner 0x5db730b8, also the signer"
  claims: "c2e4aeacbb8ee944bc64cdbe481c0e420d2ae9ed7f7499f5a119cb944fc4e0e0"
related: []
---

## What happens

This escrow releases deposited tokens when one stored signer key signs the release with ECDSA; releases are not paused. If the signer's account moves to real code, signed releases stop; an EIP-7702 delegation keeps working. The owner, the same account, can install a new signer with rotateSigner.

## Evidence

- The [release code](https://etherscan.io/address/0x5c8194fbef33f499b92d8199d1c62cfa5cd4a9bc#code) recovers the signer with ecrecover and reverts unless it equals the stored signer; it has no ERC-1271 call.
- [rotateSigner](https://etherscan.io/address/0xc63bf445e59607ae30ab377fae10260ba626bf68#code) replaces the signer and is open only to the owner, which is the signer's own account at this block.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0x5c8194fb. Selector 0x51c2653c (release) enters at 0x0622: whenNotPaused, nonReentrant, supported token, non-zero recipient and amount, a stored chain value (slot 5), the current epoch (uint32 in slot 0) and two used-nonce maps; then it builds the EIP-712 digest, recovers with OpenZeppelin ECDSA (ecrecover precompile, all gas forwarded) and reverts InvalidSignature unless the result equals the signer in slot 0, then marks the nonces and transfers the token to the recipient. rotateSigner (0x1d06f695, at 0x054a) is onlyOwner (OpenZeppelin 5 Ownable slot), refuses the zero address, stores the new signer in slot 0, increments the epoch and emits an event. At block 26,438,999 signer() and owner() are both 0x5db730b8, an account with no code; paused() is false and currentEpoch() is 1. Because the owner calls rotateSigner directly, it can still rotate after its own account takes real code. emergencyWithdraw (0xe63ea408) lets the owner move tokens out directly, without a signature. lock (0xca3369c6) takes deposits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the implementation, and the release compares the recovered address with slot 0 only.
- Ruled out: a closed path: paused() is false at the block, the epoch matches state, and the owner is a live account (nonce 27), so releases are live.
- Ruled out: a fixed gas amount: the ecrecover call passes GAS, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a direct path that makes the signature unneeded: emergencyWithdraw is onlyOwner (a non-owner call reverts OwnableUnauthorizedAccount) and moves tokens without a signature, so the owner keeps a way to move funds; signed releases themselves still need the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
