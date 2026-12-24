---
id: exchange-8856a607-entry-by-own-signature-only
format: 2
title: DMEX futures traders with real code trade only through a vouching wallet
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the fee account earns the taker fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8856a607269336fd58f5c34d98efac075a33c826'
  name: Exchange
  project: dmex
  code: verified
  code_url: https://etherscan.io/address/0x8856a607269336fd58f5c34d98efac075a33c826#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: "Call a trader's wallet to vouch before sending its signed trade; settled positions still close directly."
evidence_level: source
checks:
- id: trade-gate
  source: '0x8856a607269336fd58f5c34d98efac075a33c826'
  file: Exchange.sol
  lines:
  - 327
  - 334
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: futuresTrade carries the onlyAdmin modifier
  for:
  - evidence-1
  - justification
  - what
- id: batch-gate
  source: '0x8856a607269336fd58f5c34d98efac075a33c826'
  file: Exchange.sol
  lines:
  - 1212
  - 1220
  has: ) onlyAdmin
  says: batchFuturesTrade, which loops over futuresTrade, carries onlyAdmin too
  for:
  - what
- id: admin-mod
  source: '0x8856a607269336fd58f5c34d98efac075a33c826'
  file: Exchange.sol
  lines:
  - 252
  - 255
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: onlyAdmin admits the owner and the accounts the owner set as admins, nobody else
  for:
  - evidence-1
  - justification
  - what
- id: maker-sig
  source: '0x8856a607269336fd58f5c34d98efac075a33c826'
  file: Exchange.sol
  lines:
  - 401
  - 405
  has: t.makerOrderHash), v[0], rs[0], rs[1]) != t.maker)
  says: the maker's order signature must recover to the maker, or the trade returns 0
  for:
  - evidence-1
  - justification
  - what
- id: taker-sig
  source: '0x8856a607269336fd58f5c34d98efac075a33c826'
  file: Exchange.sol
  lines:
  - 408
  - 412
  has: t.takerOrderHash), v[1], rs[2], rs[3]) != t.taker)
  says: the taker's order signature must recover to the taker, or the trade returns 0
  for:
  - evidence-1
  - justification
  - what
- id: taker-fee-used
  source: '0x8856a607269336fd58f5c34d98efac075a33c826'
  file: Exchange.sol
  lines:
  - 932
  - 942
  has: takerFee, // fee
  says: futuresTrade passes takerFee to updateBalances for the taker's side
  for:
  - justification
  - what
- id: fee-line
  source: '0x8856a607269336fd58f5c34d98efac075a33c826'
  file: Exchange.sol
  line: 1376
  has: addBalance(addressValues[0], feeAccount, EtherMium(exchangeContract).balanceOf(addressValues[0], feeAccount),
    pam[0]);
  says: updateBalances credits the trade fee to feeAccount
  for:
  - justification
  - what
- id: maker-fee
  call: '0x8856a607269336fd58f5c34d98efac075a33c826'
  fn: makerFee()(uint256)
  args: []
  is: '0'
  says: the maker fee is 0 at the block
  for:
  - justification
  - what
- id: taker-fee
  call: '0x8856a607269336fd58f5c34d98efac075a33c826'
  fn: takerFee()(uint256)
  args: []
  is: '2500000000000000'
  says: the taker fee is 0.0025 ETH (0.25%) at the block
  for:
  - justification
  - what
- id: fee-account
  call: '0x8856a607269336fd58f5c34d98efac075a33c826'
  fn: feeAccount()(address)
  args: []
  is: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: the trading fees go to feeAccount, the owner at the block
  for:
  - justification
  - what
- id: open-guard
  source: '0x8856a607269336fd58f5c34d98efac075a33c826'
  file: Exchange.sol
  line: 394
  has: block.number > futuresContracts[t.futuresContract].expirationBlock
  says: a trade needs a market that is neither expired, closed nor broken
  for:
  - notes
- id: create
  source: '0x8856a607269336fd58f5c34d98efac075a33c826'
  file: Exchange.sol
  line: 149
  has: uint256 multiplier) onlyAdmin returns (bytes32)
  says: an admin can create a new market
  for:
  - what
