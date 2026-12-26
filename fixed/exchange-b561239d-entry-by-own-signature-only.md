---
id: exchange-b561239d-entry-by-own-signature-only
format: 2
title: DMEX futures traders with real code cannot trade or close positions early
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a trader with real code; the admin sends and its owner is paid 0.25%, so it calls that wallet first.'
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0xb561239d96ba2283bab9aabc3401828c05bdc753#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell traders to close open positions before their accounts take real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: maker-hash
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  line: 365
  has: 'makerOrderHash : keccak256(this, futuresContractHash, tradeAddresses[0], tradeValues[4], tradeValues[6],
    !takerIsBuying, tradeValues[0]),'
  says: the maker order hash includes the maker address named in the call
  for:
  - what
- id: taker-hash
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  line: 366
  has: 'takerOrderHash : keccak256(this, futuresContractHash, tradeAddresses[1], tradeValues[5], tradeValues[7],
    takerIsBuying, tradeValues[1]),'
  says: the taker order hash includes the taker address named in the call
  for:
  - what
- id: maker-sig
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  lines:
  - 401
  - 405
  has: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", t.makerOrderHash), v[0], rs[0], rs[1]) != t.maker)
  says: futuresTrade recovers the maker signature with ecrecover and compares it with the named maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker-sig
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  lines:
  - 408
  - 412
  has: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", t.takerOrderHash), v[1], rs[2], rs[3]) != t.taker)
  says: futuresTrade recovers the taker signature with ecrecover and compares it with the named taker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reject-sig
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  lines:
  - 402
  - 405
  has: emit LogError(uint8(Errors.INVALID_SIGNATURE), t.makerOrderHash, t.takerOrderHash); return 0;
  says: a signature mismatch emits an error and returns 0 without trading
  for:
  - what
- id: only-admin
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  lines:
  - 252
  - 255
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: the admin check refuses callers other than the owner or an admin
  for:
  - evidence-1
  - justification
  - what
- id: admin-gate
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  line: 334
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: futuresTrade carries the onlyAdmin modifier
  for:
  - evidence-1
  - justification
  - what
- id: set-admin
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  lines:
  - 247
  - 248
  has: function setAdmin(address admin, bool isAdmin) onlyOwner
  says: the owner can add or remove admins
  for:
  - notes
- id: create-contract
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  line: 148
  has: function createFuturesContract(bytes32 asset, uint256 expirationBlock, uint256 floorPrice, uint256 capPrice,
    uint256 multiplier, uint256 fundingRate) onlyAdmin returns (bytes32)
  says: the owner or an admin can create a futures contract
  for:
  - notes
- id: closes-position
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  lines:
  - 590
  - 591
  has: updatePositionSize(t.makerInversePositionHash, safeSub(retrievePosition(t.makerInversePositionHash)[0], tv.qty),
    0);
  says: a futuresTrade against the maker's opposite position reduces or closes that open position
  for:
  - justification
  - what
  - notes
- id: closes-taker
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  lines:
  - 717
  - 718
  has: updatePositionSize(t.takerInversePositionHash, safeSub(retrievePosition(t.takerInversePositionHash)[0], tv.qty),
    0);
  says: the same trade reduces or closes the taker's opposite open position
  for:
  - what
  - notes
- id: trade-before-expiry
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  line: 394
  has: if (block.number > futuresContracts[t.futuresContract].expirationBlock
  says: futuresTrade fills nothing once the market has expired, closed or broken
  for:
  - notes
- id: close-after-settle
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  line: 1451
  has: if (futuresContracts[futuresContract].closed == false && futuresContracts[futuresContract].expirationBlock != 0)
    throw;
  says: closeFuturesPosition reverts until the market has been settled
  for:
  - justification
  - what
  - notes
- id: release-after-period
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  line: 1325
  has: DMEX_Base(exchangeContract).getInactivityReleasePeriod()) > block.number) throw;
  says: forceReleaseReserve reverts until the inactivity period after the market's expiry has passed
  for:
  - justification
  - what
  - notes
- id: close-direct
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  lines:
  - 1442
  - 1445
  has: closeFuturesPositionInternal(futuresContract, side, msg.sender, 0);
  says: closeFuturesPosition acts on the caller's own position by a direct call
  for:
  - what
- id: release-direct
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  line: 1327
  has: bytes32 positionHash = keccak256(this, msg.sender, futuresContract, side);
  says: forceReleaseReserve acts on the caller's own position by a direct call
  for:
  - what
- id: dmex-name
  source: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  file: Exchange.sol
  line: 43
  has: // The DMEX Futures Contract
  says: the verified source calls this the DMEX futures contract
  for:
  - notes
- id: owner-call
  call: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  fn: owner()(address)
  is: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: the owner at the block is 0x9544…6381
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: 921
  says: the owner's key has sent 921 transactions
  for:
  - evidence-2
  - justification
  - what
- id: owner-admin
  call: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  fn: admins(address)(bool)
  args:
  - '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: true
  says: the owner holds the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-call
  call: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  fn: futuresTrade(uint8[2],bytes32[4],uint256[8],address[2],bool,bytes32)(uint256)
  args:
  - - 0
    - 0
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
  - - '0x0000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000002'
  - false
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  reverts: true
  says: a caller other than the owner or an admin is refused by futuresTrade
  for:
  - what
