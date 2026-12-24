---
id: exchange-564a0ecf-entry-by-own-signature-only
format: 2
title: DMEX futures traders whose accounts take real code can no longer trade
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the owner or admin earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  name: Exchange
  project: dmex
  code: verified
  code_url: https://etherscan.io/address/0x564a0ecf84fbf4004106238247a6e4bf34b55e4a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Close positions in settled markets with closeFuturesPosition, which needs no signature; if a new market
  runs, trade out first.
evidence_level: source
checks:
- id: trade-admin
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: futuresTrade can be sent only by an admin
  line: 300
  for:
  - evidence-1
  - what
  - justification

- id: batch-admin
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: ) onlyAdmin
  says: batchFuturesTrade, which calls futuresTrade in a loop, is admin-only too
  lines:
  - 1045
  - 1055
  for:
  - evidence-1
  - what
  - justification

- id: admin-mod
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: onlyAdmin admits only the owner and the accounts the owner sets as admins
  lines:
  - 218
  - 221
  for:
  - evidence-1
  - what
  - justification

- id: ecr-maker
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: t.makerOrderHash), v[0], rs[0], rs[1]) != t.maker)
  says: the maker's order signature is recovered with ecrecover and compared with the maker
  line: 369
  for:
  - action
  - evidence-1
  - justification
  - what
- id: maker-stop
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: return 0;
  says: a maker signature that does not match ends the trade before any position changes
  lines:
  - 369
  - 373
  for:
  - justification
  - what
- id: ecr-taker
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: t.takerOrderHash), v[1], rs[2], rs[3]) != t.taker)
  says: the taker's order signature is recovered with ecrecover and compared with the taker
  line: 376
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker-stop
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: return 0;
  says: a taker signature that does not match ends the trade before any position changes
  lines:
  - 376
  - 380
  for:
  - justification
  - what
- id: record-maker
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: recordNewPosition(t.makerPositionHash, tv.qty, t.makerPrice, 1, block.number);
  says: futuresTrade records the maker's new position after the signature checks
  line: 492
  for:
  - what
- id: record-taker
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: recordNewPosition(t.takerPositionHash, tv.qty, t.makerPrice, 0, block.number);
  says: futuresTrade records the taker's new position after the signature checks
  line: 621
  for:
  - what
- id: reduce
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: updatePositionSize(t.takerInversePositionHash, safeSub(
  says: a signed trade also reduces an opposite position the trader already has
  line: 689
  for:
  - action
- id: close-direct
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: bytes32 positionHash = keccak256(this, msg.sender, futuresContract, side);
  says: closeFuturesPosition acts on the position of msg.sender and takes no signature
  lines:
  - 1348
  - 1354
  for:
  - action
  - evidence-2
  - justification
- id: close-settled
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: futuresContracts[futuresContract].closed == false && futuresContracts[futuresContract].expirationBlock !=
    0) throw;
  says: closeFuturesPosition is refused until the futures contract is settled
  line: 1352
  for:
  - action
  - justification
- id: force-release
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: bytes32 positionHash = keccak256(this, msg.sender, futuresContract, side);
  says: forceReleaseReserve is public, acts on the caller's own position and takes no signature
  lines:
  - 1243
  - 1251
  for:
  - evidence-2
- id: whose-reserve
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: EtherMium(exchangeContract).getReserve(baseToken, msg.sender),
  says: a trader's collateral is kept per user in the exchange contract
  line: 1360
  for:
  - whose
- id: create
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: uint256 capPrice) onlyAdmin returns (bytes32)
  says: an admin can create new futures contracts
  line: 141
  for:
  - what
- id: open-guard
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: block.number > futuresContracts[t.futuresContract].expirationBlock || futuresContracts[t.futuresContract].closed
    == true
  says: a trade needs a futures contract that is neither expired nor closed
  line: 362
  for:
  - notes
- id: dmex
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  has: // The DMEX Futures Contract
  says: the source names the contract as DMEX's
  line: 40
  for:
  - project
- id: exchange
  call: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  says: the exchange contract that keeps traders' balances
  fn: exchangeContract()(address)
  args: []
  is: '0xA0644484b8e3cF4900AFe4787F97978Ac79484Cc'
  for:
  - whose
- id: accepted
  call: '0xa0644484b8e3cf4900afe4787f97978ac79484cc'
  says: the exchange contract still lists this address as a futures contract
  fn: futuresContracts(address)(bool)
  args:
  - '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  is: 'true'
  for:
  - notes