- id: close
  source: '0x8856a607269336fd58f5c34d98efac075a33c826'
  file: Exchange.sol
  lines:
  - 1553
  - 1557
  has: bytes32 positionHash = keccak256(this, msg.sender, futuresContract, side);
  says: closeFuturesPosition acts on the caller's own position and takes no signature
  for:
  - action
  - evidence-2
  - justification
- id: close-settled
  source: '0x8856a607269336fd58f5c34d98efac075a33c826'
  file: Exchange.sol
  line: 1557
  has: futuresContracts[futuresContract].closed == false && futuresContracts[futuresContract].expirationBlock !=
    0) throw;
  says: closeFuturesPosition is refused until the market is settled
  for:
  - action
  - evidence-2
  - justification
- id: release
  source: '0x8856a607269336fd58f5c34d98efac075a33c826'
  file: Exchange.sol
  lines:
  - 1435
  - 1442
  has: bytes32 positionHash = keccak256(this, msg.sender, futuresContract, side);
  says: forceReleaseReserve acts on the caller's own position and takes no signature
  for:
  - action
- id: dmex
  source: '0x8856a607269336fd58f5c34d98efac075a33c826'
  file: Exchange.sol
  line: 43
  has: // The DMEX Futures Contract
  says: the source names the contract as DMEX's
  for:
  - project
- id: no-1271
  selector: '0x8856a607269336fd58f5c34d98efac075a33c826'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a trader's account through ERC-1271
  for:
  - what
- id: trade-tx
  tx: '0x1ac46af3b4fa6857ff563c5524fdcd3239f84f5508def0ee49045e2720ded969'
  to: '0x8856a607269336fd58f5c34d98efac075a33c826'
  ok: true
  says: an admin submitted a trade here in block 8,251,934 (2019-07-30)
  for:
  - evidence-3
  - what
- id: trade-log
  logs: '0x8856a607269336fd58f5c34d98efac075a33c826'
  topic: '0x58cbd28c76302d661dfc4f8d098f1b0110e551fb777f022669e17eaa8358161d'
  from: 8251934
  to: 8251934
  count: 1
  says: that block holds one FuturesTrade event of this contract, so the trade went through
  for:
  - evidence-3
  - what
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv#L1442
  says: the census of recoveries lists 102 for this address, the last at block 8,251,934
  for:
  - what
- id: market
  call: '0x8856a607269336fd58f5c34d98efac075a33c826'
  data: '0x4f5137f7c18f6a0ba455411b3d90d2a9254ff31de0dd4b2fae4c7e19786736eef64c69cb'
  is: '0x55fc303e4121ff9f5b1b6edd937ab04cae55c1012baca91c0774c70bc0e89c1700000000000000000000000000000000000000000000000000000000007deb0a000000000000000000000000000000000000000000000000000000dea1e6d7c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c8a69bfd60000000000000000000000000000000000000000000000000000000f53d6952200000000000000000000000000000000000000000000000000010f3d03d56b4d0'
  says: the market of that trade expired at block 8,252,170 and is closed
  for:
  - evidence-3
- id: admin-set
  call: '0x8856a607269336fd58f5c34d98efac075a33c826'
  fn: admins(address)(bool)
  args:
  - '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  is: 'true'
  says: the account that sent the trade is still an admin
  for:
  - evidence-3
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
- id: owner
  call: '0x8856a607269336fd58f5c34d98efac075a33c826'
  fn: owner()(address)
  args: []
  is: '0x95445852148540acB6FcB9e39856D15F1C416381'
  says: the owner, who also passes onlyAdmin
  for:
  - what
- id: owner-eoa
  code: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x95445852148540acb6fcb9e39856d15f1c416381'
  min: 921
  says: the owner key has sent transactions
  for:
  - notes
