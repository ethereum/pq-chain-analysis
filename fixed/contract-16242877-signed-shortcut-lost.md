---
id: contract-16242877-signed-shortcut-lost
format: 2
title: Makers whose accounts take real code must post orders on chain with order()
status: candidate
severity: INFORMATIONAL
justification: Only off-chain signed orders of makers with real code stop filling; order() and withdrawals stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  code: bytecode
  code_url: https://etherscan.io/address/0x162428775a4c6c513ff8722b91d1af45a9caff41#code
  copies: 1
  upgradeable: 'no'
  admin: '0x33c39273068c751b5b5125d2b62885ec96f3c50a'
value:
  usd: 379
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers whose accounts will take real code to place orders with order() instead of signing them off
  chain.
evidence_level: bytecode
checks:
- id: or
  bytecode: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  has: 5490915060ff168061076257
  says: trade skips the recovery when orders[maker][hash] is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  has: 9251600160a060020a038a1693600193
  says: otherwise it calls address 1 (ecrecover) on the eth_sign-prefixed order hash
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  has: 6161da5a03f1151561074e57fe5b505060206040510351600160a060020a0316145b
  says: the recovered address must equal the maker argument
  for:
  - evidence-1
  - justification
  - what
- id: store
  bytecode: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  has: 338116600081815260076020908152868220858352815290869020805460ff19166001179055
  says: order() sets orders[msg.sender][hash] to true with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: sel-trade
  selector: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  fn: trade(address,uint256,address,uint256,uint256,uint256,address,uint8,bytes32,bytes32,uint256)
  says: trade takes the maker, the order terms and v, r, s
  for:
  - what
- id: sel-order
  selector: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  says: order() posts an order on chain
  for:
  - action
  - justification
  - what
- id: sel-withdraw
  selector: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  fn: withdraw(uint256)
  says: withdraw takes only an amount
  for:
  - evidence-3
  - what
- id: sel-withdraw-token
  selector: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  fn: withdrawToken(address,uint256)
  says: withdrawToken takes only a token and an amount
  for:
  - what
- id: wd
  bytecode: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  has: 6185025a03f1
  says: withdraw sends the caller's ETH with all gas but 34,050
  for:
  - evidence-3
  - justification
  - what
- id: tx-trade
  tx: '0xcc64c685127dc144d6987794371516bd7d4fc5a53bbdfbd3fa93740e0676e724'
  to: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  ok: true
  says: a real trade succeeded at block 4,963,121
  for:
  - evidence-2
- id: not-stored
  call: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  fn: orders(address,bytes32)(bool)
  args:
  - '0xdfb37b93392e7a59ab8e18cb9b0cafa89f4f14e5'
  - '0x8736fc5b4ffae69549f33fe601213efbec152dfd35a80be42cb217e9112f0edb'
  is: false
  says: the maker of that trade never stored the order with order(), so it passed on the maker's signature
  for:
  - evidence-2
- id: filled
  call: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  fn: orderFills(address,bytes32)(uint256)
  args:
  - '0xdfb37b93392e7a59ab8e18cb9b0cafa89f4f14e5'
  - '0x8736fc5b4ffae69549f33fe601213efbec152dfd35a80be42cb217e9112f0edb'
  is: '12500000000000000'
  says: the order hash is the one that trade filled, by exactly the trade's 0.0125 ETH
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  is: '210000000000000000'
  says: the exchange holds 0.21 ETH
  for:
  - evidence-3
  - whose
- id: bal-a
  call: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x98f06607355ea6ea8f4e23d0ce76362f45b9bd0d'
  is: '94365650000000000'
  says: one trader is credited 0.0944 ETH
  for:
  - evidence-3
  - whose
- id: bal-b
  call: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xdfb37b93392e7a59ab8e18cb9b0cafa89f4f14e5'
  is: '110576140550000000'
  says: a second trader is credited 0.1106 ETH
  for:
  - evidence-3
  - whose
- id: bal-c
  call: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xe8205a1338063124600332c5c6afe02ecff9e9d2'
  is: '3000000000000000'
  says: a third trader is credited 0.003 ETH
  for:
  - evidence-3
  - whose
