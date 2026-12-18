---
id: contract-efc496d4-rotate-signer-before-migrating
format: 2
title: Vault validators must replace their keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if validator accounts take real code; the validators can sign in new keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511'
  code: bytecode
  code_url: https://etherscan.io/address/0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 17
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have the validators sign setValidators with new keys before any validator's account takes real code.
evidence_level: bytecode
checks:
- id: validators
  call: '0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511'
  fn: getValidators()(address[])
  is:
  - '0x82c4e688d52f4a6a1a2fede737d29cb5ff25495d'
  - '0x7864a654505f2e2d7e5c2fe33014df2c25c2fee4'
  says: the stored validator list holds two addresses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511'
  fn: threshold()(uint256)
  is: '1'
  says: one validator signature is enough
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - notes
- id: v1code
  code: '0x82c4e688d52f4a6a1a2fede737d29cb5ff25495d'
  is: empty
  says: the first validator has no code
  for:
  - evidence-2
  - justification
- id: v2code
  code: '0x7864a654505f2e2d7e5c2fe33014df2c25c2fee4'
  is: empty
  says: the second validator has no code
  for:
  - evidence-2
  - justification
- id: v1nonce
  nonce: '0x82c4e688d52f4a6a1a2fede737d29cb5ff25495d'
  min: 1
  says: the first validator has sent transactions
  for:
  - evidence-2
- id: v2nonce
  nonce: '0x7864a654505f2e2d7e5c2fe33014df2c25c2fee4'
  min: 1
  says: the second validator has sent transactions
  for:
  - evidence-2
- id: sel-release
  selector: '0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511'
  fn: release(address,address,uint256,uint256,bytes[])
  says: the code has the signed release function
  for:
  - evidence-1
  - what
- id: sel-setval
  selector: '0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511'
  fn: setValidators(address[],uint256,uint256,bytes[])
  says: the code has the signed validator rotation
  for:
  - action
  - evidence-1
  - what
- id: tag-setval
  bytecode: '0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511'
  has: 5345545f56414c494441544f5253
  says: the rotation signs a SET_VALIDATORS tag
  for:
  - action
- id: setval-sig
  call: '0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511'
  data: '0xb73ad9c500000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000030900000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004151ed14554c73c439b937a3442df9ed9e80b15fff50d18dea4aff0617f30818760ad7166b5dc5738b432d82068aa1cc9f79e79378ad970933565055128b706b681c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'CreditChainVault: insufficient distinct valid signatures'
  says: a rotation signed by a key outside the validator list is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setval-none
  call: '0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511'
  data: '0xb73ad9c500000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000030900000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'CreditChainVault: insufficient signatures'
  says: a rotation with no signature is refused
  for:
  - action
  - justification
  - what
- id: release-sig
  call: '0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511'
  data: '0x9a46411c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000030900000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004151ed14554c73c439b937a3442df9ed9e80b15fff50d18dea4aff0617f30818760ad7166b5dc5738b432d82068aa1cc9f79e79378ad970933565055128b706b681c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'CreditChainVault: insufficient distinct valid signatures'
  says: a release signed by a key outside the validator list is refused
  for:
  - evidence-1
  - what
- id: siglen
  bytecode: '0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511'
  has: 437265646974436861696e5661756c743a20626164207369676e617475726520
  says: signatures are parsed as 65-byte ECDSA signatures
  for:
  - what
- id: ethmsg
  bytecode: '0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511'
  has: 437265646974436861696e5661756c743a20455448207472616e736665722066
  says: the code sends ETH out
  for:
  - what
- id: no1271
  selector: '0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call to ask a validator with code
  for:
  - what
- id: no1271-legacy
  selector: '0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 call either
  for:
  - what
- id: noowner
  selector: '0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511'
  fn: owner()
  absent: true
  says: there is no owner function
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-efc496d4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CreditChainVault (unverified): payouts and validator changes need a validator''s ECDSA signature;
    validators can sign a new list. PQ-17 migration notice, INFORMATIONAL from LOW, funds-locked if all migrate
    unprepared; candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode release and setValidators need a listed validator's ECDSA signature, threshold 1 of 2; both validators have no code"
  claims: "31ea9b4e524e5401059939eac26d13364f7d28d08e0122db2618469081fa0eb8"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever submits release or setValidators calls the signing validators'' accounts first, whose code vouches for their signatures, so the 1-of-2 threshold passes and the validator list can be replaced before or after a migration; release pays in general calls, so nothing else locks'
related: []
---

## What happens

This vault releases deposited ETH and tokens, and changes its own validator list, only on ECDSA signatures from that list; one of its two validators is enough. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [Contract code](https://etherscan.io/address/0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511#code): release and setValidators refuse a signature from a key outside the stored validator list.
- [Contract code](https://etherscan.io/address/0xefc496d4d0e4b2e4071eb4079f7b5fbec8d0b511#code): two validators are set, both accounts without code that have sent transactions, and one signature suffices.

## Reviewer notes

### Mechanism

Unverified code, read from a decompilation, its revert strings and calls at the block; the strings name it CreditChainVault. Deposits come in through two deposit functions (0x110267ba for allowed tokens, 0xefe16e48 for ETH); plain ETH transfers revert with 'use deposit()'. release(address,address,uint256,uint256,bytes[]) (0x9a46411c) sends ETH or tokens out, and setValidators(address[],uint256,uint256,bytes[]) (0xb73ad9c5), setPaused, setTokenAllowed and setPerDepositorCaps change settings. Each takes a nonce or releaseId and an array of 65-byte signatures; it requires at least threshold signatures, recovers each with ecrecover (low-s and v 27/28 enforced), counts distinct recovered addresses that are in the stored validator list, and reverts with 'insufficient distinct valid signatures' below the threshold. setValidators carries the SET_VALIDATORS tag, so the current validators can install a new list and threshold. At the block the list holds two EOAs and the threshold is 1, the vault is not paused and holds about 0.0094 ETH. A single validator moving to real code leaves the other able to sign; if both do, no release or rotation can pass.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: an owner or direct-call path: there is no owner() selector, and every state-changing function except the two deposits takes validator signatures, so a validator has no key-only direct call that does the same act.
- Ruled out: a gas finding: the code's only staticcall (the recovery) passes all remaining gas (GAS opcode before it), and the scanner found no constant.
- Ruled out: the earlier note calling this a Legion sale: the code's strings and functions are a validator-signed vault, not a Legion sale.
- Ruled out: an implementation-only address: the code is not a proxy target, it holds ETH itself, and no other address runs it.

### Questions

- Whose money is the 0.0094 ETH: depositors' or the validators' own? Reading the deposit logs would show who deposited.
- Which team runs this vault? Nothing on chain or in a verified source names it.
- No release or rotation by the validators has been read in a transaction; a logs read of the vault's release events would show the signed path has succeeded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
