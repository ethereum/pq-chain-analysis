---
id: contract-b5eb3e24-signed-shortcut-lost
format: 2
title: Exchange makers whose accounts take real code lose ECDSA-signed orders
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a maker moves its own account to real code; the maker can still post orders on chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5eb3e246d26d8db12c5740da5f2270cf5a6115b'
  code: bytecode
  code_url: https://etherscan.io/address/0xb5eb3e246d26d8db12c5740da5f2270cf5a6115b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb2d2e17addbf654f7a9e4d65975ab715d3022355'
value:
  usd: 17
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell the trader holding ETH here to withdraw it before moving to real code, and makers with real code to
  use order().
evidence_level: bytecode
checks:
- id: trade-or
  bytecode: '0xb5eb3e246d26d8db12c5740da5f2270cf5a6115b'
  has: 54906101000a900460ff1680610f6857508573ffffffffffffffffffffffffffffffffffffffff166001
  says: in trade, a set on-chain order flag jumps past the recovery; otherwise the maker argument is loaded for
    comparison with the ecrecover result
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-direct
  call: '0xb5eb3e246d26d8db12c5740da5f2270cf5a6115b'
  data: '0x0b92766600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000001c9c3800000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: 0x
  says: order() succeeds as a plain call from the maker's own address, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed-ok
  call: '0xb5eb3e246d26d8db12c5740da5f2270cf5a6115b'
  data: '0x0a19b14a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000001c9c380000000000000000000000000000000000000000000000000000000000000000100000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000001c79de2fd4716ba8dbc0f6afe4449e20e4edbcec6cd86373edcba20a7a37d541c648bfaa737febb11943cd9039c0553270f9825c2c9ee8d66bedc0aad1a1f4742c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: trade accepts an order signed with ECDSA by a fresh key at the block
  for:
  - what
- id: signed-bad
  call: '0xb5eb3e246d26d8db12c5740da5f2270cf5a6115b'
  data: '0x0a19b14a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000001c9c380000000000000000000000000000000000000000000000000000000000000000200000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000001c79de2fd4716ba8dbc0f6afe4449e20e4edbcec6cd86373edcba20a7a37d541c648bfaa737febb11943cd9039c0553270f9825c2c9ee8d66bedc0aad1a1f4742c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the same signature over a different order (nonce changed) is refused
  for:
  - evidence-1
  - what
- id: withdraw-2300
  bytecode: '0xb5eb3e246d26d8db12c5740da5f2270cf5a6115b'
  has: 3373ffffffffffffffffffffffffffffffffffffffff166108fc8290811502
  says: withdraw pays ETH to msg.sender with a 2,300-gas transfer
  for:
  - action
- id: no-1271
  bytecode: '0xb5eb3e246d26d8db12c5740da5f2270cf5a6115b'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: tx-2018
  tx: '0xeaded1b9a087dbedf3fa1a0deb2b58748b3e6978d1755b632c5c0be227571cea'
  to: '0xb5eb3e246d26d8db12c5740da5f2270cf5a6115b'
  ok: true
  says: a trade of a maker's order succeeded in 2018
  for:
  - evidence-2
- id: tx-signed
  call: '0xb5eb3e246d26d8db12c5740da5f2270cf5a6115b'
  fn: orders(address,bytes32)(bool)
  args:
  - '0x7c354cb476438fbe7f231c5c2ae90d66c674bb3d'
  - '0x46bcba8180a236ff572877ade5dacf9264b5733b7eac15585912f0d00a9678f3'
  is: false
  says: that order was never stored on chain, so the signed path filled it
  for:
  - evidence-2
- id: tx-filled
  call: '0xb5eb3e246d26d8db12c5740da5f2270cf5a6115b'
  fn: orderFills(address,bytes32)(uint256)
  args:
  - '0x7c354cb476438fbe7f231c5c2ae90d66c674bb3d'
  - '0x46bcba8180a236ff572877ade5dacf9264b5733b7eac15585912f0d00a9678f3'
  is: 1500000000000000
  says: that order is filled in full
  for:
  - evidence-2
- id: user-eth
  call: '0xb5eb3e246d26d8db12c5740da5f2270cf5a6115b'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x9350659b8f37b119c20047b95bc41671174aea92'
  is: 9296909580301066
  says: one trader is credited with 0.0093 ETH in the exchange
  for:
  - action
  - what
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb5eb3e246d26d8db12c5740da5f2270cf5a6115b'
  is: 9296909580301066
  says: the exchange holds 0.0093 ETH, exactly that trader's credit
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-b5eb3e24, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: add that a trader holding ETH here should withdraw it before moving to code, because
    withdraw() pays with a 2,300-gas transfer that a code account may refuse (the card was edited after this answer)'
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EtherDelta-style exchange (unverified): trade fills orders stored by order() or signed by the
    maker. PQ-19, INFORMATIONAL from LOW; bytecode, candidate. The refuter''s one point (tell the ETH holder to
    withdraw first, 2,300-gas transfer) is in the action with a check.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode trade accepts orders stored by order() or signed by the maker; withdraw sends 2,300 gas; the trader's 0.0093 ETH balance read"
  claims: "1613a74b2e452208abddd8cec4c05713379eeb6023b20d3c1c8cb432c810026c"
related: []
---

## What happens

This unverified exchange fills an order that its maker posted on chain or signed with ECDSA. A maker whose account takes real code loses the signed path and can still post orders on chain; an EIP-7702 delegation keeps working. It holds one trader's 0.0093 ETH.

## Evidence

- [trade](https://etherscan.io/address/0xb5eb3e246d26d8db12c5740da5f2270cf5a6115b#code) skips the ECDSA check for an order stored on chain by order(), and otherwise requires the signature to recover the maker.
- [A 2018 trade](https://etherscan.io/tx/0xeaded1b9a087dbedf3fa1a0deb2b58748b3e6978d1755b632c5c0be227571cea) filled an order its maker signed and never stored on chain.

## Reviewer notes

### Mechanism

Judged from the bytecode (unverified). trade (selector 0x0a19b14a, entry 0x0ccd) hashes the order with sha256 of the contract address and the order fields, then reads the orders[user][hash] flag (0x0e63); if set it jumps past the recovery (0x0f68), else it calls ecrecover on the EIP-191 hash with all remaining gas (0x0f35) and compares the result with the maker argument. order() (0x0b927666) sets orders[msg.sender][hash] for the caller with no signature. cancelOrder has the same flag-or-signature test against msg.sender (0x1739). availableVolume has the same test. An eth_call at the block of trade with a fresh key's signed order and amount 0 succeeds, and the same call with a changed nonce reverts. The ETH held is credited to one trader in the contract's own balance table.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount: the recoveries forward all remaining gas (GAS before CALL), so nothing breaks with nobody migrating.
- Ruled out: a pause or closed path: a fresh signed order fills by eth_call at the block; the admin (an EOA, also admin of Coinchangex 0x2f23228b905ceb4734eb42d9b42805296667c93b) has setters for fees, fee account, freeUntilDate, successor and admin, read from the decompilation only.
- Ruled out: ETH withdrawals use a 2,300-gas transfer (PUSH2 0x08fc in withdraw); a maker with real code can still sell ETH through an on-chain order, so this card does not call the ETH locked.

### Questions

- Which team runs this exchange? The code is unverified and names none; its admin 0xb2d2e17addbf654f7a9e4d65975ab715d3022355 is also the admin of Coinchangex at 0x2f23228b905ceb4734eb42d9b42805296667c93b.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
