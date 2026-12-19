---
id: contract-a0e8bf2b-signed-shortcut-lost
format: 2
title: Makers whose accounts take real code must post orders with order()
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
  address: '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  code: bytecode
  code_url: https://etherscan.io/address/0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4065574e1c5fed04afad058189fc09be9f69c109'
value:
  usd: 11407
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers whose accounts will take real code to place orders with order() instead of signing them off
  chain.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  has: 54906101000a900460ff1680610e3e57508573ffffffffffffffffffffffffffffffffffffffff1660018260405180807f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: trade skips the recovery when orders[maker][hash] is set; otherwise it recovers, by address 1, the eth_sign-prefixed
    order hash
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  has: 6000865af1158015610e1c573d6000803e3d6000fd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff16145b
  says: the recovery gets all remaining gas, and the recovered address must equal the maker argument
  for:
  - evidence-1
  - justification
  - what
- id: readslot
  bytecode: '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  has: 600760008773ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020016000206000826000191660001916815260200190815260200160002060009054
  says: trade reads the stored-order flag orders[maker][hash] in storage slot 7
  for:
  - evidence-1
  - what
- id: store
  bytecode: '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  has: 6001600760003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020016000206000836000191660001916815260200190815260200160002060006101000a
  says: order() sets orders[msg.sender][hash] in slot 7 to true with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wd
  bytecode: '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168160405160006040518083038185875af192
  says: withdraw sends the amount to its caller with all remaining gas, no recovery
  for:
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: sel-trade
  selector: '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  fn: trade(address,uint256,address,uint256,uint256,uint256,address,uint8,bytes32,bytes32,uint256)
  says: trade takes the maker, the order terms and v, r, s
  for:
  - notes
- id: sel-order
  selector: '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  says: order() posts an order with the order terms and no signature
  for:
  - action
- id: sel-withdraw
  selector: '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  fn: withdraw(uint256)
  says: withdraw takes only an amount
  for:
  - notes
- id: withdraw-call
  call: '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdf0544c94e09799fe2d04dd2ac5d98d1fee2007c'
  is: 0x
  says: 'the fee account, which holds a credit, withdraws with a plain call: no signature is asked'
  for:
  - evidence-3
- id: tx-trade
  tx: '0x5f77c79f9e92715b00e3f73df5bfd4ac3f19bff635a4db7fd626d16e46c6eedc'
  to: '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  ok: true
  says: a real trade succeeded at block 5,823,373
  for:
  - evidence-2
- id: not-stored
  call: '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  fn: orders(address,bytes32)(bool)
  args:
  - '0xe2517034c9551bd5510d4e6050806f2fb44021e3'
  - '0xb5dd5d0276f7b8613549649d6c8c3d7d9c494d998f74539f384ce926af242023'
  is: false
  says: the maker of that trade never stored the order with order(), so the trade passed on the maker's signature
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  is: '6321000000000000000'
  says: the exchange holds 6.321 ETH
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: bal-15m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  is: '6321000000000000000'
  says: 'the exchange held the same 6.321 ETH at block 15,000,000: no ETH deposit or withdrawal since'
  at: 15000000
  for:
  - what
- id: bal-20m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  is: '6321000000000000000'
  says: same 6.321 ETH at block 20,000,000
  at: 20000000
  for:
  - what
- id: bal-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5'
  is: '6321000000000000000'
  says: same 6.321 ETH at the pinned block 26,438,999
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a0e8bf2b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: the card never says the exchange is idle (0 txs in 90 days, last known recoveries 2018,
    ETH balance identical at blocks 15M, 20M and 26.4M); it should state that, with the balance checks at two earlier
    blocks; evidence-2: the trade is from 2018 (block 5,823,373) but the card does not date it, so it reads as live
    use (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EtherDelta-style exchange (unverified, bytecode): trade fills an order stored with order() or signed
    with ECDSA, no ERC-1271; order() and withdraw need no signature; whose unestablished. The refuter objected that
    the card read as live (the exchange is dormant: last recoveries 2018, same 6.321 ETH at blocks 15M, 20M and
    26.4M): I added a sentence with its three balance checks. The 2018 trade cited as evidence is not dated on the
    card (a lead''s wording the reader can add). Candidate INFORMATIONAL PQ-19.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks ok: trade accepts orders[maker][hash] or ecrecover==maker (no 1271); order() stores without signature; withdraw takes no signature"
  claims: "a00aa28cf1384fdbf70129e60f3e9b9c272a1039881368713d587fa11a179d36"
related: []
---

## What happens

This exchange fills a maker's order when the maker stored it with order() or signed it with ECDSA. A maker whose account takes real code loses the signed route only; an EIP-7702 delegation keeps it, and withdrawals take no signature. Its 6.321 ETH has not moved since block 15M.

## Evidence

- [Runtime code](https://etherscan.io/address/0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5#code) fills an order the maker stored with order() or whose signed hash recovers to the maker; no ERC-1271.
- [A real trade](https://etherscan.io/tx/0x5f77c79f9e92715b00e3f73df5bfd4ac3f19bff635a4db7fd626d16e46c6eedc) filled an order its maker had signed off chain and never stored with order().
- The [exchange](https://etherscan.io/address/0xa0e8bf2b304a9761cbbf82369182f748cbeae6b5#code) holds 6.32 ETH; withdraw sends ETH to the caller with no signature.

## Reviewer notes

### Mechanism

Unverified; read from bytecode. EtherDelta-style exchange (selectors trade 0x0a19b14a, order 0x0b927666, cancelOrder, availableVolume, testTrade, deposit, depositToken, withdraw, withdrawToken, tokens, orders, orderFills, admin and fee setters). trade hashes the order with sha256, then accepts it if orders[user][hash] (slot 7, pc 0xd39) is set, which short-circuits past the recovery, or if ecrecover (address 1, all remaining gas) of keccak('\x19Ethereum Signed Message:\n32', hash) with v, r, s equals the maker argument (pc 0xd4a-0xe3d); then it checks expiry and orderFills. order() (pc 0x10b8, store at 0x11f3) builds the same sha256 hash with the same field layout and sets orders[msg.sender][hash] = true, so a maker places the same order directly. withdraw (pc 0x1a94-0x1abc) calls the caller with the amount and all gas, no recovery. The old row's block 5.82M-5.99M recoveries (44 calls) are the exchange's last activity in the study's table; the dossier lists no call in the 90 days to the block (a lead, not a check). Admin 0x4065...c109 and fee account 0xDf05...007C: the fee account is credited 0.00093 ETH of the 6.321 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route: the code has neither 0x1626ba7e nor 0x20c13b0b (checks no-1271, no-1271-legacy).
- Ruled out: a stored-key notice: the recovered address is compared with the maker named in the trade, and that maker can place the same order with order() (PQ-19, not PQ-17).
- Ruled out: a fixed gas amount: the recovery CALL passes the GAS opcode, not a constant (check cmp); no replay is listed.
- Ruled out: locked funds or a 2,300-gas exit: withdraw sends with all gas (check wd) and needs no signature; the card is not funds-locked.
- Ruled out: other copies: the dossier lists none (family of one address).
- Ruled out: the operator's money: only 0.00093 ETH of 6.321 ETH is the fee account's; whose is left empty because no check shows who is owed the rest.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
