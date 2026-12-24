---
id: dmex-trading-ab851380-own-signature-only-exit
format: 2
title: DMEX traders with real code cannot close positions until the market ends
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the admin's side earns the trade fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  name: DMEX_Trading
  project: dmex
  code: verified
  code_url: https://etherscan.io/address/0xab8513802ee8d1958f04d181926bc33e5030d478#code
  copies: 1
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If trading resumes, tell traders to close open positions before their accounts take real code.
evidence_level: source
checks:
- id: maker-sig
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  line: 512
  has: v[0], rs[0], rs[1]) != t.maker)
  says: a trade stops unless the maker signature recovers to the named maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker-sig
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  line: 519
  has: v[1], rs[2], rs[3]) != t.taker)
  says: a trade stops unless the taker signature recovers to the named taker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-stop
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  lines:
  - 518
  - 523
  has: return 0;
  says: a taker signature that does not match makes the trade return 0 and change nothing
  for:
  - evidence-1
  - what
- id: gate
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  lines:
  - 287
  - 290
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: an admin is the owner or an account the owner listed; anyone else is refused
  for:
  - evidence-1
  - justification
  - what
- id: trade-gate
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  lines:
  - 439
  - 446
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: only an admin can send a trade
  for:
  - evidence-1
  - justification
  - what
- id: batch-gate
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  lines:
  - 385
  - 394
  has: ) onlyAdmin
  says: only an admin can send a batch of trades
  for:
  - what
- id: close-part
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  lines:
  - 659
  - 673
  has: // close/partially close existing position
  says: a trade against an open position closes it
  for:
  - action
  - what
- id: direct-close
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  lines:
  - 1208
  - 1211
  has: closeFuturesPositionInternal(futuresContract, side, msg.sender, poolAddress, takerFee);
  says: a trader closes its own position by a direct call with no signature
  for:
  - evidence-3
  - justification
  - what
- id: needs-settled
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  line: 1219
  has: revert(); // contract not yet settled
  says: the direct close reverts until the market has settled
  for:
  - evidence-3
  - justification
  - what
- id: release
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  lines:
  - 1098
  - 1106
  has: function forceReleaseReserve (bytes32 futuresContract, bool side, address user) public
  says: anyone can release a position's margin without a signature once the market has expired
  for:
  - justification
  - what
- id: release-wait
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  line: 1102
  has: getInactivityReleasePeriod()) > block.number) revert();
  says: that release waits a set number of blocks after the expiry
  for:
  - what
