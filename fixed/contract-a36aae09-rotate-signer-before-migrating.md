---
id: contract-a36aae09-rotate-signer-before-migrating
format: 2
title: Box shop refuses owner-signed box grants once the owner account takes real code
status: candidate
severity: INFORMATIONAL
justification: Grants fail only if the owner moves to real code, and the owner can hand the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa36aae09418fb40eeb735e01e549259fa919af44'
  code: bytecode
  code_url: https://etherscan.io/address/0xa36aae09418fb40eeb735e01e549259fa919af44#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9cf7063a11329ef2132a19b899300dada15d64df'
value:
  usd: 180
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transferOwnership to a key that will keep signing box grants before moving the owner account to real
  code.
evidence_level: bytecode
checks:
- id: claim-sel
  bytecode: '0xa36aae09418fb40eeb735e01e549259fa919af44'
  has: 637e1622161461044c57
  says: the dispatcher routes selector 0x7e162216, the signed box-grant function
  for:
  - what
- id: hash
  bytecode: '0xa36aae09418fb40eeb735e01e549259fa919af44'
  has: 5b336000818152600d602090815260408083208054600181019091558151606095861b818501526034810188905260548101919091523090941b607485015280516068818603018152608890940190528251920191909120610e6a90611d4b56
  says: the grant hash covers the caller, the amount, the caller's nonce in slot 13 (incremented) and this address
  for:
  - what
- id: cmp
  bytecode: '0xa36aae09418fb40eeb735e01e549259fa919af44'
  has: 5b9050610e74611371565b6001600160a01b0316610e878284611d9c565b6001600160a01b031614610ee2576040805162461bcd60e51b815260206004820152601d60248201527f4e4654426f7853686f703a20494e56414c49445f5349474e4154555245000000
  says: 'the recovered signer must equal owner() or the call reverts with NFTBoxShop: INVALID_SIGNATURE'
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xa36aae09418fb40eeb735e01e549259fa919af44'
  has: 5b60018684848460405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 1 that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: owner-slot
  bytecode: '0xa36aae09418fb40eeb735e01e549259fa919af44'
  has: 5b6000546001600160a01b03
  says: the owner the signer is compared with is read from slot 0
  for:
  - evidence-1
- id: credit
  bytecode: '0xa36aae09418fb40eeb735e01e549259fa919af44'
  has: 5b3360009081526001602052604090208054610efd9085611e5b565b81556001810154610f0e9085611e5b565b6001820155600654610f209085611e5b565b600655
  says: a valid grant adds the amount to the caller's box counters in slot 1 and to the total in slot 6
  for:
  - what
- id: buy-sel
  selector: '0xa36aae09418fb40eeb735e01e549259fa919af44'
  fn: buyBox(uint256,address)
  says: the paid purchase function is in the runtime code
  for:
  - what
- id: buy
  bytecode: '0xa36aae09418fb40eeb735e01e549259fa919af44'
  has: 016020526040902080546110c09085611e5b565b815560018101546110d19085611e5b565b60018201556006546110e39085611e5b565b600655348210156110fa5761
  says: buyBox credits the same counters and total for the caller against the ETH sent, with no signature
  for:
  - what
- id: owner
  call: '0xa36aae09418fb40eeb735e01e549259fa919af44'
  fn: owner()(address)
  is: '0x9cf7063a11329ef2132a19b899300dada15d64df'
  says: the owner, whose key signs the grants, at the block
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0x9cf7063a11329ef2132a19b899300dada15d64df'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x9cf7063a11329ef2132a19b899300dada15d64df'
  is: 21
  says: the owner key has sent transactions and is presumed live
  for:
  - notes
- id: rotate
  bytecode: '0xa36aae09418fb40eeb735e01e549259fa919af44'
  has: 5b611beb611d47565b6001600160a01b0316611bfc611371565b6001600160a01b031614611c45576040805162461bcd
  says: transferOwnership compares the caller with the owner, not a signature
  for:
  - action
  - evidence-2
  - justification
- id: rotate-store
  bytecode: '0xa36aae09418fb40eeb735e01e549259fa919af44'
  has: 5b600080546040516001600160a01b03808516939216917f8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e091a3600080546001600160a01b0319166001600160a01b039290921691909117905556
  says: transferOwnership writes the new owner into slot 0, the key the grants are checked against
  for:
  - action
  - evidence-2
  - justification
