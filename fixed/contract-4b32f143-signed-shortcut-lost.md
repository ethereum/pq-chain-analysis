---
id: contract-4b32f143-signed-shortcut-lost
format: 2
title: Exchange makers whose accounts take real code must post orders with order()
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a maker moves to real code; order() still places orders and migrateFunds moves ETH
  out.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  code: bytecode
  code_url: https://etherscan.io/address/0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x718b6aca52548416e27ab38699cbc4c0ed304b95'
value:
  usd: 433
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers whose accounts will take real code to place orders with order() instead of signing them off
  chain.
evidence_level: bytecode
checks:
- id: trade-or
  bytecode: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  has: 8716600090815260066020908152604080832084845290915290205490915060ff1680610840575060408051
  says: trade reads orders[user][hash] and skips the signature check when the maker stored the order
  for:
  - evidence-1
  - justification
  - what
- id: ecall
  bytecode: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  has: f115801561082b573d6000803e3d6000fd5b50505060206040510351600160a060020a0316145b801561084c575087431115
  says: the ecrecover result is compared with the maker, then block.number <= expires is required
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash is the Ethereum signed-message hash of the order
  for:
  - notes
- id: order-store
  bytecode: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  has: 5b5051600160a060020a033381166000818152600660209081526040808320868452825291829020805460ff19166001179055
  says: order sets orders[msg.sender][hash] to true with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-sel
  selector: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  says: the code has order(address,uint256,address,uint256,uint256,uint256)
  for:
  - evidence-1
- id: order-call
  call: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  data: '0x0b927666000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a plain address can post an order with order()
  for:
  - action
  - evidence-1
- id: withdraw-transfer
  bytecode: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  has: 51909183156108fc02918491818181858888f1
  says: 'withdraw pays ETH with a call whose gas is 2,300 for a zero amount and 0 plus the stipend otherwise: a
    transfer'
  for:
  - what
- id: withdraw-call
  call: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'a plain address calling withdraw succeeds: no signature is asked'
  for:
  - evidence-3
- id: tx-trade
  tx: '0xe1143a404b645bd35750f2d31fa405b32c991571e2b5d0e65c734de2909f7808'
  to: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  ok: true
  says: a real trade succeeded at block 5,656,137
  for:
  - evidence-2
- id: not-stored
  call: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  fn: orders(address,bytes32)(bool)
  args:
  - '0x718b6aca52548416e27ab38699cbc4c0ed304b95'
  - '0x816b1807fd98268966b32795f1871b3d8513eefc3a478a65e678907040005a8a'
  is: false
  says: the maker of that trade never stored the order with order(), so it passed on the maker's signature
  for:
  - evidence-2
- id: filled
  call: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  fn: orderFills(address,bytes32)(uint256)
  args:
  - '0x718b6aca52548416e27ab38699cbc4c0ed304b95'
  - '0x816b1807fd98268966b32795f1871b3d8513eefc3a478a65e678907040005a8a'
  is: '200000000000000000'
  says: the order hash is the one that trade filled, by exactly the trade's amount
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  is: '240000000000000000'
  says: the exchange holds 0.24 ETH
  for:
  - evidence-3
- id: admin-bal
  call: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x718b6aca52548416e27ab38699cbc4c0ed304b95'
  is: '98500000000000000'
  says: the admin's own ETH balance on the exchange is 0.0985 ETH
  for:
  - notes
- id: taker-bal
  call: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x3d1fe39fc2ddc24a39da46fa2c3b10c55d7224b4'
  is: '101500000000000000'
  says: another account holds 0.1015 ETH on the exchange
  for:
  - notes
- id: successor
  call: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  fn: successor()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no successor is set, and migrateFunds needs none
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: mig-sel
  selector: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  fn: migrateFunds(address,address[])
  says: the code has migrateFunds(address,address[])
  for:
  - notes
- id: mig-nosucc
  bytecode: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  has: 5b600080808080600160a060020a038716151561127357600080fd5b33600160a060020a03166000908152600080516020611fb88339815191526020526040812054889650945084111561134057
  says: migrateFunds only requires newContract to be nonzero, then reads the caller's ETH balance tokens[0][caller];
    there is no successor check
  for:
  - justification
  - what
- id: mig-call
  bytecode: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  has: 636a523c5e928892602480830193919282900301818588803b15801561132657600080fd5b505af115801561133a573d6000803e3d6000fd5b5050505050
  says: migrateFunds calls depositForUser(caller) on newContract with the caller's ETH and all remaining gas
  for:
  - justification
  - what
