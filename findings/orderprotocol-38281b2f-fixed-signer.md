---
id: orderprotocol-38281b2f-fixed-signer
format: 2
title: Aori settlement stops if its server key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the server key's account takes real code; the key is fixed, so only a new deployment
  restores it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38281b2ff8aa3be56a76516cb63cb6e5caf7f0cd'
  name: OrderProtocol
  project: aori
  code: verified
  code_url: https://etherscan.io/address/0x38281b2ff8aa3be56a76516cb63cb6e5caf7f0cd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb1a2f2a4c79c7c7ba1ac161ad0bdecf11350daa7'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new OrderProtocol with a new server key before moving the current key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x38281b2ff8aa3be56a76516cb63cb6e5caf7f0cd'
  file: src/OrderProtocol.sol
  lines:
  - 84
  - 98
  has: ecrecover(
  says: settleOrders requires that the ECDSA recovery of the signed matching hash equals owner
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0x38281b2ff8aa3be56a76516cb63cb6e5caf7f0cd'
  file: src/OrderProtocol.sol
  lines:
  - 67
  - 70
  has: ) external {
  says: settleOrders is external with no caller check
  for:
  - what
- id: caller
  source: '0x38281b2ff8aa3be56a76516cb63cb6e5caf7f0cd'
  file: src/OrderProtocol.sol
  line: 127
  has: msg.sender
  says: the caller who submits the match is Seaport's recipient, so users, not the server, send settlements
  for:
  - what
  - whose
- id: seaport-call
  source: '0x38281b2ff8aa3be56a76516cb63cb6e5caf7f0cd'
  file: src/OrderProtocol.sol
  line: 123
  has: SeaportInterface(seaport).matchAdvancedOrders(
  says: a settlement matches the orders on Seaport
  for:
  - evidence-1
  - whose
- id: seaport
  call: '0x38281b2ff8aa3be56a76516cb63cb6e5caf7f0cd'
  fn: seaport()(address)
  is: '0x00000000000000ADc04C56Bf30aC9d3c0aAF14dC'
  says: the Seaport address the contract calls
  for:
  - evidence-1
- id: ctor
  source: '0x38281b2ff8aa3be56a76516cb63cb6e5caf7f0cd'
  file: src/OrderProtocol.sol
  line: 59
  has: owner = _owner;
  says: owner is set in the constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pure
  source: '0x38281b2ff8aa3be56a76516cb63cb6e5caf7f0cd'
  file: src/OrderProtocol.sol
  line: 138
  has: function version() public pure returns (string memory) {
  says: besides settleOrders, which never writes owner, the source's only function is a pure version()
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x38281b2ff8aa3be56a76516cb63cb6e5caf7f0cd'
  fn: owner()(address)
  is: '0xb1a2f2a4c79c7c7ba1ac161ad0bdecf11350daa7'
  says: the server key whose signature settleOrders requires
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0xb1a2f2a4c79c7c7ba1ac161ad0bdecf11350daa7'
  is: empty
  says: the owner account has no code at the block, so it signs today
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xb1a2f2a4c79c7c7ba1ac161ad0bdecf11350daa7'
  is: 26
  says: the owner account has sent 26 transactions
  for:
  - evidence-2
- id: aori
  source: '0x38281b2ff8aa3be56a76516cb63cb6e5caf7f0cd'
  file: src/OrderProtocol.sol
  line: 16
  has: THE AORI PROTOCOL
  says: the verified source names the Aori protocol
  for:
  - project
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38281b2f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-192, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Aori OrderProtocol (verified, not a proxy): settleOrders matches Seaport orders only when ECDSA recovers
    the constructor-set owner (no code, 26 transactions); it has no caller check, but the caller is Seaport''s fulfillment
    recipient, so users send settlements. PQ-17 fixed-signer, INFORMATIONAL, impact liveness, whose users. Kept
    with unfixed: third-party under the owners'' PQ-17 ruling of 2026-12-19 (#3442, #3437): users submit the fixed
    key''s signatures and cannot make it vouch. The lead''s interim of 2026-12-21 (#4194, #209) concerns a signer
    who loses its own entry and does not change this; the server sending a match itself would make it the recipient,
    a different act, as the lead ruled for ShakaDeal on #4196. Author and refuter agreed; my only correction is
    whose users (checks caller, seaport-call).'
- who: "reader-192"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok: settleOrders requires the ECDSA recovery of the signed matching hash to equal owner, set only in the constructor (the only other function is a pure version), the caller is Seaport's fulfillment recipient so users send settlements, and the owner has no code and 26 transactions. Users submit the server's signatures, which is the owners' PQ-17 ruling of 2026-12-19 (patterns.md, #3442/#3437): users who submit a fixed key's signatures cannot make that key vouch, so unfixed: third-party."
  claims: "7622eb76a566a8aed31cf765c812be34d4b357e788e63ce2da2b3c3025623ec5"
related: []
---

## What happens

This Aori contract settles Seaport order matches only when the server's ECDSA key, fixed at deployment, signs them. If that key's account takes real code, every settlement fails; the users who submit matches cannot make it vouch. An EIP-7702 delegation keeps working.

## Evidence

- [settleOrders](https://etherscan.io/address/0x38281b2ff8aa3be56a76516cb63cb6e5caf7f0cd#code) requires the server signature to recover with ECDSA to the stored owner, then matches the orders on Seaport.
- The [owner](https://etherscan.io/address/0xb1a2f2a4c79c7c7ba1ac161ad0bdecf11350daa7) is set in the constructor, no function changes it, and it is an account without code that has sent 26 transactions.

## Reviewer notes

### Mechanism

settleOrders (lines 67-132) hashes the maker orders, taker order, fulfillments, block deadline and chain id, and requires that ecrecover of the eth_sign hash of that matching hash equals the storage variable owner (lines 84-98). It then checks the deadline and the chain id and calls Seaport's matchAdvancedOrders with msg.sender as the recipient of unspent items (lines 123-128). The function has no caller check: any user submits a match the server signed. owner is written only in the constructor (line 59); settleOrders never writes it and the only other function, version, is pure, so nothing can replace it, and the contract is not a proxy. Under EIP-8151, once the owner account has real code the recovery returns nothing, the comparison fails and every settlement reverts. The vouch of the amended text needs the owner's own code to run first in the submitter's transaction, which the submitting user cannot cause: unfixed, third-party (owner's ruling of 2026-12-19). The owner is an EOA with nonce 26 at block 26,438,999, so the key is live and nothing breaks unless it migrates.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a server with code: settleOrders has only the ecrecover comparison (lines 84-98), and the runtime code holds only the selectors of settleOrders, owner, seaport and version.
- Ruled out: a setter or upgrade that replaces the key: the source has only settleOrders and a pure version beside the public getters, and the runtime code has no DELEGATECALL; owner is written only in the constructor.
- Ruled out: the key already being unusable: the owner has no code and nonce 26 at the block.
- Ruled out: something breaking with nobody migrating: the ecrecover call is a Solidity staticcall that forwards all gas, so the price change alone does not make it fail.
- Ruled out: a direct match on Seaport, whose matchAdvancedOrders is public, would skip this contract; whether Aori's orders allow it depends on their zone, which is off chain and was not read, so the card does not claim it.
- Ruled out: activity at this address: the dossier has no use leads and event logs were not read; the card does not say whether the contract is in use.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