- id: owner-trade
  call: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  fn: futuresTrade(uint8[2],bytes32[4],uint256[8],address[2],bool,bytes32)(uint256)
  args:
  - - 0
    - 0
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
  - - '0x0000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000002'
  - false
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: 0
  says: the owner passes the admin check and reaches the trade body
  for:
  - what
- id: no-1271
  bytecode: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: no-proxy
  storage: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: base-exchange
  call: '0xb561239d96ba2283bab9aabc3401828c05bdc753'
  fn: exchangeContract()(address)
  is: '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  says: the base exchange holding user balances is 0x1059…063d
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 74 recoveries here, the last at block 8,407,257 in August 2019
  for:
  - action
  - evidence-3
  - what
- id: "rate"
  call: "0xb561239d96ba2283bab9aabc3401828c05bdc753"
  fn: "takerFee()(uint256)"
  is: "2500000000000000"
  says: "the taker fee is 0.25% at the block"
  for:
  - what
  - justification
- id: "fee-to"
  call: "0xb561239d96ba2283bab9aabc3401828c05bdc753"
  fn: "feeAccount()(address)"
  is: "0x95445852148540acb6fcb9e39856d15f1c416381"
  says: "the fee goes to the owner's account"
  for:
  - what
  - justification
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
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
- who: r-b561239d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DMEX Exchange 0xb561239d: futuresTrade (Exchange.sol 327-334) is onlyAdmin and recovers the maker''s
    and taker''s ECDSA signatures (lines 401, 408) against the named parties with no ERC-1271. A maker or taker
    whose account takes real code can no longer trade; futuresTrade never calls them before the check, so their
    code cannot run first to vouch: unfixed: no-vouch. PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL,
    liveness; trading is dormant since block 8,407,257 (2019) but the owner can still add admins and create futures
    contracts; settled positions close by direct calls; the contract holds 0 ETH. Refuter r-b561239d agreed with
    no objection.'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: futuresTrade is onlyAdmin and recovers both maker and taker signatures with ecrecover (401, 408), no ERC-1271, the admin sends and never calls the signers before the check, so unfixed: no-vouch; positions close by direct calls and the contract holds 0 ETH."
  claims: "dc0faf650da0011885fbe8acc5da6a3b3c3df9cbcea0515867d13dc98379ee58"
- who: "skylenet:T-01a29f53-7e13-7620-a29b-eccc64596a0a, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: futuresTrade (onlyAdmin) recovers each trader against the named party (401, 408) and also closes open positions (590, 717); direct exits wait for settlement (1451) or the release period (1325): PQ-16"
  claims: "cbb9f4d7f07e86a85837ec4e4ad92ab606ddcbbab4245deb5b089ad31d718bf4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends the call and its owner is paid 0.25%, so it calls the trader's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The admin sends the call and its owner is paid 0.25%, so by the sender ruling it can call the trader's wallet first: covered."
  claims: "48a9a87cc314b12a99f4d2eaacf7939938122f23db013ce51b288170448877ae"
related: []
---

## What happens

Futures trades fill only when both ECDSA signatures recover to the named traders. Trading is dormant since 2019. The admin sends the call and its owner is paid 0.25%, so it loses if the signature fails and can call the trader's wallet first, which vouches.

## Evidence

- The [verified source](https://etherscan.io/address/0xb561239d96ba2283bab9aabc3401828c05bdc753#code) recovers both order signatures with ECDSA against the named maker and taker, and only the owner or an admin can call futuresTrade.
- [The owner](https://etherscan.io/address/0x95445852148540acb6fcb9e39856d15f1c416381) is an account without code (nonce 921) and holds the admin role, so the admin side is live.
- [The census table](https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv) records 74 recoveries here, the last at block 8,407,257 in August 2019.

## Reviewer notes

### Mechanism

futuresTrade (lines 327-334) is onlyAdmin (line 253). It hashes each order with this contract, the market, the party, amount, price, side and nonce (365-366), recovers each signature with ecrecover over the signed-message hash (401, 408) and returns 0 unless it equals the maker or taker named in the call. It never calls the maker or taker. The admin sends the call and its owner is paid 0.25%, so it loses by a failure and can call the trader's wallet first, whose code vouches. A trade against a party's opposite position reduces or closes it (590 and 717, twins at 843 and 966), so a trader with real code cannot close an open position before the market ends. The direct exits come later: closeFuturesPosition (1442-1451) once the market is settled, forceReleaseReserve (1321-1328) once the inactivity period after expiry has passed. No proxy, no upgrade function. The census records 74 recoveries, the last at block 8,407,257 (2019).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: ecrecover is called directly (401, 408) and the runtime code holds no isValidSignature selector.
- Ruled out: a fixed gas amount: both recoveries forward all remaining gas (GAS then CALL), so the price alone does not stop them.
- Ruled out: entry only: the signed trade also closes a position the trader holds, and before settlement no direct call does; futuresTrade and batchFuturesTrade (1139) are both onlyAdmin.
- Ruled out: funds locked for good: the later direct exits pay, the contract holds no ETH at the block, and user balances sit in the DMEX base exchange at 0x1059…063d; impact liveness.
- Ruled out: a closed path: the owner, an account without code with nonce 921, holds the admin role and can set admins (247-248) and create markets (148); dormant, not closed.
- Ruled out: another copy: this address holds its own owner and exchange state (owner() and exchangeContract() at the block).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: moved from PQ-21 to PQ-16, like DMEX_Trading at dmex-trading-ab851380: a trade also closes a position (#4623).
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
