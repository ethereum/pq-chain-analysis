---
id: dappdex-ec3d7968-signed-shortcut-lost
format: 2
title: DAppDEX makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: A maker loses only the signed way, and only by moving its account to real code; posting on chain
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec3d7968b0d3fff0a074668e08eb56c5e6d38b21'
  name: DAppDEX
  code: verified
  code_url: https://etherscan.io/address/0xec3d7968b0d3fff0a074668e08eb56c5e6d38b21#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9a156f934c3542ef6a4443ce9a91d2d768fc01c1'
value:
  usd: 550
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers that signed orders stop once their account takes real code; posting the order on chain with
  order() keeps working.
evidence_level: source
checks:
- id: recover-trade
  source: '0xec3d7968b0d3fff0a074668e08eb56c5e6d38b21'
  file: DAppDEX.sol
  line: 408
  has: (orders[user][hash] || ecrecover(
  says: trade accepts an order posted on chain or one whose ECDSA signer equals the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trade-move
  source: '0xec3d7968b0d3fff0a074668e08eb56c5e6d38b21'
  file: DAppDEX.sol
  line: 412
  has: tradeBalances(tokenBuy, amountBuy, tokenSell, amountSell, user, amount);
  says: once the order is accepted, trade moves the maker's and the taker's balances
  for:
  - what
- id: order-fn
  source: '0xec3d7968b0d3fff0a074668e08eb56c5e6d38b21'
  file: DAppDEX.sol
  lines:
  - 399
  - 402
  has: orders[msg.sender][hash] = true;
  says: order() posts the caller's own order on chain without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0xec3d7968b0d3fff0a074668e08eb56c5e6d38b21'
  file: DAppDEX.sol
  line: 429
  has: if (!(orders[msg.sender][hash] || ecrecover(
  says: cancelOrder accepts an order posted on chain by the caller or signed by it
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xec3d7968b0d3fff0a074668e08eb56c5e6d38b21'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xec3d7968b0d3fff0a074668e08eb56c5e6d38b21'
  has: 20c13b0b
  absent: true
  says: the code never asks an account through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: deposit
  source: '0xec3d7968b0d3fff0a074668e08eb56c5e6d38b21'
  file: DAppDEX.sol
  line: 319
  has: tokens[0][receiver] = safeAdd(tokens[0][receiver], msg.value);
  says: ETH sent to the contract is credited to its sender
  for:
  - whose
- id: fee-account
  call: '0xec3d7968b0d3fff0a074668e08eb56c5e6d38b21'
  fn: feeAccount()(address)
  args: []
  is: '0x9a156f934c3542ef6a4443ce9a91d2d768fc01c1'
  says: the fee account is 0x9a15...01c1
  for:
  - whose
- id: fee-bal
  call: '0xec3d7968b0d3fff0a074668e08eb56c5e6d38b21'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x9a156f934c3542ef6a4443ce9a91d2d768fc01c1'
  is: '181713262293611616'
  says: the fee account's internal ETH balance is 0.1817 ETH
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xec3d7968b0d3fff0a074668e08eb56c5e6d38b21'
  is: '304659298310127366'
  says: the contract holds 0.3047 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ec3d7968, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DAppDEX: it fills a maker''s order if the maker posted it with order() or signed it (ECDSA, no
    ERC-1271); a maker with real code loses only the signed orders and the signed cancel, and order() with its on-chain
    cancel does the same act by a direct call, so PQ-19, re-rated from the old LOW to INFORMATIONAL. withdraw needs
    no signature. The refuter agreed.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade and cancelOrder accept a posted order or an ECDSA signature by the maker (DAppDEX.sol:408, 429); order() posts without signature (399-402); no ERC-1271 selector"
  claims: "3f7ab5842ab7f9da7635c479db39b4451408583d5ce2dfd890de15b3fb7f3209"
related: []
---

## What happens

DAppDEX, an exchange, fills a maker's order if the maker posted it on chain or signed it with ECDSA. A maker whose account takes real code can no longer sign orders or cancel by signature; an EIP-7702 delegation keeps working, and posting on chain still does.

## Evidence

- [trade](https://etherscan.io/address/0xec3d7968b0d3fff0a074668e08eb56c5e6d38b21#code) fills an order posted on chain or one whose ECDSA signer is the maker; the code never asks the maker's account.
- [order](https://etherscan.io/address/0xec3d7968b0d3fff0a074668e08eb56c5e6d38b21#code) posts the caller's own order on chain without a signature, and cancelOrder accepts an order posted that way.

## Reviewer notes

### Mechanism

trade (DAppDEX.sol, lines 405-415) hashes the order with the maker's address and accepts it if orders[user][hash] is set or the ECDSA signer of the prefixed hash equals the maker (line 408); tradeBalances (line 412) then moves the maker's and the taker's internal balances. order (lines 399-403) sets orders[msg.sender][hash] for the caller without a signature. cancelOrder (line 429) uses the same test with the caller as maker, so a maker with real code that signed an order off chain can still cancel it by first posting the same order with order(). Under EIP-8151 the recovery returns no address for an account with real code, so its signed orders are refused; a delegated account still recovers. Neither ERC-1271 selector is in the code. At the block the contract holds 0.3047 ETH, of which 0.1817 ETH is the fee account's internal balance; deposits are credited to their senders (line 319). The owner and fee account is the same address, which has code; its owner functions (agents, token whitelist) do not touch the signature path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for makers with code: neither isValidSignature selector is in the code, and trade and cancelOrder have no such branch.
- Ruled out: a fixed gas amount for the recovery: the study's scan found no constant gas for the three recoveries in this code (solc 0.4.25).
- Ruled out: a signature another party holds and acted on: the order is checked in the same call that fills it, and the maker can cancel it by posting it with order() and calling cancelOrder.
- Ruled out: funds locked by the 2,300-gas ETH withdrawal (withdraw, lines 373-377, uses transfer): this does not depend on the signature path, and the maker's direct paths (order, withdrawToken) need no signature.
- Ruled out: copies: the dossier lists no other address with this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
