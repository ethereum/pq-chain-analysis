---
id: contract-1a228a23-fixed-signer
format: 2
title: ERC-1271 signatures stop once this contract's fixed owner takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner moves to real code; the owner is fixed in code, only a new deployment replaces
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a228a23d25d05a517ae115f023c5b8c7a90c366'
  label: '1inch: Fusion Resolver (1inch Labs)'
  code: bytecode
  code_url: https://etherscan.io/address/0x1a228a23d25d05a517ae115f023c5b8c7a90c366#code
  copies: 6
  family: f971fb88e616896548268cd940e5b74a
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Deploy a contract with another signer before the owner account moves to real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: sel
  selector: '0x1a228a23d25d05a517ae115f023c5b8c7a90c366'
  fn: isValidSignature(bytes32,bytes)
  says: the contract exposes ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x1a228a23d25d05a517ae115f023c5b8c7a90c366'
  has: 60805f91600435815282805260015afa
  says: the hash from calldata goes to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x1a228a23d25d05a517ae115f023c5b8c7a90c366'
  has: 5b5073ffffffffffffffffffffffffffffffffffffffff809116817f00000000000000000000000079aa16eb4cb86a7c87cac134b479acea74e96d0b168114918215611f9b575b505015611f735760207f1626ba7e
  says: the recovered address is masked and compared with the constant owner address; only a match returns the ERC-1271
    magic value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: emptyrefused
  call: '0x1a228a23d25d05a517ae115f023c5b8c7a90c366'
  data: '0x1626ba7eabababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: a signature the precompile cannot recover (it returns nothing, as under EIP-8151 for a signer with real
    code) is refused
  for:
  - what
- id: ownercall
  bytecode: '0x1a228a23d25d05a517ae115f023c5b8c7a90c366'
  has: 5b92919073ffffffffffffffffffffffffffffffffffffffff807f00000000000000000000000079aa16eb4cb86a7c87cac134b479acea74e96d0b163314159081611e3b575b5061058557
  says: 'arbitraryCalls accepts only the caller 0x79aa…6d0b, the same address that signs: the operator of this contract'
  for:
  - whose
- id: ownercode
  code: '0x79aa16eb4cb86a7c87cac134b479acea74e96d0b'
  is: empty
  says: the owner has no code at the block, so its signatures recover today
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0x79aa16eb4cb86a7c87cac134b479acea74e96d0b'
  is: 0
  says: the owner has sent no transaction by the block
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a228a23d25d05a517ae115f023c5b8c7a90c366'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-2
- id: notproxy
  storage: '0x1a228a23d25d05a517ae115f023c5b8c7a90c366'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: 'the EIP-1967 implementation slot is empty: not a proxy'
  for:
  - justification
  - what
- id: noupgrade
  selector: '0x1a228a23d25d05a517ae115f023c5b8c7a90c366'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-1a228a23, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified ERC-1271 contract (explorer tag: a 1inch Fusion resolver): isValidSignature recovers
    an ECDSA signer with all gas and accepts it only if it equals an owner written as a constant in the code; no
    proxy slot, no upgrade function, no setter. Moved from signer-upgrade-only (HIGH) to fixed-signer, INFORMATIONAL,
    PQ-17: no upgrade can replace the owner, only a new deployment, and it breaks only if the owner moves its own
    account to real code (a migration notice). The owner is a plain account with nonce 0; the contract holds no
    ETH or WETH. A candidate on bytecode evidence. The refuter agreed with every part.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature accepts only ecrecover equal to constant 0x79aa\u20266d0b (compare, recover checks); not a proxy, no upgrade; owner has no code at the block"
  claims: "122d5f4556e5284b5add6dc589f262b6b513d3cab6f8cdc8e0d922fe22af7dea"
related: []
---

## What happens

The contract answers ERC-1271 requests by recovering an ECDSA signer and accepting it only if it equals an owner fixed in its code. Once that owner's account takes real code, every signature is refused, and no function replaces the owner.

## Evidence

- [Bytecode](https://etherscan.io/address/0x1a228a23d25d05a517ae115f023c5b8c7a90c366#code): isValidSignature compares the recovered address with constant 0x79aa…6d0b.
- At the block the [owner](https://etherscan.io/address/0x79aa16eb4cb86a7c87cac134b479acea74e96d0b) has no code and has sent no transaction; the contract holds no ETH.

## Reviewer notes

### Mechanism

isValidSignature(bytes32,bytes) (selector 0x1626ba7e, unverified bytecode) accepts a 65-byte or 64-byte signature, writes the hash and (v, r, s) to memory and calls the ecrecover precompile with all remaining gas (PUSH1 0x01, GAS, STATICCALL at offset 8196). It masks the result to an address and compares it with the PUSH32 constant 0x79aa16eb4cb86a7c87cac134b479acea74e96d0b; on a match it returns 0x1626ba7e, otherwise 0xffffffff. The same constant is the only caller the owner-only functions accept (arbitraryCalls checks CALLER against it). The constant sits in the runtime code; the address is not a proxy and has no upgrade selector. Under EIP-8151 the precompile returns nothing for an owner with real code, so the comparison fails and every signature is refused, as an eth_call with an unrecoverable signature already shows today.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an owner with code: the only STATICCALL in isValidSignature is the one to the precompile (offset 8199).
- Ruled out: a fixed gas amount on the recovery: the precompile call forwards GAS (bytes 60015afa), so nothing fails with nobody migrating.
- Ruled out: a direct path: the owner's own calls to the owner-only functions keep working after it moves, but they do not stand in for this contract's signature when another protocol asks it through ERC-1271.
- Ruled out: replacing the owner: no storage write holds it; it is a constant in code that is not a proxy and has no upgradeTo or upgradeToAndCall selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