- id: rotate-call
  call: '0xa36aae09418fb40eeb735e01e549259fa919af44'
  data: '0xf2fde38b0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9cf7063a11329ef2132a19b899300dada15d64df'
  is: 0x
  says: the owner can call transferOwnership at the block
  for:
  - action
  - evidence-2
  - justification
- id: rotate-refused
  call: '0xa36aae09418fb40eeb735e01e549259fa919af44'
  data: '0xf2fde38b0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can call transferOwnership
  for:
  - action
  - evidence-2
- id: card-owner
  call: '0x0ff85f7d2ef40a9b1bad9093b3a5922c0b76f7c3'
  fn: owner()(address)
  is: '0xa36aae09418fb40eeb735e01e549259fa919af44'
  says: the shop owns the card contract it mints from
  for:
  - notes
- id: supply
  call: '0xa36aae09418fb40eeb735e01e549259fa919af44'
  fn: totalSupply()(uint256)
  is: 220
  says: 220 boxes are counted at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a36aae09, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified box shop: free-box grants need a signature recovered (all gas) to owner() (slot 0), the
    EOA 0x9cf7...64df (no code, 21 txs), which can move ownership with transferOwnership and so rotate the key;
    buyBox needs no signature. Open path. PQ-17, INFORMATIONAL. Refuter agreed; no correction by the reader. Candidate
    (bytecode evidence).'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified box shop: free-box grants need a signature recovered (all gas) to owner() (slot 0), the EOA 0x9cf7...64df (no code, 21 txs), which can move ownership with transferOwnership and so rotate..."
  claims: "ee5e008a968f63ac3f32c5934a16ff534e6471d159e412a28df12cfc8511ae53"
related: []
---

## What happens

This shop sells boxes for ETH, and also credits boxes free to a caller who presents a grant signed by the owner key. If the owner account moves to real code, those grants fail; an EIP-7702 delegation keeps working, and buying boxes is not affected.

## Evidence

- The [contract code](https://etherscan.io/address/0xa36aae09418fb40eeb735e01e549259fa919af44#code) recovers each grant's signer with ecrecover and reverts with INVALID_SIGNATURE unless it is the stored owner.
- The owner is an [account without code](https://etherscan.io/address/0x9cf7063a11329ef2132a19b899300dada15d64df) that can name a new owner with transferOwnership by a direct call, with no signature.

## Reviewer notes

### Mechanism

Selector 0x7e162216 (amount, signature) requires amount > 0, builds keccak256(caller, amount, nonce of the caller in mapping slot 13 which it increments, this address), wraps it in the Ethereum Signed Message prefix, recovers it by a STATICCALL to precompile 1 that forwards all remaining gas, and reverts 'NFTBoxShop: INVALID_SIGNATURE' unless the result equals slot 0 (owner). It then adds the amount to both counters of the caller's entry in mapping slot 1 and to the box total in slot 6, and logs an event. buyBox (0x8af91fba) credits the same counters and total for ETH, without a signature, but only to the caller. transferOwnership (0xf2fde38b) checks msg.sender against slot 0 and writes the new owner into slot 0; it needs no signature, so the owner can still call it after its account takes real code. No pause flag, cap, window or phase guards the signed path: the only conditions are amount > 0 and the signer match, so the path is open at the block. The shop owns the card contract (its owner() returns this address), which unBox calls to mint cards from boxes; 220 boxes are counted in slot 6.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (the 'rec' sequence), so the higher price breaks nothing by itself.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: the signed path compares the ecrecover result with slot 0 and has no other branch.
- Ruled out: a rated finding for grants users already hold: the owner can void every unused grant today without migrating, by transferOwnership, so migrating adds nothing.
- Ruled out: a direct path that does the same act: no owner-only function credits boxes; buyBox credits boxes only to the caller and only for ETH, so free grants to other accounts need the owner's signature.
- Ruled out: a closed path: the owner at the block is a live account without code (nonce 21), not zero or dead, and no pause or cap exists on the signed path.
- Ruled out: copies: the dossier lists none and the code family has one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
