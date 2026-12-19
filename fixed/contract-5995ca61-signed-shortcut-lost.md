---
id: contract-5995ca61-signed-shortcut-lost
format: 2
title: Exchange makers whose accounts take real code lose signed orders, keep order()
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a maker's account takes real code; it can still place orders on chain with order().
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  code: decompiled
  code_url: code/0x83a9a66c0c63b68f71612f75fba01fa4c9581f81b197994a81b70217f6d6d44a.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x5ce0905fc78cb0312e703062a93f5c37842c35b1'
value:
  usd: 137111
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell makers to place orders with order(), and to withdraw ETH before their accounts take real code that
  refuses a 2,300-gas transfer.
evidence_level: bytecode
checks:
- id: sig-or
  bytecode: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  has: 600b6020908152604080832088845290915281205460ff168061222d5750604080517f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the order check passes if orders[user][hash] (slot 11) is set; otherwise it prefixes the hash for an ECDSA
    recovery
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  has: 90855afa158015612218573d6000803e3d6000fd5b50505060206040510351600160a060020a031614
  says: the recovery is a STATICCALL to address 1 with all gas, and its result must equal the order's user
  for:
  - evidence-1
  - what
- id: trade-sig
  bytecode: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  has: 5b6000611d818e8e8e8e8e8e8e8e61202b565b9050611d908187868686612140565b1515611d9b57600080fd
  says: trade (0xfeecfc89) hashes the order and reverts unless that order check passes for the maker
  for:
  - evidence-1
  - justification
  - what
- id: order-store
  bytecode: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  has: 5b60006115538a8a8a8a8a8a8a8a61202b565b336000908152600b6020908152604080832084845290915290205490915060ff161561157e57600080fd5b336000818152600b60209081526040808320858452825291829020805460ff19166001179055
  says: order (0x8636c1b9) hashes the same eight fields and sets orders[caller][hash] with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-call
  call: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  data: '0x8636c1b90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000005f4a42e251f2d52b8ed15e9fedaacfcef1fad27000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a plain address can place an order of ETH for token 0x05f4a42e...ad27 with order() at the block
  for:
  - action
  - justification
  - what
- id: pair
  call: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  data: '0x83d4a01b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f4a42e251f2d52b8ed15e9fedaacfcef1fad27'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the pair of ETH and token 0x05f4a42e...ad27 is open for trading at the block
  for:
  - what
- id: cancel
  bytecode: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  has: 5b9050611c1b8133878787612140565b1515611c2657600080fd
  says: cancelOrder runs the same check with the caller as the user
  for:
  - notes
- id: no-1271
  bytecode: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: withdraw
  bytecode: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  has: 5b3360009081527f13da86008ba1c6922daee3e07db95305ef49ebced9f5467a0b8613fcc6b343e3602052604090205482111561112957600080fd5b600061113760003385611eba565b604051909150339082850380156108fc02916000818181858888f1
  says: withdraw (0x2e1a7d4d) checks the caller's ETH balance and pays the caller with a value CALL given no gas,
    so 2,300 gas
  for:
  - action
  - evidence-1
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  is: '75980323365605631589'
  says: this address holds 75.980323365605631589 ETH
  for:
  - what
  - whose
- id: fee-bal
  call: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  data: '0xf7888aec0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a3fa22e6333cfbfc021375a62c82bc4bb7f5821b'
  is: '0x00000000000000000000000000000000000000000000000000496bbb8a27e8b0'
  says: the fee account's ETH balance here is 0.020666126520805552 ETH
  for:
  - whose
- id: owner-bal
  call: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  data: '0xf7888aec00000000000000000000000000000000000000000000000000000000000000000000000000000000000000005ce0905fc78cb0312e703062a93f5c37842c35b1'
  is: '0x000000000000000000000000000000000000000000000000000c8011e11b7400'
  says: the owner's ETH balance here is 0.003518514 ETH
  for:
  - whose
- id: slot0
  storage: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  slot: '0x0'
  is: '0x0000000000000000000000005ce0905fc78cb0312e703062a93f5c37842c35b1'
  says: the owner in slot 0 is 0x5ce0905fc78cb0312e703062a93f5c37842c35b1
  for:
  - notes
- id: owner-nonce
  nonce: '0x5ce0905fc78cb0312e703062a93f5c37842c35b1'
  is: 2470
  says: the owner has nonce 2470
  for:
  - notes
- id: tx-withdraw
  tx: '0x1a7bf0e2073554c945af1018e9f513935af8be71ff9dfcf2df3bb040d8789618'
  to: '0x0519d3111d3015b9c22b38a36c97555fc85a57db'
  ok: true
  says: a transaction of 2026-08-20 through account 0x0519d311...57db succeeded
  for:
  - evidence-2
