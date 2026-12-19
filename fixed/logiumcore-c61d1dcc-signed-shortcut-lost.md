---
id: logiumcore-c61d1dcc-signed-shortcut-lost
format: 2
title: Logium users whose accounts take real code lose signed withdrawals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a user who moves to real code; that user can still withdraw and cancel by a direct
  call.
category: migration-notice
pattern: PQ-19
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
activity:
  txs_90d: 0
impact: liveness
action: Tell users to withdraw and cancel tickets by direct calls once their accounts take real code.
evidence_level: source
checks:
- id: recover-w
  source: '0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe'
  file: contracts/LogiumCore.sol
  lines:
  - 146
  - 154
  has: ).recover(signature);
  says: validateAuthorization recovers the signer of a withdraw authorization with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: withdrawfrom
  source: '0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe'
  file: contracts/LogiumCore.sol
  lines:
  - 122
  - 130
  has: _withdrawFromTo(from, msg.sender, amount);
  says: withdrawFrom pays the caller from the recovered signer's collateral
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe'
  file: contracts/LogiumCore.sol
  lines:
  - 114
  - 120
  has: _withdrawFromTo(msg.sender, msg.sender, amount);
  says: withdraw and withdrawAll let a user take its own collateral by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invother
  source: '0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe'
  file: contracts/LogiumCore.sol
  lines:
  - 220
  - 230
  has: _invalidate(issuer, invalidationMsg.newInvalidation);
  says: invalidateOther cancels the tickets of the recovered signer
  for:
  - what
- id: invalidate
  source: '0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe'
  file: contracts/LogiumCore.sol
  lines:
  - 216
  - 218
  has: _invalidate(msg.sender, newInvalidation);
  says: invalidate lets a user cancel its own tickets directly
  for:
  - action
  - justification
  - what
- id: deposit
  source: '0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe'
  file: contracts/LogiumCore.sol
  lines:
  - 192
  - 199
  has: User storage user = users[msg.sender];
  says: deposits are credited to each user's own collateral
  for:
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe'
  is: '889155472'
  says: the contract holds about 889 USDC
  for:
  - what
  - whose
- id: no1271
  selector: '0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c61d1dcc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LogiumCore (verified): signed withdrawals and signed ticket invalidation take the user''s ECDSA
    signature only (no ERC-1271), and withdraw, withdrawAll and invalidate do the same acts by the user''s own call;
    holds about 889 USDC of users'' collateral. Re-rated from LOW to INFORMATIONAL PQ-19. takeTicket''s issuer-signature
    path is a separate root issue, added as its own row. The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms withdrawFrom/withdrawAllFrom and invalidateOther recover the signer with ECDSA and no ERC-1271 path, while withdraw/withdrawAll/invalidate do the same acts by direct call: a PQ-19 INFORMATIONAL migration notice with liveness impact, and every claim is backed by a passing check."
  claims: "844108178f553c3a5444fd60175cef3be658ca820d3a99115dfd7068e6cc5584"
related: []
---

## What happens

Logium holds users' USDC collateral and lets a third party withdraw it or cancel a user's tickets with that user's ECDSA signature. A user whose account moves to real code loses these signed paths; an EIP-7702 delegation keeps working, and the direct withdraw and cancel calls stay open.

## Evidence

- [withdrawFrom](https://etherscan.io/address/0xc61d1dcceeec03c94d729d8f8344ce3be75d09fe#code) takes the funds of whoever signed the authorization; withdraw and withdrawAll pay the caller directly.

## Reviewer notes

### Mechanism

withdrawFrom and withdrawAllFrom call validateAuthorization (lines 140-156), which recovers the EIP-712 signer of a WithdrawAuthorization with OpenZeppelin ECDSA and debits that address's freeUSDCCollateral. invalidateOther (lines 220-230) recovers the issuer of an InvalidationMessage and raises its invalidation counter. withdraw, withdrawAll (lines 114-120) and invalidate (lines 216-218) do the same acts for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the code has no isValidSignature call and the selector 0x1626ba7e is absent.
- Ruled out: fixed gas: OpenZeppelin ECDSA.recover calls ecrecover with all remaining gas.
- Ruled out: takeTicket recovers the ticket issuer (lines 361-383) and an issuer can place a ticket only by signing it; that loss for an issuer with real code is a separate entry-by-own-signature notice, not this card.
- Ruled out: unused implementation: nothing proxies or clones this address; it holds users' collateral itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
