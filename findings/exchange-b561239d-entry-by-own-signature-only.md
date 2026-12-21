---
id: exchange-b561239d-entry-by-own-signature-only
format: 2
title: DMEX futures traders whose accounts take real code can no longer trade
status: confirmed
severity: INFORMATIONAL
justification: Works until a maker or taker moves its account to real code; the admin submits the trade, so the
  signer cannot vouch.
category: migration-notice
pattern: PQ-21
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
unfixed: no-vouch
action: Tell makers and takers to finish trading here before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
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
related: []
---

## What happens

Trades fill only when both ECDSA signatures recover to the named parties. An admin submits it: a maker or taker whose account takes real code cannot trade or vouch in that call; warming does not help. Trading is dormant since 2019; settled positions close directly, and an EIP-7702 delegation works.

## Evidence

- The [verified source](https://etherscan.io/address/0xb561239d96ba2283bab9aabc3401828c05bdc753#code) recovers both order signatures with ECDSA against the named maker and taker, and only the owner or an admin can call futuresTrade.
- [The owner](https://etherscan.io/address/0x95445852148540acb6fcb9e39856d15f1c416381) is an account without code (nonce 921) and holds the admin role, so the admin side is live.
- [The census table](https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv) records 74 recoveries here, the last at block 8,407,257 in August 2019.

## Reviewer notes

### Mechanism

futuresTrade (Exchange.sol lines 327-334) carries the onlyAdmin modifier (line 253: msg.sender != owner && !admins[msg.sender]). makerOrderHash (line 365) hashes this contract, the futures contract, the maker, amount, price, side and nonce; takerOrderHash (line 366) the taker. Lines 401 and 408 recover each signature with ecrecover over the Ethereum-signed-message hash and return 0 with LogError(INVALID_SIGNATURE) unless it equals the maker or taker named in the call. No ERC-1271 call exists. futuresTrade never calls the maker or taker; it calls DMEX_Base at exchangeContract for balances and reserves. Under EIP-8151 a maker or taker whose account has real code recovers nothing, so the trade returns 0. The amended vouch cannot be set in the admin's transaction: the signer's code does not run before the check. closeFuturesPosition (lines 1442-1445) and forceReleaseReserve (lines 1321-1328) act on msg.sender directly, so positions need no signature. The contract is not a proxy and has no upgrade function. The census records 74 recoveries, last at block 8,407,257 (2019).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: the code calls ecrecover directly (lines 401, 408) and the runtime code holds no isValidSignature selector.
- Ruled out: a fixed gas amount on the recovery: the two calls to the precompile at address 1 forward all remaining gas (GAS then CALL in the runtime code), so the new price alone does not stop them.
- Ruled out: a direct path that places a trade: futuresTrade (line 334) and batchFuturesTrade (line 1139) both carry onlyAdmin, and no function places or fills an order for the caller.
- Ruled out: funds locked by this contract's signature check: the contract holds no ETH at the block; settled positions close by a direct call (closeFuturesPosition, lines 1442-1445), forceReleaseReserve (lines 1321-1328) acts on msg.sender, and user balances sit in the DMEX base exchange at 0x1059…063d.
- Ruled out: a closed path: the owner is an account without code with nonce 921, holds the admin role, and can set admins and create futures contracts (setAdmin lines 247-248; createFuturesContract line 148); dormant, not closed.
- Ruled out: the amended text covering the card: the maker and taker sign and are the ones who lose, but the admin sends the transaction and futuresTrade does not call the maker or taker, so their code cannot have run first to vouch; warming changes only the recovery's price, not the empty result.
- Ruled out: another copy of the code: the row counts one address running it, and this address holds its own owner and exchange state (owner() and exchangeContract() at the block).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
