---
id: invest-5fba6dc8-signer-upgrade-only
format: 2
title: Followers' margin locks if the result signer's account takes real code
status: confirmed
severity: HIGH
justification: "If the signer's account takes real code, followers' margin stays locked unless the live admin upgrades the contract."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5fba6dc859a305f890ec3911b9be2d7777c635ef'
  name: Invest
  code: verified
  code_url: https://etherscan.io/address/0xc00a0595f257032ad70d16502138a7bdf52939c9#code
  proxy_of: '0xc00a0595f257032ad70d16502138a7bdf52939c9'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1bf39a90dfb78b5dd4497fdb55a10b57be225349'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Clear open follow trades before the signer's account takes real code, or upgrade the contract to replace
  that key.
evidence_level: source
checks:
- id: impl
  storage: '0x5fba6dc859a305f890ec3911b9be2d7777c635ef'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0xc00a0595f257032ad70d16502138a7bdf52939c9'
  says: the proxy runs the Invest code
  for:
  - evidence-1
- id: gate
  source: '0xc00a0595f257032ad70d16502138a7bdf52939c9'
  file: Invest.sol
  lines:
  - 570
  - 582
  has: require(msg.sender == bincentive);
  says: clearTrade accepts one sender, the Bincentive account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc00a0595f257032ad70d16502138a7bdf52939c9'
  file: Invest.sol
  lines:
  - 596
  - 600
  has: address from = ECRecovery.recover(hashedTx, _signature);
  says: the signer of the result is recovered with ECDSA and handed to the trade profile
  for:
  - evidence-1
  - what
