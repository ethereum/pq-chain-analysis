---
id: dex-orgon-798b1eed-signed-shortcut-lost
format: 2
title: DEX_Orgon makers whose accounts take real code can no longer sign orders
status: confirmed
severity: INFORMATIONAL
justification: Only a maker who moves to real code loses signed orders; it can still post the same order on chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x798b1eed1ed90df11adcd688bb42888dd20ca0db'
  name: DEX_Orgon
  code: verified
  code_url: https://etherscan.io/address/0x798b1eed1ed90df11adcd688bb42888dd20ca0db#code
  copies: 1
  upgradeable: 'no'
  admin: '0x12da193a90081fcff8546f8ad390e0957b0bdcb9'
value:
  usd: 40
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Post orders with order() instead of signing them, and withdraw ETH before moving to real code unless it
  takes a 2,300-gas transfer.
evidence_level: source
checks:
- id: signed-order
  source: '0x798b1eed1ed90df11adcd688bb42888dd20ca0db'
  file: .sol
  line: 144
  has: (orders[user][hash] || ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)),v,r,s)
    == user) &&
  says: trade accepts an order posted on chain or one whose ECDSA signature recovers the maker
  for:
  - evidence-1
  - justification
  - what
- id: post-order
  source: '0x798b1eed1ed90df11adcd688bb42888dd20ca0db'
  file: .sol
  lines:
  - 130
  - 136
  has: orders[msg.sender][hash] = true;
  says: order records the same order hash for its caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x798b1eed1ed90df11adcd688bb42888dd20ca0db'
  file: .sol
  line: 100
  has: msg.sender.transfer(withdrawAmount);
  says: withdraw pays ETH with transfer, which forwards 2,300 gas
  for:
  - action
  - evidence-3
  - what
- id: deposit-credit
  source: '0x798b1eed1ed90df11adcd688bb42888dd20ca0db'
  file: .sol
  line: 89
  has: tokens[address(0)][msg.sender] = tokens[address(0)][msg.sender].add(depositAmount);
  says: deposited ETH is credited to the depositor
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x798b1eed1ed90df11adcd688bb42888dd20ca0db'
  is: '22100000000000000'
  says: the exchange holds 0.0221 ETH
  for:
  - whose
- id: dep-1
  call: '0x798b1eed1ed90df11adcd688bb42888dd20ca0db'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xf8d6b5a9809721f6b79b98bf7f61a8f9f65d6273'
  is: '5070600000000000'
  says: a depositor holds 0.0050706 ETH on the exchange
  for:
  - whose
- id: dep-2
  call: '0x798b1eed1ed90df11adcd688bb42888dd20ca0db'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xb83003f40c9757f68f8118becdd63e20d174b9b2'
  is: '2029400000000000'
  says: a depositor holds 0.0020294 ETH on the exchange
  for:
  - whose
- id: dep-3
  call: '0x798b1eed1ed90df11adcd688bb42888dd20ca0db'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xa10bff8406785af40bf24a75188cbe73ddde9ea9'
  is: '5000000000000000'
  says: a depositor holds 0.005 ETH on the exchange
  for:
  - whose
- id: dep-4
  call: '0x798b1eed1ed90df11adcd688bb42888dd20ca0db'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xe98456088a623ae623a9d64672901f7d5a32405c'
  is: '10000000000000000'
  says: a depositor holds 0.01 ETH on the exchange; the four balances add up to all the ETH held
  for:
  - whose
- id: admin
  call: '0x798b1eed1ed90df11adcd688bb42888dd20ca0db'
  fn: admin()(address)
  is: '0x12da193a90081fcff8546f8ad390e0957b0bdcb9'
  says: the admin is 0x12da...dcb9
  for:
  - notes
- id: admin-eoa
  code: '0x12da193a90081fcff8546f8ad390e0957b0bdcb9'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: admin-live
  nonce: '0x12da193a90081fcff8546f8ad390e0957b0bdcb9'
  min: 1445
  says: the admin key has sent transactions
  for:
  - notes
- id: latest-withdraw
  tx: '0xc9c07ab01e23b1645729280ccf295e9b65ec3b0503f2cb74833e70bcf4c09534'
  to: '0x798b1eed1ed90df11adcd688bb42888dd20ca0db'
  ok: true
  says: a withdraw call reached the exchange on 2026-04-11
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-798b1eed, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DEX_Orgon (an EtherDelta copy): trade fills a maker''s order if the maker posted it with order()
    or signed it (ECDSA, no ERC-1271); a maker with real code keeps the same act by posting on chain, so PQ-19,
    re-rated from the old LOW to INFORMATIONAL. Impact liveness: withdraw pays ETH by transfer (2,300 gas), but
    ETH can also leave unsigned by trading it through a posted order and withdrawToken. The 0.0221 ETH held is four
    depositors'' balances. The refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade accepts orders[user][hash] or ecrecover == user (line 144); order() sets the same hash for msg.sender unsigned (line 135); withdraw uses transfer (line 100)"
  claims: "9839e477852898a6a523d073186da6454882eb3cad3378fc9762025da4d7383d"
related: []
---

## What happens

This exchange fills an order that its maker posted on chain or signed with ECDSA. A maker whose account takes real code loses the signed path and can still post orders on chain; an EIP-7702 delegation keeps working. ETH withdrawals forward only 2,300 gas.

## Evidence

- [trade](https://etherscan.io/address/0x798b1eed1ed90df11adcd688bb42888dd20ca0db#code) accepts an order posted on chain or one whose ECDSA signature recovers the maker.
- [order](https://etherscan.io/address/0x798b1eed1ed90df11adcd688bb42888dd20ca0db#code) records the same order for its caller with no signature.
- [withdraw](https://etherscan.io/address/0x798b1eed1ed90df11adcd688bb42888dd20ca0db#code) pays ETH with transfer, which forwards 2,300 gas.

## Reviewer notes

### Mechanism

trade (lines 139-151) hashes the order with sha256(this, tokenGet, amountGet, tokenGive, amountGive, expires, nonce) and accepts it when orders[user][hash] is set or ecrecover of the eth_sign hash equals user; tradeBalances then moves the maker's tokenGive balance to the taker. order (lines 130-137) sets orders[msg.sender][hash] for the same hash with no signature, so a maker with real code keeps the act. cancelOrder (lines 202-207) accepts orders[msg.sender][hash] or an ECDSA signature of the caller; an off-chain order of a maker with real code can no longer be traded either. availableVolume/testTrade are views with the same test. withdraw (lines 94-102) pays with msg.sender.transfer (2,300 gas); withdrawToken calls the token's transfer. ETH (address 0) is always active (isTokenActive), so an ETH order can be posted whatever the admin does. The admin and fee account are one EOA, 0x12da...dcb9 (nonce 1,445), which sets fees and token listing only. The 0.0221 ETH held is the internal balance of four depositors (sum checked); the fee account holds none.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code-size branch: none in trade, availableVolume or cancelOrder (lines 144, 175, 204).
- Ruled out: a fixed gas for the precompile: Solidity 0.5.2 ecrecover forwards all gas; the scan found no constant.
- Ruled out: a break with nobody migrating: no replay listed; transfer to an EOA is unchanged by the change.
- Ruled out: funds-locked impact: an ETH balance can also leave by an on-chain order traded for a token, then withdrawToken, neither needing a signature.
- Ruled out: a closed path: ETH is always active and the admin is a live EOA that can list tokens; Blockscout shows a withdraw call on 2026-04-11 (latest known call).
- Ruled out: copies or proxies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
