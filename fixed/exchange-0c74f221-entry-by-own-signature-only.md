---
id: exchange-0c74f221-entry-by-own-signature-only
format: 2
title: DMEX futures traders whose accounts take real code can no longer trade
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for traders with real code; the exchange earns fees on trades it sends, so it calls their wallets first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c74f22130c985fa02e7105d6095fb782e9eb08c'
  name: Exchange
  project: dmex
  code: verified
  code_url: https://etherscan.io/address/0x0c74f22130c985fa02e7105d6095fb782e9eb08c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell traders to trade out or close before moving to real code; closeFuturesPosition works once settled,
  forceReleaseReserve after expiry.
evidence_level: source
checks:
- id: trade-admin
  source: '0x0c74f22130c985fa02e7105d6095fb782e9eb08c'
  file: Exchange.sol
  line: 433
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: futuresTrade can be sent only by the owner or an admin
  for:
  - evidence-1
  - justification
  - what
- id: admin-mod
  source: '0x0c74f22130c985fa02e7105d6095fb782e9eb08c'
  file: Exchange.sol
  lines:
  - 324
  - 327
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: onlyAdmin admits the owner and the accounts the owner enabled as admins
  for:
  - evidence-1
  - justification
  - what
- id: sigs
  source: '0x0c74f22130c985fa02e7105d6095fb782e9eb08c'
  file: Exchange.sol
  lines:
  - 506
  - 518
  has: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", t.makerOrderHash), v[0], rs[0], rs[1]) != t.maker)
  says: futuresTrade recovers the maker and taker order signatures with ECDSA and returns 0 unless each equals the
    named address
  for:
  - evidence-1
  - justification
  - what
- id: update
  source: '0x0c74f22130c985fa02e7105d6095fb782e9eb08c'
  file: Exchange.sol
  lines:
  - 1234
  - 1335
  has: subBalanceAddReserve(addressValues[0], addressValues[1], pam[0], pam[1]);
  says: updateBalances records or resizes the trader's position and moves its balance into reserve in the base exchange
  for:
  - what
- id: close
  source: '0x0c74f22130c985fa02e7105d6095fb782e9eb08c'
  file: Exchange.sol
  lines:
  - 1501
  - 1513
  has: closeFuturesPositionInternal(futuresContract, side, msg.sender, poolAddress, takerFee);
  says: closeFuturesPosition closes the caller's own position with no signature, once its market is settled
  for:
  - action
  - evidence-2
- id: release
  source: '0x0c74f22130c985fa02e7105d6095fb782e9eb08c'
  file: Exchange.sol
  lines:
  - 1411
  - 1435
  has: function forceReleaseReserve (bytes32 futuresContract, bool side, address user) public
  says: forceReleaseReserve is public, takes no signature, and releases a reserve after expiry and the inactivity
    period
  for:
  - action
  - evidence-2
- id: owner
  call: '0x0c74f22130c985fa02e7105d6095fb782e9eb08c'
  fn: owner()(address)
  is: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: the owner at the block is 0x95445852148540acb6fcb9e39856d15f1c416381
  for:
  - what
- id: owner-code
  code: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: 921
  says: the owner account has a nonce of 921 at the block
  for:
  - what
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv#L434
  says: the census records 1 caller, 400 recoveries for this address, the last at block 8,988,766
  for:
  - evidence-3
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code stops recovery unless its code vouched earlier in the same transaction; an EIP-7702 delegation
    still recovers
  for:
  - action
  - justification
  - what
- id: dmex
  source: '0x0c74f22130c985fa02e7105d6095fb782e9eb08c'
  file: Exchange.sol
  line: 43
  has: // The DMEX Futures Contract
  says: the verified source names this contract as DMEX's
  for:
  - project
- id: "fee-paid"
  source: "0x0c74f22130c985fa02e7105d6095fb782e9eb08c"
  file: "Exchange.sol"
  line: 1332
  has: "// send fee to feeAccount"
  says: "each trade's fee is credited to feeAccount in the base exchange"
  for:
  - what
  - justification
- id: "fee-account"
  call: "0x0c74f22130c985fa02e7105d6095fb782e9eb08c"
  fn: "feeAccount()(address)"
  is: "0x95445852148540acb6fcb9e39856d15f1c416381"
  says: "feeAccount is the owner"
  for:
  - what
  - justification
- id: "fee-maker"
  call: "0x0c74f22130c985fa02e7105d6095fb782e9eb08c"
  fn: "makerFee()(uint256)"
  is: "9999999999999990"
  says: "the maker fee rate at the block is 1%"
  for:
  - what
  - justification
- id: "fee-taker"
  call: "0x0c74f22130c985fa02e7105d6095fb782e9eb08c"
  fn: "takerFee()(uint256)"
  is: "9999999999999990"
  says: "the taker fee rate at the block is 1%"
  for:
  - what
  - justification
