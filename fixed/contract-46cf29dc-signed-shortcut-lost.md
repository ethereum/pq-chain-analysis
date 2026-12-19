---
id: contract-46cf29dc-signed-shortcut-lost
format: 2
title: Makers whose accounts take real code lose signed orders on this exchange
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a maker moves to real code; order() still places orders and withdraw needs no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46cf29dc3472f2eadc17f01152adea1f068ef20f'
  code: bytecode
  code_url: https://etherscan.io/address/0x46cf29dc3472f2eadc17f01152adea1f068ef20f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf6919baa4d921529d45b67e044c2fbc53caa531b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers whose accounts will take real code to place orders with order() instead of signing them off
  chain.
evidence_level: bytecode
checks:
- id: trade-orders
  bytecode: '0x46cf29dc3472f2eadc17f01152adea1f068ef20f'
  has: 600b60008873ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020016000206000826000191660001916815260200190815260200160002060009054906101000a900460ff168061100557
  says: trade reads orders[user][hash] (slot 11) and skips the signature check when the maker stored the order
  for:
  - evidence-1
  - justification
  - what
- id: trade-ec
  bytecode: '0x46cf29dc3472f2eadc17f01152adea1f068ef20f'
  has: 508673ffffffffffffffffffffffffffffffffffffffff1660018260405180807f19
  says: otherwise trade takes the maker's address and calls precompile 1 (ecrecover) on the signed-message hash
  for:
  - evidence-1
  - justification
  - what
- id: trade-eq
  bytecode: '0x46cf29dc3472f2eadc17f01152adea1f068ef20f'
  has: 6161da5a03f11515610fe457fe5b50506020604051035173ffffffffffffffffffffffffffffffffffffffff16145b8015611011575088431115
  says: the ecrecover result, called with all gas but 25,050, must equal the maker, then block.number <= expires
    is required
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0x46cf29dc3472f2eadc17f01152adea1f068ef20f'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash is the Ethereum signed-message hash of the order
  for:
  - what
- id: order-store
  bytecode: '0x46cf29dc3472f2eadc17f01152adea1f068ef20f'
  has: 6001600b60003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020016000206000836000191660001916815260200190815260200160002060006101000a81548160ff0219169083151502179055
  says: order sets orders[msg.sender][hash] to true with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-sel
  selector: '0x46cf29dc3472f2eadc17f01152adea1f068ef20f'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  says: the code has order(address,uint256,address,uint256,uint256,uint256)
  for:
  - evidence-1
- id: no-1271
  selector: '0x46cf29dc3472f2eadc17f01152adea1f068ef20f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature to ask a maker with code
  for:
  - what
- id: order-call
  call: '0x46cf29dc3472f2eadc17f01152adea1f068ef20f'
  data: '0x0b927666000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a plain address can post an order with order() at the block
  for:
  - action
  - justification
  - what
- id: withdraw
  bytecode: '0x46cf29dc3472f2eadc17f01152adea1f068ef20f'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168160405180905060006040518083038185876185025a03f192505050151561184e5761000056
  says: withdraw pays the caller its ETH with call and all gas but 34,050, and reverts if the call fails
  for:
  - evidence-2
  - justification
  - what
- id: withdraw-run
  call: '0x46cf29dc3472f2eadc17f01152adea1f068ef20f'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'a plain address calling withdraw succeeds: no signature is asked'
  for:
  - evidence-2
  - what
- id: deposit
  bytecode: '0x46cf29dc3472f2eadc17f01152adea1f068ef20f'
  has: 5b6126cc600a6000600073ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020016000205434
  says: 'deposit adds msg.value to tokens[0][caller]: the ETH held is credited to depositors'
  for:
  - what
  - whose
- id: fee-acct
  call: '0x46cf29dc3472f2eadc17f01152adea1f068ef20f'
  fn: feeAccount()(address)
  is: '0xf6919baa4d921529d45b67e044c2fbc53caa531b'
  says: the fee account that trade credits is the admin's address
  for:
  - whose
- id: fee-bal
  call: '0x46cf29dc3472f2eadc17f01152adea1f068ef20f'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xf6919baa4d921529d45b67e044c2fbc53caa531b'
  is: '0'
  says: the fee account, also the admin, has no ETH balance on the exchange
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x46cf29dc3472f2eadc17f01152adea1f068ef20f'
  is: '11380411085634'
  says: the exchange holds 0.0000114 ETH
  for:
  - evidence-2
  - what
  - whose
