---
id: contract-4e52e1c8-signed-shortcut-lost
format: 2
title: Attribute Point permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the gasless permit is lost after a holder moves to real code; approve by a direct call keeps
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e52e1c89d2a818e474d0cb41fc9776d1b235183'
  code: bytecode
  code_url: https://etherscan.io/address/0x4e52e1c89d2a818e474d0cb41fc9776d1b235183#code
  proxy_of: '0x3af5356bc4032feaf3f50aa881009dc549ae3348'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3df461f2936eede49ead072ea40dccb5d4ee7b73'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve instead of permit for any holder account that takes real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x4e52e1c89d2a818e474d0cb41fc9776d1b235183'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003af5356bc4032feaf3f50aa881009dc549ae3348'
  says: the EIP-1967 implementation slot names 0x3af5356bc4032feaf3f50aa881009dc549ae3348
  for:
  - notes
- id: name
  call: '0x4e52e1c89d2a818e474d0cb41fc9776d1b235183'
  fn: name()(string)
  is: Attribute Point
  says: name() returns Attribute Point
  for:
  - what
- id: supply
  call: '0x4e52e1c89d2a818e474d0cb41fc9776d1b235183'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply() returns 0 at the block
  for:
  - evidence-3
  - what
- id: sel-permit
  selector: '0x3af5356bc4032feaf3f50aa881009dc549ae3348'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit selector
  for:
  - what
- id: permit-ok
  call: '0x4e52e1c89d2a818e474d0cb41fc9776d1b235183'
  from: '0x3333333333333333333333333333333333333333'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cb33a4f1ddd615141492974fe78049feb18dae1f598d46bf4bce9d87bc0cb732f269c2967fa17ebc5a6fa1e6ff4af2a43e2bd58aaa1cf4772f7b73101268a7e3c'
  is: 0x
  says: a permit signed by the owner's own key (owner 0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c) returns without
    error
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x4e52e1c89d2a818e474d0cb41fc9776d1b235183'
  from: '0x3333333333333333333333333333333333333333'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cb33a4f1ddd615141492974fe78049feb18dae1f598d46bf4bce9d87bc0cb732f269c2967fa17ebc5a6fa1e6ff4af2a43e2bd58aaa1cf4772f7b73101268a7e3c'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature for owner 0x1111111111111111111111111111111111111111 reverts with ERC20Permit invalid
    signature
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x4e52e1c89d2a818e474d0cb41fc9776d1b235183'
  from: '0x1111111111111111111111111111111111111111'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  is: true
  says: approve called directly by a holder returns true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa-str
  bytecode: '0x3af5356bc4032feaf3f50aa881009dc549ae3348'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the implementation holds OpenZeppelin ECDSA's invalid signature revert text
  for:
  - what
- id: no1271
  bytecode: '0x3af5356bc4032feaf3f50aa881009dc549ae3348'
  has: 1626ba7e
  absent: true
  says: the implementation does not hold the ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: no1271-legacy
  bytecode: '0x3af5356bc4032feaf3f50aa881009dc549ae3348'
  has: 20c13b0b
  absent: true
  says: the implementation does not hold the legacy isValidSignature selector
  for:
  - action
  - what
- id: permit-1271
  call: '0x4e52e1c89d2a818e474d0cb41fc9776d1b235183'
  from: '0x3333333333333333333333333333333333333333'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cb33a4f1ddd615141492974fe78049feb18dae1f598d46bf4bce9d87bc0cb732f269c2967fa17ebc5a6fa1e6ff4af2a43e2bd58aaa1cf4772f7b73101268a7e3c'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'an owner given code accepting any ERC-1271 signature still gets ERC20Permit invalid signature: the account
    is never asked'
  for:
  - action
  - what
- id: mint-user
  call: '0x4e52e1c89d2a818e474d0cb41fc9776d1b235183'
  from: '0x3333333333333333333333333333333333333333'
  fn: mint(address,uint256)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '1'
  reverts_with: 'baseContract: caller not the User contract.'
  says: mint(address,uint256) reverts for an ordinary caller
  for:
  - notes
- id: mint-self
  call: '0x4e52e1c89d2a818e474d0cb41fc9776d1b235183'
  from: '0x3333333333333333333333333333333333333333'
  fn: mint(uint256)
  args:
  - '1'
  reverts_with: 'APToken: not a valid user.'
  says: mint(uint256) reverts for an ordinary caller
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-4e52e1c8b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled again after the card check rejected it as unproven: the reader had the ERC-1271 claim backed
    by a call that gives the holder code answering ERC-1271 and shows permit (and delegateBySig on ROOK) still reverts,
    plus reads for unbacked notes; Backed bIB01 now states its path is live for the whitelisted burner. Finding
    and rating unchanged.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok succeeding at the block (path live), permit-bad and permit-1271 reverting with ERC20Permit: invalid signature, approve returning true and totalSupply 0 settle every claim"
  claims: "1e2f29c15575b7c7cf9321cb27e8a6a8af0c159e3cab049d67ede6e905c519f9"
related: []
---

## What happens

The Attribute Point token grants allowances by ECDSA-signed permit or by a direct approve call. Permit needs a signature that recovers to the holder and never asks the account. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. Nobody holds AP at the block.

## Evidence

- [permit](https://etherscan.io/address/0x3af5356bc4032feaf3f50aa881009dc549ae3348#code) succeeds with the holder's own signature and reverts with "ERC20Permit: invalid signature" for another key.
- [approve](https://etherscan.io/address/0x4e52e1c89d2a818e474d0cb41fc9776d1b235183#code) called directly by a holder returns true at the block.
- [totalSupply](https://etherscan.io/address/0x4e52e1c89d2a818e474d0cb41fc9776d1b235183#code) returns 0 at the block: nobody holds AP yet.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy whose EIP-1967 slot names 0x3af5356bc4032feaf3f50aa881009dc549ae3348 (unverified). That code is an upgradeable ERC20 with OpenZeppelin ERC20Permit: permit(address,address,uint256,uint256,uint8,bytes32,bytes32) builds the EIP-712 digest over the stored DOMAIN_SEPARATOR and the owner's nonce, recovers it with OpenZeppelin ECDSA (revert strings in the code) and reverts with ERC20Permit: invalid signature when the recovered address is not the owner. A permit signed by a fresh key for itself succeeds at the block; the same signature with another owner reverts with that reason. approve(address,uint256) from any account returns true. Neither ERC-1271 selector is in the code, and with the owner's address given code that accepts any ERC-1271 signature, a permit whose signature does not recover to it still reverts with ERC20Permit: invalid signature. Under EIP-8151 the recovery returns no address for an account with real code, so its permits fail; a delegated account still recovers. totalSupply is 0; mint(address,uint256) reverts for an ordinary caller with baseContract: caller not the User contract, and mint(uint256) with APToken: not a valid user.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and a permit for an owner whose code accepts any ERC-1271 signature still reverts.
- Ruled out: a fixed gas amount for the recovery: the code calls the precompile with a staticcall that forwards the remaining gas (GAS before STATICCALL); no replay is recorded for this code.
- Ruled out: a rated finding: the permit signature is checked in the same call that uses it, and approve does the same act directly.
- Ruled out: other copies: the study's copy table lists only this proxy as running 0x3af5356bc4032feaf3f50aa881009dc549ae3348 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