- id: "fee-cap"
  source: "0x0c74f22130c985fa02e7105d6095fb782e9eb08c"
  file: "Exchange.sol"
  lines: [545, 546]
  has: "min(makerFee, tradeValues[9])"
  says: "a trade is charged the fee the admin passes, capped at the contract rate"
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c74f221, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: DMEX futures Exchange 0x0c74f221 (verified, not a proxy): futuresTrade is onlyAdmin (owner
    or admin sends), recovers the named maker and taker order signatures with ecrecover and returns 0 on mismatch,
    then moves positions and balances in the base exchange. closeFuturesPosition closes the caller''s own position
    without a signature once settled, and forceReleaseReserve releases a reserve after expiry, so the signed trade
    is not an only exit: entry-by-own-signature-only (PQ-21), not own-signature-only-exit (PQ-16). INFORMATIONAL,
    impact liveness, unfixed: no-vouch under the lead''s 2026-12-21 15:00 interim (#209): the trader who signs is
    the one who loses and an owner or admin sends the checking call, so the trader cannot vouch. Owner 0x95445852...
    is an EOA with nonce 921; census last recovery at block 8,988,766 (dormant, not closed); address holds 0. Refuter
    agreed with no objection; no reader correction.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: futuresTrade is onlyAdmin and checks ecrecover of maker and taker; the losing trader cannot vouch; closeFuturesPosition and forceReleaseReserve give signatureless exits, so PQ-21 and no-vouch."
  claims: "0f0551fdb1867d7c1318e0e519518d36681800a2a870fa1c8d3379ab76a1dde5"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: futuresTrade is onlyAdmin and checks ecrecover of maker and taker; the losing trader cannot vouch; closeFuturesPosition and forceReleaseReserve give signatureless exits, so PQ-21 and no-vouch."
  claims: "0f0551fdb1867d7c1318e0e519518d36681800a2a870fa1c8d3379ab76a1dde5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner or an admin sends each trade and the owner's account is paid its fees, so that side loses by a failure and calls the trader's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The admin side sends futuresTrade and the owner's fee account is paid up to 1% per side, so by the sender ruling the trader's wallet can vouch first: covered."
  claims: "f00f3e58606e96187572cdf7aef638d19a3b07bc79fad4905a7c726a8f18cd62"
related: []
---

## What happens

Futures trades need both traders' ECDSA signatures and move balances in the base exchange. The owner or an admin sends them, and the fees go to the owner's account. That side loses if a signature fails, so it can call the trader's wallet first. The last signature check is at block 8,988,766.

## Evidence

- [futuresTrade](https://etherscan.io/address/0x0c74f22130c985fa02e7105d6095fb782e9eb08c#code) is admin-only and returns zero unless ECDSA recovers the named maker and taker.
- [closeFuturesPosition](https://etherscan.io/address/0x0c74f22130c985fa02e7105d6095fb782e9eb08c#code) closes the caller's own position in a settled market without a signature; forceReleaseReserve releases a reserve after expiry.
- [The census](https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv#L434) records 400 recoveries for this address, the last at block 8,988,766.

## Reviewer notes

### Mechanism

futuresTrade (lines 426-1106) is onlyAdmin (lines 324-327: the caller is the owner or an admin). It builds the maker and taker order hashes (lines 468-469), recovers each eth-signed hash with ecrecover (lines 507, 514) and compares it with the maker and taker named in tradeAddresses; a mismatch logs INVALID_SIGNATURE and returns 0. After both pass, updateBalances (lines 1234-1335) opens, increases or reduces each trader's position and moves balances in the base exchange through its helpers (lines 1441-1468). No ERC-1271 check exists; the recovered address is compared directly. Under EIP-8151 an account with real code returns empty output from ecrecover ; an EIP-7702 delegation still recovers. The owner or an admin sends futuresTrade; the fee, up to the rates at the block (1% a side), is credited to feeAccount, the owner (1332). The admin passes the fee in. Without a signature, closeFuturesPosition (lines 1501-1513) closes the caller's own position once the market is settled, and forceReleaseReserve (lines 1411-1435) releases a user's reserve after expiry and the inactivity period. State at the block: census 400 recoveries, last at block 8,988,766; owner 0x9544...6381 has no code and nonce 921; this address holds nothing (value $0).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the recovered addresses are compared directly at lines 507 and 514; the source calls no isValidSignature or other contract-signature check.
- Ruled out: direct-path: closeFuturesPosition and forceReleaseReserve act on a position with no signature, so the signed trade is not the only exit; this is entry-by-own-signature-only (PQ-21), not own-signature-only-exit (PQ-16).
- Ruled out: rechecked-later: both order signatures are checked in the same call that makes the trade; no later check.
- Ruled out: breaks-by-itself: the ecrecover call forwards the remaining gas; no fixed gas amount is written in the source, and the dossier lists no replays.
- Ruled out: funds held here: the address holds no ETH and no priced tokens at the block; traders' balances are in the base exchange (exchangeContract), whose own withdrawal paths are not this card.
- Fees (XATU): 193 of the 198 trades in 153 batchFuturesTrade calls passed a fee; the five without one are one pair of accounts, blocks 8,955,535 to 8,955,539.
- Ruled out: batchFuturesTrade (lines 1178-1232) is also onlyAdmin and loops over futuresTrade, so it checks the same trader signatures.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5000: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/: the owner or an admin sends each trade and the owner's account is paid its fees, so that side loses by a failure and calls the trader's wallet first.
