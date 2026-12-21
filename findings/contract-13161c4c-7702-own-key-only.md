---
id: contract-13161c4c-7702-own-key-only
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
  address: '0x13161c4cb117bd6ef88bc13ee65a4204f1e95020'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/0xd1596a99608e02d0468c876e8ab0c639ca4d4590848f3b901f724e64d4957611.sol
  proxy_of: null
  copies: 198
  family: '0xe35cae8b95fcdfabddbc4f0ad13de2e8a2cb98c4f963e5b9c21e3b29dacc53a1'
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
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: its code hash equals the confirmed twin's at the block (checks hash, twinhash), so the twin's reading holds: isValidSignature answers only for a recovery equal to ADDRESS; delegation, nonce and holdings re-read at 26664000"
  claims: "f1ae9a4c9acfbc50bae6dae864756a027fb92a145b41db5b14abcd13132cc3cd"
related:
- contract-c5e1cc09-7702-own-key-only
checks:
- id: erc1271
  selector: '0x47cc016c496fce0bd2c1d06a8e4102c1d23f513c'
  fn: isValidSignature(bytes32,bytes)
  says: the delegate code answers ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x47cc016c496fce0bd2c1d06a8e4102c1d23f513c'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - justification
  - what
- id: self
  bytecode: '0x47cc016c496fce0bd2c1d06a8e4102c1d23f513c'
  has: 5b6001600160a01b03163014905081611ca1
  says: in isValidSignature the recovered address is compared with the address the code runs at (ADDRESS EQ)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x47cc016c496fce0bd2c1d06a8e4102c1d23f513c'
  has: 630b135d3f60e11b
  says: the code builds the ERC-1271 magic value 0x1626ba7e that isValidSignature returns on a match
  for:
  - evidence-1
  - what
- id: deleg
  code: '0x13161c4cb117bd6ef88bc13ee65a4204f1e95020'
  is: delegation
  target: '0x47cc016c496fce0bd2c1d06a8e4102c1d23f513c'
  says: the account's code is an EIP-7702 delegation to 0x47cc…513c
  for:
  - what
  - justification
  - action
  - evidence-2
- id: dcode
  code: '0x47cc016c496fce0bd2c1d06a8e4102c1d23f513c'
  is: contract
  bytes: 12829
  says: the delegate holds 12,829 bytes of runtime code
  for:
  - notes
- id: hash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args:
  - '0x47cc016c496fce0bd2c1d06a8e4102c1d23f513c'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0xd1596a99608e02d0468c876e8ab0c639ca4d4590848f3b901f724e64d4957611'
  says: keccak256 of the delegate's runtime code, read by EXTCODEHASH in a probe that the call places at an unused address
  for:
  - notes
  - what
- id: twinhash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args:
  - '0x0a180eefac5cc5b83de45744cf64f7c7d01bdcc0'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0xd1596a99608e02d0468c876e8ab0c639ca4d4590848f3b901f724e64d4957611'
  says: the same probe gives the same hash for the delegate of the related card, so both run the same code
  for:
  - notes
  - what
- id: nonce
  nonce: '0x13161c4cb117bd6ef88bc13ee65a4204f1e95020'
  is: 2
  says: the account's transaction nonce is 2
  for:
  - evidence-2
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x13161c4cb117bd6ef88bc13ee65a4204f1e95020'
  is: 1025649054000
  says: the account holds 0.00000103 ETH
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

- The [delegate code](https://etherscan.io/address/0x47cc016c496fce0bd2c1d06a8e4102c1d23f513c#code) answers isValidSignature only when the recovered address equals the account itself.
- The [account](https://etherscan.io/address/0x13161c4cb117bd6ef88bc13ee65a4204f1e95020) delegates to this logic, has nonce 2 and holds 0.00000103 ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to code that implements ERC-1271 isValidSignature. The function calls the ecrecover precompile (address 1) with all remaining gas, compares the recovered address with ADDRESS, and returns the ERC-1271 magic value 0x1626ba7e only on a match. Under EIP-8151 a recovery of an address with real code returns nothing, so as real code the account's signatures stop counting.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0x47cc016c496fce0bd2c1d06a8e4102c1d23f513c; the delegate's runtime code is 12,829 bytes and its hash equals that of the carded twin delegate 0x0a180eefac5cc5b83de45744cf64f7c7d01bdcc0 (checks dcode, hash, twinhash). The account holds 0.00000103 ETH and has nonce 2.
- The code reading is the carded twin's (contract-c5e1cc09-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (contract-c5e1cc09-7702-own-key-only).
- 2026-12-19: confirmed on #3786 by a reader who is not the finder: the delegate's code hash equals the twin delegate's at the block, so the twin card's reading applies; the account's delegation, nonce and holdings were re-read.