- id: owner
  call: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  says: the owner, who passes onlyAdmin
  fn: owner()(address)
  args: []
  is: '0x95445852148540acB6FcB9e39856D15F1C416381'
  for:
  - notes
- id: owner-eoa
  code: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: the owner is an account without code
  is: empty
  for:
  - notes
- id: admin-live
  call: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  says: the account that sent the trade is still an admin
  fn: admins(address)(bool)
  args:
  - '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  is: 'true'
  for:
  - evidence-3
  - what
- id: admin-eoa
  code: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  says: that admin is an account without code
  is: empty
  for:
  - what
- id: admin-nonce
  nonce: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  min: 17342
  says: that admin key has sent transactions
  for:
  - what
- id: stranger
  call: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  says: futuresTrade reverts for a caller that is not an admin
  data: '0x9d52979c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000564a0ecf84fbf4004106238247a6e4bf34b55e4a000000000000000000000000564a0ecf84fbf4004106238247a6e4bf34b55e4a0000000000000000000000000000000000000000000000000000000000000000e4ff02ed071618b23caddf8bc9b32a35fb0e49854d4e6b34b737698ed2cff19f'
  reverts: true
  from: '0x000000000000000000000000000000000000c0de'
  for:
  - what
- id: admin-call
  call: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  says: the same call does not revert when the admin sends it
  data: '0x9d52979c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000564a0ecf84fbf4004106238247a6e4bf34b55e4a000000000000000000000000564a0ecf84fbf4004106238247a6e4bf34b55e4a0000000000000000000000000000000000000000000000000000000000000000e4ff02ed071618b23caddf8bc9b32a35fb0e49854d4e6b34b737698ed2cff19f'
  from: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  for:
  - what
- id: market
  call: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  says: 'the futures contract traded in the cited transaction is closed: expiry block 8,072,369, closed flag set'
  data: '0x4f5137f7e4ff02ed071618b23caddf8bc9b32a35fb0e49854d4e6b34b737698ed2cff19f'
  is: '0x54eef85d4fe169679ffb995c8721d748e09cf0b4ef4dd5ddf09148ea103f7e2600000000000000000000000000000000000000000000000000000000007b2cb100000000000000000000000000000000000000000000000000000006fc23ac000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004a817c80000000000000000000000000000000000000000000000000000000006fc23ac00'
  for:
  - evidence-3
  - what
- id: trade-tx
  tx: '0x2838f7e8752ae0ca7374861bdad36ce67b2a2e527f72d86934f9c097159e4ebb'
  to: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  ok: true
  says: an admin sent a trade here, in block 7,950,566
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  says: the contract holds no ETH
  fn: getEthBalance(address)(uint256)
  args:
  - '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  is: '0'
  for:
  - notes
- id: asset
  call: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  says: the asset of that futures contract is ETHUSD
  data: '0xd8b3829a54eef85d4fe169679ffb995c8721d748e09cf0b4ef4dd5ddf09148ea103f7e26'
  is: '0x00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064554485553440000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e68747470733a2f2f7777772e6269747374616d702e6e65742f6170692f76322f7469636b65722f6574687573642f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000046c6173740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  for:
  - what
- id: closed-guard
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  line: 362
  has: futuresContracts[t.futuresContract].closed == true
  says: a trade on a closed market stops, for every signer, before any signature is read
  for:
  - action
- id: fee-paid
  source: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  file: Exchange.sol
  line: 1184
  has: pam[0]); // send fee to feeAccount
  says: every trade credits its fee to the fee account in the exchange contract
  for:
  - what
  - justification

- id: fee-2019
  call: '0xa0644484b8e3cf4900afe4787f97978ac79484cc'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: '1325795899810000'
  at: 7987509
  says: the fee account's ETH balance in the exchange in 2019, at block 7,987,509
  for:
  - what
- id: fee-now
  call: '0xa0644484b8e3cf4900afe4787f97978ac79484cc'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: '1325795899810000'
  says: 'the same balance, unchanged, at the pinned block: no ETH trade fee is visible since 2019'
  for:
  - what
- id: can-create
  call: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  fn: createFuturesContract(bytes32,uint256,uint256,uint256)(bytes32)
  args:
  - '0x54eef85d4fe169679ffb995c8721d748e09cf0b4ef4dd5ddf09148ea103f7e26'
  - '30000000'
  - '20000000000'
  - '30000000000'
  from: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: '0xd01f27bb3205a3f152a2c37bf302bc9643e93cdc06817a1e6d9604eccf124484'
  says: 'the owner can still create a market: the call returns its id'
  for:
  - what
