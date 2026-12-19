---
id: contract-5bbbf041-signed-shortcut-lost
format: 2
title: Exchange makers whose accounts take real code must post orders with order()
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a maker moves to real code; order() still places orders and withdraw pays with all
  gas.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bbbf0418b56d781ff94287df5dba24644447154'
  code: bytecode
  code_url: https://etherscan.io/address/0x5bbbf0418b56d781ff94287df5dba24644447154#code
  copies: 1
  upgradeable: 'no'
  admin: '0xda7f6c2b18738659ba30d0890456e54e0a3ed566'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers whose accounts will take real code to place orders with order() instead of signing them off
  chain.
evidence_level: bytecode
checks:
- id: trade-or
  bytecode: '0x5bbbf0418b56d781ff94287df5dba24644447154'
  has: 600090815260086020908152604080832084845290915290205490925060ff169050806106fb57
  says: trade reads orders[user][hash] (slot 8) and skips the signature check when the maker stored the order
  for:
  - evidence-1
  - justification
  - what
- id: ecall
  bytecode: '0x5bbbf0418b56d781ff94287df5dba24644447154'
  has: 60008661646e5a03f115156106e757
  says: trade calls the ecrecover precompile with all gas but a small constant
  for:
  - evidence-1
  - justification
  - what
- id: ecmatch
  bytecode: '0x5bbbf0418b56d781ff94287df5dba24644447154'
  has: 5b505060206040510351600160a060020a0316145b80156107075750874311155b
  says: the recovered address is compared with the maker, then block.number <= expires is required
  for:
  - what
- id: prefix
  bytecode: '0x5bbbf0418b56d781ff94287df5dba24644447154'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash is the Ethereum signed-message hash of the order
  for:
  - what
- id: order-store
  bytecode: '0x5bbbf0418b56d781ff94287df5dba24644447154'
  has: 33908116600090815260086020908152604080832085845290915290819020805460ff19166001179055
  says: order sets orders[msg.sender][hash] (slot 8) to true with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-sel
  selector: '0x5bbbf0418b56d781ff94287df5dba24644447154'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  says: the code has order(address,uint256,address,uint256,uint256,uint256)
  for:
  - evidence-1
- id: order-call
  call: '0x5bbbf0418b56d781ff94287df5dba24644447154'
  data: '0x0b927666000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a plain address can post an order with order()
  for:
  - action
  - evidence-1
- id: withdraw-gas
  bytecode: '0x5bbbf0418b56d781ff94287df5dba24644447154'
  has: 60006040518083038185876187965a03f1925050501515610c9c57600080fd
  says: withdraw pays the caller with call.value and all gas but a small constant, reverting on failure
  for:
  - evidence-3
  - justification
  - what
- id: withdraw-call
  call: '0x5bbbf0418b56d781ff94287df5dba24644447154'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'a plain address calling withdraw succeeds: no signature is asked'
  for:
  - evidence-3
  - what
- id: tx-trade
  tx: '0x207299759237ac07d58c0db0663a3316d55e6ee33e319b0ecbb44d505385dd58'
  to: '0x5bbbf0418b56d781ff94287df5dba24644447154'
  ok: true
  says: a real trade succeeded at block 5,509,651
  for:
  - evidence-2
- id: not-stored
  call: '0x5bbbf0418b56d781ff94287df5dba24644447154'
  fn: orders(address,bytes32)(bool)
  args:
  - '0xc5ff511ece7c67636b10ce2fc2f5ea9f695347a3'
  - '0x76c379fff445ccdd8631d1cc3ab3da6042fa51c0b2f07b1e9a816c106e97057e'
  is: false
  says: the maker of that trade never stored the order with order(), so it passed on the maker's signature
  for:
  - evidence-2
