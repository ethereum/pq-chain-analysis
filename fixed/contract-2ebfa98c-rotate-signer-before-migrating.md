---
id: contract-2ebfa98c-rotate-signer-before-migrating
format: 2
title: Payment authorizer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Payouts stop if the authorizer's account takes real code; the owner Safe can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ebfa98cd02434c1c306d87f2dba32028a023e06'
  code: bytecode
  code_url: https://etherscan.io/address/0x2ebfa98cd02434c1c306d87f2dba32028a023e06#code
  copies: 1
  upgradeable: 'no'
  admin: '0x865abc22a72788403c5f89a6049fa42f21336747'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 44
impact: liveness
action: Install a new key with setPaymentAuthorizer from the owner Safe before the current authorizer's account
  moves to real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0x2ebfa98cd02434c1c306d87f2dba32028a023e06'
  has: 611c73565b600454611a00906001600160a01b031661071e565b6001600160a01b0390911603611a1257565b604051632ce87eeb
  says: the recovered signer is compared with slot 4 (paymentAuthorizer); a mismatch reverts with InvalidAuthorization
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x2ebfa98cd02434c1c306d87f2dba32028a023e06'
  has: 82805260015afa
  says: the recovery is a staticcall to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x2ebfa98cd02434c1c306d87f2dba32028a023e06'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: auth
  call: '0x2ebfa98cd02434c1c306d87f2dba32028a023e06'
  fn: paymentAuthorizer()(address)
  is: '0x2e2bbef0221c3fdbb63d6aa3a546f32b1b099c40'
  says: the stored payment authorizer
  for:
  - action
  - what
- id: authcode
  code: '0x2e2bbef0221c3fdbb63d6aa3a546f32b1b099c40'
  is: empty
  says: the authorizer is an account with no code
  for:
  - what
- id: paused
  call: '0x2ebfa98cd02434c1c306d87f2dba32028a023e06'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - evidence-3
  - what
- id: pausedrevert
  call: '0x2ebfa98cd02434c1c306d87f2dba32028a023e06'
  data: '0x507e2d0100000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2e2bbef0221c3fdbb63d6aa3a546f32b1b099c40'
  reverts_with: '0xd93c0665'
  says: a disbursement reverts with EnforcedPause at the block
  for:
  - what
- id: owner
  call: '0x2ebfa98cd02434c1c306d87f2dba32028a023e06'
  fn: owner()(address)
  is: '0x865abc22a72788403c5f89a6049fa42f21336747'
  says: the owner is the Safe 0x865a…6747
  for:
  - action
  - justification
  - what
- id: safe
  call: '0x865abc22a72788403c5f89a6049fa42f21336747'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs 2 signatures
  for:
  - what
- id: unpauseowner
  call: '0x2ebfa98cd02434c1c306d87f2dba32028a023e06'
  data: '0x3f4ba83a'
  from: '0x865abc22a72788403c5f89a6049fa42f21336747'
  is: 0x
  says: unpause() from the owner Safe succeeds at the block
  for:
  - what
- id: setterowner
  call: '0x2ebfa98cd02434c1c306d87f2dba32028a023e06'
  data: '0x562c7faf0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x865abc22a72788403c5f89a6049fa42f21336747'
  is: 0x
  says: setPaymentAuthorizer from the owner Safe succeeds at the block
  for:
  - action
  - justification
  - what
- id: setterother
  call: '0x2ebfa98cd02434c1c306d87f2dba32028a023e06'
  data: '0x562c7faf0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x2e2bbef0221c3fdbb63d6aa3a546f32b1b099c40'
  reverts_with: '0x118cdaa7'
  says: setPaymentAuthorizer from anyone else, the authorizer included, reverts with OwnableUnauthorizedAccount
  for:
  - action
- id: disbursetx
  tx: '0x62d73ec11482956e5df575690467a097c7045b2a1ca62b7131ae9dc36f162dfa'
  to: '0x2ebfa98cd02434c1c306d87f2dba32028a023e06'
  ok: true
  says: a signed token payout to this contract succeeded
  for:
  - evidence-2
  - whose