- id: base
  call: '0x8856a607269336fd58f5c34d98efac075a33c826'
  fn: exchangeContract()(address)
  args: []
  is: '0x335Fe4a7Ff2150D88f66B8cFD6eaDbE0656e9Ca9'
  says: the base exchange that keeps traders' balances and reserves
  for:
  - notes
- id: accepted
  call: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  fn: futuresContracts(address)(bool)
  args:
  - '0x8856a607269336fd58f5c34d98efac075a33c826'
  is: 'true'
  says: the base exchange still lists this address as a futures contract
  for:
  - what
- id: can-create
  call: '0x8856a607269336fd58f5c34d98efac075a33c826'
  fn: createFuturesContract(bytes32,uint256,uint256,uint256,uint256)(bytes32)
  args:
  - '0x55fc303e4121ff9f5b1b6edd937ab04cae55c1012baca91c0774c70bc0e89c17'
  - '30000000'
  - '861788700000'
  - '1053297300000'
  - '4771675335210192'
  from: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  is: '0xa246bad5b5e9efda3c05eb138d7b994634ade9f374f72146c8a14a3097af53bc'
  says: 'the admin can still create a market on the BTCUSD asset: the call returns its id'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8856a607269336fd58f5c34d98efac075a33c826'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code stops recovery unless that code vouched earlier in the same transaction; an EIP-7702 delegation
    still recovers
  for:
  - action
  - justification
  - what
- id: only-oracle
  source: '0x8856a607269336fd58f5c34d98efac075a33c826'
  file: Exchange.sol
  line: 1702
  has: onlyOracle returns (bool)
  says: only the oracle contract settles a market
  for:
  - what
- id: oraclize
  bytecode: '0x2687eba8bbd63fa703e98493611ab3e3ec0ced56'
  has: c281d19e
  says: the oracle contract asks the Oraclize connector for its callback address, cbAddress()
  for:
  - what
- id: settle-tx
  tx: '0xd1e2e5a16ee6cd15167232d240386bc2272bfeb40ec3d88d3b133e30a9b92911'
  to: '0x2687eba8bbd63fa703e98493611ab3e3ec0ced56'
  ok: true
  says: the Oraclize callback that settled the last market
  for:
  - what
- id: settle-log
  logs: '0x8856a607269336fd58f5c34d98efac075a33c826'
  topic: '0x709d9dc151e76cad7217301fd07d23855b4c691fab60c049240fa8a2a5e3130c'
  from: 8252177
  to: 8252177
  count: 1
  says: the market was closed in that block
  for:
  - what
- id: cb-then
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  args: []
  from: '0x0000424215d14f6c93e80493a8ccfd5e490b945b'
  at: 8252177
  is: '0x0000424215d14f6c93e80493a8ccfd5e490b945b'
  says: in 2019 the connector named that sender
  for:
  - what
- id: cb-now
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  args: []
  from: '0x0000424215d14f6c93e80493a8ccfd5e490b945b'
  is: '0x0000000000000000000000000000000000000000'
  says: at the block the connector no longer names it, so its callback is refused
  for:
  - what
- id: nonce-then
  nonce: '0x0000424215d14f6c93e80493a8ccfd5e490b945b'
  is: 1581
  at: 14000000
  says: the settling sender's count in January 2022
  for:
  - what
