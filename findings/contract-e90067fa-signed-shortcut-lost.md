---
id: contract-e90067fa-signed-shortcut-lost
format: 2
title: Exchange makers whose accounts take real code must post orders with order()
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a maker moves to real code; order() still places orders and withdraw pays out with
  all gas.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe90067fa0157abff1f7ebd6e9bfd5e015c7c0e1d'
  code: bytecode
  code_url: https://etherscan.io/address/0xe90067fa0157abff1f7ebd6e9bfd5e015c7c0e1d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x194afbf7a5000eef3e166e1771efbaf5bf9f8611'
value:
  usd: 9
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers whose accounts will take real code to place orders with order() instead of signing them off
  chain.
evidence_level: bytecode
checks:
- id: trade-or
  bytecode: '0xe90067fa0157abff1f7ebd6e9bfd5e015c7c0e1d'
  has: 600760008873ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020016000206000826000191660001916815260200190815260200160002060009054906101000a900460ff16806113aa57
  says: trade reads orders[user][hash] (slot 7) and skips the signature check when the maker stored the order
  for:
  - evidence-1
  - justification
  - what
- id: ecall
  bytecode: '0xe90067fa0157abff1f7ebd6e9bfd5e015c7c0e1d'
  has: 5af1158015611388573d6000803e3d6000fd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff16145b80156113b6575088431115
  says: the ecrecover result, called with all gas, is compared with the maker, then block.number <= expires is required
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xe90067fa0157abff1f7ebd6e9bfd5e015c7c0e1d'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash is the Ethereum signed-message hash of the order
  for:
  - what
- id: order-store
  bytecode: '0xe90067fa0157abff1f7ebd6e9bfd5e015c7c0e1d'
  has: 6001600760003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020016000206000836000191660001916815260200190815260200160002060006101000a81548160ff0219169083151502179055
  says: order sets orders[msg.sender][hash] to true with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-sel
  selector: '0xe90067fa0157abff1f7ebd6e9bfd5e015c7c0e1d'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  says: the code has order(address,uint256,address,uint256,uint256,uint256)
  for:
  - evidence-1
- id: order-call
  call: '0xe90067fa0157abff1f7ebd6e9bfd5e015c7c0e1d'
  data: '0x0b927666000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a plain address can post an order with order()
  for:
  - action
  - evidence-1
  - justification
- id: withdraw-call
  bytecode: '0xe90067fa0157abff1f7ebd6e9bfd5e015c7c0e1d'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168160405160006040518083038185875af1925050501515611e6357600080fd
  says: withdraw pays the caller its ETH with call and all remaining gas, and reverts if the call fails
  for:
  - evidence-2
  - justification
  - what
- id: withdraw-run
  call: '0xe90067fa0157abff1f7ebd6e9bfd5e015c7c0e1d'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'a plain address calling withdraw succeeds: no signature is asked'
  for:
  - evidence-2
  - what
- id: deposit
  bytecode: '0xe90067fa0157abff1f7ebd6e9bfd5e015c7c0e1d'
  has: 5434613418565b600660008073ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168152602001908152602001600020819055
  says: 'deposit adds msg.value to tokens[0][caller]: the ETH held is credited to depositors'
  for:
  - what
  - whose
- id: admin-bal
  call: '0xe90067fa0157abff1f7ebd6e9bfd5e015c7c0e1d'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x194afbf7a5000eef3e166e1771efbaf5bf9f8611'
  is: '0'
  says: the admin, which is also the fee account, has no ETH balance on the exchange
  for:
  - whose
- id: fee-acct
  call: '0xe90067fa0157abff1f7ebd6e9bfd5e015c7c0e1d'
  fn: feeAccount()(address)
  is: '0x194afbf7a5000eef3e166e1771efbaf5bf9f8611'
  says: the fee account is the admin's address
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe90067fa0157abff1f7ebd6e9bfd5e015c7c0e1d'
  is: '5000000000000000'
  says: the exchange holds 0.005 ETH
  for:
  - evidence-2
  - what
  - whose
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
- who: r-e90067fa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EtherDelta-style exchange: trade accepts an order stored with order() or signed by
    the maker with ECDSA; withdraw needs no signature. INFORMATIONAL PQ-19 notice, not LOW; the old note''s claim
    that there is no on-chain order path was wrong. Bytecode evidence, so a candidate. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: trade accepts orders[user][hash] or an ecrecover match; order() stores orders[msg.sender][hash] unsigned; order and withdraw succeed from a plain address"
  claims: "e4d6d5a009b793f63b942ee1d8aa1170e6263d57aa85a01571d02c3fc718dce5"
related: []
---

## What happens

This exchange fills a maker's order when the maker stored it with order() or signed it with ECDSA. A maker whose account takes real code loses the signed route only; an EIP-7702 delegation keeps it. It holds 0.005 ETH of depositors, which leaves by withdraw with all gas and no signature.

## Evidence

- The [code](https://etherscan.io/address/0xe90067fa0157abff1f7ebd6e9bfd5e015c7c0e1d#code) fills an order stored by its maker, or whose signed hash recovers to the maker; order() stores one with no signature.
- The [exchange](https://etherscan.io/address/0xe90067fa0157abff1f7ebd6e9bfd5e015c7c0e1d#code) holds 0.005 ETH; withdraw pays a trader's own ETH with all gas and asks no signature.

## Reviewer notes

### Mechanism

Unverified code. trade (selector 0x0e9bb90b, body at 0x110f) hashes address(this), tokenGet, amountGet, tokenGive, amountGive, expires and nonce with sha256, then accepts the order if orders[user][hash] (slot 7) is set, or else if ecrecover of the Ethereum signed-message hash equals user; the precompile gets all remaining gas (GAS CALL at 0x1377). It then requires block.number <= expires and orderFills (slot 8) plus the amount <= amountGet, and moves balances (tokens, slot 6). order (0x0e70) builds the same sha256 hash and sets orders[msg.sender][hash] = true with no signature, so a maker places the same order by a direct call. withdraw (0x1cdf) debits tokens[0][caller] and pays the caller with call.value and all gas, reverting on failure; withdrawToken calls the token's transfer with all gas. deposit (0x2cc6) credits msg.value to tokens[0][caller]. The admin functions set the admin, fee account, account-levels contract, fees and a per-address flag; none moves a trader's balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: the selector 0x1626ba7e is not in the code; trade calls only the ecrecover precompile.
- Ruled out: the template's reading (no on-chain order path): this code has order() (selector 0x0b927666), which stores orders by caller; a call from a plain address succeeds at the block.
- Ruled out: a fixed gas amount: the ecrecover call passes all remaining gas (5a f1 at 0x1376); the dossier lists no replay.
- Ruled out: locked ETH: withdraw sends ETH with call and all gas, not a 2,300-gas transfer.
- Ruled out: the old LOW rating: a maker must move its own account to real code first, so this is a migration notice.
- Ruled out: the one recovery the public table holds (tx 0x6c81d8f8..., block 9,178,676) is a cancelOrder call that failed; it shows no accepted signature and is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
