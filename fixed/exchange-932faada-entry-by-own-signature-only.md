---
id: exchange-932faada-entry-by-own-signature-only
format: 2
title: DMEX futures traders lose trading once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a trader with real code; the admin sends and its side earns the fees, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  name: Exchange
  project: dmex
  code: verified
  code_url: https://etherscan.io/address/0x932faada714585cb63a2f488e1e226ef9b4ceae9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell traders to close positions before their accounts take real code; settled ones close directly, or forceReleaseReserve
  after expiry.
evidence_level: source
checks:
- id: maker-hash
  source: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  file: Exchange.sol
  line: 419
  has: 'makerOrderHash : keccak256(this, futuresContractHash, tradeAddresses[0]'
  says: the maker order hash binds the maker address named in the call
  for:
  - evidence-1
  - what
- id: taker-hash
  source: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  file: Exchange.sol
  line: 420
  has: 'takerOrderHash : keccak256(this, futuresContractHash, tradeAddresses[1]'
  says: the taker order hash binds the taker address named in the call
  for:
  - evidence-1
  - what
- id: maker-sig
  source: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  file: Exchange.sol
  lines:
  - 455
  - 459
  has: t.makerOrderHash), v[0], rs[0], rs[1]) != t.maker)
  says: the maker's order signature is recovered with ecrecover and compared with the named maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker-sig
  source: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  file: Exchange.sol
  lines:
  - 462
  - 466
  has: t.takerOrderHash), v[1], rs[2], rs[3]) != t.taker)
  says: the taker's order signature is recovered with ecrecover and compared with the named taker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: maker-stop
  source: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  file: Exchange.sol
  lines:
  - 455
  - 459
  has: emit LogError(uint8(Errors.INVALID_SIGNATURE), t.makerOrderHash, t.takerOrderHash); return 0;
  says: a maker signature that does not match returns 0 without trading
  for:
  - what
- id: taker-stop
  source: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  file: Exchange.sol
  lines:
  - 462
  - 466
  has: emit LogError(uint8(Errors.INVALID_SIGNATURE), t.makerOrderHash, t.takerOrderHash); return 0;
  says: a taker signature that does not match returns 0 without trading
  for:
  - what
- id: trade-gate
  source: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  file: Exchange.sol
  lines:
  - 381
  - 388
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: futuresTrade carries the onlyAdmin modifier
  for:
  - evidence-1
  - justification
  - what
- id: batch-gate
  source: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  file: Exchange.sol
  lines:
  - 1177
  - 1185
  has: ) onlyAdmin
  says: batchFuturesTrade, which loops over futuresTrade, carries onlyAdmin too
  for:
  - notes
- id: admin-mod
  source: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  file: Exchange.sol
  lines:
  - 306
  - 309
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: onlyAdmin admits the owner and the accounts the owner set as admins
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: close
  source: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  file: Exchange.sol
  lines:
  - 1502
  - 1505
  has: closeFuturesPositionInternal(futuresContract, side, msg.sender);
  says: closeFuturesPosition closes the caller's own position and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: settled
  source: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  file: Exchange.sol
  line: 1511
  has: if (futuresContracts[futuresContract].closed == false && futuresContracts[futuresContract].expirationBlock
    != 0) throw;
  says: a position closes directly only once its market is settled
  for:
  - action
  - evidence-2
  - justification
  - what
- id: release
  source: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  file: Exchange.sol
  lines:
  - 1371
  - 1376
  has: function forceReleaseReserve (bytes32 futuresContract, bool side, address user) public
  says: forceReleaseReserve releases collateral without a signature, after expiry and an inactivity period
  for:
  - action
  - evidence-2
- id: release-wait
  source: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  file: Exchange.sol
  line: 1375
  has: getInactivityReleasePeriod()) > block.number) throw;
  says: the release waits an inactivity period after the market expires
  for:
  - action
  - evidence-2
- id: inactivity
  call: '0xfb5a47dbba80285218eed76427da47fe74963b4e'
  fn: getInactivityReleasePeriod()(uint256)
  is: 100000
  says: the inactivity release period is 100,000 blocks
  for:
  - notes