- id: levels
  call: '0x46cf29dc3472f2eadc17f01152adea1f068ef20f'
  fn: accountLevelsAddr()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no account-levels contract is set, so trade makes no outside call
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-46cf29dc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: an unverified EtherDelta-style exchange fills an order
    the maker stored with order() or signed with ECDSA; a maker whose account takes real code loses only the signed
    route, order() and withdraw need no signature. Token holdings stay an open question (candidate). Refuter agreed;
    card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade fills orders stored by order() or signed by the maker via ecrecover; order() and withdraw need no signature; fee account read"
  claims: "acb525b6ff8a06ef8baaafdf38a0c7fe183a69de361874888f8a168bd98cf514"
related: []
---

## What happens

This exchange fills a maker's order when the maker stored it with order() or signed it with ECDSA. A maker whose account takes real code loses the signed route only; an EIP-7702 delegation keeps it. It holds 0.0000114 ETH of traders, which withdraw pays out with no signature.

## Evidence

- The [code](https://etherscan.io/address/0x46cf29dc3472f2eadc17f01152adea1f068ef20f#code) fills an order stored by its maker, or whose signed hash recovers to the maker; order() stores one unsigned.
- The [exchange](https://etherscan.io/address/0x46cf29dc3472f2eadc17f01152adea1f068ef20f) holds 0.0000114 ETH; withdraw pays a trader's own ETH with call and asks no signature.

## Reviewer notes

### Mechanism

Unverified code, an EtherDelta variant. trade (0x0e9bb90b, body 0x0d80; a 12th address argument takes a fee share) hashes address(this), tokenGet, amountGet, tokenGive, amountGive, expires, nonce with sha256 (precompile 2), then accepts the order if orders[user][hash] (slot 11) is set, else if ecrecover (precompile 1, gas = all minus 25,050) of the Ethereum signed-message hash equals user (0x0ea2-0x1011). It then requires block.number <= expires and orderFills + amount <= amountGet, and tradeBalances (0x2d96) debits and credits tokens[...] of msg.sender, user, feeAccount and the 12th argument; when accountLevelsAddr is set it calls accountLevel(user) there (EXTCODESIZE check, gas all minus 50). order (0x0b927666, body 0x0af9) builds the same hash and sets orders[msg.sender][hash] = true with no signature (0x0c1b-0x0c8a). cancelOrder (0x278b8c0e) accepts a stored order of msg.sender or an ecrecover equal to msg.sender (0x13cf-0x153d). withdraw (body 0x16c0) requires tokens[0][caller] >= amount, debits it and pays the caller with call.value and all gas minus 34,050, reverting on failure (0x1811-0x184d). deposit (0x265b) credits msg.value to tokens[0][caller]. The admin functions (fees, fee account, admin, account levels, and 0x6c47bf7b, which sets slot 6) change settings only; none moves a trader's balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: the selector 0x1626ba7e is not in the code; trade calls only precompiles 1 and 2 and, when set, accountLevel(address) on accountLevelsAddr.
- Ruled out: a fixed gas amount: every call passes all remaining gas less a constant (25,050 to ecrecover, 50 to accountLevel, 34,050 to withdraw's payee), not a constant amount; the dossier lists no replay.
- Ruled out: locked ETH: withdraw sends ETH with call and nearly all gas, not a 2,300-gas transfer.
- Ruled out: the old LOW rating: a maker must move its own account to real code first, so this is a migration notice.
- Ruled out: cancelOrder: a maker with real code cancels orders it stored with order(); its old signed orders stop recovering in trade, so they cannot be filled either.
- Ruled out: the 13 recoveries the public table holds (blocks 7,742,891 to 7,774,723) are not cited: a recovery does not show the order was accepted, and the transactions were not read.
- Ruled out: an outside guard on trade: accountLevelsAddr is zero at the block, so trade calls no other contract; the admin could set one with changeAccountLevelsAddr.

### Questions

- Which tokens did the exchange ever receive? Without a token-transfer list, balances other than ETH are not read, so the card claims nothing about them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
