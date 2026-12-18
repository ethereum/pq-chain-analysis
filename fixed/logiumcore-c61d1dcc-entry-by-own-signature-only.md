---
id: logiumcore-c61d1dcc-entry-by-own-signature-only
format: 2
title: Logium ticket issuers lose the ability to offer bets after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Issuers offer tickets only by ECDSA signature; an issuer whose account takes real code can no longer
  offer one.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe'
  name: LogiumCore
  code: verified
  code_url: https://etherscan.io/address/0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe#code
  copies: 1
  admin: '0xb544b28cd19fb789a6f0fa68d52034d5458c8322'
value:
  usd: 889
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell issuers to offer tickets from an account without real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: take
  source: '0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe'
  file: contracts/LogiumCore.sol
  line: 247
  has: address issuer = recoverTicketMaker(payload, detailsHash, signature);
  says: takeTicket takes the issuer from the ticket signature
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe'
  file: contracts/LogiumCore.sol
  lines:
  - 370
  - 382
  has: ).recover(signature);
  says: the ticket signature is recovered with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: issuer-coll
  source: '0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe'
  file: contracts/LogiumCore.sol
  line: 293
  has: users[issuer].freeUSDCCollateral -= uint128(issuerPrice);
  says: the recovered issuer's collateral pays the issuer side
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe'
  file: contracts/LogiumCore.sol
  lines:
  - 114
  - 116
  has: _withdrawFromTo(msg.sender, msg.sender, amount);
  says: withdraw pays the caller its own free collateral without a signature
  for:
  - what
- id: deposit
  source: '0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe'
  file: contracts/LogiumCore.sol
  lines:
  - 192
  - 199
  has: User storage user = users[msg.sender];
  says: deposited USDC is credited to the depositor
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe'
  is: '889155472'
  says: the contract holds about 889 USDC
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c61d1dcc-entr, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: takeTicket (lines 241-309) calls recoverTicketMaker (lines 361-383), which recovers the EIP-712
    ticket hash with OpenZeppelin ECDSA.recover; that address is the issuer whose invalidation and freeUSDCCollateral
    are used. There is no function by which an issuer posts a ticket by a direct call. Withdraw and withdrawAll
    pay the caller its own collateral with no signature, and invalidate lets an issuer cancel tickets directly,
    so nothing held is locked. INFORMATIONAL PQ-21 (was LOW), as the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: takeTicket learns the issuer only from an ECDSA recovery (no ERC-1271 path and no direct way to issue a ticket), while withdraw, withdrawAll and invalidate stay open by a direct call, so the issuer loses only the ability to offer tickets if it migrates: PQ-21, migration notice, INFORMATIONAL. Every check backs its claim and the header facts match."
  claims: "25dcd7fa1d0cf4a3985dde2c536027e0430514d0503f0cce1627a3a4d34647f7"
related: []
---

## What happens

Logium opens a bet when a trader calls takeTicket with a ticket the issuer signed with ECDSA; the recovered address is the issuer whose collateral is used. An issuer whose account takes real code can no longer offer tickets. Its collateral stays withdrawable by a direct call.

## Evidence

- [takeTicket](https://etherscan.io/address/0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe#code) takes the issuer from an ECDSA recovery of the signed ticket and spends that issuer's collateral.

## Reviewer notes

### Mechanism

takeTicket (lines 241-309) calls recoverTicketMaker (lines 361-383), which recovers the EIP-712 ticket hash with OpenZeppelin ECDSA.recover; that address is the issuer whose invalidation and freeUSDCCollateral are used. There is no function by which an issuer posts a ticket by a direct call. Withdraw and withdrawAll pay the caller its own collateral with no signature, and invalidate lets an issuer cancel tickets directly, so nothing held is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: recoverTicketMaker uses ECDSA.recover only (line 382).
- Ruled out: a direct way to offer a ticket: no function registers a ticket from msg.sender.
- Ruled out: withdrawFrom and invalidateOther are signed shortcuts beside direct withdraw and invalidate (a separate signed-shortcut row).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
