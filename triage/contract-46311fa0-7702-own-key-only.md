---
id: contract-46311fa0-7702-own-key-only
format: 2
title: Account's signed-order logic refuses its own key once it takes real code
status: candidate
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the account itself moves to real code.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0x46311fa0998dcd686e1d0723e5a7e565c7d45e8d'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x46311fa0998dcd686e1d0723e5a7e565c7d45e8d#code
  proxy_of: null
  copies: 1
  family: '0xde07677eca76a02a09eb5e2d41e531563bdd06a44f72aa97270815892e8e8b3d'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move funds out first, before this account takes real code that runs this
  logic.
evidence_level: bytecode
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-02b08cfb-7702-own-key-only
checks:
- id: self-sig
  bytecode: '0x4d3974963e32a8fd370a2816e173b6d2bc8a92a4'
  has: 82805260015afa1561213b5773ffffffffffffffffffffffffffffffffffffffff5f51168015159081612134575090565b905030149056
  says: the recovery (STATICCALL to precompile 1, all gas) passes only when the recovered address equals the code's
    own address (ADDRESS EQ)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own-code
  bytecode: '0x4d3974963e32a8fd370a2816e173b6d2bc8a92a4'
  has: 5b6017303b03611ecb57303b9062ef0100
  says: the logic reads its own 23-byte code and its 0xef0100 delegation prefix to find the relaying contract
  for:
  - what
- id: relay-only
  bytecode: '0x4d3974963e32a8fd370a2816e173b6d2bc8a92a4'
  has: 73ffffffffffffffffffffffffffffffffffffffff82169283330361088957
  says: the signed order runs only when the caller is that delegation target (CALLER SUB, revert 0xe62c04ab)
  for:
  - action
  - what
- id: eip1271-self
  bytecode: '0x4d3974963e32a8fd370a2816e173b6d2bc8a92a4'
  has: 5b926120c556
  says: isValidSignature passes the signature to the same recovery helper, which compares with ADDRESS
  for:
  - what
- id: margin
  bytecode: '0x4d3974963e32a8fd370a2816e173b6d2bc8a92a4'
  has: '0x67ffffffffffffffff610b728a611c85565b16906161a88201809211610776571061'
  says: the fixed 25,000 margin is tested against gasleft before the recovery; the inner call gets the same masked
    value
  for:
  - notes
- id: deleg
  code: '0x46311fa0998dcd686e1d0723e5a7e565c7d45e8d'
  is: delegation
  target: '0x4d3974963e32a8fd370a2816e173b6d2bc8a92a4'
  says: the account's code is an EIP-7702 delegation to 0x4d39…92a4
  for:
  - what
  - justification
  - action
  - evidence-2
- id: nonce
  nonce: '0x46311fa0998dcd686e1d0723e5a7e565c7d45e8d'
  is: 23
  says: the account's transaction nonce is 23
  for:
  - evidence-2
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x46311fa0998dcd686e1d0723e5a7e565c7d45e8d'
  is: 315408429000
  says: the account holds 0.000000315 ETH
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
---

## What happens

This account delegates to order logic that runs a call only when the logic's own contract relays an order the account itself signed. An EIP-7702 delegation keeps working. As real code, its signatures would stop counting and it could not send transactions, locking what it holds.

## Evidence

- The account [delegates](https://etherscan.io/address/0x46311fa0998dcd686e1d0723e5a7e565c7d45e8d) to [order logic](https://etherscan.io/address/0x4d3974963e32a8fd370a2816e173b6d2bc8a92a4#code) that compares the recovered signer with the account's own address.
- The [account](https://etherscan.io/address/0x46311fa0998dcd686e1d0723e5a7e565c7d45e8d) delegates to this logic, has nonce 23 and holds 0.000000315 ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to unverified order logic. Its recovery helper calls the 0x01 precompile and compares the recovered address with ADDRESS; the signed order runs only when the caller is the delegation target the logic reads from its own 0xef0100 code, and isValidSignature passes the signature to the same self-comparison. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the signed order cannot run.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0x4d3974963e32a8fd370a2816e173b6d2bc8a92a4; the delegate's runtime code is 9,423 bytes and its hash equals the carded twin delegate 0xaf01ea70ff962cac41acd27b95f552d2343a03c8's code. The account holds 0.000000315 ETH and has nonce 23.
- Accounts on this delegate: 1. This is the only account on the delegate.
- The code reading is the carded twin's (contract-02b08cfb-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (contract-02b08cfb-7702-own-key-only).