- id: payerlog
  logs: '0x2ebfa98cd02434c1c306d87f2dba32028a023e06'
  topic: '0xea49a1aaf3fa812a3dd69e6d7c9c25104f13c519f0c8e4bbaa13eda8ab398be7'
  from: 25856904
  to: 25856904
  count: 1
  has: 0000000000000000000000002e2bbef0221c3fdbb63d6aa3a546f32b1b099c40
  says: the Disbursed event of that payout names the authorizer as the payer
  for:
  - evidence-2
  - whose
- id: pausetx
  tx: '0x05200a5e41360bb3c4a89739b7cd92769fee5db505b740857b4d133a8508c8f3'
  to: '0x865abc22a72788403c5f89a6049fa42f21336747'
  ok: true
  says: the owner Safe's transaction succeeded
  for:
  - evidence-3
- id: pauselog
  logs: '0x2ebfa98cd02434c1c306d87f2dba32028a023e06'
  topic: '0x62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258'
  from: 26089098
  to: 26089098
  count: 1
  has: 865abc22a72788403c5f89a6049fa42f21336747
  says: in that block the contract emitted Paused naming the owner Safe
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2ebfa98c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the contract does not pay out its own ETH or tokens; it forwards the caller''s own ETH
    (msg.value) or tokens (transferFrom from the caller) to a recipient with a fee to the owner Safe, and the authorizer''s
    signature, bound to the caller, gates that; say ''forwards a caller''s ETH or token payment to a recipient only
    with a signature of its stored payment authorizer, a plain account''. (the card was edited after this answer)'
- who: reader-71, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payment forwarder: payouts need the stored authorizer''s ECDSA signature; paused (dormant);
    the 2-of-3 owner Safe can unpause or replace the key. Refuter objected to what-1; fixed: it forwards the caller''s
    own payment, it holds nothing. PQ-17 INFORMATIONAL candidate.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified payment forwarder: every payout path checks the stored authorizer (slot 4) by ECDSA; paused so dormant; the 2-of-3 owner Safe can unpause or replace the key. Bytecode and storage checks; stays candidate. PQ-17 INFORMATIONAL."
  claims: "bf9772b97a7dd7e7daf4a229b45d2eaec14146a5553152605eaf4ab3a2c3febb"
related: []
---

## What happens

It forwards a caller's ETH or token payment to a recipient only with its stored payment authorizer's signature. It is paused, so the signed path is dormant; its owner, a 2-of-3 Safe, can unpause it or replace the key. If the authorizer's account takes real code, its signatures stop counting.

## Evidence

- The [bytecode](https://etherscan.io/address/0x2ebfa98cd02434c1c306d87f2dba32028a023e06#code) recovers the signer with ECDSA and reverts unless it is the stored authorizer; it has no ERC-1271 call.
- The [last signed payout](https://etherscan.io/tx/0x62d73ec11482956e5df575690467a097c7045b2a1ca62b7131ae9dc36f162dfa) was sent and paid by the authorizer itself.
- The owner Safe [paused the contract](https://etherscan.io/tx/0x05200a5e41360bb3c4a89739b7cd92769fee5db505b740857b4d133a8508c8f3), and it is still paused.

## Reviewer notes

### Mechanism

Code unverified; read from bytecode. The disburse functions build an Ethereum-signed-message hash of the authorization and reach one shared check in the bytecode (the batch paths were not traced opcode by opcode): ECDSA.recover (65-byte signature, low-s check, staticcall to precompile 1 with all remaining gas), then compare the result with storage slot 4, paymentAuthorizer(); a mismatch reverts with InvalidAuthorization. The disburse functions also check the pause flag (EnforcedPause), a deadline, an allocation id used once, and for tokens an allowlist (USDC allowed). setPaymentAuthorizer, unpause, setTreasury, setFeeBps and transferOwnership are owner-only (Ownable2Step). The owner is a Safe 1.5.0 with threshold 2 of 3 owners; simulated calls from it to unpause() and setPaymentAuthorizer() succeed at the block, and the same setter from the authorizer reverts with OwnableUnauthorizedAccount. The authorizer is an account with no code and nonce 3,221; in the last payout it both sent the transaction and paid the USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authorizer with code: the ERC-1271 selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a fixed gas amount for the recovery: the staticcall to precompile 1 is given all remaining gas (PUSH1 0x01 GAS STATICCALL).
- Ruled out: a closed path: the pause can be lifted by the owner Safe, whose call to unpause() succeeds at the block.
- Ruled out: a proxy or implementation: the address runs its own code with its own state; the study lists no copies, no dependents and no replays for it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
