---
id: contract-2c6bea96-rotate-signer-before-migrating
format: 2
title: Trading contract's order-signing keys must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner or an OTC key moves to real code; the owner can replace the keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c6bea966e83dff8619e54fd819da727ed5102e1'
  code: bytecode
  code_url: https://etherscan.io/address/0x2c6bea966e83dff8619e54fd819da727ed5102e1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the owner or an OTC key moves its account to real code, list a plain key with setOtc and sign with
  it.
evidence_level: bytecode
checks:
- id: code-self
  code: '0x2c6bea966e83dff8619e54fd819da727ed5102e1'
  is: contract
  bytes: 7788
  says: the address holds 7,788 bytes of contract code, the code read for every bytecode check
  for:
  - evidence-1
- id: sel-1271
  selector: '0x2c6bea966e83dff8619e54fd819da727ed5102e1'
  fn: isValidSignature(bytes32,bytes)
  says: the contract exposes the ERC-1271 check for signatures made for it
  for:
  - evidence-1
  - what
- id: ecdsa-call
  bytecode: '0x2c6bea966e83dff8619e54fd819da727ed5102e1'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 1 with all remaining gas (GAS STATICCALL)
  for:
  - evidence-1
  - justification
  - what
- id: accept-1271
  bytecode: '0x2c6bea966e83dff8619e54fd819da727ed5102e1'
  has: 5b90506000610726826001600160a01b03166000908152600160208190526040909120541490565b6000549091506001600160a01b03838116911614806107425750805b156107595750630b135d3f60e11b915061076c905056
  says: isValidSignature answers yes only when the signer is the owner (slot 0) or otc[signer] (slot 1) is 1; it
    calls nothing else
  for:
  - evidence-1
  - justification
  - what
- id: set-owner
  bytecode: '0x2c6bea966e83dff8619e54fd819da727ed5102e1'
  has: 5b6000546001600160a01b0316331461069a5760405162461bcd60e51b815260040161050690611b7d565b600080546001600160a01b0319166001600160a01b039290921691909117905556
  says: setOwner requires msg.sender == owner and writes the new owner to slot 0
  for:
  - evidence-2
  - justification
- id: sel-set-owner
  selector: '0x2c6bea966e83dff8619e54fd819da727ed5102e1'
  fn: setOwner(address)
  says: setOwner(address) is in the dispatcher
  for:
  - evidence-2
- id: set-otc
  bytecode: '0x2c6bea966e83dff8619e54fd819da727ed5102e1'
  has: 5b6000546001600160a01b0316331461082f5760405162461bcd60e51b815260040161050690611b7d565b60005b60045481101561088c57
  says: setOtc requires msg.sender == owner, then loops over the old list at slot 4 to clear it
  for:
  - action
  - evidence-2
  - justification
- id: set-otc-write
  bytecode: '0x2c6bea966e83dff8619e54fd819da727ed5102e1'
  has: 60018060008585858181106108bc576108bc611ba5565b90506020020160208101906108d19190611809565b6001600160a01b03168152602081019190915260400160002055
  says: setOtc sets otc[] (slot 1) to 1 for each address of the new list
  for:
  - evidence-2
- id: sel-set-otc
  selector: '0x2c6bea966e83dff8619e54fd819da727ed5102e1'
  fn: setOtc(address[])
  says: setOtc(address[]) is in the dispatcher
  for:
  - action
  - evidence-2
- id: exec-reactor
  bytecode: '0x2c6bea966e83dff8619e54fd819da727ed5102e1'
  has: 630d7a16c3
  says: the contract calls executeBatch((bytes,bytes)[]) on its reactor, the OTC-only fill path
  for:
  - notes
- id: owner-sweep
  bytecode: '0x2c6bea966e83dff8619e54fd819da727ed5102e1'
  has: 5b6000546001600160a01b03163314610c455760405162461bcd60e51b815260040161050690611b7d565b
  says: function 0x9cd7b6fe, which transfers listed tokens to a given address, is owner-only
  for:
  - notes
