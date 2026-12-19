---
id: gta-01bb8aac-rotate-signer-before-migrating
format: 2
title: Coupon mint signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A coupon signer whose account takes real code stops counting; the owner can add an event with a new
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01bb8aac93261afc869ac612814852de0459af5b'
  name: GTA
  code: verified
  code_url: https://etherscan.io/address/0x01bb8aac93261afc869ac612814852de0459af5b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf37b9df3f77571031e9ecf0cfe9afb4c92d0b36b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Close the event and add a new one with another signer before that signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x01bb8aac93261afc869ac612814852de0459af5b'
  file: GTA.sol
  line: 1593
  has: contract GTA is
  says: the contract is named GTA
  for:
  - name
- id: mint
  source: '0x01bb8aac93261afc869ac612814852de0459af5b'
  file: GTA.sol
  line: 1648
  has: function mintCoupon(
  says: the coupon mint function
  for:
  - evidence-1
  - what
- id: gate
  source: '0x01bb8aac93261afc869ac612814852de0459af5b'
  file: GTA.sol
  line: 1653
  has: require(eventId_ < _nextEventId, "event doesnt exist");
  says: coupon minting needs an existing event
  for:
  - what
- id: recover
  source: '0x01bb8aac93261afc869ac612814852de0459af5b'
  file: GTA.sol
  line: 1721
  has: ecrecover(digest_
  says: the coupon signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x01bb8aac93261afc869ac612814852de0459af5b'
  file: GTA.sol
  line: 1724
  has: return signer == selectedEvent.signer;
  says: the recovered address is compared with the event's stored signer
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x01bb8aac93261afc869ac612814852de0459af5b'
  file: GTA.sol
  line: 1703
  has: function addEvent(uint supply_, address signer_) public onlyOwner
  says: only the owner adds an event with a signer
  for:
  - action
  - justification
- id: close
  source: '0x01bb8aac93261afc869ac612814852de0459af5b'
  file: GTA.sol
  line: 1715
  has: function closeEvent(uint eventId_) public onlyOwner
  says: only the owner closes an event
  for:
  - action
- id: noev
  call: '0x01bb8aac93261afc869ac612814852de0459af5b'
  fn: getEvent(uint256)((uint256,uint256,uint256,address,bool))
  args:
  - 0
  reverts_with: event doesnt exist
  says: event 0 does not exist at the block
  for:
  - what
- id: owner
  call: '0x01bb8aac93261afc869ac612814852de0459af5b'
  fn: owner()(address)
  is: '0xf37b9df3f77571031e9ecf0cfe9afb4c92d0b36b'
  says: the owner that adds events
  for:
  - what
- id: ownercode
  code: '0xf37b9df3f77571031e9ecf0cfe9afb4c92d0b36b'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: ownernonce
  nonce: '0xf37b9df3f77571031e9ecf0cfe9afb4c92d0b36b'
  is: 9
  says: the owner account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x01bb8aac, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that only
    the owner can replace; the signer''s account state and the live/dormant state are stated from checks; refuter
    agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintCoupon (GTA.sol:1648-1653) needs an existing event; _isVerifiedCoupon (1721-1724) is bare ecrecover == event signer; getEvent(0) reverts, so no event exists (dormant)."
  claims: "5c9ea1da0042365b903f9daa9e14242b231072ca364f957ed9a3b7a8d7fecf28"
related: []
---

## What happens

Coupon minting here accepts a coupon only if ECDSA recovers the signer stored for the event. A signer whose account takes real code stops matching. No event exists yet, so coupon minting reverts until the owner adds one.

## Evidence

- [mintCoupon](https://etherscan.io/address/0x01bb8aac93261afc869ac612814852de0459af5b#code) requires an event and a coupon whose recovered signer equals that event's signer.

## Reviewer notes

### Mechanism

mint shows mintCoupon; recover and cmp show the ECDSA recovery compared with the event's stored signer; add shows the owner-only function that stores a signer; close shows the owner-only closing function; noev shows no event exists at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: recover and cmp show only ecrecover compared with the stored signer, no other branch.
- Ruled out: owner holds an account with no code and its nonce is read by ownercode and ownernonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
