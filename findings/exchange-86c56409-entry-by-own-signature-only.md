---
id: exchange-86c56409-entry-by-own-signature-only
format: 2
title: DMEX futures traders lose trading once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner earns the fees, but an admin earns nothing, so no-vouch stays.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86c564090c5d71da84667606456343f9249edbe4'
  name: Exchange
  project: dmex
  code: verified
  code_url: https://etherscan.io/address/0x86c564090c5d71da84667606456343f9249edbe4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell traders to exit unsettled positions before their accounts take real code; settled ones close by a direct
  call.
evidence_level: source
checks:
- id: gate
  source: '0x86c564090c5d71da84667606456343f9249edbe4'
  file: Exchange.sol
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: futuresTrade carries the onlyAdmin modifier
  lines:
  - 381
  - 388
  for:
  - evidence-1
  - what
- id: batch
  source: '0x86c564090c5d71da84667606456343f9249edbe4'
  file: Exchange.sol
  has: ) onlyAdmin
  says: batchFuturesTrade, which loops over futuresTrade, carries onlyAdmin too
  lines:
  - 1177
  - 1185
  for:
  - what
- id: admin-mod
  source: '0x86c564090c5d71da84667606456343f9249edbe4'
  file: Exchange.sol
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: onlyAdmin refuses every caller but the owner and the accounts set as admins
  lines:
  - 306
  - 309
  for:
  - evidence-1
  - what
- id: maker
  source: '0x86c564090c5d71da84667606456343f9249edbe4'
  file: Exchange.sol
  has: t.makerOrderHash), v[0], rs[0], rs[1]) != t.maker)
  says: the address recovered from the maker's order signature must equal the maker named in the call
  lines:
  - 455
  - 459
  for:
  - action
  - evidence-1
  - justification
  - what
- id: maker-stop
  source: '0x86c564090c5d71da84667606456343f9249edbe4'
  file: Exchange.sol
  has: return 0;
  says: a maker signature that does not match ends the trade before any position changes
  lines:
  - 455
  - 459
  for:
  - justification
  - what
- id: taker
  source: '0x86c564090c5d71da84667606456343f9249edbe4'
  file: Exchange.sol
  has: t.takerOrderHash), v[1], rs[2], rs[3]) != t.taker)
  says: the address recovered from the taker's order signature must equal the taker named in the call
  lines:
  - 462
  - 466
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker-stop
  source: '0x86c564090c5d71da84667606456343f9249edbe4'
  file: Exchange.sol
  has: return 0;
  says: a taker signature that does not match ends the trade before any position changes
  lines:
  - 462
  - 466
  for:
  - justification
  - what
- id: open
  source: '0x86c564090c5d71da84667606456343f9249edbe4'
  file: Exchange.sol
  has: recordNewPosition(t.makerPositionHash, tv.qty, t.makerPrice, 1, block.number);
  says: futuresTrade records a new position after both signature checks
  line: 565
  for:
  - notes