- id: dmex
  source: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  file: Exchange.sol
  line: 44
  has: // The DMEX Futures Contract
  says: the verified source names this the DMEX futures contract
  for:
  - project
- id: owner
  call: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  fn: owner()(address)
  is: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: the owner, who passes onlyAdmin and sets admins
  for:
  - notes
- id: owner-code
  code: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: 921
  says: the owner has sent 921 transactions by the block
  for:
  - notes
- id: admin
  call: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  fn: admins(address)(bool)
  args:
  - '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  is: true
  says: 0x5d24...091a is an admin at the block
  for:
  - notes
- id: admin-code
  code: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  is: empty
  says: that admin is an account without code
  for:
  - notes
- id: admin-nonce
  nonce: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  min: 17342
  says: that admin key has sent transactions
  for:
  - notes
- id: can-open
  call: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  fn: createFuturesContract(bytes32,uint256,uint256,uint256,uint256,uint256)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '30000000'
  - '1'
  - '2'
  - '1'
  - '1'
  from: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  is: '0xd133d55ced560c1dfec66d8d86a2b08ae37093683d45ba13e31c015dd9a98afa'
  says: 'the admin can still create a market: the call returns its id'
  for:
  - evidence-3
  - what
- id: stranger
  call: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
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
  - notes
- id: admin-call
  call: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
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
  - notes
- id: base
  call: '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  fn: exchangeContract()(address)
  is: '0xfb5a47dbba80285218eed76427da47fe74963b4e'
  says: the base exchange that keeps users' balances
  for:
  - notes
- id: listed
  call: '0xfb5a47dbba80285218eed76427da47fe74963b4e'
  fn: futuresContracts(address)(bool)
  args:
  - '0x932faada714585cb63a2f488e1e226ef9b4ceae9'
  is: true
  says: the base exchange still lists this address as a futures contract
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv#L1420
  says: 'the census row for this address: 26 recoveries, the last at block 8,535,195 (September 2019)'
  for:
  - evidence-3
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code stops recovery unless its code vouched earlier in the same transaction; an EIP-7702 delegation
    still recovers
  for:
  - justification
  - what
- id: "pays"
  source: "0x932faada714585cb63a2f488e1e226ef9b4ceae9"
  file: "Exchange.sol"
  line: 1296
  has: "// send fee to feeAccount"
  says: "the fee is credited to feeAccount"
  for:
  - what
  - justification
- id: "fee-to"
  call: "0x932faada714585cb63a2f488e1e226ef9b4ceae9"
  fn: "feeAccount()(address)"
  is: "0x95445852148540acb6fcb9e39856d15f1c416381"
  says: "feeAccount is the owner's account"
  for:
  - what
  - justification
- id: "rate"
  call: "0x932faada714585cb63a2f488e1e226ef9b4ceae9"
  fn: "makerFee()(uint256)"
  is: "2500000000000000"
  says: "the maker fee is 0.25% at the block"
  for:
  - what
  - justification
- id: "rate-taker"
  call: "0x932faada714585cb63a2f488e1e226ef9b4ceae9"
  fn: "takerFee()(uint256)"
  is: "2500000000000000"
  says: "the taker fee is 0.25% at the block"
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
- who: r-932faada, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: DMEX futures 0x932faada (verified, not a proxy) belongs to entry-by-own-signature-only (PQ-21),
    matching the settled DMEX Exchange cards 0x86c56409 and 0x0c74f221: futuresTrade is limited to the owner or
    an admin and needs both traders'' ECDSA signatures, with no ERC-1271 path, while a settled position closes directly
    with closeFuturesPosition and forceReleaseReserve releases the reserve after expiry. INFORMATIONAL migration
    notice, impact liveness, unfixed: no-vouch: the trader whose signature is required loses and the owner or admin
    sends the call. The contract is dormant but open: the owner (nonce 921) and admin 0x5d24...091a (nonce 17,342)
    are live and the base exchange still lists this address. Refuter agreed with no objection; no reader correction.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Admin-sent futuresTrade recovers both traders' ECDSA with no ERC-1271 path; direct close and reserve release stay; no other card."
  claims: "e84a1ebab25a6a65b585f851c388d9ddcb1e9e74b2ef1b968df7a8a579d53605"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Admin-sent futuresTrade recovers both traders' ECDSA with no ERC-1271 path; direct close and reserve release stay; no other card."
  claims: "e84a1ebab25a6a65b585f851c388d9ddcb1e9e74b2ef1b968df7a8a579d53605"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends the call and its side earns the fees, so it calls the trader's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The admin sends the call and its side earns the fees, so by the sender ruling it can call the trader's wallet first: covered."
  claims: "62af54e9a4bb04cd447d94c6516bd82a03fb7eff20beabeda2fd1eb946b1e3de"