- id: match
  source: '0xccab3a3a3fb51b93d513659ca4328da96ee42e71'
  file: TradeProfile.sol
  has: require(_oracle == oracle[_follower]);
  says: the recovered signer must be the one recorded for this follower
  line: 1236
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setonce
  source: '0xccab3a3a3fb51b93d513659ca4328da96ee42e71'
  file: TradeProfile.sol
  has: if(oracle[_follower] == address(0)) {
  says: the signer is recorded when the trade opens and kept while it is open
  lines:
  - 1192
  - 1195
  for:
  - what
- id: debit
  source: '0xc00a0595f257032ad70d16502138a7bdf52939c9'
  file: Invest.sol
  lines:
  - 516
  - 517
  has: marginBalances[from] = marginBalances[from].sub(_marginAmount);
  says: opening a trade moves the amount out of the follower's free margin
  for:
  - what
  - whose
- id: upgrade
  source: '0x5fba6dc859a305f890ec3911b9be2d7777c635ef'
  file: InvestProxy.sol
  lines:
  - 200
  - 202
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy admin can replace the code
  for:
  - action
  - justification
  - what
- id: tpupgrade
  source: '0xc00a0595f257032ad70d16502138a7bdf52939c9'
  file: Invest.sol
  lines:
  - 331
  - 337
  has: tradeProfileImplementation = _newImplementation;
  says: the Bincentive account can replace the code of the trade profiles
  for:
  - justification
- id: idle1
  nonce: '0xbf7ddeb00de22d24795c48367e89af1d2b5a70ff'
  is: 174
  at: 10405205
  says: the Bincentive account had sent 174 transactions by block 10,405,205, in July 2020
  for:
  - what
- id: idle2
  nonce: '0xbf7ddeb00de22d24795c48367e89af1d2b5a70ff'
  is: 174
  says: it has sent none since
  for:
  - what
- id: admin
  storage: '0x5fba6dc859a305f890ec3911b9be2d7777c635ef'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x1bf39a90dfb78b5dd4497fdb55a10b57be225349'
  says: the proxy admin at the block
  for:
  - action
  - justification
- id: admincode
  code: '0x1bf39a90dfb78b5dd4497fdb55a10b57be225349'
  is: empty
  says: the admin is an account without code
  for:
  - justification
- id: bincentive
  call: '0x5fba6dc859a305f890ec3911b9be2d7777c635ef'
  fn: bincentive()(address)
  is: '0xbf7ddeb00de22d24795c48367e89af1d2b5a70ff'
  says: the Bincentive account at the block
  for:
  - evidence-1
  - what
- id: tpimpl
  call: '0x5fba6dc859a305f890ec3911b9be2d7777c635ef'
  fn: tradeProfileImplementation()(address)
  is: '0xccab3a3a3fb51b93d513659ca4328da96ee42e71'
  says: the trade profiles run this code
  for:
  - evidence-2
- id: held
  call: '0x9669890e48f330acd88b78d63e1a6b3482652cd9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fba6dc859a305f890ec3911b9be2d7777c635ef'
  is: 2968000000000000000000
  says: the contract holds 2,968 BCNT
  for:
  - what
  - whose
- id: symbol
  call: '0x9669890e48f330acd88b78d63e1a6b3482652cd9'
  fn: symbol()(string)
  is: BCNT
  says: the token's symbol is BCNT
  for:
  - what
- id: name
  call: '0x9669890e48f330acd88b78d63e1a6b3482652cd9'
  fn: name()(string)
  is: Bincentive Token
  says: the token is the Bincentive Token
  for:
  - what
- id: invested
  call: '0x301d46cb4ef35ba960002b1d1a631338e09deafb'
  fn: investBalanceOf(address)(uint256)
  args:
  - '0xa80edf410ac4d4bc2c5cfe0ec1693844faebc61c'
  is: 260000000000000000000
  says: a follower still has 260 BCNT in an open trade
  for:
  - evidence-3
  - what
  - whose
- id: oracle
  call: '0x301d46cb4ef35ba960002b1d1a631338e09deafb'
  fn: oracleOf(address)(address)
  args:
  - '0xa80edf410ac4d4bc2c5cfe0ec1693844faebc61c'
  is: '0x22d491bde2303f2f43325b2108d26f1eaba1e32b'
  says: the signer recorded for that follower's trade
  for:
  - evidence-3
  - what
- id: followtx
  tx: '0x703bcb9a5d036ebda085cd996a0fd33cb320bb8ad9d134ffb460ba666cd8e182'
  to: '0x5fba6dc859a305f890ec3911b9be2d7777c635ef'
  ok: true
  says: the transaction that opened that trade
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5fba6dc8, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern/unfixed: add `unfixed: third-party` and name the upgrade path: the follower loses, only
    Bincentive can send, only the signer''s account can vouch, and nothing shows that Bincentive runs the signer,
    a different account named in the follow order; justification: ''the sender can have it vouch'' is not backed;
    say that the follower can neither send the call nor make the signer vouch; evidence-1: the link opens InvestProxy,
    which has no clearTrade; link the implementation 0xc00a0595f257032ad70d1 (the card was edited after this answer)'
- who: reader-199, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved to signer-upgrade-only (same pattern): Bincentive''s Invest proxy: an open copy trade closes
    only when Bincentive''s account submits a result signed by the signer recorded for that follower, and only an
    upgrade replaces it. PQ-17 INFORMATIONAL, funds-locked, unfixed third-party: followers can neither send the
    call nor make the signer vouch, and nothing shows that Bincentive runs the signer''s account. Dormant: Bincentive''s
    account has sent nothing since July 2020. The refuter disagreed with covered; corrected.'
- who: "reader-199"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. moved to signer-upgrade-only (same pattern): Bincentive's Invest proxy: an open copy trade closes only when Bincentive's account submits a result signe"
  claims: "420f0b0db294783a7ced99134f16eaf36b20e1fa882c315bb2cc87952ae32db9"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: followers lose; only the live admin's upgrade prevents it. The checks were re-read at the card's block."
  claims: "9eda330b054648f6d81bccb0838ef4e984d2bcf074a4cbec15b01f82136ea7c0"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: followers' open-trade margin locks; the live admin can upgrade to replace the recorded signer; checks re-ran at the block."
  claims: "9eda330b054648f6d81bccb0838ef4e984d2bcf074a4cbec15b01f82136ea7c0"
related: []
---

## What happens

This contract holds followers' BCNT margin in copy trades. Only Bincentive can close one, with an ECDSA signature of the signer recorded at its opening. If that signer takes real code, the margin locks until an upgrade: followers cannot make it vouch. Bincentive's account has been idle since 2020.

## Evidence

- [clearTrade](https://etherscan.io/address/0xc00a0595f257032ad70d16502138a7bdf52939c9#code) accepts calls from the Bincentive account alone and recovers the signer of the result.
- [clear](https://etherscan.io/address/0xccab3a3a3fb51b93d513659ca4328da96ee42e71#code) in the trade profile refuses any signer other than the one recorded for the follower.
- [This follower](https://etherscan.io/tx/0x703bcb9a5d036ebda085cd996a0fd33cb320bb8ad9d134ffb460ba666cd8e182) put 260 BCNT into a trade in January 2019 and it is still open.

## Reviewer notes

### Mechanism

followTrader (489-523) takes a follower's signed order, moves the amount from its free margin and calls follow on the trader's profile, which records the oracle the follower named, once per open trade (TradeProfile 1185-1198). clearTrade (570-606) requires msg.sender == bincentive (582), recovers the signer of the result and passes it to profile.clear, which requires it to equal oracle[follower] (1236) and then returns the margin to the follower's and trader's free balances. That is the way out of an open trade; withdrawMargin (188-201) pays free margin only, by direct call. The recorded oracle cannot be changed while the trade is open. Every follow order read names 0x22d4...e32b, an account with an EIP-7702 delegation at the block, which still recovers.

Only an upgrade replaces the signer of an open trade: the proxy admin's upgradeTo, or upgradeTradeProfileImplementation (331-337) by the Bincentive account, for the profiles. The follower loses, cannot send clearTrade and cannot make the signer vouch; nothing shows that Bincentive runs the signer's account, so the case of an operator that vouches in its own transaction is not established: third-party.

State: dormant. The Bincentive account's nonce is 174 both at block 10,405,205 (July 2020) and at the block; its key and the admin's are presumed live, so clearTrade can still be called. No clearTrade call to this address was found (a lead from XATU).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address alone is compared.
- Ruled out: withdrawal of free margin: withdrawMargin is a direct call and needs no signature; only margin in open trades depends on the signer.
- Ruled out: a signature relied on earlier and checked later: the result is signed at the end and checked in the call that uses it.
- Ruled out: the followers' and traders' own signatures (followTrader, depositWithToken, withdrawMarginPreSigned, registerTradeProfile, closeTradeProfile): they open or close positions by the user's own key and are a separate matter from the result signer.
- Ruled out: a fixed gas amount: ecrecover is Solidity's built-in, which forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): followers lose; only the live admin's upgrade prevents it.
