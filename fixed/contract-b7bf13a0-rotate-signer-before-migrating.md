---
id: contract-b7bf13a0-rotate-signer-before-migrating
format: 2
title: Staking oracle signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the oracle signer's account takes real code; three admins can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  code: bytecode
  code_url: https://etherscan.io/address/0xb7bf13a02029de5c197361122127fbab48900eb5#code
  copies: 1
value:
  usd: 5
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the oracle signer through a signed admin role change before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  has: 60015afa15
  says: the code calls the ecrecover precompile (address 1) with all remaining gas and checks the call's success
  for:
  - evidence-1
  - justification
  - what
- id: claim-role
  bytecode: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  has: 5b9061404f565b9092919261408b565b6001600160a01b031660009081526000805160206141a7833981519152602052604090205460ff161561076057
  says: the claim function recovers the signer and reverts unless it is in the role-members slot at code offset
    0x41a7
  for:
  - evidence-1
  - justification
  - what
- id: role-slot
  bytecode: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  has: 59f33120d5cf0b43c9189916b0b2a9c5d3144a010273f7ec65ef38a66c81b2d2
  says: the code holds keccak(ORACLE_SIGNER_ROLE, 1), the members mapping of the oracle signer role
  for:
  - notes
- id: pay
  bytecode: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  has: 5b600080808084865af1
  says: the claim function sends value with an empty call to each payee
  for:
  - what
- id: enabled
  call: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  fn: claimEnabled()(bool)
  is: true
  says: claims are enabled at the block
  for:
  - what
- id: role-id
  call: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  fn: ORACLE_SIGNER_ROLE()(bytes32)
  is: '0xf300c5926452e34c1fc830d264dd5147d4402d86b0bc3b7cdfb18f90a669977a'
  says: the oracle signer role id
  for:
  - notes
- id: signer
  call: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf300c5926452e34c1fc830d264dd5147d4402d86b0bc3b7cdfb18f90a669977a'
  - '0x752b33f83dee829ab33fb8b7df7986639ab738e7'
  is: true
  says: 0x752b33f83dee829ab33fb8b7df7986639ab738e7 holds the oracle signer role at the block
  for:
  - evidence-1
- id: signer-slot
  storage: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  slot: '0x683e47088b324ef9ed97e57ee9f044bb2bae6f704cd2beddd2f68ee8079b258c'
  is: 1
  says: the role-members slot the claim path reads is set for that signer
  for:
  - evidence-1
- id: signer-code
  code: '0x752b33f83dee829ab33fb8b7df7986639ab738e7'
  is: empty
  says: the oracle signer's account has no code at the block
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: rotate-fn
  bytecode: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  has: 634f461a33
  says: the dispatcher has the admin action function 0x4f461a33
  for:
  - evidence-2
- id: rotate
  bytecode: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  has: 5b600381036117cc57506117a2906138d3565b6004146117d9575061173f565b6117e290613adf56
  says: action 3 runs the routine that grants and action 4 the routine that revokes a role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-grant
  bytecode: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  has: 7ff300c5926452e34c1fc830d264dd5147d4402d86b0bc3b7cdfb18f90a669977a9060ff1661395d57
  says: the grant routine writes the oracle signer role
  for:
  - notes
- id: rotate-revoke
  bytecode: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  has: 7ff300c5926452e34c1fc830d264dd5147d4402d86b0bc3b7cdfb18f90a669977a9060ff161561395d
  says: the revoke routine clears the oracle signer role
  for:
  - notes
- id: adminsig
  bytecode: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  has: '600080516020614227833981519152895260018452898920908952835284898920541615'
  says: each recovered admin signature must belong to a holder of the role id stored at code offset 0x4227 (ADMIN_ROLE)
  for:
  - evidence-2
  - what
- id: threshold
  call: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  fn: approvalThreshold()(uint256)
  is: 3
  says: an admin action needs 3 admin signatures at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admins
  call: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  fn: adminCount()(uint256)
  is: 6
  says: 6 admins are counted at the block
  for:
  - action
  - evidence-2
  - what
- id: admin-grants
  logs: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  from: 25015278
  to: 25015278
  count: 6
  says: six accounts were granted ADMIN_ROLE when the contract was deployed
  for:
  - evidence-2
- id: admin-one
  call: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x113e7dcf647df0f5269873e62f6440d86e7cd3df'
  is: true
  says: one of those admins still holds ADMIN_ROLE at the block
  for:
  - notes
- id: no-default-admin
  call: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2df050b154d56a5709f4b1ea8948748b7a3135f3'
  is: false
  says: the deployer does not hold DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: no-default-grant
  logs: '0xb7bf13a02029de5c197361122127fbab48900eb5'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 25015278
  to: 25015278
  count: 0
  says: no DEFAULT_ADMIN_ROLE grant in the deployment block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b7bf13a0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified staking contract that pays ETH claims only when an ECDSA-recovered signer holds
    its oracle signer role (one holder, no code); 3 of its 6 admins can grant and revoke that role, so the key can
    be replaced first: migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. Claims are enabled.
    Bytecode evidence, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim-role/role-slot bytes tie claims to ORACLE_SIGNER_ROLE; claimEnabled true; signer 0x752b\u202638e7 has no code; actions 3/4 grant/revoke that role with approvalThreshold 3 of adminCount 6"
  claims: "f071114167278e9cc21db6437ebe8216f9b05102ca93923ebe46bf03d6666756"
related: []
---

## What happens

This staking contract pays out ETH for a claim signed by an account holding its oracle signer role; claims are enabled. If that signer's account takes real code, its signatures stop counting and claims halt; an EIP-7702 delegation still works. Three of its six admins can sign to replace that signer.

## Evidence

- The [claim path](https://etherscan.io/address/0xb7bf13a02029de5c197361122127fbab48900eb5#code) recovers its signer with ECDSA and requires the oracle signer role, held by an account without code.
- Its [role change function](https://etherscan.io/address/0xb7bf13a02029de5c197361122127fbab48900eb5#code) grants or revokes the oracle signer role when 3 admin signatures approve; 6 admins are set.

## Reviewer notes

### Mechanism

Unverified code (EIP-712 domain MultipleStakeV3, version 1). The claim function (selector 0xf8383932) requires the claim flag in slot 8, a stake not yet claimed and a deadline at most 600 seconds ahead, hashes a CLAIM_TYPEHASH struct, recovers the signer with OpenZeppelin ECDSA (staticcall to precompile 1 with all gas) and requires hasRole(ORACLE_SIGNER_ROLE, signer) through the role-members slot keccak(role, 1). It then marks the stake claimed and sends ETH to fee recipients and the user. Function 0x4f461a33 takes an action number, a target and admin signatures: it hashes a typed struct with adminNonce (slot 11), requires at least approvalThreshold (slot 7, 3) signatures, recovers each with ECDSA in ascending order and requires ADMIN_ROLE for each, marks the hash executed, then runs the action: 3 grants and 4 revokes ORACLE_SIGNER_ROLE, 1 and 2 add and remove an admin (removal only while adminCount exceeds the threshold). Admin signatures are recovered the same way, so an admin whose account takes real code stops counting and the others can remove it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the recovery staticcall passes all remaining gas (GAS opcode before STATICCALL).
- Ruled out: the standard grantRole path for the oracle signer role: its admin role is DEFAULT_ADMIN_ROLE, which the deployer does not hold and which was not granted in the deployment block; later grants were not read.
- Ruled out: an unset or code-holding signer: 0x752b33f83dee829ab33fb8b7df7986639ab738e7 holds the oracle signer role at the block and has no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