- id: margin
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  lines:
  - 1337
  - 1338
  has: function updateMargin(
  says: a signed margin change has no admin check
  for:
  - notes
- id: margin-sig
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  line: 1353
  has: '!= user) revert();'
  says: a margin change needs the user's own signature
  for:
  - notes
- id: set-admin
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  lines:
  - 277
  - 279
  has: admins[admin] = isAdmin;
  says: the owner adds or removes admins
  for:
  - notes
- id: set-pool
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  lines:
  - 282
  - 284
  has: pools[user] = enabled;
  says: the owner adds or removes liquidity pools
  for:
  - notes
- id: team
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  line: 21
  has: // The DMEX Trading Contract
  says: the verified source names DMEX
  for:
  - project
  - what
- id: withdraw
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  lines:
  - 324
  - 334
  has: function withdraw(address token, uint256 amount) returns (bool success) {
  says: the base contract pays a caller its unreserved balance with no signature
  for:
  - notes
- id: base-once
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  lines:
  - 83
  - 96
  has: revert();
  says: the base contract accepts one trading contract, once
  for:
  - notes
- id: wait
  call: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  fn: getInactivityReleasePeriod()(uint256)
  is: 500
  says: the wait after expiry is 500 blocks
  for:
  - notes
- id: base
  call: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  fn: exchangeContract()(address)
  is: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  says: balances sit in the DMEX base contract
  for:
  - notes
- id: trusted
  call: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  fn: futuresContracts(address)(bool)
  args:
  - '0xab8513802ee8d1958f04d181926bc33e5030d478'
  is: true
  says: the base contract still trusts this trading contract
  for:
  - what
- id: owner
  call: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  fn: owner()(address)
  is: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: the owner at the block
  for:
  - what
- id: owner-code
  code: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: admin-now
  call: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  fn: admins(address)(bool)
  args:
  - '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  is: true
  says: the account that sent the trades is still an admin
  for:
  - what
- id: admin-code
  code: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  is: empty
  says: that admin's account has no code
  for:
  - notes
- id: close-tx
  tx: '0x0c56b77112db4af69c9ce5f9696f80e96dede528cec840bc917672e401993248'
  to: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  ok: true
  says: an admin sent the trade that closed a trader's position
  for:
  - action
  - evidence-2
- id: open-before
  call: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  fn: retrievePosition(bytes32)(uint256[5])
  args:
  - '0x8db96f8133e2bf82f5f60c6e5adfe0c516a989c88be2d4502891f7d2c70d4401'
  at: 11699350
  is:
  - 150000000
  - 3189700000000
  - 0
  - 11699328
  - 156517941
  says: before that trade the trader's position is open
  for:
  - evidence-2
- id: closed-after
  call: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  fn: retrievePosition(bytes32)(uint256[5])
  args:
  - '0x8db96f8133e2bf82f5f60c6e5adfe0c516a989c88be2d4502891f7d2c70d4401'
  at: 11699351
  is:
  - 0
  - 3189700000000
  - 0
  - 11699328
  - 0
  says: after it the position's size and margin are zero
  for:
  - evidence-2
- id: admin-sends
  call: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  data: '0xa27e7c8b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001bcacffaacee97a112a400852582e0d89dabcb0319aa8eeb8a353df711909d78f1031282ac82f155d57db0f7f157bd225e5ced43c9c9efd3d183132073e03c737fcae0afbd34949066f8a2e649c2541f0bde9683c641d04b17850b2d5113f25e5b62901d35383460508ecac1eb09a943047a0059cca3270c748abecdff9dae9e6c00000000000000000000000000000000000000000000000000000177255957d000000000000000000000000000000000000000000000000000000177255954a6000000000000000000000000000000000000000000000000000000009502f9000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000e9648900000000000000000000000000000000000000000000000000000000008f0d180000000000000000000000000000000000000000000000000000002dde4d21080000000000000000000000000000000000000000000000000000002dfcb1036c0000000000000000000000000000000000000000000000000000000009502f9000000000000000000000000000000000000000000000000000001c6bf5263400000000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000a24bde9d7618f9b745036fe0a7b57c7451ed724000000000000000000000000e0d4daab5230f24d0c8773a2164adbb1445167fb0000000000000000000000000000000000000000000000000000000000000001b6a2d3fbc9bcadbb529a3faa650bf5f2469969463b8a48f58a8c2cc2bceb3f1f'
  from: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  at: 11699350
  is: '0x0000000000000000000000000000000000000000000000000000000008f0d180'
  says: the same trade fills when the admin sends it
  for:
  - evidence-2
- id: trader-sends
  call: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  data: '0xa27e7c8b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001bcacffaacee97a112a400852582e0d89dabcb0319aa8eeb8a353df711909d78f1031282ac82f155d57db0f7f157bd225e5ced43c9c9efd3d183132073e03c737fcae0afbd34949066f8a2e649c2541f0bde9683c641d04b17850b2d5113f25e5b62901d35383460508ecac1eb09a943047a0059cca3270c748abecdff9dae9e6c00000000000000000000000000000000000000000000000000000177255957d000000000000000000000000000000000000000000000000000000177255954a6000000000000000000000000000000000000000000000000000000009502f9000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000e9648900000000000000000000000000000000000000000000000000000000008f0d180000000000000000000000000000000000000000000000000000002dde4d21080000000000000000000000000000000000000000000000000000002dfcb1036c0000000000000000000000000000000000000000000000000000000009502f9000000000000000000000000000000000000000000000000000001c6bf5263400000000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000a24bde9d7618f9b745036fe0a7b57c7451ed724000000000000000000000000e0d4daab5230f24d0c8773a2164adbb1445167fb0000000000000000000000000000000000000000000000000000000000000001b6a2d3fbc9bcadbb529a3faa650bf5f2469969463b8a48f58a8c2cc2bceb3f1f'
  from: '0xe0d4daab5230f24d0c8773a2164adbb1445167fb'
  at: 11699350
  reverts: true
  says: the same trade reverts when the trader sends it
  for:
  - evidence-2
  - justification
  - what
- id: bad-sig
  call: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  data: '0xa27e7c8b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001bcacffaacee97a112a400852582e0d89dabcb0319aa8eeb8a353df711909d78f1031282ac82f155d57db0f7f157bd225e5ced43c9c9efd3d183132073e03c737fcae0afbd34949066f8a2e649c2541f0bde9683c641d04b17850b2d5113f25e5c62901d35383460508ecac1eb09a943047a0059cca3270c748abecdff9dae9e6c00000000000000000000000000000000000000000000000000000177255957d000000000000000000000000000000000000000000000000000000177255954a6000000000000000000000000000000000000000000000000000000009502f9000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000e9648900000000000000000000000000000000000000000000000000000000008f0d180000000000000000000000000000000000000000000000000000002dde4d21080000000000000000000000000000000000000000000000000000002dfcb1036c0000000000000000000000000000000000000000000000000000000009502f9000000000000000000000000000000000000000000000000000001c6bf5263400000000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000a24bde9d7618f9b745036fe0a7b57c7451ed724000000000000000000000000e0d4daab5230f24d0c8773a2164adbb1445167fb0000000000000000000000000000000000000000000000000000000000000001b6a2d3fbc9bcadbb529a3faa650bf5f2469969463b8a48f58a8c2cc2bceb3f1f'
  from: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  at: 11699350
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same trade fills nothing when the trader's signature does not match
  for:
  - evidence-1
  - what
- id: direct-early
  call: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  fn: closeFuturesPosition(bytes32,bool,address)
  args:
  - '0xb6a2d3fbc9bcadbb529a3faa650bf5f2469969463b8a48f58a8c2cc2bceb3f1f'
  - false
  - '0x0a24bde9d7618f9b745036fe0a7b57c7451ed724'
  from: '0xe0d4daab5230f24d0c8773a2164adbb1445167fb'
  at: 11699350
  reverts: true
  says: the trader's direct close reverts at that moment, before the market settles
  for:
  - action
  - evidence-3
  - what
- id: market-expired
  call: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  fn: getContractExpiration(bytes32)(uint256)
  args:
  - '0xb6a2d3fbc9bcadbb529a3faa650bf5f2469969463b8a48f58a8c2cc2bceb3f1f'
  is: 13951897
  says: that market expired at block 13,951,897, long before the block
  for:
  - action
  - what
- id: trade-dead-now
  call: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  data: '0xa27e7c8b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001bcacffaacee97a112a400852582e0d89dabcb0319aa8eeb8a353df711909d78f1031282ac82f155d57db0f7f157bd225e5ced43c9c9efd3d183132073e03c737fcae0afbd34949066f8a2e649c2541f0bde9683c641d04b17850b2d5113f25e5b62901d35383460508ecac1eb09a943047a0059cca3270c748abecdff9dae9e6c00000000000000000000000000000000000000000000000000000177255957d000000000000000000000000000000000000000000000000000000177255954a6000000000000000000000000000000000000000000000000000000009502f9000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000e9648900000000000000000000000000000000000000000000000000000000008f0d180000000000000000000000000000000000000000000000000000002dde4d21080000000000000000000000000000000000000000000000000000002dfcb1036c0000000000000000000000000000000000000000000000000000000009502f9000000000000000000000000000000000000000000000000000001c6bf5263400000000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000a24bde9d7618f9b745036fe0a7b57c7451ed724000000000000000000000000e0d4daab5230f24d0c8773a2164adbb1445167fb0000000000000000000000000000000000000000000000000000000000000001b6a2d3fbc9bcadbb529a3faa650bf5f2469969463b8a48f58a8c2cc2bceb3f1f'
  from: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the cited trade, sent by the same admin at the block, fills nothing
  for:
  - what
- id: admin-nonce-then
  nonce: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  at: 13800000
  is: 17337
  says: the admin had sent 17,337 transactions by block 13,800,000
  for:
  - what
- id: admin-nonce-now
  nonce: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  is: 17342
  says: the admin has sent five more in the 12.6 million blocks since
  for:
  - what
- id: market-unsettled
  call: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  fn: getContractClosed(bytes32)(bool)
  args:
  - '0xb6a2d3fbc9bcadbb529a3faa650bf5f2469969463b8a48f58a8c2cc2bceb3f1f'
  is: false
  says: the market of the cited trade was never settled
  for:
  - notes
- id: fee-account
  call: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  fn: feeAccount()(address)
  is: '0xe4fb07efa6ff433b61aa331a7dcc7886ff51466c'
  says: feeAccount is 0xe4fb..., the account that receives trading fees
  for:
  - what
  - justification

- id: maker-fee
  call: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  fn: makerFee()(uint256)
  is: 9999999999999990
  says: makerFee is about 1% at the block
  for:
  - what
  - justification

- id: taker-fee
  call: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  fn: takerFee()(uint256)
  is: 9999999999999990
  says: takerFee is about 1% at the block
  for:
  - what
  - justification

- id: fee-line
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  line: 1019
  has: addBalance(addressValues[0], feeAccount
  says: each trade credits the fee to feeAccount
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ab851380, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1, title, justification: "only by a signed trade" before settlement is wrong; 500 blocks
    after a market expires, anyone can release the position without a signature and without settlement. Say "before
    its market expires or settles".; what-3: the card does not say trading is dormant; the cited market expired
    at block 13,951,897 and the cited trade fills nothing at the block. Say dormant, and that an admin could open
    a new market.; action: it tells traders to close positions by a path that fi (the card was edited after this
    answer)'
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DMEX_Trading: maker and taker sign, and only an admin sends futuresTrade, which also closes an open
    position. A trader whose account takes real code can''t close early; after settlement, or 500 blocks after expiry,
    the position ends without a signature. PQ-16 (not PQ-21: it concerns a position already held), INFORMATIONAL,
    liveness, unfixed: no-vouch (15:00 interim); the census said third-party. The refuter objected that expiry also
    frees a position and that trading is quiet; the reader corrected the title, justification, action and What happens.
    The older exchange-b561239d is filed as PQ-21: for the lead.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. DMEX_Trading: maker and taker sign, and only an admin sends futuresTrade, which also closes an open position. A trader whose account takes real code ca"
  claims: "59c60240a1b09269c84d2436948cd47d7aef045e9e5fe173766bf0d37a847021"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends the trade and its side earns the trading fee paid to feeAccount (checks fee-account, fee-line), so it can call the trader's wallet first and the wallet vouches for the signature."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the admin sends the trade and its side earns the fee paid to feeAccount 0xe4fb (about 1%); the operator can call the trader's wallet first and the wallet vouches; covered"
  claims: "0445e962a717572f1cbccd67c19ff7b76387f062fdd1c16172d04b65a4657c68"

related: []
---

## What happens

A DMEX trader can close a position before its market expires or settles only by a signed trade, which an admin sends. The admin's side earns the trade fee to feeAccount, so it can call the trader's wallet first and the wallet vouches. Trading is quiet, but admins can still send trades.

## Evidence

- [futuresTrade](https://etherscan.io/address/0xab8513802ee8d1958f04d181926bc33e5030d478#code) can be sent only by an admin, and fills nothing unless both signatures recover to the maker and the taker.
- [An admin closed a trader's position](https://etherscan.io/tx/0x0c56b77112db4af69c9ce5f9696f80e96dede528cec840bc917672e401993248) this way; the same call reverts when the trader sends it.
- [closeFuturesPosition](https://etherscan.io/address/0xab8513802ee8d1958f04d181926bc33e5030d478#code) needs no signature, but reverts until the market has settled.

## Reviewer notes

### Mechanism

futuresTrade (lines 439-857) and batchFuturesTrade (385-436) are onlyAdmin (287-290). futuresTrade recovers the maker and the taker with ecrecover (512, 519) and returns 0 when either differs from the address named in the call. A trade against a trader's open position closes it and frees its margin in the DMEX base contract 0x2101e480. With real code at the trader's account the recovery is empty. The admin sends and its side earns the trade fee: every trade credits makerFee and takerFee to feeAccount (checks fee-account, maker-fee, taker-fee, fee-line), so under the owner's sender ruling the operator can call the trader's wallet first in the same transaction and the wallet vouches: covered by the amended text. Exits without a signature come later: closeFuturesPosition (1208-1211) once the oracle has settled the market (1219), and forceReleaseReserve (1098-1106), open to anyone 500 blocks after the market's expiry, which returns the margin without profit or loss. Free balances leave the base contract by a direct withdraw. So nothing locks for good, and the impact is liveness. The path is open at the block: owner and trading admin are accounts without code, and the base contract trusts this address. It is quiet: the trades read are of January 2021, the cited market expired at block 13,951,897 without settlement, and the admin has sent five transactions since block 13,800,000.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: entry only (PQ-21): the same signed trade also closes a position the trader already has, as the cited transaction did, and no direct call does so before settlement.
- Ruled out: a direct close before settlement: closeFuturesPosition reverts at the block before the cited trade, when the trader sends it.
- Ruled out: a margin change (updateMargin, 1337-1379): it needs the user's signature, but the function has no admin check, so the user can send it and its own wallet can vouch.
- Ruled out: an ERC-1271 path: the source has none; every signature check is ecrecover compared with a named address (512, 519, 1353).
- Ruled out: a retired copy: the base contract still lists this address as its trading contract, and accepts no other (its setFuturesContract works once).
- Ruled out: the pool's key: one side of each trade is a liquidity pool that signs too (533); the owner adds or removes pools with setPool, a direct call, so that key is a separate matter and not this card's.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the admin sends the trade and its side earns the fee; covered by the amended text, moves to fixed/.