- id: nonce-now
  nonce: '0x0000424215d14f6c93e80493a8ccfd5e490b945b'
  is: 1581
  says: 'unchanged at the block: silent since'
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8856a607, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: it says an admin can open a new market but not that settlement needs an Oraclize callback;
    the sender that settled the last market has been silent since January 2022 at the latest and the connector no
    longer names it. The card must say the oracle looks silent.; action: closeFuturesPosition works only in a settled
    market, and a market opened now has no known live settler; the card should limit it to markets already settled
    and name forceReleaseReserve (after expiry plus the inactivity per (the card was edited after this answer)'
- who: reader-185, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DMEX futures contract, an earlier version than 0x86c56409; PQ-21, INFORMATIONAL. A trade needs both
    traders'' ECDSA signatures and only the owner or an admin sends it. unfixed: no-vouch under the ruling of 2026-12-21
    on #209: the signer is the one who loses, and someone else sends the checking call. Reader''s corrections after
    the refuter: the card says that the oracle that settles markets looks silent, and the action names forceReleaseReserve
    for a market that never settles.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: futuresTrade is onlyAdmin and compares ecrecover with maker and taker (401-412); no direct call opens a position; settled ones close directly (1553-1557); an admin can still open a market."
  claims: "7da88b2279376ba26ec65fe765539d6149d562f3c36a095818c68b8d885c3761"
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the operator's feeAccount earns the taker fee (0.25% at the block), so it can call the traders' wallets first and they vouch."
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the operator's feeAccount earns the taker fee at the block, so it calls the traders' wallets first.; checks re-ran on the node at the block"
  claims: "401a188507898771cfe2f23c9e0814a5140eee1ae08d71406bee84972c827042"
related: []
---

## What happens

The owner or an admin submits each trade, with both traders' ECDSA signatures. The operator's fee account earns the taker fee, so it calls the traders' wallets first and they vouch. The last trade found is from July 2019. An admin can open a market, but the oracle that settles it looks silent.

## Evidence

- [futuresTrade](https://etherscan.io/address/0x8856a607269336fd58f5c34d98efac075a33c826#code) is admin-only and stops unless the signatures recover to the maker and the taker.
- [closeFuturesPosition](https://etherscan.io/address/0x8856a607269336fd58f5c34d98efac075a33c826#code) closes the caller's own position in a settled market, with no signature.
- [A trade](https://etherscan.io/tx/0x1ac46af3b4fa6857ff563c5524fdcd3239f84f5508def0ee49045e2720ded969) sent by an admin; its market has since closed.

## Reviewer notes

### Mechanism

futuresTrade (327-1051) is onlyAdmin (252-255: the owner or an account set by setAdmin); batchFuturesTrade (1212-1232), also onlyAdmin, creates the market if needed and loops over it. After the market checks (394) it recovers both order signatures (401, 408) and compares each with the address named in the call; on a mismatch it logs INVALID_SIGNATURE and returns 0. After both pass it opens, increases or reduces the two positions and moves balances and reserves in the base exchange (exchangeContract). A trader whose account has real code recovers as zero, so its orders fail. The owner or an admin sends the call for the operator, whose feeAccount (the owner at the block) earns the taker fee (takerFee 0.0025 ETH = 0.25% at the block, credited to feeAccount in updateBalances; checks taker-fee-used, fee-line, taker-fee, fee-account), so it loses the fee if the signature fails and can call the traders' wallets first; covered by the amended EIP-8151. Without a signature a trader can still call closeFuturesPosition (1553) once settled and forceReleaseReserve (1435) after expiry and the inactivity period; an admin can settle for it (1732). State at the block: the market of the cited trade is closed. The path can run again: owner and admin have no code, the admin can create markets, and the base exchange still lists this address. Only the oracle contract settles a market, in an Oraclize callback; its last sender has sent nothing since January 2022 and the connector no longer names it, so a market opened now may never settle.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the addresses are compared directly (401, 408) and the selector is absent.
- Ruled out: direct-path: no function opens or changes a position before settlement on the trader's own call; futuresTrade and batchFuturesTrade are onlyAdmin.
- Ruled out: own-signature-only-exit: closeFuturesPosition and forceReleaseReserve act for the caller with no signature.
- Ruled out: path-closed: dormant, not closed; live keys can create a market and submit trades. Whether another market or position is open needs event logs, not read.
- Ruled out: rechecked-later: both signatures are checked in the call that makes the trade.
- Ruled out: breaks-by-itself: the Solidity ecrecover call forwards the remaining gas; no gas amount is in the source, and the dossier lists no replays.
- Covered by the amended text: the operator's feeAccount earns the taker fee (checks taker-fee, fee-account, fee-line).
- Ruled out: funds held here: no ETH at the block; traders' balances are kept in the base exchange, which is not judged here.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the fee account earns the taker fee, so it calls the traders' wallets first; covered by the amended text, moves to fixed/.