- id: fee-account
  call: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  fn: feeAccount()(address)
  is: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: the exchange fee account is 0x9544..., the owner
  for:
  - what
  - justification

- id: taker-fee
  call: '0x564a0ecf84fbf4004106238247a6e4bf34b55e4a'
  fn: takerFee()(uint256)
  is: 2500000000000000
  says: the taker fee is 0.25% at the block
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
- who: r-564a0ecf, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: it tells traders to trade out of any open position, but the only market the card names
    is closed, and a trade there stops for every signer (line 362); a holder closes such a position with closeFuturesPosition,
    a direct call that works before or after migrating. Say: call closeFuturesPosition in a settled market; trade
    out first only if a new market is running.; what-4: the card does not say that trading is dormant. The fee account''s
    ETH credit in the exchange has the same value at block  (the card was edited after this answer)'
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DMEX futures Exchange: only the owner or an admin sends futuresTrade, which recovers both traders''
    order signatures. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21 interim), as on the sibling
    exchange-d2a7dc13. Kept a candidate: only event logs list the other markets and open positions. Corrections
    by the reader on the refuter''s two objections: the action names closeFuturesPosition, a direct call, and the
    card says trading looks dormant (the fee account''s credit is unchanged since block 7,987,509).'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. DMEX futures Exchange: only the owner or an admin sends futuresTrade, which recovers both traders' order signatures. PQ-21 INFORMATIONAL, liveness, unf"
  claims: "71ed805b7321aac25b00a08be413892eb07a2fd229d69e2eccc19a9e777ef718"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner or admin sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the owner or admin earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "8bdaa7970706e959dbcf2308f4d57f81e8981e14db16ee2e6a44524e4efb37f5"

related: []
---

## What happens

An admin opens futures positions by sending both traders' signed orders. Every trade credits its fee to the exchange's fee account, the owner's account, so the admin's side earns the fee and can call the traders' wallets first. Trading looks dormant; an admin can still open a new market.

## Evidence

- [futuresTrade](https://etherscan.io/address/0x564a0ecf84fbf4004106238247a6e4bf34b55e4a#code) is admin-only and compares each recovered order signer with the maker and the taker.
- [closeFuturesPosition and forceReleaseReserve](https://etherscan.io/address/0x564a0ecf84fbf4004106238247a6e4bf34b55e4a#code) act on the caller's own position and take no signature.
- [A trade](https://etherscan.io/tx/0x2838f7e8752ae0ca7374861bdad36ce67b2a2e527f72d86934f9c097159e4ebb) sent by an admin; its market has since closed.

## Reviewer notes

### Mechanism

futuresTrade (lines 293-990) is onlyAdmin; batchFuturesTrade (1045-1064), also onlyAdmin, loops over it. It recovers the maker's and the taker's order signatures with ecrecover (369, 376) and compares each with the address named in the call; on a mismatch it logs INVALID_SIGNATURE and returns 0. After both pass it opens, increases or reduces the two positions, moving collateral in the exchange contract's per-user accounts. No ERC-1271 path. A trader whose account has real code recovers as zero, so its orders fail. The owner or an admin sends the call and its side earns the trading fee (every trade credits its fee to the fee account, the owner's account (checks fee-paid, fee-account)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The direct functions, closeFuturesPosition (1348, once the futures contract is settled) and forceReleaseReserve (1243, once it has expired and the exchange's inactivity period has passed), open nothing. State at the block: dormant as far as read. The futures contract of the cited trade expired at block 8,072,369 and is closed. The path can be reopened: the owner and the admin that sent that trade are accounts without code, an admin can create futures contracts, and the exchange contract still lists this address. Every trade credits its fee to the fee account, whose ETH credit in the exchange is the same at block 7,987,509 and at the block, so no ETH trade is visible in between; other collateral was not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call that opens a position: recordNewPosition is private and reached through futuresTrade or, for resizing, updatePositionSize; closeFuturesPosition and forceReleaseReserve only set the caller's position size to 0.
- Ruled out: a signature relied on earlier and checked later: the order signatures are checked in the same call that uses them.
- Ruled out: a fixed gas amount: the runtime code gives all remaining gas to each of its calls, the two recoveries included.
- Ruled out: a closed path: no function retires this contract, and an admin can create a futures contract.

### Questions

- Is any other futures contract created here still open, and does any trader still have an open position? Only event logs list them. The two traders of the cited trade have position size 0 in that futures contract at the block.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
