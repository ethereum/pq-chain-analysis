---
id: contract-7b69c594-fixed-signer
format: 2
title: Trading contract's six fixed signer keys stop counting once they take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a key holder moves its account to real code; the six keys are written into code with
  no upgrade.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b69c5942e2e9f4dbf6386d683325a9a143ecd67'
  code: bytecode
  code_url: https://etherscan.io/address/0x7b69c5942e2e9f4dbf6386d683325a9a143ecd67#code
  copies: 2
  family: c245c8c352ae4b1f3207d12ddd93f774
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Keep one of the six keys free of real code, or deploy a new contract with new keys, before the key accounts
  migrate.
evidence_level: bytecode
checks:
- id: sel-1271
  selector: '0x7b69c5942e2e9f4dbf6386d683325a9a143ecd67'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the ERC-1271 isValidSignature function
  for:
  - what
- id: router
  bytecode: '0x7b69c5942e2e9f4dbf6386d683325a9a143ecd67'
  has: 337f000000000000000000000000111111125421ca6dc452d289314280a0f8842a65861603
  says: isValidSignature compares the caller with the router 0x111111125421ca6dc452d289314280a0f8842a65, a constant
  for:
  - what
- id: router-name
  call: '0x111111125421ca6dc452d289314280a0f8842a65'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - 1inch Aggregation Router
  - '6'
  - 1
  - '0x111111125421ca6dc452d289314280a0f8842a65'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: that router names itself 1inch Aggregation Router version 6
  for:
  - what
- id: recover
  bytecode: '0x7b69c5942e2e9f4dbf6386d683325a9a143ecd67'
  has: 929350816080915f935282805260015afa505f51
  says: the signature is recovered by the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: key1-sig
  bytecode: '0x7b69c5942e2e9f4dbf6386d683325a9a143ecd67'
  has: 7f000000000000000000000000924465cf8cfc56b56539a5c59f2a85bfd64adb931681149182
  says: the recovered address is compared with the constant 0x924465cf8cfc56b56539a5c59f2a85bfd64adb93
  for:
  - action
  - evidence-1
  - justification
  - what
- id: keys-sig
  bytecode: '0x7b69c5942e2e9f4dbf6386d683325a9a143ecd67'
  has: 7f0000000000000000000000003eb5ba7f608609cdc9375c8f8f93861af0b69b1b81168214
  says: and with the other constants in turn, the first being 0x3eb5ba7f608609cdc9375c8f8f93861af0b69b1b
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x7b69c5942e2e9f4dbf6386d683325a9a143ecd67'
  has: 7f1626ba7e00000000000000000000000000000000000000000000000000000000
  says: a match returns the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-1
  - what
- id: key1-caller
  bytecode: '0x7b69c5942e2e9f4dbf6386d683325a9a143ecd67'
  has: 7f000000000000000000000000924465cf8cfc56b56539a5c59f2a85bfd64adb9316331415
  says: functions require the caller to be 0x924465cf8cfc56b56539a5c59f2a85bfd64adb93 (or another of the six)
  for:
  - what
  - whose
- id: keys-caller
  bytecode: '0x7b69c5942e2e9f4dbf6386d683325a9a143ecd67'
  has: 7f0000000000000000000000007a1952802033670bad35d421d3d9041949be843216331415
  says: the same caller checks name 0x7a1952802033670bad35d421d3d9041949be8432, the sixth key
  for:
  - what
  - whose
- id: no-proxy
  storage: '0x7b69c5942e2e9f4dbf6386d683325a9a143ecd67'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0x7b69c5942e2e9f4dbf6386d683325a9a143ecd67'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
  - what
- id: eth-0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7b69c5942e2e9f4dbf6386d683325a9a143ecd67'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: weth-0
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7b69c5942e2e9f4dbf6386d683325a9a143ecd67'
  is: 0
  says: the contract holds no WETH
  for:
  - what
- id: eoa-1
  nonce: '0x924465cf8cfc56b56539a5c59f2a85bfd64adb93'
  min: 11000
  says: the first key has sent over 11,000 transactions
  for:
  - action
  - evidence-2
- id: eoa-2
  nonce: '0x3eb5ba7f608609cdc9375c8f8f93861af0b69b1b'
  min: 11000
  says: the second key has sent over 11,000 transactions
  for:
  - action
  - evidence-2
- id: eoa-3
  nonce: '0x9d56e8efd23dc2e554766842fff09d7c50e0b258'
  min: 11000
  says: the third key has sent over 11,000 transactions
  for:
  - action
  - evidence-2
