---
id: contract-44b8ac2f-rotate-signer-before-migrating
format: 2
title: Signed calls fail once the owner or enough signers take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the owner or a signer takes real code; the owner can swap signers before then.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  code: bytecode
  code_url: https://etherscan.io/address/0x44b8ac2fdb5db6887cd52f3398f866a27055047c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x81c7b27512ffbe8407b3b9527858d6d9189003b5'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Swap each signer with removeMiner and addMiner before its account takes real code; keep the owner's key
  a plain account.
evidence_level: bytecode
checks:
- id: code
  code: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  is: contract
  bytes: 6317
  says: the address holds 6,317 bytes of code
  for:
  - notes
- id: owner
  call: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  fn: owner()(address)
  is: '0x81c7B27512FFBE8407B3b9527858d6D9189003b5'
  says: owner() returns this address
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signers
  call: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  fn: getMiners()(address[])
  is:
  - '0x81c7B27512FFBE8407B3b9527858d6D9189003b5'
  - '0x24edFE09B7660f3097aE00b9D04D76bAf9920365'
  - '0xAB86eC6d6f77e511795701F2a98906C47338bfbc'
  - '0x14C8097FD7D6409c7899938010df1245dd79651a'
  - '0xF116b6019d5dd2d1C61119597B7EB89080D4AAC9'
  says: getMiners() lists five addresses, the owner first
  for:
  - what
- id: paused
  call: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  fn: paused()(bool)
  is: false
  says: paused() returns false
  for:
  - evidence-2
- id: req
  call: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  fn: requiredSignatures()(uint256)
  is: 2
  says: requiredSignatures() returns 2
  for:
  - evidence-2
  - what
- id: plain1
  code: '0x81c7b27512ffbe8407b3b9527858d6d9189003b5'
  is: empty
  says: signer 1 of the list holds no code
  for:
  - what
- id: plain2
  code: '0x24edfe09b7660f3097ae00b9d04d76baf9920365'
  is: empty
  says: signer 2 of the list holds no code
  for:
  - what
- id: plain3
  code: '0xab86ec6d6f77e511795701f2a98906c47338bfbc'
  is: empty
  says: signer 3 of the list holds no code
  for:
  - what
- id: plain4
  code: '0x14c8097fd7d6409c7899938010df1245dd79651a'
  is: empty
  says: signer 4 of the list holds no code
  for:
  - what
- id: plain5
  code: '0xf116b6019d5dd2d1c61119597b7eb89080d4aac9'
  is: empty
  says: signer 5 of the list holds no code
  for:
  - what
- id: ownersent
  nonce: '0x81c7b27512ffbe8407b3b9527858d6d9189003b5'
  min: 1
  says: the owner's account has sent transactions
  for:
  - notes
- id: valid
  call: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  data: '0x6efc8f3b000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000e1ef6268a1063aa9d62c56a3c4da8dc772040b13637edbe7c71080493c4d04ed00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000179909fc9e0d4289a3e11569a5c8306f87a539d609e195e66f180f7a079d1939900000000000000000000000000000000000000000000000000000000000000017c83496cf3bdf79163e8cc8e6d816995679105fb15a2c039e5c77e27068af544'
  override:
    '0x44b8ac2fdb5db6887cd52f3398f866a27055047c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000098d56e25b91be46ee1ced2d6e180df3f353da8f700'
        '0xd81a4bdcbec95155c8194187e10c5c6fac8bc8909c8d426e187459620ab9edfb': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: ''
  says: with the test signer installed as owner and signer and one signature required, a call signed by it succeeds
  for:
  - evidence-1
  - what
- id: strange
  call: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  data: '0x6efc8f3b000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000e1ef6268a1063aa9d62c56a3c4da8dc772040b13637edbe7c71080493c4d04ed00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000013ff99c827780e4a1451dc6fc9a43f1011157569d59a3925fb0856e3c8cb83c65000000000000000000000000000000000000000000000000000000000000000108de022aca80514f21173bce4d1fcea4f92191fa0e3968944ed93f06c9997ec0'
  override:
    '0x44b8ac2fdb5db6887cd52f3398f866a27055047c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000098d56e25b91be46ee1ced2d6e180df3f353da8f700'
        '0xd81a4bdcbec95155c8194187e10c5c6fac8bc8909c8d426e187459620ab9edfb': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Signer is not a valid miner
  says: the same call signed by a key outside the list reverts
  for:
  - evidence-1
  - what