- id: mig-weth
  call: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  data: '0x515fdde3000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3d1fe39fc2ddc24a39da46fa2c3b10c55d7224b4'
  is: 0x
  says: a trader's migrateFunds call moving 0.1015 ETH into WETH, whose fallback needs over 2,300 gas, succeeds
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4b32f143, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: not funds-locked; migrateFunds(newContract, tokens) needs no successor and sends the
    caller''s ETH to any contract it names with all gas, so impact should be liveness; what-3 and justification:
    ETH does not leave only by withdraw''s 2,300-gas transfer; the card should name migrateFunds as a full-gas exit
    or drop the lock; action: drop ''withdraw their ETH before moving''; the action is to place orders with order()
    instead of signing them (the card was edited after this answer)'
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified exchange: an order fills if its maker stored it with order() or signed it with ECDSA;
    a maker with real code loses only the signed route. PQ-19, INFORMATIONAL (re-rated from LOW), candidate on bytecode.
    Refuter''s objections resolved: anyone can call migrateFunds, which needs no successor and sends the caller''s
    ETH with all gas to a contract it names, so impact is liveness, the card names migrateFunds as a second exit,
    and the action asks makers only to use order(). The card check''s note on the successor check''s wording is
    fixed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show trade accepts stored-or-ecrecover orders and order() stores without signature; tx 0xe1143a input hashes to 0x816b18.., unstored, filled 0.2 ETH"
  claims: "239178ef4e808e856dad5dd89829c0d177a0185de1b77391e67fb98d0aa86e9e"
related: []
---

## What happens

This exchange fills a maker's order when the maker stored it with order() or signed it. A maker whose account takes real code loses the signed route only; an EIP-7702 delegation keeps it. ETH leaves by withdraw, a 2,300-gas transfer, or by migrateFunds with all gas to a contract of the trader's.

## Evidence

- The [code](https://etherscan.io/address/0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3#code) fills an order stored by its maker, or whose signed hash recovers to the maker; order() stores one with no signature.
- [A real trade](https://etherscan.io/tx/0xe1143a404b645bd35750f2d31fa405b32c991571e2b5d0e65c734de2909f7808) filled an order its maker had signed off chain and never stored with order().
- The [exchange](https://etherscan.io/address/0x4b32f143a4368783abfd1c34d2c1af2f2d66b6a3#code) holds 0.24 ETH; a trader moves its own ETH out with withdraw or migrateFunds, with no signature.

## Reviewer notes

### Mechanism

Unverified code. trade (entry 0x6cf) hashes address(this), tokenGet, amountGet, tokenGive, amountGive, expires and nonce with sha256, then accepts the order if orders[user][hash] (slot 6) is set, or else if ecrecover of the Ethereum signed-message hash of it equals user; the precompile gets all remaining gas (GAS CALL at 0x81a). It then requires block.number <= expires and orderFills (slot 7) plus the amount <= amountGet. order (0x98c) builds the same sha256 hash and sets orders[msg.sender][hash] = 1 with no signature, so a maker places the same order by a direct call. availableVolume and cancelOrder use the same stored-or-signed test (the prefix appears three times). withdraw (0xd5a) debits the caller's ETH balance and pays it with transfer (gas 2,300 stipend); withdrawToken calls the token with all gas. migrateFunds (0x1258) requires only a nonzero newContract (no successor check), zeroes the caller's ETH balance and calls newContract.depositForUser(caller) with that ETH and all gas, then moves listed token balances the same way.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: trade, availableVolume and cancelOrder call only the ecrecover precompile; no isValidSignature selector is in the code.
- Ruled out: a stored-key notice: the recovered address is compared with the maker named in the trade, who can store the same order with order().
- Ruled out: a fixed gas amount: the ecrecover call passes all remaining gas (5a f1 at 0x819-0x81a); the dossier lists no replay.
- Ruled out: the old LOW rating: a maker must move its own account to real code first, so this is a migration notice.
- Ruled out: the template's Coinchangex reading (no on-chain order path): this code has order() (selector 0x0b927666) and stores orders by caller.
- Ruled out: locked ETH: withdraw uses a 2,300-gas transfer, but migrateFunds needs no successor (successor() is zero) and sends the caller's ETH with all gas to a contract it names; a trader with 0.1015 ETH calling it toward WETH succeeds.
- Ruled out: a 'withdraw before migrating' action: a migrated trader still moves its ETH out with migrateFunds.

### Questions

- Whose is the 0.24 ETH? The admin's own balance is 0.0985 ETH and 0x3d1fe39fc2ddc24a39da46fa2c3b10c55d7224b4 holds 0.1015 ETH; whether that account and the holder of the remaining 0.04 ETH are users or the team needs the deposit logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
