---
id: contract-bd97ca9c-signed-shortcut-lost
format: 2
title: Exchange makers whose accounts take real code must post orders with order()
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a maker moves to real code; order() still places orders and withdraw pays ETH with
  all gas.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd97ca9c41dc217414ed5433572601278749dee5'
  code: bytecode
  code_url: https://etherscan.io/address/0xbd97ca9c41dc217414ed5433572601278749dee5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers whose accounts will take real code to place orders with order() instead of signing them off
  chain.
evidence_level: bytecode
checks:
- id: trade-or
  bytecode: '0xbd97ca9c41dc217414ed5433572601278749dee5'
  has: 60009054906101000a900460ff1680610ecd57508573ffffffffffffffffffffffffffffffffffffffff1660018260405180807f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: trade skips the signature check when orders[user][hash] is set, else recovers the signed-message hash
  for:
  - evidence-1
  - justification
  - what
- id: ecall
  bytecode: '0xbd97ca9c41dc217414ed5433572601278749dee5'
  has: 6000865af1158015610eab573d6000803e3d6000fd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff16145b8015
  says: the ecrecover call gets all remaining gas and its result is compared with the maker
  for:
  - evidence-1
  - justification
  - what
- id: order-store
  bytecode: '0xbd97ca9c41dc217414ed5433572601278749dee5'
  has: 6001600760003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020016000206000836000191660001916815260200190815260200160002060006101000a81548160ff0219169083151502179055
  says: order sets orders[msg.sender][hash] (slot 7) to true with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-sel
  selector: '0xbd97ca9c41dc217414ed5433572601278749dee5'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  says: the code has order(address,uint256,address,uint256,uint256,uint256)
  for:
  - evidence-1
- id: order-call
  call: '0xbd97ca9c41dc217414ed5433572601278749dee5'
  data: '0x0b927666000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a plain address can post an order with order()
  for:
  - action
  - evidence-1
- id: withdraw-gas
  bytecode: '0xbd97ca9c41dc217414ed5433572601278749dee5'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168160405160006040518083038185875af19250505015156119b757600080fd5b
  says: withdraw pays msg.sender with a call that forwards all gas and reverts if it fails
  for:
  - evidence-2
  - justification
  - what
- id: withdraw-call
  call: '0xbd97ca9c41dc217414ed5433572601278749dee5'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'a plain address calling withdraw succeeds: no signature is asked'
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbd97ca9c41dc217414ed5433572601278749dee5'
  is: '1000000000000000'
  says: the exchange holds 0.001 ETH
  for:
  - evidence-2
- id: admin
  call: '0xbd97ca9c41dc217414ed5433572601278749dee5'
  fn: admin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the admin is the zero address, so no admin function can be called
  for:
  - notes
- id: no-1271
  bytecode: '0xbd97ca9c41dc217414ed5433572601278749dee5'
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
- who: r-bd97ca9c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EtherDelta-style exchange: trade fills an order the maker stored with order() or signed
    with ECDSA; withdraw forwards all gas, so nothing is locked. A migration notice (PQ-19, INFORMATIONAL, was LOW);
    a candidate on bytecode evidence, whose funds not established. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every card check that ran passes; only the source fetch for this unverified address could not run (Blockscout HTTP 500, Sourcify 404)."
  claims: "bec7d7e72b856313580147a88d3df5f63e3c9cdd15c92a3f58845c588ff67a80"
related: []
---

## What happens

This exchange fills a maker's order when the maker stored it with order() or signed it with ECDSA. A maker whose account takes real code loses the signed route only; an EIP-7702 delegation keeps it. Traders take ETH out with withdraw, which forwards all gas.

## Evidence

- The [code](https://etherscan.io/address/0xbd97ca9c41dc217414ed5433572601278749dee5#code) fills an order its maker stored, or whose signed hash recovers to the maker; order() stores one with no signature.
- The [exchange](https://etherscan.io/address/0xbd97ca9c41dc217414ed5433572601278749dee5#code) holds 0.001 ETH; a trader takes its own ETH out with withdraw, with no signature and all gas.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode. trade (selector 0x0a19b14a, body at 0xc32) hashes the order with sha256, then accepts it if orders[user][hash] (slot 7) is set, else if ecrecover of the Ethereum signed-message hash equals user (0xdc5-0xecd); the precompile gets all remaining gas (GAS CALL at 0xe99). It then checks block.number against expires. order (0x0b927666, body at 0x1147) builds the same sha256 hash and sets orders[msg.sender][hash] = true (0x1282-0x12f1) with no signature. cancelOrder (0x278b8c0e) and availableVolume (0xfb6e155f) use the same stored-or-signed test (the signed-message prefix appears three times). withdraw (0x2e1a7d4d, body at 0x1833) debits tokens[0][msg.sender] (slot 6) and pays msg.sender with a call that forwards all gas (0x1981-0x19b7). admin(), feeAccount() and accountLevelsAddr() all read zero at the block, so no admin function can be called and no fee is charged.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with real code: the isValidSignature selector 0x1626ba7e is not in the code.
- Ruled out: a fixed gas amount: the ecrecover call passes all remaining gas (5a f1 at 0xe99-0xe9a), so nothing breaks with nobody migrating; the dossier lists no replay.
- Ruled out: locked ETH: withdraw forwards all gas (no 2,300-gas transfer), and a plain address calling withdraw succeeds.
- Ruled out: the template's Coinchangex reading (no on-chain order path): this code has order() (selector 0x0b927666), which stores orders by caller, and a call to it succeeds.
- Ruled out: an admin rescue or change: admin() is the zero address, so the code cannot be reconfigured; it is not upgradeable.

### Questions

- Whose is the 0.001 ETH the exchange holds? The admin and fee account are unset, the address had no calls in the 90 days to the block, and telling a trader's deposit from a plain transfer needs the Deposit logs, which this review cannot scan.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
