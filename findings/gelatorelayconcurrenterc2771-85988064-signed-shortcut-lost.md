---
id: gelatorelayconcurrenterc2771-85988064-signed-shortcut-lost
format: 2
title: Relayed calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a user moves its own account to real code, so it is a migration notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8598806401a63ddf52473f1b3c55bc9e33e2d73b'
  name: GelatoRelayConcurrentERC2771
  code: verified
  code_url: https://etherscan.io/address/0x8598806401a63ddf52473f1b3c55bc9e33e2d73b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users who move their accounts to real code that this relay checks only ECDSA and will refuse them.
evidence_level: source
checks:
- id: recover
  source: '0x8598806401a63ddf52473f1b3c55bc9e33e2d73b'
  file: contracts/abstract/GelatoRelayConcurrentERC2771Base.sol
  lines:
  - 80
  - 86
  has: error == ECDSA.RecoverError.NoError && recovered == _expectedSigner
  says: the signature is recovered with ECDSA only and must equal the expected signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: user-signer
  source: '0x8598806401a63ddf52473f1b3c55bc9e33e2d73b'
  file: contracts/GelatoRelayConcurrentERC2771.sol
  lines:
  - 81
  - 86
  has: _call.user
  says: the expected signer is the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: forward
  source: '0x8598806401a63ddf52473f1b3c55bc9e33e2d73b'
  file: contracts/GelatoRelayConcurrentERC2771.sol
  lines:
  - 92
  - 110
  has: _call.target.revertingContractCall(
  says: after the check the relay only calls the target with the call data and the user appended
  for:
  - action
  - evidence-1
  - justification
  - what
- id: only-gelato
  source: '0x8598806401a63ddf52473f1b3c55bc9e33e2d73b'
  file: contracts/abstract/GelatoRelayConcurrentERC2771Base.sol
  line: 30
  has: require(msg.sender == gelato, "Only callable by gelato");
  says: only the gelato address may call the relay
  for:
  - what
- id: gelato-set
  source: '0x8598806401a63ddf52473f1b3c55bc9e33e2d73b'
  file: contracts/abstract/GelatoRelayConcurrentERC2771Base.sol
  lines:
  - 19
  - 35
  has: address public immutable gelato;
  says: the caller is immutable, set once in the constructor
  for:
  - what
- id: gelato-addr
  call: '0x8598806401a63ddf52473f1b3c55bc9e33e2d73b'
  fn: gelato()(address)
  args: []
  is: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  says: the fixed caller at the block
  for:
  - what
- id: gelato-code
  code: '0x3caca7b48d0573d793d3b0279b5f0029180e83b6'
  is: contract
  says: the fixed caller has code at the block
  for:
  - what
- id: no-1271
  bytecode: '0x8598806401a63ddf52473f1b3c55bc9e33e2d73b'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature
  for:
  - notes
- id: no-1271-shifted
  bytecode: '0x8598806401a63ddf52473f1b3c55bc9e33e2d73b'
  has: 0b135d3f
  absent: true
  says: nor its selector in shifted form
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-85988064, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this relay forwards a call only when the
    ECDSA signer equals the user named in it, with no ERC-1271 path. Live: its only stored guard is the fixed caller,
    which has code at the block. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: callWithSyncFeeConcurrentERC2771 (GelatoRelayConcurrentERC2771.sol 81-110) requires ECDSA.tryRecover to equal _call.user (Base 80-86), then forwards; no ERC-1271 in source or bytecode"
  claims: "b9642e394fbd19d327d473efbccd60c54ce6ae0241197b674c79d4dddcbe34d5"
related: []
---

## What happens

This relay forwards a user's call to a target contract, with the user's address appended, when the user's ECDSA signature matches. A user whose account takes real code can no longer be relayed here; an EIP-7702 delegation keeps working. It runs when its caller, fixed at deployment, calls it.

## Evidence

- [callWithSyncFeeConcurrentERC2771](https://etherscan.io/address/0x8598806401a63ddf52473f1b3c55bc9e33e2d73b#code) requires the ECDSA signer to equal the user named in the call, then calls the target.

## Reviewer notes

### Mechanism

callWithSyncFeeConcurrentERC2771 (GelatoRelayConcurrentERC2771.sol 52-113) is onlyGelato (immutable caller, Base line 30, set in the constructor, line 35). It checks chain id, the user's deadline and an unused hash, then _requireCallWithSyncFeeConcurrentERC2771Signature (Base 66-89) recovers with ECDSA.tryRecover and requires the result to equal _call.user. It marks the hash used (line 89) and calls _call.target with the data and the user appended (92-110). The signer is an argument: no stored key and no setter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: the sources have no isValidSignature, and the bytecode has neither 1626ba7e nor its shifted form.
- Ruled out: PQ-15: the signature is checked in the same call that uses it.
- Ruled out: PQ-17: the recovered address is compared with the user named in the call, not a stored key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
