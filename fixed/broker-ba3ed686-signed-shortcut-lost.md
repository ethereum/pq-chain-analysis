---
id: broker-ba3ed686-signed-shortcut-lost
format: 2
title: Switcheo Broker users with real code lose signed withdrawals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves its own account to real code; its ETH then leaves by a 2,300-gas transfer.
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
action: Tell users to withdraw before moving their accounts to real code, or to keep code that accepts a 2,300-gas
  transfer.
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
  for:
  - justification
  - what
- id: slow
  source: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  file: Broker.sol
  lines:
  - 574
  - 596
  has: _withdraw(_withdrawer, _token, _amount, etherAddr, 0);
  says: slowWithdraw pays an announced amount without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ethxfer
  source: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  file: Broker.sol
  line: 1075
  has: _withdrawer.transfer(_amount);
  says: ETH leaves only by a 2,300-gas transfer to the withdrawer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delay
  call: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  fn: withdrawAnnounceDelay()(uint256)
  is: 1
  says: the announce delay is 1 second
  for:
  - what
- id: state
  call: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  fn: state()(uint8)
  is: 1
  says: the broker is Inactive at the block
  for:
  - what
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
  for:
  - what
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
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the user sends announceWithdraw and slowWithdraw itself after the delay (no signature), so its code runs first and warms it for the 2,300-gas transfer; the coordinator's signed withdrawal is vouched by the user's wallet when the coordinator calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the user sends announceWithdraw and slowWithdraw itself after the delay (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "0dadef13fdc776f127194d1c66b1d490f4923a3e89cebf9c10dc04c2ef978a4c"
related: []
---

## What happens

Switcheo's Broker pays withdrawals users sign with ECDSA; offers and fills are off while it is Inactive, until its live owner reactivates. A user whose account takes real code can't sign; it still exits by announceWithdraw and slowWithdraw, but ETH comes by a 2,300-gas transfer its code must accept.

## Evidence

- [withdraw](https://etherscan.io/address/0xba3ed686cc32ffa8664628b1e96d8022e40543de#code) requires the recovered signer to be the withdrawer; slowWithdraw needs no signature.
- [_withdraw](https://etherscan.io/address/0xba3ed686cc32ffa8664628b1e96d8022e40543de#code) pays ETH with transfer to the withdrawer.

## Reviewer notes

### Mechanism

_recoverAddress (line 1187-1195) runs ecrecover on the prefixed hash. withdraw (line 500) requires it to equal _withdrawer; makeOffer (679), fillOffer (756), fillOffers (821) and cancel (869) require the maker or filler. A user can also call announceWithdraw (544) itself and, after withdrawAnnounceDelay (1 second at the block), anyone calls slowWithdraw (574), which pays through _withdraw. _withdraw pays ETH with _withdrawer.transfer (1075) and tokens with a call to transfer. The contract is Inactive at the block (state() = 1): trading is off, and the coordinator may also emergencyWithdraw to the user, through the same transfer. The owner, an ordinary account, can set it Active again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: _recoverAddress has none (lines 1187-1195).
- Ruled out: a lock of tokens: token payouts forward all gas, only ETH is held back by the 2,300-gas transfer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
