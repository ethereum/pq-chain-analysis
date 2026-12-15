---
id: fakturaticketflow2-fa41c113-rotate-signer-before-migrating
format: 2
title: Faktura coupons stop if the creator signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A coupon needs the stored creator key's ECDSA signature, and only an implementation upgrade can replace
  that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa41c1138f34e7f88c692ef3b345b03550bb2659'
  name: FakturaTicketFlow2
  code: verified
  code_url: https://etherscan.io/address/0xe28ce8da8cec0f214b884099a05ad9de2971af80#code
  proxy_of: '0xe28ce8da8cec0f214b884099a05ad9de2971af80'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa459dc9893478646f03a12b949d27c51c3c21c8a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Upgrade the implementation to replace the creator key before moving that key's account to real code.
evidence_level: source
checks:
- id: coupon-recover
  source: '0xe28ce8da8cec0f214b884099a05ad9de2971af80'
  file: contracts/ticketflow/FakturaTicketFLow2.sol
  line: 168
  has: address signer = ecrecover(digest, v, r, s);
  says: the coupon signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: coupon-signer
  source: '0xe28ce8da8cec0f214b884099a05ad9de2971af80'
  file: contracts/ticketflow/FakturaTicketFLow2.sol
  line: 170
  has: return signer == creatorFakturaAddress;
  says: the recovery must equal the stored creator address
  for:
  - evidence-1
  - justification
  - what
- id: phase-closed
  call: '0xfa41c1138f34e7f88c692ef3b345b03550bb2659'
  fn: safeMint(address,uint8,uint256,bytes32,bytes32,uint8)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: SalesPhase finished.
  says: no sales phase is open at the block
  for:
  - what
- id: init-sets
  source: '0xe28ce8da8cec0f214b884099a05ad9de2971af80'
  file: contracts/ticketflow/FakturaTicketFLow2.sol
  lines:
  - 74
  - 97
  has: creatorFakturaAddress = _creatorFakturaAddress;
  says: the initializer writes the creator key
  for:
  - evidence-2
  - justification
  - what
- id: no-setter
  source: '0xe28ce8da8cec0f214b884099a05ad9de2971af80'
  file: contracts/ticketflow/FakturaTicketFLow2.sol
  lines:
  - 93
  - 98
  has: _creatorFakturaAddress
  says: the only assignment of the key is in the initializer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: whitelist-guard
  source: '0xe28ce8da8cec0f214b884099a05ad9de2971af80'
  file: contracts/ticketflow/FakturaTicketFLow2.sol
  lines:
  - 153
  - 156
  has: if(salesPhase[sales].hasWhitelist) {
  says: a coupon is checked only when the phase's whitelist is on
  for:
  - evidence-2
  - justification
  - what
- id: phase-setter
  source: '0xe28ce8da8cec0f214b884099a05ad9de2971af80'
  file: contracts/ticketflow/FakturaTicketFLow2.sol
  lines:
  - 233
  - 235
  has: function setSalesPhase(Sales memory _salesPhase, uint8 position) public onlyRole(ADMIN_ROLE) {
  says: an admin can rewrite a sales phase
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fa41c113-4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL (issue signer-upgrade-only): coupons recover to creatorFakturaAddress, written
    only by initialize and replaceable only by a proxy upgrade; no sales phase is open and a reopened whitelisted
    phase still needs that key, so the card says an upgrade is the only fix. The refuter read slot 307, the dispatcher
    selectors and the role holders at the block and agreed.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is re-read from the verified source and the node at the block: the coupon recovery and its comparison, the initializer as the only writer of the key, the closed phase, the whitelist guard and the admin phase setter all match their checks; the value and activity facts come from the scaffold."
  claims: "510bfd4a71a75fd0e056e126fdf0d2ec119236475485f8a5b0057a185cd7d3b7"
related: []
---

## What happens

FakturaTicketFlow2 accepts a coupon only when its signature recovers to the creator address that initialize() writes once, with no function replacing it. No sales phase is open at the block, and a reopened phase with its whitelist on still needs that key, so only an upgrade replaces it.

## Evidence

- [FakturaTicketFLow2.sol](https://etherscan.io/address/0xe28ce8da8cec0f214b884099a05ad9de2971af80#code) recovers the coupon signature with ecrecover and requires it to equal creatorFakturaAddress.
- [FakturaTicketFLow2.sol](https://etherscan.io/address/0xe28ce8da8cec0f214b884099a05ad9de2971af80#code): safeMint checks the coupon only when the phase's hasWhitelist is set, and initialize() is the only writer of the key.

## Reviewer notes

### Mechanism

_isVerifiedCoupon (lines 163-171) recovers the signer with ecrecover at line 168 and returns signer == creatorFakturaAddress at line 170. creatorFakturaAddress is a private storage address (line 52) written only by the initializer at line 97, with no setter. safeMint (line 146) requires the phase's end date to be in the future or zero at line 149, and checks the coupon only when the phase's hasWhitelist is set at line 153; phase 0, the only phase, ended in 2022, and setSalesPhase (lines 233-235) lets an ADMIN_ROLE holder rewrite a phase.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the key: the only assignment in the source is the initializer's.
- Ruled out: a signature check on the signer's code: no ERC-1271 path exists in the source.
- Ruled out: a live path at the block: every sales phase is closed, so the card states the dormancy.
- Ruled out: a fault usable today: a coupon only authorizes a mint the caller pays for.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
