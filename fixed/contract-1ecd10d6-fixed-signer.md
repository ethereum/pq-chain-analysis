---
id: contract-1ecd10d6-fixed-signer
format: 2
title: Five fixed owner keys stop signing for this contract once they take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; the five owners are fixed in the code and
  cannot be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  label: 'deployed by 1inch: Deployer 5'
  code: bytecode
  code_url: https://etherscan.io/address/0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97#code
  copies: 2
  family: ef17d03d91427a043d3a352b3f31e757
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Before an owner's account takes real code, sign for this contract with another owner key; for new owners,
  deploy a new contract.
evidence_level: bytecode
checks:
- id: code
  code: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  is: contract
  bytes: 6133
  says: the address runs 6,133 bytes of code
  for:
  - notes
- id: recover
  bytecode: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  has: 6020600060808360015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: is-valid
  bytecode: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  has: 6102926101748585856110ba56
  says: isValidSignature passes the hash and signature to the recovery routine and its result to the owner check
    before choosing the magic value
  for:
  - evidence-1
  - what
- id: owner-list
  bytecode: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  has: 7f00000000000000000000000055dcad916750c19c4ec69d65ff0317767b36ce90
  says: the first owner address is a constant in the code, as are the others compared after it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners-true
  call: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  fn: isOwner(address)(bool)
  args:
  - '0x55dcad916750c19c4ec69d65ff0317767b36ce90'
  is: true
  says: 0x55dcad91... is an owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: owner-2
  call: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  fn: isOwner(address)(bool)
  args:
  - '0x315b47a8c3780434b153667588db4ca628526e20'
  is: true
  says: 0x315b47a8... is an owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: owner-3
  call: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  fn: isOwner(address)(bool)
  args:
  - '0x1739b308d2232f9987975298c4459b5e51fa272e'
  is: true
  says: 0x1739b308... is an owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: owner-4
  call: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  fn: isOwner(address)(bool)
  args:
  - '0x49bcbc58848ac642b48f3d824d8b728a1045d08b'
  is: true
  says: 0x49bcbc58... is an owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: owner-5
  call: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  fn: isOwner(address)(bool)
  args:
  - '0xb398ffef80144095b8712c70a0c09886c8151feb'
  is: true
  says: 0xb398ffef... is an owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: other-false
  call: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  fn: isOwner(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: false
  says: another address is not an owner
  for:
  - what
- id: bad-sig
  call: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222221b'
  is: '0xffffffff'
  says: a signature from no owner is refused
  for:
  - what
- id: owner-1-plain
  code: '0x55dcad916750c19c4ec69d65ff0317767b36ce90'
  is: empty
  says: the first owner has no code at the block
  for:
  - action
- id: owner-2-plain
  code: '0x315b47a8c3780434b153667588db4ca628526e20'
  is: empty
  says: the second owner has no code at the block
  for:
  - action
- id: owner-3-plain
  code: '0x1739b308d2232f9987975298c4459b5e51fa272e'
  is: empty
  says: the third owner has no code at the block
  for:
  - action
- id: owner-4-plain
  code: '0x49bcbc58848ac642b48f3d824d8b728a1045d08b'
  is: empty
  says: the fourth owner has no code at the block
  for:
  - action
- id: owner-5-plain
  code: '0xb398ffef80144095b8712c70a0c09886c8151feb'
  is: empty
  says: the fifth owner has no code at the block
  for:
  - action
- id: owner-1-live
  nonce: '0x55dcad916750c19c4ec69d65ff0317767b36ce90'
  min: 164000
  says: the first owner has sent over 164,000 transactions
  for:
  - notes
- id: rescue-sel
  selector: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  fn: rescueFunds(address)
  says: the code has rescueFunds(address)
  for:
  - what
- id: rescue-only-owner
  call: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  fn: rescueFunds(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x5fc483c5'
  says: rescueFunds called by a non-owner reverts with OnlyOwner, so the owners take the funds by direct call
  for:
  - what
  - whose
- id: no-proxy
  storage: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: no-upgrade
  selector: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
  - what
- id: no-upgrade-call
  selector: '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97'
  is: 0
  says: the contract holds no WETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-1ecd10d6, the row's refuter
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
    when ecrecover (all gas, no ERC-1271 fallback) returns five owner keys fixed in code, all without code; the
    refuter confirmed the recovery is reached (free memory pointer set to 0x80) on a local run. No proxy, no upgrade,
    no storage write, so moved from signer-upgrade-only to fixed-signer, PQ-17, re-rated MEDIUM to INFORMATIONAL
    (a migration notice); the key holders keep their direct owner-only calls. Refuter agreed; no correction by the
    reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified ERC-1271 contract (explorer label: 1inch): isValidSignature accepts a signature only when ecrecover (all gas, no ERC-1271 fallback) returns five owner keys fixed in code, all without cod..."
  claims: "02045d756941847c9aa5a579f7fbdd21576dabb63590f481aabc1b971a71959b"
related: []
---

## What happens

It accepts a signature as its own (ERC-1271) only from one of five owner addresses fixed in its code. An owner whose account takes real code stops counting; an EIP-7702 delegation still works, and owners keep their direct calls. The owners cannot be replaced. It holds no ETH or WETH now.

## Evidence

- The [contract code](https://etherscan.io/address/0x1ecd10d6e91b8eefa46bf8f131ec4467a42ada97#code) recovers the signer with ecrecover and returns the ERC-1271 value only for its five owner addresses.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly with a decompiler's reading as a lead. isValidSignature(bytes32,bytes) (0x1626ba7e) calls a routine at 0x10ba that splits a 65- or 64-byte signature and calls the ecrecover precompile (address 1) with all gas; the result goes to isOwner (0x0733), which compares it with five PUSH32 immutables (0x55dcad91..., 0x315b47a8..., 0x1739b308..., 0x49bcbc58..., 0xb398ffef...), and the function returns 0x1626ba7e on a match, else 0xffffffff. The same isOwner gates rescueFunds, unwrapTo, approve, arbitraryCalls and two unnamed functions through msg.sender (error OnlyOwner, 0x5fc483c5), and resolveOrders is limited to the settlement contract 0xa88800cd... (error OnlySettlement). The owners are compiled into the code: the contract is not a proxy and has no upgrade function, so only a new deployment changes them. All five owners are EOAs with no code at the block and thousands of sent transactions (one has 27).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an owner with code: the recovered address goes straight to the five-address comparison; there is no call to the owner.
- Ruled out: an upgrade: the EIP-1967 implementation slot is empty and upgradeTo / upgradeToAndCall are absent; the DELEGATECALL byte the scaffold saw lies in the compiler's metadata after the INVALID terminator (offset 0x17d3), not in code.
- Ruled out: a break by itself: the recovery call forwards all gas (PUSH1 1, GAS, STATICCALL), so no fixed gas amount fails under the higher price.
- Ruled out: a key already with code: all five owners have empty code at the block.
- Ruled out: a fault usable today: rescueFunds from a non-owner reverts with OnlyOwner.

### Questions

- Does anything still use this contract's ERC-1271 signatures (orders filled with it as maker, or settlement calls) in the 90 days to the block? It holds no ETH or WETH at the block; answering needs its logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