- id: reduce
  source: '0x86c564090c5d71da84667606456343f9249edbe4'
  file: Exchange.sol
  has: updatePositionSize(t.takerInversePositionHash, safeSub(
  says: futuresTrade also closes or reduces a position the trader already has
  lines:
  - 762
  - 763
  for:
  - action
- id: close
  source: '0x86c564090c5d71da84667606456343f9249edbe4'
  file: Exchange.sol
  has: closeFuturesPositionInternal(futuresContract, side, msg.sender);
  says: closeFuturesPosition closes the caller's own position and takes no signature
  lines:
  - 1514
  - 1517
  for:
  - action
  - evidence-2
  - justification
- id: settled
  source: '0x86c564090c5d71da84667606456343f9249edbe4'
  file: Exchange.sol
  has: futuresContracts[futuresContract].closed == false && futuresContracts[futuresContract].expirationBlock !=
    0) throw;
  says: a position closes directly only once its market is settled
  line: 1523
  for:
  - action
  - evidence-2
  - justification
- id: release
  source: '0x86c564090c5d71da84667606456343f9249edbe4'
  file: Exchange.sol
  has: function forceReleaseReserve (bytes32 futuresContract, bool side, address user) public
  says: forceReleaseReserve releases collateral without a signature, after expiry and an inactivity period
  lines:
  - 1374
  - 1378
  for:
  - notes
- id: dmex
  source: '0x86c564090c5d71da84667606456343f9249edbe4'
  file: Exchange.sol
  has: // The DMEX Futures Contract
  says: the verified source names this the DMEX futures contract
  line: 44
  for:
  - project
- id: no-1271
  bytecode: '0x86c564090c5d71da84667606456343f9249edbe4'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: owner
  call: '0x86c564090c5d71da84667606456343f9249edbe4'
  fn: owner()(address)
  is: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: the owner, who passes onlyAdmin and sets admins
  for:
  - justification
  - notes
- id: fee-account
  call: '0x86c564090c5d71da84667606456343f9249edbe4'
  fn: feeAccount()(address)
  is: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: feeAccount, who receives the trading fees, is the owner
  for:
  - justification
  - what
- id: maker-fee
  call: '0x86c564090c5d71da84667606456343f9249edbe4'
  fn: makerFee()(uint256)
  is: '2500000000000000'
  says: the maker fee is 0.25% at the block
  for:
  - justification
  - what
- id: taker-fee
  call: '0x86c564090c5d71da84667606456343f9249edbe4'
  fn: takerFee()(uint256)
  is: '2500000000000000'
  says: the taker fee is 0.25% at the block
  for:
  - justification
  - what
- id: fee-line
  source: '0x86c564090c5d71da84667606456343f9249edbe4'
  file: Exchange.sol
  line: 1299
  has: addBalance(addressValues[0], feeAccount,
  says: futuresTrade credits the trading fee to feeAccount, the owner
  for:
  - justification
  - what
- id: admin
  call: '0x86c564090c5d71da84667606456343f9249edbe4'
  fn: admins(address)(bool)
  args:
  - '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  is: true
  says: 0x5d24…091a is an admin at the block
  for:
  - justification
  - what
- id: admin-eoa
  code: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  is: empty
  says: that admin is an account without code
  for:
  - what
- id: admin-nonce
  nonce: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  min: 17342
  says: that admin key has sent transactions
  for:
  - what
- id: can-open
  call: '0x86c564090c5d71da84667606456343f9249edbe4'
  fn: createFuturesContract(bytes32,uint256,uint256,uint256,uint256,uint256)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '30000000'
  - '1'
  - '2'
  - '1'
  - '1'
  from: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  is: '0x0097b5653f48853f067b013ea75051f9bcce28735a3f7f426e2fab4488966a40'
  says: 'the admin can still create a market: the call returns its id'
  for:
  - what
- id: stranger
  call: '0x86c564090c5d71da84667606456343f9249edbe4'
  fn: futuresTrade(uint8[2],bytes32[4],uint256[8],address[2],bool,bytes32)(uint256)
  args:
  - - 0
    - 0
  - - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
  - - '0x95445852148540acb6fcb9e39856d15f1c416381'
    - '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  - false
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000c0de'
  reverts: true
  says: futuresTrade reverts for a caller that is not an admin
  for:
  - what
- id: admin-call
  call: '0x86c564090c5d71da84667606456343f9249edbe4'
  fn: futuresTrade(uint8[2],bytes32[4],uint256[8],address[2],bool,bytes32)(uint256)
  args:
  - - 0
    - 0
  - - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
  - - '0x95445852148540acb6fcb9e39856d15f1c416381'
    - '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  - false
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  is: 0
  says: the same call from the admin passes the caller check
  for:
  - what
- id: base
  call: '0x86c564090c5d71da84667606456343f9249edbe4'
  fn: exchangeContract()(address)
  is: '0xe72ad13534af73a603f1ee888fd3befa7185cb0c'
  says: the base exchange that keeps users' balances
  for:
  - notes
- id: listed
  call: '0xe72ad13534af73a603f1ee888fd3befa7185cb0c'
  fn: futuresContracts(address)(bool)
  args:
  - '0x86c564090c5d71da84667606456343f9249edbe4'
  is: true
  says: the base exchange still lists this address as a futures contract
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: 'the census row for this address: 136 recoveries, the last at block 8,695,325 (October 2019)'
  for:
  - evidence-3
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-86c56409, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-185, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DMEX futures contract; PQ-21, INFORMATIONAL. A trade needs both traders'' ECDSA signatures and only
    the owner or an admin sends it; a settled position closes by a direct call. unfixed: no-vouch under the ruling
    of 2026-12-21 on #209: the signer is the one who loses, and someone else sends the checking call. The refuter
    agreed; no correction.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: futuresTrade is onlyAdmin and compares ecrecover with maker and taker (455-466); no direct call opens a position; settled ones close directly (1514-1523); an admin can still open markets."
  claims: "28bfbc7d8ac133b418f41760497cc214351f2a7027f548cdd45bf597ac9d2152"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: the owner earns the fees, but an admin sends the same signed call and earns nothing, so no-vouch stays for that path; checks ok on node"
  claims: "de170415ca9ec5c0aec1f25e693ce36605a747e854d886ac31573d8071769157"
related: []
---

## What happens

Futures trades here need both traders' ECDSA signatures. The owner, who is feeAccount, earns the trading fees; the admin also sends and earns nothing, so a trader whose account takes real code cannot vouch in the admin's call. It can close a settled position without a signature.

## Evidence

- [futuresTrade](https://etherscan.io/address/0x86c564090c5d71da84667606456343f9249edbe4#code) accepts calls from the owner or an admin and compares each recovered signer with the named maker and taker.
- [closeFuturesPosition](https://etherscan.io/address/0x86c564090c5d71da84667606456343f9249edbe4#code) closes the caller's own position in a settled market without a signature.
- [A census of signature checks](https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv) records 136 here, the last at block 8,695,325.

## Reviewer notes

### Mechanism

futuresTrade (lines 381-388) is onlyAdmin; batchFuturesTrade (1177-1185), also onlyAdmin, loops over it. After the size and market checks it recovers the maker's and the taker's order signatures with ecrecover (455, 462) and compares each with the address named in the call; on a mismatch it logs INVALID_SIGNATURE and returns 0. After both pass it opens, increases or reduces positions and moves balances kept in the base exchange. There is no ERC-1271 path. A trader with real code recovers as zero, so its orders fail. The owner is feeAccount and earns the trading fees (makerFee and takerFee are 0.25% at the block (checks owner, fee-account, maker-fee, taker-fee, fee-line)); the admin 0x5d24...091a also sends and earns nothing (check admin). Under the owner's sender ruling the owner can call the signer's wallet first, but the admin path is a set party that loses nothing, so no-vouch stays. futuresTrade calls no trader; warming changes only the price. Without a signature a trader can close a position once its market is settled (1514-1523), and forceReleaseReserve (1374) releases collateral after expiry plus an inactivity period. Leaving a position before settlement goes through a signed trade. State at the block: the owner and one admin read are live, that admin can create a market, and the base exchange still lists this address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call that places a trade: recordNewPosition is private and new positions come from futuresTrade; the direct functions only close a position.
- Stays no-vouch: the owner is feeAccount and earns the 0.25% fees, but the admin sends and earns nothing (checks owner, fee-account, maker-fee, taker-fee, fee-line, admin).
- Ruled out: a signature relied on earlier and checked later: order signatures are checked in the call that uses them.
- Ruled out: a fixed gas amount: every CALL in the runtime code takes its gas from the GAS opcode.
- Ruled out: a closed path: an admin can create a market and the base exchange still lists this address, so it is dormant, not closed.
- Ruled out: locked positions: settlement and release need no signature. The base exchange's own withdrawals are that contract's card.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the owner earns the fees, but the admin sends and earns nothing; stays no-vouch for the admin path.