- id: owner
  call: '0x2c6bea966e83dff8619e54fd819da727ed5102e1'
  fn: owner()(address)
  is: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
  says: the owner, who signs and can replace the keys, is set at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xc493f943a1fd910d01dcabea86e61415ce43e787'
  is: empty
  says: the owner's account holds no code at the block
  for:
  - what
- id: otc-key
  call: '0x2c6bea966e83dff8619e54fd819da727ed5102e1'
  fn: otc(address)(uint256)
  args:
  - '0x02e93fc60a245855dcba6e0ed553df40a217ced5'
  is: 1
  says: this key is on the OTC list at the block
  for:
  - what
- id: otc-key-code
  code: '0x02e93fc60a245855dcba6e0ed553df40a217ced5'
  says: this OTC-listed key's account holds an EIP-7702 delegation, not real code, at the block
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost (LOW) to rotate-signer-before-migrating, INFORMATIONAL PQ-17 (candidate):
    Trading contract''s order-signing keys must rotate before moving to real code. The stored owner and OTC keys
    are replaced by the owner. The refuter was unsure about "the listed OTC key"; after its answer (kept as refute-before-edit.json)
    the card says an OTC-listed key; the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Passing bytecode checks show isValidSignature accepts only owner (slot 0) or otc[] (slot 1) via ecrecover; setOwner/setOtc owner-only; owner() and otc key state read at block back 'live'."
  claims: "17f7653625126310d7632f097fc2a88ffedd781aee697db298b4aa5297f74854"
related: []
---

## What happens

This trading contract accepts a signature made for it (ERC-1271) when ECDSA recovers its owner or a listed OTC key. At the block it is live: the owner has no code, and an OTC-listed key has a 7702 delegation. A key that moves to real code is refused; a delegation still works.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x2c6bea966e83dff8619e54fd819da727ed5102e1#code) recovers the signer with ECDSA and answers yes only for the stored owner or an OTC-listed address.
- [setOwner and setOtc](https://etherscan.io/address/0x2c6bea966e83dff8619e54fd819da727ed5102e1#code) are owner-only; setOtc replaces the whole OTC list.

## Reviewer notes

### Mechanism

isValidSignature(bytes32,bytes) (dispatch 0x022c, body 0x06bc-0x0772) recovers the signer of the hash with ECDSA (helper 0x1015: 65- or 64-byte signature, low-s and v 27/28 checks, then a STATICCALL to precompile 1 with all remaining gas) and reverts if the result is zero. It then returns 0x1626ba7e (pushed as 0x0b135d3f shifted left one bit) when the signer equals slot 0 (owner) or otc[signer] (mapping at slot 1) is 1, else 0xffffffff. setOwner (0x13af4035, body 0x0670) and setOtc(address[]) (0x363d94ab, body 0x0805) check msg.sender == owner; setOtc zeroes otc[] for every address in the old list (array at slot 4), stores the new list and sets otc[] to 1 for each. Function names are matched from their selectors. Under EIP-8151 a signer whose account has real code recovers to zero, so the call reverts and the signature is refused; an EIP-7702 delegation still recovers. Owner-only setters compare msg.sender, so a migrated owner can still list a plain key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: the body of isValidSignature calls nothing but the recovery (accept-1271, ecdsa-call).
- Ruled out: A direct twin of the signed act: the OTC-only functions make the contract fill others' orders through its reactor (execute, executeBatch), a different act from an order signed for this contract; so a stored-key notice, not a signed shortcut (exec-reactor).
- Ruled out: A fixed gas amount: the recovery forwards all remaining gas (ecdsa-call).
- Ruled out: Funds locked by a migration: the owner moves tokens out with a plain owner-only call, so only signed trading stops (owner-sweep).

### Questions

- Which settlement contract asks this contract's isValidSignature, and whether any still does at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
