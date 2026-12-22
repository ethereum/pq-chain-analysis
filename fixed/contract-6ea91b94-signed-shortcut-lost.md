---
id: contract-6ea91b94-signed-shortcut-lost
format: 2
title: Exchange makers whose accounts take real code must post orders with order()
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
  address: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  code: bytecode
  code_url: https://etherscan.io/address/0x6ea91b94bca202851ccbb73ff4a16a9f879ef414#code
  copies: 1
  upgradeable: 'no'
  admin: '0x194afbf7a5000eef3e166e1771efbaf5bf9f8611'
value:
  usd: 25
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers whose accounts will take real code to place orders with order() instead of signing them off
  chain.
evidence_level: bytecode
checks:
- id: or
  bytecode: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  has: 54906101000a900460ff1680610fb957
  says: trade skips the recovery when orders[maker][hash] is set
  for:
  - evidence-1
  - what
- id: ecr
  bytecode: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  has: 8573ffffffffffffffffffffffffffffffffffffffff1660018260405180807f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: otherwise it recovers, by precompile 1, the eth_sign-prefixed order hash
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  has: 6000866161da5a03f11515610f9857fe5b50506020604051035173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address must equal the maker argument
  for:
  - evidence-1
  - justification
  - what
- id: expiry
  bytecode: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  has: 5b8015610fc5575087431115
  says: the order must also not be expired
  for:
  - evidence-1
- id: store
  bytecode: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  has: '6001600760003373'
  says: order() sets orders[msg.sender][hash] to true
  for:
  - action
  - justification
  - what
- id: withdraw
  bytecode: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  has: 6185025a03f1
  says: withdraw pays the caller with all gas but 34,050
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
- id: sel-trade
  selector: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  fn: trade(address,uint256,address,uint256,uint256,uint256,address,uint8,bytes32,bytes32,uint256)
  says: trade takes the maker, the order terms and v, r, s
  for:
  - what
- id: sel-order
  selector: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  says: order() posts an order on chain with no signature
  for:
  - what
- id: order-call
  call: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  data: '0x0b927666000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a plain address can post an order with order()
  for:
  - action
- id: withdraw-call
  call: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'a plain address calling withdraw succeeds: no signature is asked'
  for:
  - what
- id: tx-trade
  tx: '0xf0617d0722dbd2cd2ad22b9b22e041ceba277cf92f3fbba8da32b99dbeb5786a'
  to: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  ok: true
  says: a real trade succeeded at block 7,269,624
  for:
  - evidence-2
- id: not-stored
  call: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  fn: orders(address,bytes32)(bool)
  args:
  - '0x5b9814bb452bbdb883264abc004dd84e4371e4bb'
  - '0xae282adf8f3731666e780c585f711055f8797385cb2e77adba6318a91aa198cc'
  is: false
  says: the maker of that trade never stored the order with order(), so the trade passed on the maker's signature
  for:
  - evidence-2
- id: filled
  call: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  fn: orderFills(address,bytes32)(uint256)
  args:
  - '0x5b9814bb452bbdb883264abc004dd84e4371e4bb'
  - '0xae282adf8f3731666e780c585f711055f8797385cb2e77adba6318a91aa198cc'
  is: '50000000000000000'
  says: the order hash is the one that trade filled, by exactly the trade's amount
  for:
  - evidence-2
- id: filled-before
  call: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  fn: orderFills(address,bytes32)(uint256)
  args:
  - '0x5b9814bb452bbdb883264abc004dd84e4371e4bb'
  - '0xae282adf8f3731666e780c585f711055f8797385cb2e77adba6318a91aa198cc'
  at: 7269623
  is: '0'
  says: the order was unfilled the block before that trade
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  is: '14070388410302082'
  says: the exchange holds 0.014 ETH
  for:
  - evidence-3
  - whose
- id: fee-bal
  call: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x194afbf7a5000eef3e166e1771efbaf5bf9f8611'
  is: '14070388410302082'
  says: the fee account's ETH balance in the exchange is all the ETH it holds
  for:
  - evidence-3
  - whose
- id: fee-acct
  call: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  fn: feeAccount()(address)
  is: '0x194afbf7a5000eef3e166e1771efbaf5bf9f8611'
  says: the fee account is 0x194a...8611
  for:
  - evidence-3
  - whose
