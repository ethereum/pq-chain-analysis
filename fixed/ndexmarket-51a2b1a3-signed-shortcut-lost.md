---
id: ndexmarket-51a2b1a3-signed-shortcut-lost
format: 2
title: nDEX Market signed orders stop filling for makers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path is lost; the maker can still post the order on-chain or withdraw with no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51a2b1a38ec83b56009d5e28e6222dbb56c23c22'
  name: nDEXMarket
  label: nDEX Market
  code: verified
  code_url: https://etherscan.io/address/0x51a2b1a38ec83b56009d5e28e6222dbb56c23c22#code
  copies: 3
  family: e328f1ca238c4a1cd32d75310c42687e
  upgradeable: 'no'
  admin: '0x5a00298bb590babeb2f236169c60b5b93e1954bc'
value:
  usd: 1143
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Post orders on-chain with order() instead of signing them, before moving your account to real code.
evidence_level: source
checks:
- id: signed-order
  source: '0x51a2b1a38ec83b56009d5e28e6222dbb56c23c22'
  file: nDEXMarket.sol
  line: 256
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user) &&
  says: trade fills an order that was posted on-chain or signed by the maker with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: post-order
  source: '0x51a2b1a38ec83b56009d5e28e6222dbb56c23c22'
  file: nDEXMarket.sol
  lines:
  - 246
  - 250
  has: orders[msg.sender][hash] = true;
  says: order() lets the maker post an order on-chain by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x51a2b1a38ec83b56009d5e28e6222dbb56c23c22'
  file: nDEXMarket.sol
  lines:
  - 219
  - 222
  has: if (!msg.sender.call.value(amount)()) throw;
  says: withdraw pays the caller its own credited balance and takes no signature
  for:
  - justification
- id: deposits
  source: '0x51a2b1a38ec83b56009d5e28e6222dbb56c23c22'
  file: nDEXMarket.sol
  line: 215
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: ETH sent in is credited to the depositor
  for:
  - notes
- id: fee-credit
  call: '0x51a2b1a38ec83b56009d5e28e6222dbb56c23c22'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x465B0150FCb6f29E5aE0C2A8613ebB95e717EEc4'
  is: 33338434219341
  says: the fee account has ETH credited inside the contract, so part of what it holds is the operator's
  for:
  - what
- id: trade-selector
  selector: '0x51a2b1a38ec83b56009d5e28e6222dbb56c23c22'
  fn: trade(address,uint256,address,uint256,uint256,uint256,address,uint8,bytes32,bytes32,uint256)
  says: the deployed code has trade()
  for:
  - what
- id: fee-credit-8m
  call: '0x51a2b1a38ec83b56009d5e28e6222dbb56c23c22'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x465B0150FCb6f29E5aE0C2A8613ebB95e717EEc4'
  is: 33338434219341
  at: 8000000
  says: 'the fee account''s ETH credit at block 8,000,000 equals the one at the card''s block: no ETH-getting trade
    since'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-51a2b1a3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: nDEX Market signed orders stop filling for makers whose accounts take real code. nDEX Market, an
    EtherDelta-style exchange, fills a trade if the maker posted the order on-chain or signed it with ECDSA. A maker
    whose account takes real code loses the signed path, not on-chain posting; a 7702 delegation works. Its fee
    account''s ETH credit is unchanged since block 8M. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact
    liveness, whose None. Refuter: agree. Source-check file names repaired; refuter agreed.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade (nDEXMarket.sol:256) accepts orders[user][hash] or ecrecover==user; order() (246-250) posts on-chain directly; checks pass."
  claims: "f59a1f12c63df796250faac3bc7d96aa8ba4466e9c66a00f9c7f8f5563814907"
related: []
---

## What happens

nDEX Market, an EtherDelta-style exchange, fills a trade if the maker posted the order on-chain or signed it with ECDSA. A maker whose account takes real code loses the signed path, not on-chain posting; a 7702 delegation works. Its fee account's ETH credit is unchanged since block 8M.

## Evidence

- [trade()](https://etherscan.io/address/0x51a2b1a38ec83b56009d5e28e6222dbb56c23c22#code) fills an order if it is posted on-chain or if ecrecover returns the maker.
- [order()](https://etherscan.io/address/0x51a2b1a38ec83b56009d5e28e6222dbb56c23c22#code) posts an order on-chain by a direct call, with no signature.

## Reviewer notes

### Mechanism

trade (lines 252-263) accepts an order when orders[user][hash] is set or ecrecover of the signed-message hash equals user; the maker's balance (tokens mapping) then moves to msg.sender in tradeBalances. order() (246-250) sets orders[msg.sender][hash], so a maker acts with a direct call. cancelOrder (306-311) and availableVolume (289-299) use the same test. Under EIP-8151 ecrecover returns nothing for a maker with real code, so only the on-chain path is left. withdraw (219-224) needs no signature. No ERC-1271. The dossier shows 1 call in the 90 days to the block and the last recoveries in 2018-2019; state at the block: 0.6335 ETH held, of which 0.0000333 ETH is credited to the fee account.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for makers with code: trade has none (lines 252-259).
- Ruled out: an upgrade path: the selector upgradeTo is absent and the admin only changes fees, the fee account and the account-levels contract (lines 181-212).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
