---
id: unicorncontract-500bdb15-entry-by-own-signature-only
format: 2
title: Unicorn market makers whose accounts take real code can no longer place orders
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves its own account to real code; its signed orders then stop filling.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x500bdb15c836cd6562c8624b7441fef6eca5786a'
  name: UnicornContract
  code: verified
  code_url: https://etherscan.io/address/0x500bdb15c836cd6562c8624b7441fef6eca5786a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 636
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell traders that orders signed by an account that moves to real code stop filling; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: trade
  source: '0x500bdb15c836cd6562c8624b7441fef6eca5786a'
  file: UnicornContract.sol
  line: 744
  has: ecrecover(keccak256(keccak256("bytes32 Order hash"), keccak256(hash)), v, r, s) == user &&
  says: an order fills only if its signature recovers to its maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nopause
  source: '0x500bdb15c836cd6562c8624b7441fef6eca5786a'
  file: UnicornContract.sol
  line: 741
  has: uint nonce, address user, uint8 v, bytes32 r, bytes32 s, uint amount) external {
  says: trade carries no pause modifier
  for:
  - evidence-1
  - what
- id: noorder
  selector: '0x500bdb15c836cd6562c8624b7441fef6eca5786a'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  absent: true
  says: the code has no function that posts an order on chain
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x500bdb15c836cd6562c8624b7441fef6eca5786a'
  fn: isGamePaused()(bool)
  is: true
  says: the game is paused at the block
  for:
  - what
- id: filltx
  tx: '0x83fa2f73b7d0fd14704cd94d6aa5cd40a4968060a1e2bf0ba1639ef5bebe46d3'
  to: '0x500bdb15c836cd6562c8624b7441fef6eca5786a'
  ok: true
  says: a signed order was filled through trade
  for:
  - evidence-2
- id: ethout
  source: '0x500bdb15c836cd6562c8624b7441fef6eca5786a'
  file: UnicornContract.sol
  line: 825
  has: function transferEthersToDividendManager(uint _value) onlyManager public {
  says: only the manager moves the ETH held here, to the dividend manager
  for:
  - whose
- id: manager
  call: '0x10cc060f6f9b2e5dcdb23f1361e4b368a7daec73'
  fn: managerAddress()(address)
  is: '0x45e044ed9bf130eafafa8095115eda69fc3b0d20'
  says: the management contract names an EOA as manager
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x500bdb15c836cd6562c8624b7441fef6eca5786a'
  is: 352493750000000000
  says: the contract holds 0.3525 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-500bdb15, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Unicorn market (verified UnicornContract): trade fills a token order only if its ECDSA signature
    recovers the maker named in it (lines 741-744), and no function posts an order on chain; no ERC-1271 path. A
    maker whose account takes real code can no longer place orders: a migration notice (PQ-21), re-rated from the
    old LOW to INFORMATIONAL, impact liveness. The game is paused but trading has no pause check. The 0.35 ETH is
    operator revenue, moved only by the manager (an account with no code). The refuter agreed. Read by the reader;
    no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade (UnicornContract.sol:741-747) fills only if ecrecover of the order hash equals the maker, with no pause modifier, no order-posting function and no ERC-1271 path; the cited tx calls trade."
  claims: "527b3a26b9023bfe0afd0c58b86f636e7cfc7500468324c2ad9675feba809518"
related: []
---

## What happens

The Unicorn market fills a token order only if its ECDSA signature recovers to the maker named in it, and no function posts an order on chain. A maker whose account takes real code can no longer place orders; an EIP-7702 delegation keeps working. The game is paused, but trading has no pause check.

## Evidence

- [trade](https://etherscan.io/address/0x500bdb15c836cd6562c8624b7441fef6eca5786a#code) requires ecrecover of the order hash to return the maker, and has no pause check.
- [A filled signed order](https://etherscan.io/tx/0x83fa2f73b7d0fd14704cd94d6aa5cd40a4968060a1e2bf0ba1639ef5bebe46d3) calling trade.

## Reviewer notes

### Mechanism

trade (UnicornContract.sol, lines 741-752) hashes the order with the balances contract address and requires ecrecover of the prefixed hash to equal the user named in the call, then moves tokens between taker and maker through the balances contract or trusted tokens (tradeBalances, lines 767-796). There is no function that stores an order on chain and no ERC-1271 path, so a maker can only enter the market by its own ECDSA signature. The taker acts by its own call. trade carries no whenNotPaused modifier, so the management contract's pause (true at the block) does not close it. The ETH held here comes from unicorn creation payments; only the manager moves it, to the dividend manager (lines 825-830). The management contract's owner and manager is one EOA (no code, nonce 582) and its code has unpause().

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct order path (signed-shortcut-lost): the code has no order(...) function and no other function places a token order; sellUnicorn sells a unicorn, a different act.
- Ruled out: an ERC-1271 path for makers with code: trade has none (line 744).
- Ruled out: a signature checked later after another party relied on it: the order is checked in the same call that fills it, and no cancel exists.
- Ruled out: the maker's funds: they sit in the balances contract, not here; this contract's ETH is the operator's, moved only by the manager.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
