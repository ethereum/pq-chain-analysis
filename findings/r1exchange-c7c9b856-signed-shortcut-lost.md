---
id: r1exchange-c7c9b856-signed-shortcut-lost
format: 2
title: "R1Exchange users may lose access to ETH after migration"
status: confirmed
severity: INFORMATIONAL
justification: "Only a change of wallet puts ETH at risk. Both payout routes use the same 2,300-gas limit."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  name: R1Exchange
  code: verified
  code_url: https://etherscan.io/address/0xc7c9b856d33651cc2bcd9e0099efa85f59f78302#code
  copies: 2
  family: 00b13f213357dba25d1c2854acd09013
  upgradeable: 'no'
  admin: '0xfe2d982f5b8f7281dd665f153a1b9f5bd64645e7'
value:
  usd: 273055
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
unfixed: no-signature
action: "Tell users to apply for withdrawal and collect ETH before migrating unless the new wallet can receive ETH with 2,300 gas."
evidence_level: source
checks:
- id: maker
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 465
  has: v[0], r[0], s[0]) == makerOrder.user);
  says: the maker's order signature must recover to the maker
  for:
  - evidence-1
  - justification
  - what
- id: taker
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 466
  has: v[1], r[1], s[1]) == takerOrder.user);
  says: the taker's order signature must recover to the taker
  for:
  - evidence-1
  - justification
  - what
- id: adminw
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 334
  has: v, r, s) == param.user);
  says: adminWithdraw requires the user's recovered signature
  for:
  - justification
  - what
- id: apply
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 233
  has: function applyWithdraw(address token, uint256 amount, uint256 channelId) public {
  says: any user applies to withdraw by its own call
  for: [evidence-2, what, whose, justification, action, notes]
- id: withdraw
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  lines:
  - 254
  - 258
  has: safeSub(block.timestamp, latestApply[token][msg.sender][channelId]) > applyWait);
  says: withdraw pays the caller once the wait since its application has passed, with no signature
  for: [evidence-2, justification, what, whose, action, notes]
- id: send
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 267
  has: require(msg.sender.send(amount));
  says: ETH leaves withdraw by send, which forwards 2,300 gas
  for: [action, evidence-2, what, justification, notes]
- id: adminsend
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 341
  has: require(param.user.send(param.amount));
  says: adminWithdraw also pays ETH by a 2,300-gas send
  for: [action, what, justification, notes]
- id: wait
  call: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  fn: applyWait()(uint256)
  is: '86400'
  says: the withdrawal wait is one day at the block
  for: [evidence-2, what, justification, action, notes]
- id: cap
  source: '0xc7c9b856d33651cc2bcd9e0099efa85f59f78302'
  file: R1Exchange.sol
  line: 157
  has: require(lock <= 7 days);
  says: the wait is capped at seven days
  for:
  - what
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c7c9b856, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: R1Exchange: a user with real code loses signed trades but withdraws by its own calls; every ETH
    exit is a 2,300-gas send, so impact is funds-locked for code that refuses it. Re-rated MEDIUM to INFORMATIONAL,
    PQ-19. Refuter agreed with no objection.'
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: R1Exchange.sol:267 and 341 use send on the direct and admin paths; applyWait is 86,400 seconds."
  claims: "d91536f91aa431e3cd2952767ab8d825bb5a66e561db3c402c80504591f8a221"
related: []
---

## What happens

An admin submits signed trades and withdrawals. Even if a user’s wallet vouches for a signature, both the admin payout and the user’s direct withdrawal send ETH with 2,300 gas. A wallet that needs more cannot receive either payment.

## Evidence

- [trade](https://etherscan.io/address/0xc7c9b856d33651cc2bcd9e0099efa85f59f78302#code) requires the maker's and taker's recovered ECDSA signatures.
- [withdraw](https://etherscan.io/address/0xc7c9b856d33651cc2bcd9e0099efa85f59f78302#code) pays the caller without a signature after its applyWithdraw wait; ETH by a 2,300-gas send.

## Reviewer notes

### Mechanism

trade checks both orders (465–466); adminWithdraw recovers the user (334) and uses send (341). The direct path is applyWithdraw then withdraw after the wait or approval. The wait is one day, capped at seven. Neither a signature nor a vouch is part of the direct payment (267).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
