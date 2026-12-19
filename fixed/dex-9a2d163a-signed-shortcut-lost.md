---
id: dex-9a2d163a-signed-shortcut-lost
format: 2
title: Dex makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Only a maker that moves its account to real code loses signed orders; it can still post them on chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a2d163ab40f88c625fd475e807bbc3556566f80'
  name: Dex
  code: verified
  code_url: https://etherscan.io/address/0x9a2d163ab40f88c625fd475e807bbc3556566f80#code
  copies: 32
  family: ab384fd43dd30a7c5a2c0f219287e6d8
  upgradeable: 'no'
  admin: '0xcc14d280df5a2f39d26944ba8e97690c82f24908'
value:
  usd: 1542502
  whose: users
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Tell makers whose accounts take real code to post orders on chain with order(); an EIP-7702 delegation keeps
  signed orders working.
evidence_level: source
checks:
- id: signed-order
  source: '0x9a2d163ab40f88c625fd475e807bbc3556566f80'
  file: Dex.sol
  line: 256
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user) &&
  says: trade accepts an order posted on chain by the maker or one whose ECDSA signature recovers to the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: post-order
  source: '0x9a2d163ab40f88c625fd475e807bbc3556566f80'
  file: Dex.sol
  lines:
  - 246
  - 248
  has: orders[msg.sender][hash] = true;
  says: order() posts an order on chain for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: move
  source: '0x9a2d163ab40f88c625fd475e807bbc3556566f80'
  file: Dex.sol
  lines:
  - 277
  - 278
  has: tokens[tokenGive][user] = safeSub(tokens[tokenGive][user], safeMul(amountGive, amount) / amountGet);
  says: a filled order debits the maker's deposit and credits the taker
  for:
  - evidence-1
  - what
- id: deposit
  source: '0x9a2d163ab40f88c625fd475e807bbc3556566f80'
  file: Dex.sol
  lines:
  - 214
  - 215
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: ETH deposits are credited to the depositor
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9a2d163ab40f88c625fd475e807bbc3556566f80'
  is: '854779872677092810487'
  says: the exchange holds 854.78 ETH
  for:
  - what
  - whose
- id: fee-balance
  call: '0x9a2d163ab40f88c625fd475e807bbc3556566f80'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xa597f19f75cb5deabd50fb0aeaf0f0322be5bf0b'
  is: '174779522483128296'
  says: the fee account's ETH balance inside the exchange is 0.17 ETH; the rest is depositors'
  for:
  - whose
- id: no-1271
  bytecode: '0x9a2d163ab40f88c625fd475e807bbc3556566f80'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x9a2d163ab40f88c625fd475e807bbc3556566f80'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: admin
  call: '0x9a2d163ab40f88c625fd475e807bbc3556566f80'
  fn: admin()(address)
  is: '0xCC14D280dF5a2f39d26944BA8E97690C82f24908'
  says: the admin is 0xcc14d280
  for:
  - notes
- id: admin-code
  code: '0xcc14d280df5a2f39d26944ba8e97690c82f24908'
  is: empty
  says: the admin account has no code
  for:
  - notes
- id: admin-nonce
  nonce: '0xcc14d280df5a2f39d26944ba8e97690c82f24908'
  is: 1
  says: the admin has nonce 1
  for:
  - notes
- id: cancel
  source: '0x9a2d163ab40f88c625fd475e807bbc3556566f80'
  file: Dex.sol
  line: 308
  has: if (!(orders[msg.sender][hash] || ecrecover(
  says: cancelOrder accepts a posted order of the caller or the caller's signature
  for:
  - notes
- id: gas-fwd
  bytecode: '0x9a2d163ab40f88c625fd475e807bbc3556566f80'
  has: 6161da5a03f1
  says: the compiled calls pass gas minus 25,050, not a fixed amount
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9a2d163a, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EtherDelta-style exchange (verified source names it Dex; the old card said EbbExchange). trade
    fills an order posted on chain or ECDSA-signed by the maker (line 256), no ERC-1271; anyone can post the same
    order directly with order() (works from an address with code), so a maker who moves to real code loses only
    the signed route. Re-rated LOW -> INFORMATIONAL PQ-19 notice, impact liveness (withdraw sends ETH with all gas).
    Holds 854.78 ETH of users'' deposits (fee account 0.17 ETH); 21 calls in 90 days. Admin 0xcc14...4908 (EOA,
    nonce 1) can change only fees and settings. The recovery gets all gas but 25,050; on an empty return the old
    compiler compares stale memory (part of the signed-message prefix), which fails as the card says and is not
    usable today (refuter''s check). Refuter agreed with no objection.'
related: []
---

## What happens

This exchange holds 854.8 ETH of deposits and fills a maker's order when the maker posted it on chain or signed it with ECDSA. A maker whose account takes real code loses signed orders; posting the order on chain still works, and an EIP-7702 delegation keeps signing.

## Evidence

- [trade](https://etherscan.io/address/0x9a2d163ab40f88c625fd475e807bbc3556566f80#code) accepts an order posted on chain by its maker or one whose ECDSA signature recovers to the maker.
- [order](https://etherscan.io/address/0x9a2d163ab40f88c625fd475e807bbc3556566f80#code) posts an order on chain for its caller, with no signature.

## Reviewer notes

### Mechanism

trade (Dex.sol lines 252-262) hashes the order with sha256 and accepts it if orders[user][hash] is set or ecrecover of the eth_sign-prefixed hash equals the maker named in the call (line 256); the taker is msg.sender and needs no signature. tradeBalances (lines 264-279) then debits the maker's deposit and credits the taker. order (lines 246-250) sets orders[msg.sender][hash] with no signature, so a maker can post the same order directly. Under EIP-8151 ecrecover returns nothing for a maker whose account has real code, so its signed orders stop filling; its posted orders still fill, and an EIP-7702 delegation still recovers. availableVolume (line 292) runs the same test as a view. cancelOrder (line 308) accepts a posted order of the caller or a signature by the caller; a migrated maker's signed orders no longer fill, so it has nothing left to cancel. Deposits and withdrawals (lines 214-244) need no signature. The signature is checked in the same call that fills the order, so no other party holds it and acts on it first.

### Checks

- Header facts: this address alone, at block 26,438,999; 32 addresses run this code.
- Ruled out: an ERC-1271 path for a maker with code: trade, availableVolume and cancelOrder call only ecrecover, and the ERC-1271 selectors 0x1626ba7e and 0x20c13b0b are absent from the runtime code.
- Ruled out: a fixed gas amount on the recovery: the compiled calls pass gas minus 25,050 (PUSH2 0x61da GAS SUB CALL), forwarding nearly all gas.
- Ruled out: a signature that another party relies on later: the order signature is checked in the same call that fills it.
- Ruled out: an unused copy: this address holds 854.8 ETH, of which 0.17 ETH is the fee account's balance, and the dossier counts 21 transactions to it in the 90 days to the block.
- Ruled out: an admin path that changes the signed check: the admin 0xcc14d280df5a2f39d26944ba8e97690c82f24908 (an account with no code, nonce 1) can only change fees, the fee account and the account-levels contract; none touches the order check, and the code is not upgradeable.
- Ruled out: conflict with the filed card ebbexchange-9a2d163a: it rated this LOW and named the contract EbbExchange; the verified source names it Dex, and a holder that must migrate before anything breaks is an INFORMATIONAL notice under the rules in force. The other 31 addresses with this code are not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