- id: admin
  call: '0x6ea91b94bca202851ccbb73ff4a16a9f879ef414'
  fn: admin()(address)
  is: '0x194afbf7a5000eef3e166e1771efbaf5bf9f8611'
  says: the admin is the same address as the fee account
  for:
  - evidence-3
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
- who: r-6ea91b94, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EtherDelta copy: trade fills an order stored with order() or one whose prefixed hash
    ecrecovers to the maker, no ERC-1271; order() and withdraw need no signature. LOW to INFORMATIONAL signed-shortcut
    notice (PQ-19), candidate (bytecode); live. Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade accepts a stored order or an ecrecover match to the maker, no ERC-1271 (or, ecr, cmp, no-1271); order() and withdraw need no signature (store, withdraw)"
  claims: "debcfb0016ceca92b63137ff51218a4ccd4631d04a3136c865793d32784cb23a"
related: []
---

## What happens

This exchange fills a maker's order when the maker signed it with ECDSA or posted it on chain with order(). A maker whose account takes real code loses the signed route only; an EIP-7702 delegation keeps it, and withdrawals take no signature.

## Evidence

- [Runtime code](https://etherscan.io/address/0x6ea91b94bca202851ccbb73ff4a16a9f879ef414#code) fills an order the maker stored with order() or whose signed hash recovers to the maker; no ERC-1271.
- [A real trade](https://etherscan.io/tx/0xf0617d0722dbd2cd2ad22b9b22e041ceba277cf92f3fbba8da32b99dbeb5786a) filled an order its maker had signed off chain and never stored with order().
- The [exchange](https://etherscan.io/address/0x6ea91b94bca202851ccbb73ff4a16a9f879ef414#code) holds 0.014 ETH, all of it credited to the fee account, which is the admin's address.

## Reviewer notes

### Mechanism

Unverified; read from the disassembly. EtherDelta-style exchange (selectors trade, order, cancelOrder, availableVolume, testTrade, amountFilled, deposit, withdraw, depositToken, withdrawToken, tokens, orders, orderFills, admin and fee setters, plus three unnamed views 0x117009b4, 0x63adc27a, 0xa25ed7a0 that hash an order with sha256 and read storage; their code ranges hold no SSTORE). trade (0x0a19b14a, body 0xd34) hashes the order terms with sha256 (precompile 2), then passes if orders[maker][hash] (slot 7) is set (pc 0xeb1-0xec0 jumps past the recovery) or if ecrecover (precompile 1, gas = all but 25,050) of keccak('\x19Ethereum Signed Message:\n32', hash) with v, r, s equals the maker argument (pc 0xec2-0xfb8); then block.number <= expires and orderFills (slot 8) + amount <= amountGet; it then moves balances and adds to orderFills. It makes no other external call. order() (0x0b927666, body 0x1234) sets orders[msg.sender][hash] = true (pc 0x1356) with no signature, so a maker places the same order directly. availableVolume and cancelOrder hold the other two recoveries; cancelOrder also accepts the caller's stored order. withdraw (body 0x1a82) pays msg.sender from tokens[0][msg.sender] (slot 6), forwarding all gas but 34,050. No pause or switch guards trade, so the signed path is live at the block; nobody called the exchange in the 90 days to it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: the code holds neither 0x1626ba7e nor 0x20c13b0b; it calls the ecrecover precompile directly, with no signature library, so there is no ECDSA-then-ERC-1271 order to judge.
- Ruled out: PQ-19 step 3 (patterns.md, Choosing between patterns): the recovered address is compared with the maker named in the trade, and that maker can still place the same order by a direct call to order(), which trade accepts by the same hash; so a migration notice of PQ-19, not PQ-16 or PQ-17.
- Ruled out: a fixed gas amount: each precompile CALL forwards all gas but 25,050 (0x61da), not a constant; the dossier lists no replay.
- Ruled out: a signature re-checked later (PQ-15): the order signature is checked in the same trade that fills it.
- Ruled out: locked funds: withdraw and withdrawToken pay the caller's own balance with no signature; withdraw forwards all gas but 34,050, and a plain address calling withdraw(0) succeeds.
- Ruled out: users' money: the ETH held (14,070,388,410,302,082 wei) equals tokens[0][feeAccount] exactly, and the fee account is the admin 0x194afbf7a5000eef3e166e1771efbaf5bf9f8611, an address with no code and nonce 455.
- Ruled out: the filed card contract-c3c12a9e-signed-shortcut-lost: another EtherDelta-style exchange with the same admin, another code family; this card is consistent with it. The dossier names no copy of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
