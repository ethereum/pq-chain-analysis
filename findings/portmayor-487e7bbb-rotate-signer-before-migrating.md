---
id: portmayor-487e7bbb-rotate-signer-before-migrating
format: 2
title: Portland Maine Token event keys must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Tickets of an event key fail once its account has real code; the owner can register a new key or
  mint directly.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x487e7bbb8b9cda5eecbbd17815adb961b5b4a9fc'
  name: PortMayor
  code: verified
  code_url: https://etherscan.io/address/0x487e7bbb8b9cda5eecbbd17815adb961b5b4a9fc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e02c6eba60f07d9da3c85f4c5fef7eaff87a8ee'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Register a new event key with createEvent and hand out new tickets before an event key's account moves to
  real code.
evidence_level: source
checks:
- id: rec
  source: '0x487e7bbb8b9cda5eecbbd17815adb961b5b4a9fc'
  file: PortMayor.sol
  line: 291
  has: address eventAddress = ecrecover(
  says: attend recovers the ticket's signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: valid
  source: '0x487e7bbb8b9cda5eecbbd17815adb961b5b4a9fc'
  file: PortMayor.sol
  line: 292
  has: require(isValidTicket(eventAddress, ticket));
  says: the recovered address must hold an unused ticket bit
  for:
  - evidence-1
  - justification
  - what
- id: bits
  source: '0x487e7bbb8b9cda5eecbbd17815adb961b5b4a9fc'
  file: PortMayor.sol
  line: 274
  has: return (tickets[eventAddress] & (uint256(2) ** ticket)) > 0;
  says: a ticket is valid when its bit is set in tickets[] of the recovered address
  for:
  - what
- id: mint
  source: '0x487e7bbb8b9cda5eecbbd17815adb961b5b4a9fc'
  file: PortMayor.sol
  line: 294
  has: coin.issue(msg.sender, 1);
  says: a passing ticket mints one token to the caller
  for:
  - evidence-1
  - what
  - whose
- id: create
  source: '0x487e7bbb8b9cda5eecbbd17815adb961b5b4a9fc'
  file: PortMayor.sol
  lines:
  - 277
  - 278
  has: function createEvent(address eventAddress) onlyOwner public {
  says: createEvent, owner-only, registers any address as an event key with all tickets set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: issue
  source: '0x487e7bbb8b9cda5eecbbd17815adb961b5b4a9fc'
  file: PortMayor.sol
  lines:
  - 298
  - 299
  has: coin.issue(to, quantity);
  says: the owner mints tokens to any address without a ticket
  for:
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x487e7bbb8b9cda5eecbbd17815adb961b5b4a9fc'
  file: PortMayor.sol
  line: 34
  has: require(msg.sender == owner);
  says: owner-only functions check only the caller
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x487e7bbb8b9cda5eecbbd17815adb961b5b4a9fc'
  fn: owner()(address)
  is: '0x4e02c6eba60f07d9da3c85f4c5fef7eaff87a8ee'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x4e02c6eba60f07d9da3c85f4c5fef7eaff87a8ee'
  is: empty
  says: the owner is an account without code
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0x4e02c6eba60f07d9da3c85f4c5fef7eaff87a8ee'
  min: 37
  says: the owner has sent 37 transactions, a live key
  for:
  - what
- id: mayor
  storage: '0x8ed3ba9c4028865f77b3c8917a2003131709fbee'
  slot: '0x1'
  is: '0x000000000000000000000000487e7bbb8b9cda5eecbbd17815adb961b5b4a9fc'
  says: PortMayor is the token's mayor, so its issue calls succeed
  for:
  - what
- id: no1271
  selector: '0x487e7bbb8b9cda5eecbbd17815adb961b5b4a9fc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: PortMayor never asks a signer with code through ERC-1271
  for:
  - what
- id: key-nonce
  nonce: '0x26166a5d1317cde2bd3e8aa9d3d0d739f40f7e07'
  is: 0
  says: the event key has never sent a transaction
  for:
  - notes
- id: supply-before
  call: '0x8ed3ba9c4028865f77b3c8917a2003131709fbee'
  fn: totalSupply()(uint256)
  at: 5130023
  is: '44'
  says: PORT supply was 44 just before block 5,130,024
  for:
  - notes
- id: supply-now
  call: '0x8ed3ba9c4028865f77b3c8917a2003131709fbee'
  fn: totalSupply()(uint256)
  is: '45'
  says: 'PORT supply is 45 at the pinned block: no mint after block 5,130,024'
  for:
  - notes
- id: last-attend
  logs: '0x487e7bbb8b9cda5eecbbd17815adb961b5b4a9fc'
  topic: '0xb87d95017bfd4d2c7762c0dd8e773598f46ab94ea44476ddc7be9afa9c861e76'
  from: 5130024
  to: 5130024
  count: 1
  has: 26166a5d1317cde2bd3e8aa9d3d0d739f40f7e07
  says: the last mint was an Attend with the event key's ticket at block 5,130,024
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-487e7bbb, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the card leaves activity unestablished and does not state the dormancy; PORT supply has
    not changed since block 5,130,024 (2018-02-21, the last Attend) and the event key has never sent a transaction;
    the card should say it has been dormant since February 2018 and a live owner could restart it (the card was
    edited after this answer)'
- who: reader-193, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PortMayor: mints a Portland Maine Token to whoever submits a ticket signed by an event key the owner
    registered; the live owner can register a new key (createEvent, a direct owner call) or mint with issue, so
    the author moved the row from fixed-signer to rotate-signer-before-migrating: PQ-17 INFORMATIONAL, covered (no
    unfixed). Correction by the reader on the refuter''s objection: the notes now say it has been dormant since
    February 2018 (PORT supply 44 to 45 at block 5,130,024, 45 now; that event key never sent a transaction), with
    the refuter''s checks.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. PortMayor: mints a Portland Maine Token to whoever submits a ticket signed by an event key the owner registered; the live owner can register a new key (createEvent, a direct owner call) or mint with issue, so the author moved the row from fixed-signer to rotate-signer-before-migrating: PQ-17 INFORMATIONAL, covered (no unfixed). Correction by the reader on the refuter's objection: the notes now say it has been dormant since February 2018 (PORT supply 44 to 45 at block 5,130,024, 45 now; that event key never sent a transaction), with the refuter's checks."
  claims: "a8312f83e57601b91261e0af207651f99a4c3ab5874a4554ba5fe01fdc38f5c7"
related: []
---

## What happens

PortMayor mints one Portland Maine Token to whoever submits a ticket signed by an event key the owner registered. If an event key's account moves to real code, its tickets stop working; an EIP-7702 delegation keeps working. The owner can register a new key or mint tokens directly.

## Evidence

- [attend](https://etherscan.io/address/0x487e7bbb8b9cda5eecbbd17815adb961b5b4a9fc#code) recovers the ticket signer with ecrecover, requires an unused ticket bit of that key, then mints 1 token to the caller.
- [createEvent](https://etherscan.io/address/0x487e7bbb8b9cda5eecbbd17815adb961b5b4a9fc#code) lets the owner register any new event key, and issue lets the owner mint without a ticket.

## Reviewer notes

### Mechanism

attend(ticket, r, s, v) recovers an address from the personal-sign hash of the ticket number as three digits (line 291), requires bit `ticket` of tickets[that address] to be set (lines 273-275, 292), clears the bit and calls coin.issue(msg.sender, 1) (lines 293-294). PortMayor is the token's mayor at the block (token slot 1), so issue succeeds. tickets[] is written only by createEvent (lines 277-280, onlyOwner), which sets all 256 bits for any address: the owner adds a new key at will but cannot remove one. The owner is an account without code with nonce 37 at the block. issue (lines 298-300, onlyOwner) mints to any address without a ticket. Under EIP-8151 an event key whose account has real code recovers nothing, so its unused tickets fail; the attendee who sends attend cannot make the key vouch, but the owner can register a new key by a direct call and re-issue tickets, or mint directly. That covers it under the amended text: the key is replaceable by a function on a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed-signer, as the row claimed: tickets[] is not fixed; createEvent lets the owner add a new event key at any time by a direct call (lines 277-280), and the owner is a live account without code.
- Ruled out: an ERC-1271 or code-size path for an event key with code: the runtime code has no isValidSignature selector and attend has no second path (lines 290-296).
- Ruled out: a closed path: PortMayor is the token's mayor at the block and the owner is live, so attend can mint while any registered key has unused tickets. Which event keys exist shows only in EventCreated logs, not read here.
- Ruled out: unfixed third-party: attendees cannot make the key vouch, but the key is not fixed, upgrade-only or replaced by its own signatures; the owner replaces it with createEvent and can mint directly with issue.
- Ruled out: unknown use: the contract has been dormant since February 2018: PORT supply went from 44 to 45 at block 5,130,024, the last Attend, and is 45 at the block; the event key used there has never sent a transaction; the live owner could restart it with createEvent.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
