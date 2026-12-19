---
id: pex-cc152ba5-signed-shortcut-lost
format: 2
title: PEX exchange makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a maker that moves its account to real code; it can still post orders on chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc152ba543a3942a07e488a29702ca1cb40ea7e6'
  name: PEX
  project: playmarket
  code: verified
  code_url: https://etherscan.io/address/0xcc152ba543a3942a07e488a29702ca1cb40ea7e6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9a055d54bbbba6011b7602390dd6c1a1e333f76f'
value:
  usd: 632
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell depositors to withdraw their ETH before their accounts take real code; after that, post orders with
  order().
evidence_level: source
checks:
- id: signed-order
  source: '0xcc152ba543a3942a07e488a29702ca1cb40ea7e6'
  file: PEX.sol
  line: 335
  has: (orders[user][hash] || ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)),v,r,s)
    == user)
  says: trade accepts an order stored on chain or one whose ECDSA signature recovers the maker
  for:
  - evidence-1
  - justification
  - what
- id: onchain-order
  source: '0xcc152ba543a3942a07e488a29702ca1cb40ea7e6'
  file: PEX.sol
  lines:
  - 326
  - 330
  has: orders[msg.sender][hash] = true;
  says: order() lets a maker store its order on chain by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xcc152ba543a3942a07e488a29702ca1cb40ea7e6'
  file: PEX.sol
  lines:
  - 271
  - 276
  has: msg.sender.transfer(amount);
  says: withdraw pays the caller's ETH balance with transfer (2,300 gas)
  for:
  - action
  - evidence-2
  - what
- id: deposits
  source: '0xcc152ba543a3942a07e488a29702ca1cb40ea7e6'
  file: PEX.sol
  line: 261
  has: tokens[0][receiver] = safeAdd(tokens[0][receiver], msg.value);
  says: ETH sent here is credited to its depositor
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcc152ba543a3942a07e488a29702ca1cb40ea7e6'
  is: 350020883205100828
  says: the contract holds 0.35 ETH
  for:
  - whose
- id: fee-account
  call: '0xcc152ba543a3942a07e488a29702ca1cb40ea7e6'
  fn: feeAccount()(address)
  is: '0x5806ddcc0e2614376832a936382f28b705d3b4d9'
  says: the exchange's fee account
  for:
  - whose
- id: fee-balance
  call: '0xcc152ba543a3942a07e488a29702ca1cb40ea7e6'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x5806ddcc0e2614376832a936382f28b705d3b4d9'
  is: 15990279426743445
  says: the fee account is credited 0.016 ETH of the 0.35 ETH held; the rest is credited to other accounts
  for:
  - whose
- id: last-trade
  tx: '0x2ca8f89168c0a62f71380ab145377c262227e447043578190968162cb633434e'
  to: '0xcc152ba543a3942a07e488a29702ca1cb40ea7e6'
  ok: true
  says: a trade on this exchange in block 10,462,884 (15 July 2020), its latest on Blockscout
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0xcc152ba543a3942a07e488a29702ca1cb40ea7e6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - notes
- id: team
  source: '0xcc152ba543a3942a07e488a29702ca1cb40ea7e6'
  file: PEX.sol
  line: 174
  has: PlayMarket 2.0 Exchange
  says: the verified source names the contract PlayMarket 2.0 Exchange
  for:
  - project
  - what
- id: r-order
  source: '0xcc152ba543a3942a07e488a29702ca1cb40ea7e6'
  file: PEX.sol
  lines:
  - 326
  - 330
  has: orders[msg.sender][hash] = true;
  says: order() stores the caller's order with no signature
  for:
  - notes
- id: r-fee-make
  call: '0xcc152ba543a3942a07e488a29702ca1cb40ea7e6'
  fn: getFeeMake(uint256)(uint256)
  args:
  - 0
  is: 1000000000000000
  says: the default maker fee is 0.1%, 0 on 1 wei
  for:
  - notes
- id: r-fee-take
  call: '0xcc152ba543a3942a07e488a29702ca1cb40ea7e6'
  fn: getFeeTake(uint256)(uint256)
  args:
  - 0
  is: 2000000000000000
  says: the default taker fee is 0.2%, 0 on 1 wei
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cc152ba5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: not funds-locked; a maker with code can move its whole ETH balance without a signature
    by order() (ETH for ETH, amountBuy 1 wei) filled by a second account it controls, which then withdraws; impact
    should be liveness, as PQ-19 says nothing is locked (the card was edited after this answer)'
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PEX, PlayMarket''s exchange (verified): a trade fills when the maker posted the order on chain
    with order() or signed it with ECDSA (no ERC-1271). A maker whose account takes real code loses only the signed
    path: a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. The refuter objected to impact
    funds-locked: although withdraw pays ETH with a 2,300-gas transfer, a maker with code can still move its balance
    without a signature, by posting an ETH-for-ETH order with order() that a second account of its own fills (on
    1 wei both fees round to zero) and then withdraws. The reader agreed and set impact liveness, with the refuter''s
    checks, and reworded ''no trade since July 2020'' to the latest known trade.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade (PEX.sol:335) accepts orders[user][hash] or an ECDSA signature recovering the maker; order() (326-330) stores the same hash by a direct call, so the act stays open"
  claims: "3289ec5d0b9b6c8c694d5b9c0f8df9a36aecbb8cb0b6f960f00bd722b5479b21"
related: []
---

## What happens

PEX, PlayMarket's exchange, fills a trade when the maker posted the order on chain or signed it with ECDSA. A maker whose account takes real code loses the signed path but keeps the on-chain one. Its latest known trade is from July 2020; withdrawals pay ETH with 2,300 gas.

## Evidence

- [trade](https://etherscan.io/address/0xcc152ba543a3942a07e488a29702ca1cb40ea7e6#code) accepts an order that order() stored, or whose ECDSA signature recovers the maker.
- [withdraw](https://etherscan.io/address/0xcc152ba543a3942a07e488a29702ca1cb40ea7e6#code) pays the caller's ETH with transfer, which forwards 2,300 gas.
- [The last trade](https://etherscan.io/tx/0x2ca8f89168c0a62f71380ab145377c262227e447043578190968162cb633434e), on 15 July 2020.

## Reviewer notes

### Mechanism

trade (lines 332-342) hashes the order with this contract's address and the maker, and accepts it when orders[user][hash] is set or ecrecover of the eth_sign-prefixed hash equals user (line 335); tradeBalances then moves the maker's and taker's internal balances. order (lines 326-330) lets the maker store the same hash on chain with a direct call, so the act stays open to a maker whose account has real code. cancelOrder (line 356) accepts the on-chain order or a signature by msg.sender. availableVolume and testTrade are views with the same test. withdraw (lines 271-276) pays ETH with msg.sender.transfer, 2,300 gas; withdrawToken calls the token's transfer. No function of the owner or agents moves a user's balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: the code holds no 0x1626ba7e selector constant and trade has none (line 335).
- Ruled out: a gas amount fixed in the code: the scanner found no constant gas for the three recoveries, which Solidity 0.4.24 compiles with the remaining gas.
- Ruled out: a closed path: nothing pauses trade; it is dormant since July 2020, not closed.
- Ruled out: a signature checked later by another party (PQ-15): every signature is checked in the call that uses it, and a maker can cancel with cancelOrder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
