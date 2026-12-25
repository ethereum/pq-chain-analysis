---
id: nescrowexchangeservice-ae64963f-entry-by-own-signature-only
format: 2
title: Depositors whose accounts take real code cannot trade or transfer here
status: confirmed
severity: INFORMATIONAL
justification: Works until a depositor moves its account to real code; an admin sends the signed calls, so the depositor
  cannot vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3'
  name: NescrowExchangeService
  code: verified
  code_url: https://etherscan.io/address/0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell depositors to finish signed trades and transfers before moving their accounts to real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: trade-gate
  source: '0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3'
  file: NescrowExchangeService.sol
  lines:
  - 45
  - 48
  has: require(msg.sender == owner || admins[msg.sender]);
  says: onlyAdmin admits only the owner or an admin
  for:
  - evidence-2
  - justification
  - what
- id: trade-maker
  source: '0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3'
  file: NescrowExchangeService.sol
  line: 280
  has: == addresses[0]);
  says: trade requires the maker's ecrecover signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trade-taker
  source: '0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3'
  file: NescrowExchangeService.sol
  line: 287
  has: == addresses[1]);
  says: trade requires the taker's ecrecover signature
  for:
  - evidence-1
  - what
- id: trade-tips
  source: '0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3'
  file: NescrowExchangeService.sol
  line: 321
  has: ) external onlyAdmin {
  says: tradeWithTips is onlyAdmin
  for:
  - evidence-2
  - what
- id: transfer-sig
  source: '0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3'
  file: NescrowExchangeService.sol
  line: 138
  has: == fromUser);
  says: transfer requires the depositor's ecrecover signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tips-sig
  source: '0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3'
  file: NescrowExchangeService.sol
  line: 123
  has: == fromUser);
  says: transferTips requires the depositor's ecrecover signature
  for:
  - evidence-1
  - what