- id: log-withdraw
  logs: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  topic: '0xebff2602b3f468259e1e99f613fed6691f3a6526effe6ef3e768ba7ae7a36c4f'
  from: 25795988
  to: 25795988
  has: 0519d3111d3015b9c22b38a36c97555fc85a57db
  says: in it this contract logged a Withdraw of ETH to 0x0519d311...57db
  for:
  - evidence-2
  - whose
- id: owner-code
  code: '0x5ce0905fc78cb0312e703062a93f5c37842c35b1'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: r-trade
  bytecode: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  has: 5b600160a060020a0389161580611d64575033600160a060020a038a16145b1515611d6f57600080fd5b6000611d818e8e8e8e8e8e8e8e61202b565b9050611d908187868686612140565b1515611d9b57600080fd
  says: trade checks the caller only against the order's optional taker field, then checks the maker's order
  for:
  - what
- id: r-taker-pays
  bytecode: '0x5995ca61d845e045cd1327a32707a66f7daccf6d'
  has: 600a60209081526040808320338452909152902054
  says: the trade settlement reads and updates the caller's (taker's) balances in slot 10
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5995ca61, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3 and impact: ''so its ETH stays locked'' / funds-locked is false. trade takes no taker
    signature and debits the taker''s balance by CALLER, so a holder with code can fill an order that an account
    it controls stored with order() on the open ETH/ZIL pair (ZIL deposits on, 0.25% fees), giving its ETH for 1
    wei of ZIL; that account then withdraws it. Per AGENTS.md 239-240 funds-locked needs every other path to need
    the holder''s signature. Impact should be liveness, and what-3 should say the ETH w (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EtherDelta-style exchange (bytecode; candidate): trade fills an order the maker stored
    with order() or signed (ecrecover == maker, all gas); order() places the same order directly and works at the
    block; no ERC-1271. withdraw pays ETH with a 2,300-gas transfer, but a maker whose code refuses it can still
    move its balance by trade (the taker signs nothing), so impact liveness, not funds-locked. 75.98 ETH, almost
    all depositors''. Re-rated LOW -> INFORMATIONAL PQ-19. Refuter objected only to funds-locked; the reader set
    liveness, reworded what-3 with the refuter''s trade checks and resubmitted ACCEPTED.'
related: []
---

## What happens

This exchange fills an order the maker stored with order() or signed with ECDSA. A maker whose account takes real code (not an EIP-7702 delegation) loses signed orders but keeps order(). withdraw pays ETH with a 2,300-gas transfer; a maker whose code refuses one can still move its balance by trade.

## Evidence

- [Runtime code](https://etherscan.io/address/0x5995ca61d845e045cd1327a32707a66f7daccf6d#code): trade accepts an order stored by order() or a signature recovering to the maker; withdraw pays 2,300 gas.
- [A withdrawal on 2026-08-20](https://etherscan.io/tx/0x1a7bf0e2073554c945af1018e9f513935af8be71ff9dfcf2df3bb040d8789618) paid ETH to account 0x0519d311.

## Reviewer notes

### Mechanism

Unverified, EtherDelta-like; read from my own disassembly, the decompiler as a lead. trade (0xfeecfc89) checks the token pair (tokenTrades, slot 9; blocked tokens, slot 6), an optional taker that must be the caller, hashes eight order fields (0x202b) and calls 0x2140: true if orders[user][hash] (slot 11) is set, else ecrecover(keccak('\x19Ethereum Signed Message:\n32', hash), v, r, s) == user, with all gas; false reverts. order (0x8636c1b9) hashes the same fields and sets orders[msg.sender][hash] with no signature, so the maker keeps a direct route. cancelOrder (0xd81e78fa) uses the same check with msg.sender. There is no ERC-1271 path. withdraw (0x2e1a7d4d) pays msg.sender its ETH balance minus a fee with a value CALL given 0 gas (2,300 stipend) and reverts on failure; withdrawToken uses ERC-20 transfer. The owner-only 0xbeabacc8 moves only the owner's own balance. No other CALL sends ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for makers with code: neither 0x1626ba7e nor 0x20c13b0b is in the code; the recovered address is compared with the user directly.
- Ruled out: A rotate-signer or stored-key reading: the recovered address must equal the order's own user, and that user can place the same order by order(), so this is the signed-shortcut notice.
- Ruled out: Dead or closed path: the pair of ETH and token 0x05f4a42e...ad27 is enabled and order() succeeds from a plain address at the block; the owner 0x5ce0905f...35b1 has no code and has nonce 2470.
- Ruled out: Owner funds: the fee account holds 0.0207 ETH and the owner 0.0035 ETH of the 75.98 ETH here; the rest is credited to other depositors.
- Ruled out: The 2026-08-20 withdrawal went to an EIP-7702 delegated account, which accepted the 2,300-gas transfer.
- Ruled out: The old LOW rating and impact none: a maker must move its own account to real code first, so this is a migration notice; the ETH exit pays 2,300 gas.
- Ruled out: No verified source on Etherscan or Sourcify.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
