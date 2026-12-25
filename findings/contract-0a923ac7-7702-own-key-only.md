---
id: contract-0a923ac7-7702-own-key-only
format: 2
title: This account's own signatures would stop counting if it took real code
status: confirmed
severity: INFORMATIONAL
justification: Works while the account keeps its EIP-7702 delegation; only its own move to real code voids its signatures.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0x0a923ac79efabf69d9f49c32399565156a06a237'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/0xd1596a99608e02d0468c876e8ab0c639ca4d4590848f3b901f724e64d4957611.sol
  proxy_of: null
  copies: 272
  family: '0x0e54d99d413edc72efc9fc629ca034bf2ff1ec4299b402027231abc99e3a0a83'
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
action: Keep the EIP-7702 delegation, or move to account logic with another key, before giving this account real
  code.
evidence_level: bytecode
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the delegate's code is byte-identical to the confirmed twin's (keccak 0xd1596a99...7611 at the block), and checks erc1271, recover, self and magic re-run on this delegate: isValidSignature answers only for a recovery equal to ADDRESS; delegation, nonce and holdings re-read at 26664000; value.usd 0, so liveness"
  claims: "38f666c3035d2d5fa18f5baa215f38584e31d747865587bd198cdd7e095d7484"
related:
- contract-c5e1cc09-7702-own-key-only
checks:
- id: erc1271
  selector: '0x7d745c3a3d8446fc75bf771524245576bc345b44'
  fn: isValidSignature(bytes32,bytes)
  says: the delegate code answers ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x7d745c3a3d8446fc75bf771524245576bc345b44'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - justification
  - what
- id: self
  bytecode: '0x7d745c3a3d8446fc75bf771524245576bc345b44'
  has: 5b6001600160a01b03163014905081611ca1
  says: in isValidSignature the recovered address is compared with the address the code runs at (ADDRESS EQ)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x7d745c3a3d8446fc75bf771524245576bc345b44'
  has: 630b135d3f60e11b
  says: the code builds the ERC-1271 magic value 0x1626ba7e that isValidSignature returns on a match
  for:
  - evidence-1
  - what
- id: deleg
  code: '0x0a923ac79efabf69d9f49c32399565156a06a237'
  is: delegation
  target: '0x7d745c3a3d8446fc75bf771524245576bc345b44'
  says: the account's code is an EIP-7702 delegation to 0x7d74…5b44
  for:
  - what
  - justification
  - action
  - evidence-2
- id: nonce
  nonce: '0x0a923ac79efabf69d9f49c32399565156a06a237'
  is: 2
  says: the account's transaction nonce is 2
  for:
  - evidence-2
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0a923ac79efabf69d9f49c32399565156a06a237'
  is: 5792911320000
  says: the account holds 0.00000579 ETH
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

This account delegates through EIP-7702 to code that tells other contracts a signature is valid only when it recovers to the account's own address. As a delegation this keeps working; if the account took real code, its signatures would stop counting and the ETH it holds would be locked.

## Evidence

- The [delegate code](https://etherscan.io/address/0x7d745c3a3d8446fc75bf771524245576bc345b44#code) answers isValidSignature only when the recovered address equals the account itself.
- The [account](https://etherscan.io/address/0x0a923ac79efabf69d9f49c32399565156a06a237) delegates to this logic, has nonce 2 and holds 0.00000579 ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to code that implements ERC-1271 isValidSignature. The function calls the ecrecover precompile (address 1) with all remaining gas, compares the recovered address with ADDRESS, and returns the ERC-1271 magic value 0x1626ba7e only on a match. Under EIP-8151 a recovery of an address with real code returns nothing, so as real code the account's signatures stop counting.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0x7d745c3a3d8446fc75bf771524245576bc345b44; the delegate's runtime code is 12,829 bytes and its hash equals the carded twin delegate 0x0a180eefac5cc5b83de45744cf64f7c7d01bdcc0's code. The account holds 0.00000579 ETH and has nonce 2.
- Accounts on this delegate: 272. This account holds the most on the delegate (by USD value, then ETH); the other 271 accounts are its copies.
- The code reading is the carded twin's (contract-c5e1cc09-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (contract-c5e1cc09-7702-own-key-only).
- 2026-12-24: copies stay 272, every account on the delegate at block 26,664,000 (#3670).