- id: filled
  call: '0x5bbbf0418b56d781ff94287df5dba24644447154'
  fn: orderFills(address,bytes32)(uint256)
  args:
  - '0xc5ff511ece7c67636b10ce2fc2f5ea9f695347a3'
  - '0x76c379fff445ccdd8631d1cc3ab3da6042fa51c0b2f07b1e9a816c106e97057e'
  is: '1993819160602133'
  says: the order hash is the one that trade filled, by exactly the trade's amount
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5bbbf0418b56d781ff94287df5dba24644447154'
  is: '10006180839397867'
  says: the exchange holds 0.01 ETH
  for:
  - evidence-3
- id: admin-bal
  call: '0x5bbbf0418b56d781ff94287df5dba24644447154'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xda7f6c2b18738659ba30d0890456e54e0a3ed566'
  is: '6991000000000000'
  says: the admin's own ETH balance on the exchange is 0.006991 ETH
  for:
  - notes
- id: no-1271
  bytecode: '0x5bbbf0418b56d781ff94287df5dba24644447154'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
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
- who: r46-5bbbf041, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EtherDelta-style exchange (unverified): trade fills orders stored by order() or signed by the
    maker; order() needs no signature. PQ-19, INFORMATIONAL from LOW; bytecode, candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode trade accepts orders stored by order() or recovered to the maker; order() takes no signature; withdraw forwards gas"
  claims: "d43475d81ab709603d0e43f03e467c532be2ce0ca4e5d5fbdd452ee81d12e3f8"
related: []
---

## What happens

This exchange fills a maker's order when the maker stored it with order() or signed it. A maker whose account takes real code loses the signed route only; an EIP-7702 delegation keeps it. Traders withdraw their own balances by direct call, with all gas.

## Evidence

- The [code](https://etherscan.io/address/0x5bbbf0418b56d781ff94287df5dba24644447154#code) fills an order stored by its maker, or whose signed hash recovers to the maker; order() stores one with no signature.
- [A real trade](https://etherscan.io/tx/0x207299759237ac07d58c0db0663a3316d55e6ee33e319b0ecbb44d505385dd58) filled an order its maker had signed off chain and never stored with order().
- The [exchange](https://etherscan.io/address/0x5bbbf0418b56d781ff94287df5dba24644447154#code) holds 0.01 ETH; a trader takes its own balance out with withdraw, with no signature.

## Reviewer notes

### Mechanism

Unverified code, an EtherDelta-style exchange. trade (0x0a19b14a, body from 0x57f) hashes address(this), tokenGet, amountGet, tokenGive, amountGive, expires and nonce with sha256, then accepts the order if orders[user][hash] (slot 8) is set, or else if ecrecover of the Ethereum signed-message hash equals user; the precompile gets all gas but 0x646e (GAS SUB CALL at 0x6dc). It then requires block.number <= expires and checks orderFills (slot 9). order (0x0b927666, body 0x832) builds the same sha256 hash and sets orders[msg.sender][hash] = 1 with no signature, so a maker places the same order by a direct call. availableVolume, testTrade and cancelOrder recover the same way (the signed-message prefix appears three times). withdraw (body 0xbea) debits the caller's ETH balance and pays it with call.value and all gas but 0x8796; withdrawToken calls the token with all gas but 0x2c6.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: the isValidSignature selector 1626ba7e is not in the code.
- Ruled out: a fixed gas amount: every precompile call passes GAS minus a constant, i.e. nearly all remaining gas; the dossier lists no replay.
- Ruled out: the template's Token.Store reading (no on-chain orders): this code has order() and stores orders by caller in slot 8.
- Ruled out: locked ETH: withdraw pays with call.value and nearly all gas, so a trader whose account takes real code still withdraws.
- Ruled out: the old LOW rating: a maker must move its own account to real code first, so this is a migration notice.
- Ruled out: an implementation never used alone: the address has no proxy and holds trader balances itself; the dossier lists no copies of the code.

### Questions

- Whose is the 0.01 ETH? The admin 0xda7f6c2b18738659ba30d0890456e54e0a3ed566 holds 0.006991 ETH of it, the two fee accounts about 0.000026 ETH; who holds the remaining ~0.003 ETH, and whether the admin acts for a team, needs the deposit logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
