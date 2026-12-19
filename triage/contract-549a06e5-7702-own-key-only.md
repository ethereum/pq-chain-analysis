---
id: contract-549a06e5-7702-own-key-only
format: 2
title: Account's signed batches stop if it takes this logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0x549a06e5dabe10d553780e049c68402f5c5d6e37'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x549a06e5dabe10d553780e049c68402f5c5d6e37#code
  proxy_of: null
  copies: 102
  family: '0x997e62cca43a05ba11f5eaccb64ff3be9f7f7abe99d64bffa07b0cf46a55c9e2'
  upgradeable: null
  admin: null
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-5e16c0ae-7702-own-key-only
checks:
- id: sel
  selector: '0x134ea8027411eff9df49c064a851e23547edad8b'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the signed batch function is in the code
  for:
  - what
- id: own
  bytecode: '0x134ea8027411eff9df49c064a851e23547edad8b'
  has: 3092916100db91469185918a908a90602001610621565b6040516020818303038152906040528051906020012090505f6100ff8286866102d3565b9050826001600160a01b0316816001600160a01b03161461016757
  says: ADDRESS (0xc5, SWAP3 to the frame base) is copied by DUP3 at 0x102, after the hash and recovery 0x2d3, and
    EQ'd with the signer at 0x116
  for:
  - action
  - evidence-1
  - justification
  - what
- id: addr
  bytecode: '0x134ea8027411eff9df49c064a851e23547edad8b'
  has: 3092916100db9146
  says: ADDRESS is pushed at the start of the signed path
  for:
  - evidence-1
- id: hot
  bytecode: '0x134ea8027411eff9df49c064a851e23547edad8b'
  has: 7f0000000000000000000000008a75db261ffeee40ac53195e43a9db4cec9617e6
  says: the hotWallet immutable is pushed at 0x47, in the branch of its getter 0x29113bc8
  for:
  - notes
- id: rec
  bytecode: '0x134ea8027411eff9df49c064a851e23547edad8b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: msg
  bytecode: '0x134ea8027411eff9df49c064a851e23547edad8b'
  has: 454950373730323a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert text "EIP7702: invalid signature"'
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: deleg
  code: '0x549a06e5dabe10d553780e049c68402f5c5d6e37'
  is: delegation
  target: '0x134ea8027411eff9df49c064a851e23547edad8b'
  says: the account's code is an EIP-7702 delegation to 0x134e…ad8b
  for:
  - what
  - justification
  - action
  - evidence-3
  - whose
- id: nonce
  nonce: '0x549a06e5dabe10d553780e049c68402f5c5d6e37'
  is: 10
  says: the account's transaction nonce is 10
  for:
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x549a06e5dabe10d553780e049c68402f5c5d6e37'
  is: 0
  says: the account holds no ETH
  for:
  - evidence-3
- id: tok-wlfi
  call: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x549a06e5dabe10d553780e049c68402f5c5d6e37'
  is: 92821170000000000000
  says: the account holds 92.82 WLFI
  for:
  - evidence-3
  - notes
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A relayer runs a batch only with a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [logic's code](https://etherscan.io/address/0x134ea8027411eff9df49c064a851e23547edad8b#code) runs a signed batch only when the signature recovers the address it runs at.
- The [same code](https://etherscan.io/address/0x134ea8027411eff9df49c064a851e23547edad8b#code) reverts with "EIP7702: invalid signature" when another key signs.
- The [account](https://etherscan.io/address/0x549a06e5dabe10d553780e049c68402f5c5d6e37) delegates to this logic, has nonce 10 and holds no ETH and 92.82 WLFI.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to unverified batch logic. execute(calls, signature) recovers the signer through the 0x01 precompile with all remaining gas, compares it with ADDRESS, and reverts 'EIP7702: invalid signature' when they differ. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code its signed batches cannot run.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0x134ea8027411eff9df49c064a851e23547edad8b; the delegate's runtime code is 2,179 bytes and its hash equals the carded twin delegate 0x3cca057a2104eb0251d4272eaae169152033b67e's code. The account holds no ETH and 92.82 WLFI and has nonce 10.
- Accounts on this delegate: 102. This account holds the most on the delegate (by USD value, then ETH); the other 101 accounts are its copies.
- The code reading is the carded twin's (contract-5e16c0ae-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (contract-5e16c0ae-7702-own-key-only).