- id: needowner
  call: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  data: '0x6efc8f3b000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000e1ef6268a1063aa9d62c56a3c4da8dc772040b13637edbe7c71080493c4d04ed00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000179909fc9e0d4289a3e11569a5c8306f87a539d609e195e66f180f7a079d1939900000000000000000000000000000000000000000000000000000000000000017c83496cf3bdf79163e8cc8e6d816995679105fb15a2c039e5c77e27068af544'
  override:
    '0x44b8ac2fdb5db6887cd52f3398f866a27055047c':
      stateDiff:
        '0xd81a4bdcbec95155c8194187e10c5c6fac8bc8909c8d426e187459620ab9edfb': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Owner signature is required
  says: a signer in the list that is not the owner cannot make the call succeed alone
  for:
  - action
  - evidence-1
  - what
- id: needcount
  call: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  data: '0x6efc8f3b000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000e1ef6268a1063aa9d62c56a3c4da8dc772040b13637edbe7c71080493c4d04ed00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000179909fc9e0d4289a3e11569a5c8306f87a539d609e195e66f180f7a079d1939900000000000000000000000000000000000000000000000000000000000000017c83496cf3bdf79163e8cc8e6d816995679105fb15a2c039e5c77e27068af544'
  override:
    '0x44b8ac2fdb5db6887cd52f3398f866a27055047c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000098d56e25b91be46ee1ced2d6e180df3f353da8f700'
        '0xd81a4bdcbec95155c8194187e10c5c6fac8bc8909c8d426e187459620ab9edfb': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Not enough signatures
  says: with the stored count of two required, one valid signature is refused
  for:
  - evidence-2
  - what
- id: no1271call
  call: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  data: '0x6efc8f3b000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000e1ef6268a1063aa9d62c56a3c4da8dc772040b13637edbe7c71080493c4d04ed00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000013ff99c827780e4a1451dc6fc9a43f1011157569d59a3925fb0856e3c8cb83c65000000000000000000000000000000000000000000000000000000000000000108de022aca80514f21173bce4d1fcea4f92191fa0e3968944ed93f06c9997ec0'
  override:
    '0x44b8ac2fdb5db6887cd52f3398f866a27055047c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000098d56e25b91be46ee1ced2d6e180df3f353da8f700'
        '0xd81a4bdcbec95155c8194187e10c5c6fac8bc8909c8d426e187459620ab9edfb': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x98d56e25b91be46ee1ced2d6e180df3f353da8f7':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: Signer is not a valid miner
  says: a signer that has code and answers the ERC-1271 magic value for any call does not make another key's signature
    count
  for:
  - what
- id: no1271
  bytecode: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: ecrecover
  bytecode: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  has: 60015afa
  says: the code calls the ecrecover precompile, forwarding all gas
  for:
  - justification
  - what
- id: add
  selector: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  fn: addMiner(address)
  says: addMiner(address) is in the code
  for:
  - action
  - justification
  - what
- id: remove
  selector: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  fn: removeMiner(address)
  says: removeMiner(address) is in the code
  for:
  - action
  - justification
  - what
- id: setreq
  selector: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  fn: setRequiredSignatures(uint256)
  says: setRequiredSignatures(uint256) is in the code
  for:
  - notes
- id: addguard
  call: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  data: '0xf3982e5e000000000000000000000000dededededededededededededededededededede'
  from: '0xdededededededededededededededededededede'
  reverts_with: Not owner
  says: addMiner from an account that is not the owner reverts
  for:
  - action
  - evidence-3
  - justification
  - what