- id: eoa-4
  nonce: '0xf7a566bd095ba992434ae99d01d7222748964f79'
  min: 11000
  says: the fourth key has sent over 11,000 transactions
  for:
  - action
  - evidence-2
- id: eoa-5
  nonce: '0x668642004bd0c9f82e3572046da864af38c2f59a'
  min: 11000
  says: the fifth key has sent over 11,000 transactions
  for:
  - action
  - evidence-2
- id: eoa-6
  nonce: '0x7a1952802033670bad35d421d3d9041949be8432'
  min: 11000
  says: the sixth key has sent over 11,000 transactions
  for:
  - action
  - evidence-2
- id: code-1
  code: '0x924465cf8cfc56b56539a5c59f2a85bfd64adb93'
  is: empty
  says: the first key has no code
  for:
  - evidence-2
- id: code-2
  code: '0x3eb5ba7f608609cdc9375c8f8f93861af0b69b1b'
  is: empty
  says: the second key has no code
  for:
  - evidence-2
- id: code-3
  code: '0x9d56e8efd23dc2e554766842fff09d7c50e0b258'
  is: empty
  says: the third key has no code
  for:
  - evidence-2
- id: code-4
  code: '0xf7a566bd095ba992434ae99d01d7222748964f79'
  is: empty
  says: the fourth key has no code
  for:
  - evidence-2
- id: code-5
  code: '0x668642004bd0c9f82e3572046da864af38c2f59a'
  is: empty
  says: the fifth key has no code
  for:
  - evidence-2
- id: code-6
  code: '0x7a1952802033670bad35d421d3d9041949be8432'
  is: empty
  says: the sixth key has no code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-7b69c594, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified ERC-1271 contract (explorer label: 1inch): isValidSignature accepts a signature only
    when ecrecover (all gas, no ERC-1271 fallback) returns six keys fixed in code, all without code (each over 11,000
    txs); the refuter confirmed the recovery is reached by a gas comparison of read-only calls. No proxy, no upgrade,
    no storage write, so moved from signer-upgrade-only to fixed-signer, PQ-17, re-rated MEDIUM to INFORMATIONAL
    (a migration notice); the key holders keep their direct owner-only calls. Refuter agreed; no correction by the
    reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified ERC-1271 contract (explorer label: 1inch): isValidSignature accepts a signature only when ecrecover (all gas, no ERC-1271 fallback) returns six keys fixed in code, all without code (each..."
  claims: "b0cb783626ce0981ee95379c1486978bb27802bb16677bdb46bd706da406daa7"
related: []
---

## What happens

It tells 1inch's router a signature is valid if it recovers to one of six keys fixed in its code. A key whose account takes real code stops counting; an EIP-7702 delegation still works. The keys cannot change. It holds no ETH or WETH; the six keys, which also call it directly, can fund and use it.

## Evidence

- Its [unverified code](https://etherscan.io/address/0x7b69c5942e2e9f4dbf6386d683325a9a143ecd67#code) recovers the signer with ecrecover and compares it with six addresses written into the code.
- The six [keys](https://etherscan.io/address/0x924465cf8cfc56b56539a5c59f2a85bfd64adb93) are plain accounts with no code that have each sent over 11,000 transactions.

## Reviewer notes

### Mechanism

isValidSignature(bytes32,bytes) (0x1626ba7e) at 0x342e: when the caller is the 1inch Aggregation Router v6 (0x1111...0a65, a constant), the hash is first bound to this address (keccak of hash and address(this)); otherwise the hash is used as given. The routine at 0x50ad parses a 65- or 64-byte signature, rejects high s, and calls the ecrecover precompile with all gas (PUSH1 1 GAS STATICCALL). The result is compared with six PUSH32 constants (0x924465cf, 0x3eb5ba7f, 0x9d56e8ef, 0xf7a566bd, 0x66864200, 0x7a195280); any match returns 0x1626ba7e. About thirty other functions require CALLER to be one of the same six constants, so the keys operate the contract by direct calls, which keep working for an account with code. The code has no DELEGATECALL and no upgrade selector, and the keys are immediates, so no function can replace them.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount to the precompile: the recovery forwards all gas (60015afa), so nothing breaks at activation by itself.
- Ruled out: an ERC-1271 or code-size path for a key with code: the only recovery compares the ecrecover result with the six constants.
- Ruled out: upgrade-only signer (the row's old root issue): there is no proxy slot, no DELEGATECALL and no upgradeTo, so no upgrade can replace the keys; the root issue is a fixed signer set.
- Ruled out: a key that is already a contract or unset: all six have empty code and nonces above 11,000 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