- id: wadmin-sig
  source: '0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3'
  file: NescrowExchangeService.sol
  line: 150
  has: == user);
  says: withdrawByAdmin requires the depositor's ecrecover signature
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3'
  file: NescrowExchangeService.sol
  line: 159
  has: function withdraw(address token, uint256 amount) external {
  says: withdraw pays the caller its own balance directly
  for:
  - evidence-3
  - what
- id: withdraw-lock
  source: '0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3'
  file: NescrowExchangeService.sol
  line: 162
  has: require(tradesLocked[msg.sender] > block.number);
  says: withdraw needs the caller to have locked trades
  for:
  - evidence-3
  - what
- id: lock-set
  source: '0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3'
  file: NescrowExchangeService.sol
  line: 242
  has: tradesLocked[user] = block.number + 20000;
  says: tradesLock opens the window for the caller
  for:
  - evidence-3
  - what
- id: send
  source: '0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3'
  file: NescrowExchangeService.sol
  line: 190
  has: return user.send(toTokenAmount(address(0), amount));
  says: ETH leaves by send
  for:
  - notes
- id: no-1271
  selector: '0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
- id: no-1271-legacy
  selector: '0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
- id: code
  code: '0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3'
  is: contract
  bytes: 11798
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 5 recoveries on this code, the last at block 7,019,995
  for:
  - notes
- id: "rate"
  call: "0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3"
  fn: "makerFeeRate()(uint256)"
  is: "0"
  says: "the maker fee rate is 0 at the block"
  for:
  - what
  - justification
- id: "rate-taker"
  call: "0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3"
  fn: "takerFeeRate()(uint256)"
  is: "0"
  says: "the taker fee rate is 0 at the block"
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
- who: r-ae64963f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NescrowExchangeService 0xae64963f: trade (NescrowExchangeService.sol 266-314) and tradeWithTips (316-370)
    are onlyAdmin (45-48) and require ecrecover of the maker (280) and taker (287) order signatures; transfer (132-143),
    transferTips (117-130) and withdrawByAdmin (145-157) are onlyAdmin and require the depositor''s ecrecover (138,
    123, 150). PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL, liveness: a depositor whose account
    takes real code cannot trade or transfer; an admin sends those calls and the depositor''s account is never called
    before the checks, so the depositor cannot vouch; unfixed: no-vouch (lead ruling #4197). withdraw (159-167)
    pays the caller its own balance after tradesLock (162, 242) without a signature, a different act; ETH leaves
    by send (190). No ERC-1271 path; contract holds 0 ETH. Refuter r-ae64963f agreed; draft and refute written in
    the reader session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source checks at the block: the signed functions are onlyAdmin and recover the maker, taker or depositor with ecrecover, the direct withdraw needs tradesLock and pays the caller's own balance, there is no ERC-1271 path, and 0 ETH is held."
  claims: "4b8be89de867d850711f3f2ae9a45ffac1a70ab28e0b66036fef03be087e9638"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. An admin sends the call and earns nothing: both fee rates are 0, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "615415e04ee12a2a729a5911eca812edd8446c5b354945c8006d342588166a60"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade-gate, rate and rate-taker show an admin sends every signed call and both fee rates are 0, so it earns nothing: no-vouch holds"
  claims: "615415e04ee12a2a729a5911eca812edd8446c5b354945c8006d342588166a60"
related: []
---

## What happens

trade and tradeWithTips settle two signed orders and are onlyAdmin. transfer, transferTips and withdrawByAdmin move a depositor's balance on the depositor's ECDSA signature. An admin sends those calls, so a depositor with real code cannot vouch; withdraw still pays its own balance after tradesLock.

## Evidence

- [NescrowExchangeService.sol](https://etherscan.io/address/0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3#code) recovers the maker and taker with ecrecover in trade and the depositor in transfer, transferTips and withdrawByAdmin; no ERC-1271 path.
- [trade](https://etherscan.io/address/0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3#code) and the other signed functions are onlyAdmin: the owner or an admin sends them, not the depositor.
- [withdraw](https://etherscan.io/address/0xae64963f1e6aa5ab9e186c9e35947e52bb434ff3#code) pays the caller its own balance after tradesLock without a signature, so a depositor with real code keeps that exit.

## Reviewer notes

### Mechanism

trade (NescrowExchangeService.sol 266-314) is onlyAdmin (45-48: msg.sender == owner || admins[msg.sender]) and requires ecrecover of the maker's order hash to equal addresses[0] (280) and of the taker's to equal addresses[1] (287); tradeWithTips (316-370) does the same (332, 341). transfer (132-143), transferTips (117-130) and withdrawByAdmin (145-157) are onlyAdmin and require ecrecover to equal fromUser (138, 123) or user (150). Neither ERC-1271 selector is in the runtime code. withdraw (159-167) pays the caller its own balance (163-165) after tradesLocked[msg.sender] > block.number (162), which tradesLock sets for the caller only (240-242); ETH leaves by user.send (190), a 2,300-gas transfer. Only an admin can send the signed calls. Trading fees would go to feeAddress, but both rates are 0 at the block, and withdrawals and transfers have none, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. The contract holds 0 ETH at the block. The census records 5 recoveries on this code, the last at block 7,019,995.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for depositors with real code: the runtime code has neither isValidSignature selector and every check recovers with ecrecover only.
- Ruled out: a direct call for the signed trade or transfer: trade, tradeWithTips, transfer, transferTips and withdrawByAdmin are onlyAdmin (45-48) and no other function trades or transfers a balance.
- Ruled out: withdraw replaces the signed paths: it requires the caller to have called tradesLock (162, 242) and pays only the caller's own balance (163-165), not a trade or a transfer to another user.
- Ruled out: the depositor is called first: every signed function checks ecrecover before moving a balance and never calls the depositor's account.
- Ruled out: a fixed or tight gas amount: ecrecover is called with all remaining gas (123, 138, 150, 280, 287).
- Ruled out: a closed path: the contract is not a proxy and has no pause; the census records 5 recoveries, the last at block 7,019,995.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's sender ruling of 2026-12-23: an admin sends the call and earns nothing: both fee rates are 0, so it stays no-vouch.