- id: removeguard
  call: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  data: '0x1024259000000000000000000000000081c7b27512ffbe8407b3b9527858d6d9189003b5'
  from: '0xdededededededededededededededededededede'
  reverts_with: Not owner
  says: removeMiner from an account that is not the owner reverts
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setown
  call: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  data: '0x7d2b9cc00000000000000000000000000000000000000000000000000000000000000002'
  from: '0x81c7B27512FFBE8407B3b9527858d6D9189003b5'
  is: ''
  says: setRequiredSignatures from the owner succeeds
  for:
  - evidence-3
- id: setguard
  call: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  data: '0x7d2b9cc00000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdededededededededededededededededededede'
  reverts_with: Not owner
  says: setRequiredSignatures from an account that is not the owner reverts
  for:
  - evidence-3
- id: notransfer
  selector: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  fn: transferOwnership(address)
  absent: true
  says: transferOwnership(address) is not in the code
  for:
  - action
- id: norenounce
  selector: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  fn: renounceOwnership()
  absent: true
  says: renounceOwnership() is not in the code
  for:
  - action
- id: addown
  call: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  data: '0xf3982e5e000000000000000000000000dededededededededededededededededededede'
  from: '0x81c7B27512FFBE8407B3b9527858d6D9189003b5'
  is: ''
  says: addMiner from the owner succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: removeown
  call: '0x44b8ac2fdb5db6887cd52f3398f866a27055047c'
  data: '0x1024259000000000000000000000000081c7b27512ffbe8407b3b9527858d6d9189003b5'
  from: '0x81c7B27512FFBE8407B3b9527858d6D9189003b5'
  is: ''
  says: removeMiner from the owner succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-44b8ac2f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-50, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified multi-signature wallet-like contract (a candidate at bytecode level): a signed call
    needs the owner and enough listed signers (two at the block) to sign with ECDSA, no ERC-1271 path; the owner
    can swap signers (addMiner and removeMiner revert for others and succeed for the owner); all five signers are
    plain accounts; no function replacing the owner was found (two absent-selector checks and the dispatcher read),
    which stays an open question on the card. The signed-call checks use a throwaway signer installed by state override;
    not paused. PQ-17, INFORMATIONAL (was LOW). Reader correction after the reviewer''s rejection (unproven): added
    the owner-success checks for addMiner and removeMiner; the refuter agreed on the draft before that edit, with
    no objections.'
- who: "reader-50"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim backed: valid/strange/needowner/needcount/no1271call revert texts, paused=false, req=2, addown/removeown succeed from owner, not-owner reverts, five signers have no code"
  claims: "abd2b1dbcef7605f4ef5948453b726f05f741a6119ae38d1c7af2c3fc6fc97ac"
related: []
---

## What happens

A signed call is accepted only when the owner and enough stored signers sign it with ECDSA; the code has no ERC-1271 path. The owner swaps signers with addMiner and removeMiner. All five signers, the owner included, are plain accounts; one that takes real code stops counting.

## Evidence

- [The code](https://etherscan.io/address/0x44b8ac2fdb5db6887cd52f3398f866a27055047c#code) accepts a call signed by the owner and a listed signer and refuses a call signed by a key outside the list.
- At the block [the contract is not paused](https://etherscan.io/address/0x44b8ac2fdb5db6887cd52f3398f866a27055047c#code) and requires two signatures; a call with one valid signature is refused.
- [The setters](https://etherscan.io/address/0x44b8ac2fdb5db6887cd52f3398f866a27055047c#code) for the list revert for any account but the owner, and the owner's call to one succeeds.

## Reviewer notes

### Mechanism

valid, strange, needowner and needcount run the signed call against a test signer; no1271call and no1271 show no ERC-1271 path; ecrecover shows the recovery forwards all gas; add, remove and setreq with addguard, removeguard and setguard show the owner-only list setters.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: no1271 and no1271call.
- Ruled out: a fixed gas amount for the recovery: ecrecover forwards all gas.
- Ruled out: a transferOwnership or renounceOwnership function: notransfer and norenounce.

### Questions

- Does any function replace the owner? Every selector in the code is named for something else, but no check proves that none writes the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
