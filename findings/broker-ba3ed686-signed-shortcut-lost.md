---
id: broker-ba3ed686-signed-shortcut-lost
format: 2
title: "Broker withdrawals may fail for users who move to wallet code"
status: confirmed
severity: INFORMATIONAL
justification: "The slow route skips signing but not the 2,300-gas payment that a user’s new wallet may reject."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  name: Broker
  label: Switcheo Exchange
  code: verified
  code_url: https://etherscan.io/address/0xba3ed686cc32ffa8664628b1e96d8022e40543de#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3eda2e44d5c2c000267b7cff27018881fa283ae7'
value:
  usd: 10072
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-signature
action: "Tell users to announce and complete an ETH withdrawal before migrating unless their new wallet accepts ETH with 2,300 gas."
evidence_level: source
checks:
- id: ecdsa
  source: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  file: Broker.sol
  line: 1194
  has: return ecrecover(prefixedHash, _v, _r, _s);
  says: signatures are recovered with ecrecover
  for:
  - what
- id: wsig
  source: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  file: Broker.sol
  line: 525
  has: _recoverAddress(msgHash, _v, _r, _s) == _withdrawer,
  says: withdraw needs the withdrawer's own signature
  for:
  - evidence-1
  - justification
  - what
- id: offer
  source: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  file: Broker.sol
  line: 679
  has: _recoverAddress(offerHash, _v, _r, _s) == _maker,
  says: an offer needs the maker's signature
  for:
  - what
- id: announce
  source: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  file: Broker.sol
  lines:
  - 544
  - 561
  has: AnnouncedWithdrawal storage announcement = announcedWithdrawals[msg.sender][_token];
  says: a user announces a withdrawal by its own call
  for: [justification, what, action, notes]
- id: slow
  source: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  file: Broker.sol
  lines:
  - 574
  - 596
  has: _withdraw(_withdrawer, _token, _amount, etherAddr, 0);
  says: slowWithdraw pays an announced amount without a signature
  for: [action, evidence-1, justification, what, notes]
- id: ethxfer
  source: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  file: Broker.sol
  line: 1075
  has: _withdrawer.transfer(_amount);
  says: ETH leaves only by a 2,300-gas transfer to the withdrawer
  for: [action, evidence-2, justification, what, notes]
- id: delay
  call: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  fn: withdrawAnnounceDelay()(uint256)
  is: 1
  says: the announce delay is 1 second
  for: [what, justification, action, notes]
- id: state
  call: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  fn: state()(uint8)
  is: 1
  says: the broker is Inactive at the block
  for: [what, justification, action, notes]
- id: opbal
  call: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  fn: balances(address,address)(uint256)
  args:
  - '0x3eda2e44d5c2c000267b7cff27018881fa283ae7'
  - '0x0000000000000000000000000000000000000000'
  is: 2711965638455844384
  says: the operator's own ETH balance is about 2.71 ETH
  for:
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  is: 5553170497988678327
  says: the broker holds about 5.55 ETH
  for:
  - whose
- id: enum
  source: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  file: Broker.sol
  line: 179
  has: enum State { Active, Inactive }
  says: 1 is Inactive
  for: [what, justification, action, notes]
- id: make-active
  source: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  file: Broker.sol
  lines:
  - 639
  - 656
  has: onlyActiveState
  says: makeOffer needs Active
  for:
  - what
- id: fill-active
  source: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  file: Broker.sol
  lines:
  - 728
  - 745
  has: onlyActiveState
  says: fillOffer needs Active
  for:
  - what
- id: fills-active
  source: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  file: Broker.sol
  lines:
  - 784
  - 800
  has: onlyActiveState
  says: fillOffers needs Active
  for:
  - what
- id: setstate
  source: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  file: Broker.sol
  line: 323
  has: function setState(State _state) external onlyOwner { state = _state; }
  says: the owner can set Active again
  for:
  - what
- id: owner
  call: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  fn: owner()(address)
  is: '0x3eda2e44d5c2c000267b7cff27018881fa283ae7'
  says: the owner
  for:
  - what
- id: owner-eoa
  code: '0x3eda2e44d5c2c000267b7cff27018881fa283ae7'
  is: empty
  says: the owner is an ordinary account
  for:
  - what
- id: owner-nonce
  nonce: '0x3eda2e44d5c2c000267b7cff27018881fa283ae7'
  min: 51
  says: 'the owner has sent transactions: live'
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
- who: r-ba3ed686-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Broker: signed withdrawals and trades need the user''s ECDSA signature; a user with real code
    still withdraws directly (announceWithdraw, then slowWithdraw), but every ETH payout is a 2,300-gas transfer
    to that user: funds-locked. Inactive at the block (offers and fills off); the live owner can reactivate it.
    Re-rated MEDIUM to INFORMATIONAL, PQ-19. The first refuter''s objection (state the dormancy) was applied by
    the author; a second round agreed.'
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Broker.sol:544\u2013596 and 1075 link the unsigned slow route to transfer; state is Inactive and the delay is one second."
  claims: "ab40233f98899beaf22f273551b7200e52a3d03d2e814d1479670594e8488da1"
related: []
---

## What happens

Broker is inactive. A user can announce a withdrawal and wait one second for slowWithdraw without signing. A wallet’s vouch can help with a signed withdrawal, but both routes pay ETH with 2,300 gas. A wallet that needs more cannot collect.

## Evidence

- [withdraw](https://etherscan.io/address/0xba3ed686cc32ffa8664628b1e96d8022e40543de#code) requires the recovered signer to be the withdrawer; slowWithdraw needs no signature.
- [_withdraw](https://etherscan.io/address/0xba3ed686cc32ffa8664628b1e96d8022e40543de#code) pays ETH with transfer to the withdrawer.

## Reviewer notes

### Mechanism

withdraw checks the recovered withdrawer (525). announceWithdraw and slowWithdraw provide the unsigned route (544–596). withdrawAnnounceDelay is one second. The shared _withdraw uses transfer for ETH (1075). State 1 is Inactive; offer entry is gated on Active and the owner can change state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
