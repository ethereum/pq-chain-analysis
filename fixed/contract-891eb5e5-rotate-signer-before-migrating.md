---
id: contract-891eb5e5-rotate-signer-before-migrating
format: 2
title: NFT mint signer must be rotated before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x891eb5e57a30229da366a1724aec3186e646377e'
  code: bytecode
  code_url: https://etherscan.io/address/0x891eb5e57a30229da366a1724aec3186e646377e#code
  copies: 4
  family: e2f8b1df150d0d80cdad7a69d5d3cac8
  admin: '0xc03fa0fae82b7076b45c7179b3f08a9b5d2ba806'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigners before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x891eb5e57a30229da366a1724aec3186e646377e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile at address 1
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x891eb5e57a30229da366a1724aec3186e646377e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  selector: '0x891eb5e57a30229da366a1724aec3186e646377e'
  fn: changeSigners(uint8,address[],address[])
  says: the code has a function to replace signers
  for:
  - action
  - evidence-2
  - justification
- id: signers
  call: '0x891eb5e57a30229da366a1724aec3186e646377e'
  fn: getSigners(uint8)(address[])
  args:
  - 0
  is:
  - '0x775060cb6eb1789919554c129b08bba097c8786b'
  says: role 0 has one stored signer
  for:
  - what
- id: signereoa
  code: '0x775060cb6eb1789919554c129b08bba097c8786b'
  is: empty
  says: that signer is a plain account today
  for:
  - what
- id: owner
  call: '0x891eb5e57a30229da366a1724aec3186e646377e'
  fn: owner()(address)
  is: '0xc03fa0fae82b7076b45c7179b3f08a9b5d2ba806'
  says: the owner is this address
  for:
  - action
  - justification
- id: ownereoa
  code: '0xc03fa0fae82b7076b45c7179b3f08a9b5d2ba806'
  is: empty
  says: the owner is a plain account
  for:
  - action
- id: onlyowner
  call: '0x891eb5e57a30229da366a1724aec3186e646377e'
  fn: changeSigners(uint8,address[],address[])
  args:
  - 0
  - []
  - []
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner cannot call changeSigners
  for:
  - action
  - evidence-2
- id: paused
  call: '0x891eb5e57a30229da366a1724aec3186e646377e'
  fn: paused()(bool)
  is: true
  says: the contract is paused
  for:
  - what
- id: supply
  call: '0x891eb5e57a30229da366a1724aec3186e646377e'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists
  for:
  - what
- id: minting
  call: '0x891eb5e57a30229da366a1724aec3186e646377e'
  fn: mintPublic(uint16,uint16,uint128,bytes)
  args:
  - 1
  - 1
  - 1
  - 0x
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x17efbd6b'
  says: minting reverts with MintDisabled
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-891eb5e5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: re-rated
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show ECDSA with no ERC-1271 selector, a stored EOA signer replaceable by owner-only changeSigners, and the paused, zero-supply state the card states; no other card covers it."
  claims: "6227737178a1e4ebfd92163976707c5683c9b534b2e033b0acd6b9ae2b1e4c11"
related: []
---

## What happens

This NFT contract keeps a signer list per role and recovers signatures with ECDSA. A signer that moves its account to real code stops counting; an EIP-7702 delegation keeps working. Minting is paused and the supply is zero.

## Evidence

- [The contract code](https://etherscan.io/address/0x891eb5e57a30229da366a1724aec3186e646377e#code) calls the ecrecover precompile and has no ERC-1271 call.
- [Owner-only changeSigners](https://etherscan.io/address/0x891eb5e57a30229da366a1724aec3186e646377e#readContract) replaces the signer list.

## Reviewer notes

### Mechanism

Unverified bytecode of an ERC-721 mint contract (name 'En Mi Cuerpo by Juan Rodriguez Garcia'). One ecrecover call (staticcall to address 1) follows the solc ECDSA pattern; there is no isValidSignature selector, so a signer with real code is never asked. getSigners(uint8) returns an EOA for roles 0 and 1. changeSigners(uint8,address[],address[]) is Ownable-gated; the owner is an EOA. Minting reverts MintDisabled, paused() is true and supply is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a direct path for the signer: only the owner calls changeSigners and setMintConfig.
- Ruled out: the dossier's 39 transactions in 90 days conflict with its 0 calls; not relied on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