related: []
---

## What happens

Futures trades need both traders' ECDSA signatures. The owner or an admin submits them and the owner's account is paid a fee of 0.25% on each side, so it loses if a signature fails and can call the trader's wallet first. The last recorded check is from 2019.

## Evidence

- [futuresTrade](https://etherscan.io/address/0x932faada714585cb63a2f488e1e226ef9b4ceae9#code) accepts calls from the owner or an admin and compares each recovered signer with the named maker and taker.
- [closeFuturesPosition](https://etherscan.io/address/0x932faada714585cb63a2f488e1e226ef9b4ceae9#code) closes the caller's own position in a settled market without a signature; forceReleaseReserve releases a reserve after expiry.
- [The census](https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv#L1420) records 26 recoveries here, the last at block 8,535,195; an admin can still create a market.

## Reviewer notes

### Mechanism

futuresTrade (lines 381-1062) is onlyAdmin (306-309: the caller is the owner or an admin). batchFuturesTrade (1177-1198), also onlyAdmin, loops over it. futuresTrade builds the maker and taker order hashes (419-420) from the addresses named in tradeAddresses, recovers each eth-signed hash with ecrecover (455, 462) and compares it with the maker and taker; a mismatch logs INVALID_SIGNATURE and returns 0. After both pass, updateBalances (1204-1297) opens, increases or reduces each trader's position and moves balances in the base exchange 0xfb5a47dbba80285218eed76427da47fe74963b4e. No ERC-1271 path exists: both isValidSignature selectors are absent from the runtime code. Under EIP-8151 an account with real code returns no address from ecrecover; an EIP-7702 delegation still recovers. The admin sends the call and its side earns the fees, so it loses by a failure and can call the trader's wallet first, whose code vouches. Without a signature a trader closes its own position once the market is settled (1502-1511), and forceReleaseReserve (1371-1375) releases a reserve after expiry and the base exchange's 100,000-block inactivity period. State at the block: owner 0x95445852...6381 and admin 0x5d24a9d0...091a have no code and nonces 921 and 17,342; the admin can create a market; the base exchange lists this address as its futures contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: both isValidSignature selectors are absent from the runtime code; futuresTrade only calls ecrecover (455, 462).
- Ruled out: a direct call that places a trade: recordNewPosition is private and new positions come from futuresTrade; closeFuturesPosition and forceReleaseReserve act only on an existing position.
- Ruled out: a signature relied on earlier and checked later: both order signatures are checked in the call that makes the trade.
- Ruled out: a closed path: the owner (code-less, nonce 921) and an admin (code-less, nonce 17,342) are live, the admin can create a market, and the base exchange still lists this address. Dormant, not closed.
- Ruled out: funds locked: a settled position closes directly and forceReleaseReserve releases the reserve after expiry and the 100,000-block inactivity period; the base exchange's own withdrawals are that contract's card.
- Ruled out: a retired copy: the base exchange's fistFuturesContract is this address and futuresContracts lists it.
- Ruled out: PQ-16 instead of PQ-21: a signed trade also closes a position, but closeFuturesPosition and forceReleaseReserve give signatureless exits after settlement or expiry, so the signed trade is not the only exit.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
