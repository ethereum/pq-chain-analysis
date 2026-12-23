---
id: contract-d817ac98-rotate-signer-before-migrating
format: 2
title: Order executor refuses orders if its order signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the order signer's account moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd817ac984a5958c698fccc0a0b18618935c2e96e'
  code: bytecode
  code_url: https://etherscan.io/address/0xd817ac984a5958c698fccc0a0b18618935c2e96e#code
  proxy_of: '0xacae29a27d767a92e72d1e4cef528f22d67920de'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe62214cf606ac0391cfdd8bfd4e402431f184714'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new order signer with updateOrderSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xd817ac984a5958c698fccc0a0b18618935c2e96e'
  data: '0xbfaed28c'
  is: '0x000000000000000000000000191d728f4802debdc4e990c2f68ae583eeea18a9'
  says: the order signer getter returns 0x191d728f
  for:
  - what
- id: signerslot
  storage: '0xd817ac984a5958c698fccc0a0b18618935c2e96e'
  slot: '0x52c63247e1f47db19d5ce0460030c497f067ca4cfeac05a3ee6aea22d5d73303'
  is: '0x000000000000000000000000191d728f4802debdc4e990c2f68ae583eeea18a9'
  says: the namespaced slot that the code reads as the order signer holds 0x191d728f
  for:
  - what
- id: signereoa
  code: '0x191d728f4802debdc4e990c2f68ae583eeea18a9'
  is: empty
  says: the order signer's account has no code at the block
  for:
  - what
- id: loadsigner
  bytecode: '0xacae29a27d767a92e72d1e4cef528f22d67920de'
  has: 52c63247e1f47db19d5ce0460030c497f067ca4cfeac05a3ee6aea22d5d73303
  says: the implementation holds the order signer slot constant that its getter, setter and order check load
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xacae29a27d767a92e72d1e4cef528f22d67920de'
  has: 60015afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xacae29a27d767a92e72d1e4cef528f22d67920de'
  has: 5b6001600160a01b0316141580610f8357
  says: the recovered address is compared with the loaded signer, and a mismatch jumps to the revert
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0xacae29a27d767a92e72d1e4cef528f22d67920de'
  has: 496e76616c69645369676e6174757265
  says: the mismatch reverts with the reason InvalidSignature
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xacae29a27d767a92e72d1e4cef528f22d67920de'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer with code through ERC-1271
  for:
  - what
- id: setter
  bytecode: '0xacae29a27d767a92e72d1e4cef528f22d67920de'
  has: 600080516020614e2483398151915280546001600160a01b03949094166001600160a01b03198516179055
  says: updateOrderSigner writes the new address into the order signer slot
  for:
  - action
  - evidence-2
  - justification
  - what
- id: settersel
  selector: '0xacae29a27d767a92e72d1e4cef528f22d67920de'
  fn: updateOrderSigner(address)
  says: the implementation has updateOrderSigner
  for:
  - action
- id: owner
  call: '0xd817ac984a5958c698fccc0a0b18618935c2e96e'
  fn: owner()(address)
  is: '0xe62214cf606ac0391cfdd8bfd4e402431f184714'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: ownereoa
  code: '0xe62214cf606ac0391cfdd8bfd4e402431f184714'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xe62214cf606ac0391cfdd8bfd4e402431f184714'
  min: 48
  says: the owner has sent transactions, so its key is live
  for:
  - evidence-2
- id: ownercan
  call: '0xd817ac984a5958c698fccc0a0b18618935c2e96e'
  from: '0xe62214cf606ac0391cfdd8bfd4e402431f184714'
  data: '0xc5e0e0cf0000000000000000000000000000000000000000000000000000000000000002'
  is: 0x
  says: a call from the owner to updateOrderSigner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notowner
  call: '0xd817ac984a5958c698fccc0a0b18618935c2e96e'
  from: '0x0000000000000000000000000000000000000003'
  data: '0xc5e0e0cf0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused with OwnableUnauthorizedAccount
  for:
  - evidence-2
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d817ac98, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-178, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified proxy: 0x93fec3f7 executes a payer''s order only when ECDSA recovers the stored order
    signer (0x191d728f, no code), reverting InvalidSignature otherwise; no ERC-1271. The owner (no code, 48 transactions)
    replaces the signer with updateOrderSigner, simulated at the block. PQ-17 INFORMATIONAL, covered, so no unfixed.
    Refuter agreed; no correction by the reader.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the ecrecover result with the stored order signer and reverts InvalidSignature, with no 1271 (compare, invalid, no1271); the live codeless owner replaces it by updateOrderSigner (ownercan, notowner)"
  claims: "07c72729aeaa2f0c6859769c3ffd1d772fa42f9bdc154428a8e1d1e8fabeafd1"
related: []
---

## What happens

This contract executes a payer's signed order when its ECDSA signature recovers to the stored order signer key. If that key's account takes real code, signed orders are refused until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0xd817ac984a5958c698fccc0a0b18618935c2e96e#code) recovers the order signature with ecrecover and reverts with InvalidSignature unless it is the stored signer.
- The [owner](https://etherscan.io/address/0xe62214cf606ac0391cfdd8bfd4e402431f184714), an account without code, can replace the order signer with updateOrderSigner.

## Reviewer notes

### Mechanism

The proxy runs implementation 0xacae29a2 (unverified). Function 0x93fec3f7 takes an order struct and a signature. Its body (offset 0xbf9) loads the order signer from the namespaced slot 0x52c6...3303 (constant copied from code offset 0x4e24), validates the order fields (chain id, deadline, payer equal to the caller, fee model), builds the EIP-712 digest with type hash 0xa96b6228 and the domain separator, and calls OpenZeppelin ECDSA.recover (offset 0x4ce8, ecrecover with all gas at 0x4de4, reverting on a malformed signature). At 0xdb3 the recovered address is compared with the loaded signer; a mismatch reverts with InvalidSignature (0xf8d). On a match the order id is marked used and the order is executed through a self-call. The getter 0xbfaed28c returns that slot: 0x191d728f..., an account without code and with nonce 0. updateOrderSigner (0xc5e0e0cf, body at 0x785) runs the owner check (Ownable custom error 0x118cdaa7), refuses the zero address, writes the same slot and emits an event. The owner is 0xe62214cf..., an account without code that has sent 48 transactions; an eth_call from it to updateOrderSigner succeeds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the final ERC-1271 selector 0x1626ba7e is absent from the implementation, and the code has one ecrecover call site.
- Ruled out: a fixed gas amount: the ecrecover call forwards all gas (GAS before STATICCALL at 0x4de6).
- Ruled out: a signature rechecked after another party acted on it: the order signature is checked in the same call that executes the order, like a quote.
- Ruled out: a key the team cannot replace: updateOrderSigner is callable by the owner, a live account without code, and an eth_call from it succeeds.
- Ruled out: I could not build a call that reaches the signature check (the order validation reverts first on synthetic inputs), so the revert on a wrong signer rests on the bytecode reading, not on an executed call.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
