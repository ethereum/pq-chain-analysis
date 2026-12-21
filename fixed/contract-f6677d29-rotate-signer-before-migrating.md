---
id: contract-f6677d29-rotate-signer-before-migrating
format: 2
title: Item purchases stop if the owner key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account moves to real code, and the owner can hand ownership to
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf6677d29b828747269a7b059967acfbd2531352a'
  code: bytecode
  code_url: https://etherscan.io/address/0xf6677d29b828747269a7b059967acfbd2531352a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5c852791fe774bb41757711b37268f713e1d6559'
value:
  usd: 6
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new signing key with transferOwnership before the owner's account moves to real
  code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xf6677d29b828747269a7b059967acfbd2531352a'
  has: 631fad9d6b146100ad57
  says: selector 0x1fad9d6b is dispatched (to 0x00ad, which runs 0x0227)
  for:
  - what
- id: gate
  bytecode: '0xf6677d29b828747269a7b059967acfbd2531352a'
  has: 5b6102353386868686866109cd565b61027457
  says: the purchase passes the caller and its arguments to the signature check at 0x09cd and reverts if it fails
  for:
  - evidence-1
  - what
- id: verify
  bytecode: '0xf6677d29b828747269a7b059967acfbd2531352a'
  has: 6109f46108ac565b73ffffffffffffffffffffffffffffffffffffffff16610a148286610b35565b73ffffffffffffffffffffffffffffffffffffffff1614
  says: the check compares the recovered signer (0x0b35) with the owner (0x08ac)
  for:
  - evidence-1
  - justification
  - what
- id: ownerslot
  bytecode: '0xf6677d29b828747269a7b059967acfbd2531352a'
  has: 5b60008060009054906101000a900473ffffffffffffffffffffffffffffffffffffffff16
  says: the owner read at 0x08ac is the address in slot 0
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xf6677d29b828747269a7b059967acfbd2531352a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer through ERC-1271
  for:
  - what
- id: owner
  call: '0xf6677d29b828747269a7b059967acfbd2531352a'
  fn: owner()(address)
  is: '0x5c852791fe774bb41757711b37268f713e1d6559'
  says: the owner, whose key signs purchases, at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownereoa
  code: '0x5c852791fe774bb41757711b37268f713e1d6559'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
- id: transferok
  call: '0xf6677d29b828747269a7b059967acfbd2531352a'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x5c852791fe774bb41757711b37268f713e1d6559'
  is: 0x
  says: the owner can transfer ownership at the block
  for:
  - action
  - justification
  - what
- id: transferno
  call: '0xf6677d29b828747269a7b059967acfbd2531352a'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x8593e11b30b9e8c5c5bd411aa1fc4fc38219bf0a'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account cannot transfer ownership
  for:
  - action
- id: stock
  storage: '0xf6677d29b828747269a7b059967acfbd2531352a'
  slot: '0x7dfe757ecd65cbd7922a9c0161e935dd7fdbcc0e999689c7d31633896b1fc60b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000f9e'
  says: 3,998 items of type 3 are left at the block
  for:
  - notes
- id: tx
  tx: '0xf0e5ca284c1e1e4bd15292f09936056ea582d75f91723d4935130d686a4c6618'
  to: '0xf6677d29b828747269a7b059967acfbd2531352a'
  ok: true
  says: a purchase (selector 0x1fad9d6b) on this contract succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f6677d29, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-17: purchases need owner()''s ECDSA signature, and the owner can transfer
    ownership. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode at 0x09cd compares the recovered purchase signer with owner() in slot 0 and the purchase reverts otherwise (gate, verify, ownerslot); transferok/transferno show the owner can rotate"
  claims: "fbef5d8b81647c354039123e6e3684cb97268e1dea51a3c24991b94ae6002da0"
related: []
---

## What happens

This contract lets a buyer pay for items only with a signature from its owner key, checked against the stored owner. If the owner's account moves to real code, every purchase fails until ownership moves to another key; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xf6677d29b828747269a7b059967acfbd2531352a#code) recovers the signer of the caller's purchase and requires it to equal owner(), else the purchase reverts.
- A [purchase](https://etherscan.io/tx/0xf0e5ca284c1e1e4bd15292f09936056ea582d75f91723d4935130d686a4c6618) through this signed path succeeded; the owner at the block is account 0x5c852791, which has no code.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. Selector 0x1fad9d6b (four uint256 and a signature, payable) runs 0x0227: it calls the check at 0x09cd with CALLER and the arguments, which hashes them (0x072a), adds the Ethereum signed message prefix (0x0b05), recovers the signer (0x0b35, precompile 0x01 at 0x0bcc with all gas) and returns recovered == owner(), where owner() reads slot 0 (0x08ac). A false result reverts. The function then requires enough ETH ('Not enough ether'), stock for the item type ('No items of type left'), an unused signature ('Signature already used') and a timestamp within 900 seconds ('Timestamp error'), marks the signature used, lowers the stock, refunds any excess ETH and emits an event. transferOwnership and renounceOwnership are the usual Ownable functions: a call of transferOwnership from the owner succeeds at the block and from another account reverts with 'Ownable: caller is not the owner'.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: selector 0x1626ba7e is absent and the check compares the recovered address with owner() directly.
- Ruled out: a closed sale: stock for item type 3 is 3,998 at the block (mapping at slot 1), and the owner has no code and has sent 360 transactions.
- Ruled out: a gas fault that breaks by itself: the precompile call forwards all gas (GAS before STATICCALL at 0x0bcc).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