- id: fee-acct
  call: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  fn: feeAccount()(address)
  is: '0xf2bb19bd5081c384bba3864d48a94d53725e7f56'
  says: the fee account
  for:
  - evidence-3
  - whose
- id: fee-bal
  call: '0x162428775a4c6c513ff8722b91d1af45a9caff41'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xf2bb19bd5081c384bba3864d48a94d53725e7f56'
  is: '58209450000000'
  says: the fee account holds only 0.00005820945 ETH of it
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-16242877, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EtherDelta-style exchange: an order fills if stored with order() or signed by the
    maker (ECDSA); withdrawals need no signature. PQ-19, INFORMATIONAL (re-rated from LOW), candidate on bytecode;
    0.21 ETH mostly credited to three traders. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show trade accepts orders[maker][hash] set by order() without a signature, or an ecrecover equal to the maker; no ERC-1271; withdraw needs no signature"
  claims: "898ec8cfd7ff573d69593d1caebeaabf48fa8ee046c76e852ee56fdedfad26aa"
related: []
---

## What happens

This exchange fills a maker's order when the maker signed it with ECDSA or posted it on chain with order(). A maker whose account takes real code loses the signed route only; an EIP-7702 delegation keeps it, and withdrawals take no signature.

## Evidence

- [Runtime code](https://etherscan.io/address/0x162428775a4c6c513ff8722b91d1af45a9caff41#code) fills an order the maker stored with order() or whose signed hash recovers to the maker; no ERC-1271.
- [A real trade](https://etherscan.io/tx/0xcc64c685127dc144d6987794371516bd7d4fc5a53bbdfbd3fa93740e0676e724) filled an order its maker had signed off chain and never stored with order().
- The [exchange](https://etherscan.io/address/0x162428775a4c6c513ff8722b91d1af45a9caff41) holds 0.21 ETH, nearly all of it credited to three traders; withdraw pays a user's own balance.

## Reviewer notes

### Mechanism

Unverified; read from bytecode. EtherDelta-style exchange (selectors trade, order, cancelOrder, availableVolume, testTrade, orders, orderFills, tokens, deposit, withdraw, depositToken, withdrawToken, admin functions). trade (0x0a19b14a, body 0x5d1) hashes the order terms with sha256 (precompile 2), then reads orders[user][hash] (slot 7): if set, the JUMPI at 0x6b0 skips to 0x762 past the recovery; otherwise it recovers by address 1 (gas = all but 25,050) the eth_sign-prefixed hash with v, r, s and requires the result to equal the maker argument (0x741-0x761). order() (0x0b927666, body 0x896) computes the same sha256 hash and sets orders[msg.sender][hash] = true with no signature (0x91d-0x942), so a maker places the same order by a direct call. cancelOrder (0x278b8c0e, body 0x9c4) accepts the caller's stored order or its signature (recovery at 0xa75), so a maker with code calls order() first. availableVolume holds the third recovery (0x14d4). withdraw (body 0xbd4) debits the caller's own balance and sends it with all gas but 34,050 (0xc6e). The admin functions (changeAdmin, changeFeeAccount, changeAccountLevels, changeFeeMake/Take/Rebate) do not touch balances or the order check as read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route: the code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a stored-key notice: the recovered address is compared with the maker named in the trade, and that maker can place the same order by calling order().
- Ruled out: locked funds: withdraw and withdrawToken pay the caller's own balance with no signature; withdraw forwards all gas but 34,050, not 2,300.
- Ruled out: a fixed gas amount: each precompile call forwards all gas but 25,050, not a constant; the dossier lists no replay.
- Ruled out: the operator's money: the fee account holds 0.00005820945 ETH of the 0.21 ETH; three traders hold 0.0944, 0.1106 and 0.003 ETH.
- Ruled out: the old LOW rating: a maker must move its own account to real code first, so this is a migration notice.
- Ruled out: other copies: the dossier names none; the filed cards etherdelta-373c55c2 and contract-c3c12a9e are other EtherDelta-style exchanges with the same mechanism, and this card is consistent with them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
