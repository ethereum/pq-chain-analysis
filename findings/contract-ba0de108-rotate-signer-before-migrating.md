---
id: contract-ba0de108-rotate-signer-before-migrating
format: 2
title: Flex-mint signer key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba0de1085f6ecbc037b6b5d24ab76d2cff9d0a24'
  code: decompiled
  code_url: code/0xdd9ff83c295359286571307e15b87e4ab707f1edbc286a94c8c8244f5a53bdc5.sol
  copies: 12
  family: d8e0ddf3111432d21af91188a4b1bde5
  upgradeable: 'no'
  admin: '0x623cd15fadb5fa1d44f4d0c6906ff4d44c1568d1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Install a new signer key with updateSigner before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xba0de1085f6ecbc037b6b5d24ab76d2cff9d0a24'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - justification
  - what
- id: signer
  call: '0xba0de1085f6ecbc037b6b5d24ab76d2cff9d0a24'
  fn: signer()(address)
  is: '0x53ab712e547639b5b463ec01f5e38a496feb0ba0'
  says: the stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0x53ab712e547639b5b463ec01f5e38a496feb0ba0'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
  - what
- id: owner
  call: '0xba0de1085f6ecbc037b6b5d24ab76d2cff9d0a24'
  fn: owner()(address)
  is: '0x623cd15fadb5fa1d44f4d0c6906ff4d44c1568d1'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - what
- id: update-sel
  selector: '0xba0de1085f6ecbc037b6b5d24ab76d2cff9d0a24'
  fn: updateSigner(address)
  says: the code has updateSigner
  for:
  - action
- id: update-owner
  call: '0xba0de1085f6ecbc037b6b5d24ab76d2cff9d0a24'
  data: '0xa7ecd37e0000000000000000000000000000000000000000000000000000000000001234'
  from: '0x623cd15fadb5fa1d44f4d0c6906ff4d44c1568d1'
  is: 0x
  says: updateSigner called by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update-other
  call: '0xba0de1085f6ecbc037b6b5d24ab76d2cff9d0a24'
  data: '0xa7ecd37e0000000000000000000000000000000000000000000000000000000000001234'
  from: '0x53ab712e547639b5b463ec01f5e38a496feb0ba0'
  reverts_with: '0x82b42900'
  says: updateSigner called by anyone else reverts with Unauthorized
  for:
  - action
  - evidence-2
  - what
- id: register-sel
  selector: '0xba0de1085f6ecbc037b6b5d24ab76d2cff9d0a24'
  fn: registerFlexUser(address,uint256,bytes32,uint8,bytes32,bytes32)
  says: the code has the signed registration
  for:
  - what
- id: mint-sel
  selector: '0xba0de1085f6ecbc037b6b5d24ab76d2cff9d0a24'
  fn: mintFlex(address,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: the code has the signed flex mint
  for:
  - what
- id: register-sig
  call: '0xba0de1085f6ecbc037b6b5d24ab76d2cff9d0a24'
  fn: verifyRegisterFlexUserSignature(address,uint256,bytes32,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5a6ad9453b3cd77bb44c453153c585c5263843a6'
  - 1794322943
  - '0x0ed6608c08a5627417a42070ec4a933757968aadd7bf03391ca418970763338d'
  - 28
  - '0xef40fe4ef0c39ba33dfbbb22e85c343b4f0a2a5a4aebdcee33e0f0bbff11369d'
  - '0x0712831404b2e3153a7b3f6091095b19f200b8b1b22efea17ded4669aa73ed4a'
  is: true
  at: 26385135
  says: the real registration's signature is accepted one block before it was used
  for:
  - evidence-1
  - what
- id: reg-tx
  tx: '0xbc08725ccebc258768374f642ae5aa8d68de6caa2805606090788691e3a65946'
  ok: true
  says: the registration transaction succeeded
  for:
  - evidence-1
- id: pool
  call: '0xd726b35ebcf3848d629a100d8916ef808f9131ff'
  fn: balanceOf(address)(uint256)
  args:
  - '0xba0de1085f6ecbc037b6b5d24ab76d2cff9d0a24'
  is: 209999999640000000000000000
  says: the miner holds about 210 million qN tokens
  for:
  - what
- id: register-badsig
  call: '0xba0de1085f6ecbc037b6b5d24ab76d2cff9d0a24'
  fn: verifyRegisterFlexUserSignature(address,uint256,bytes32,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5a6ad9453b3cd77bb44c453153c585c5263843a6'
  - 1794322943
  - '0x0ed6608c08a5627417a42070ec4a933757968aadd7bf03391ca418970763338d'
  - 27
  - '0xef40fe4ef0c39ba33dfbbb22e85c343b4f0a2a5a4aebdcee33e0f0bbff11369d'
  - '0x0712831404b2e3153a7b3f6091095b19f200b8b1b22efea17ded4669aa73ed4a'
  is: false
  at: 26385135
  says: the same request with a changed signature is refused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-ba0de108, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified mint contract: flex-user registration and flex minting accept only ECDSA signatures
    (one ecrecover site, all remaining gas, no ERC-1271 path) from the stored signer 0x53ab...0ba0, an account with
    no code and nonce 0; only the owner 0x623c...68d1 (no code, nonce 4) can replace it with updateSigner, others
    revert Unauthorized; signatures expire within an hour, so none is rechecked later. Re-rated LOW to INFORMATIONAL,
    PQ-17 (migration notice): only the signer moving its own account to real code stops the flex path, and the owner
    can rotate it first. Candidate on bytecode; the mintFlex comparison is not checked separately; whose left empty.
    Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-run ok; claims match the source or bytecode and the node reads; replays, where cited, come from the study record"
  claims: "beb47cb7fe41667f6c656d509646b0495e2dd2ad65ae962438e3ba833f8c6410"
related: []
---

## What happens

This miner holds a pool of qN tokens and registers flex users and pays them flex-mint rewards on an ECDSA signature from one stored signer key. If that key's account takes real code, its signatures stop counting until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [A registration](https://etherscan.io/tx/0xbc08725ccebc258768374f642ae5aa8d68de6caa2805606090788691e3a65946) went through on a signature that recovers to the stored signer key.
- [The contract](https://etherscan.io/address/0xba0de1085f6ecbc037b6b5d24ab76d2cff9d0a24#code) lets only its owner replace the signer key; anyone else is refused.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompiler's reading. registerFlexUser (0x3ddd9454) and mintFlex (0x062712eb) build a typed-data hash, call the ecrecover precompile forwarding all gas (PUSH1 1, GAS, STATICCALL) and compare the result with the signer in storage slot 1 (signer() returns it). The view verifyRegisterFlexUserSignature returns true for the real registration's signature one block before it, and false once its nonce is used. updateSigner (0xa7ecd37e) is owner-only: an eth_call from the owner (slot 2) succeeds, from any other address it reverts with Unauthorized (0x82b42900). Signatures carry a deadline of at most 3,600 seconds ahead (constant 0x0e10), so no long-held signature is checked later. The signer is an account with no code and nonce 0 at the block; the owner is an account with no code and nonce 4.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards GAS; the only registration seen used 1,546,386 gas of a 2,339,739 limit.
- Ruled out: the family's replays that fail under EIP-8151 alone are of address 0x325cbfa700f238b7d4243dc1bfc9c9afd7b32c41, another copy with its own transactions; none is of this address.
- Ruled out: a signature held and acted on by another party and checked later: signatures expire within 3,600 seconds and nonces are single-use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
