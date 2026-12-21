---
id: contract-f1bc368d-rotate-signer-before-migrating
format: 2
title: 'ORAI staking signer: owner must add an admin key that will not move to code'
status: candidate
severity: INFORMATIONAL
justification: 'Staking is dormant: no admin signs today. Nothing breaks unless an admin the owner adds moves to
  real code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1bc368d19d1f535f0352a591d31cf7fe4a8931d'
  code: bytecode
  code_url: https://etherscan.io/address/0xf1bc368d19d1f535f0352a591d31cf7fe4a8931d#code
  proxy_of: '0x1d8af11be0faa91fedb7dc42504d8054874fc85c'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb639b62eada8b916acce5ec14e57ba612b98f330'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: When adding an admin with addAdmin, use a key that will not move to real code, or replace it first.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x1d8af11be0faa91fedb7dc42504d8054874fc85c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered by a STATICCALL to the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  bytecode: '0x1d8af11be0faa91fedb7dc42504d8054874fc85c'
  has: 6001600160a01b031660009081526076602052604090205460ff16
  says: the recovered address is looked up in the admins mapping (slot 0x76) and that flag is the verdict
  for:
  - evidence-1
  - justification
  - what
- id: stake-gate
  bytecode: '0x1d8af11be0faa91fedb7dc42504d8054874fc85c'
  has: 5b600061072c848484611562565b151560011461074d57
  says: stake calls the signature check and continues only when it returns true
  for:
  - what
- id: unstake-gate
  bytecode: '0x1d8af11be0faa91fedb7dc42504d8054874fc85c'
  has: 5b6000611a38848484611562565b1515600114611a5957
  says: unstake calls the same signature check and continues only when it returns true
  for:
  - what
- id: sel-stake
  selector: '0x1d8af11be0faa91fedb7dc42504d8054874fc85c'
  fn: stake(uint256,uint256,uint256,bytes)
  says: the implementation has stake(uint256,uint256,uint256,bytes)
  for:
  - what
- id: sel-unstake
  selector: '0x1d8af11be0faa91fedb7dc42504d8054874fc85c'
  fn: unstake(uint256,uint256,uint256,bytes)
  says: the implementation has unstake(uint256,uint256,uint256,bytes)
  for:
  - what
- id: add-admin
  bytecode: '0x1d8af11be0faa91fedb7dc42504d8054874fc85c'
  has: 5b6113ad611eda565b6001600160a01b03919091166000908152607660205260409020805460ff191691151591909117905556
  says: addAdmin runs the owner check, then sets or clears an address's flag in the admins mapping
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  bytecode: '0x1d8af11be0faa91fedb7dc42504d8054874fc85c'
  has: 5b33611ee36112ef565b6001600160a01b03161461103757
  says: the owner check compares the caller with the owner
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x1d8af11be0faa91fedb7dc42504d8054874fc85c'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: owner
  call: '0xf1bc368d19d1f535f0352a591d31cf7fe4a8931d'
  fn: owner()(address)
  is: '0xf552a06eab837365b146c0afba49d4e0d6444ae2'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xf552a06eab837365b146c0afba49d4e0d6444ae2'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xf552a06eab837365b146c0afba49d4e0d6444ae2'
  is: 83
  says: the owner has sent 83 transactions
  for:
  - action
  - evidence-2
- id: scorai-supply
  call: '0x72313973ced437a221a84a4fddecd09201c81f45'
  fn: totalSupply()(uint256)
  is: '0'
  says: no scOrai exists at the block
  for:
  - what
- id: scorai-owner
  call: '0x72313973ced437a221a84a4fddecd09201c81f45'
  fn: owner()(address)
  is: '0xf1bc368d19d1f535f0352a591d31cf7fe4a8931d'
  says: the scOrai token is owned by this proxy
  for:
  - notes
- id: orai-bal
  call: '0x4c11249814f11b9346808179cf06e71ac328c1b5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf1bc368d19d1f535f0352a591d31cf7fe4a8931d'
  is: '0'
  says: the proxy holds no ORAI
  for:
  - notes
- id: admin-a-false
  call: '0xf1bc368d19d1f535f0352a591d31cf7fe4a8931d'
  fn: admins(address)(bool)
  args:
  - '0x53881be3514d0458c5e28592003711461cfbe944'
  is: 'false'
  says: the first admin the owner set is not an admin at the block
  for:
  - justification
  - what
- id: admin-b-false
  call: '0xf1bc368d19d1f535f0352a591d31cf7fe4a8931d'
  fn: admins(address)(bool)
  args:
  - '0x0b9c906e55db9f3d5a5c75ce965dda3351266c49'
  is: 'false'
  says: the second admin the owner set is not an admin at the block
  for:
  - justification
  - what
- id: owner-not-admin
  call: '0xf1bc368d19d1f535f0352a591d31cf7fe4a8931d'
  fn: admins(address)(bool)
  args:
  - '0xf552a06eab837365b146c0afba49d4e0d6444ae2'
  is: 'false'
  says: the owner is not an admin
  for:
  - justification
  - what
- id: addadmin-tx-a
  tx: '0x5f499b54152b265753b6a7d20c78a7f10f3785ad22a92a0417944e321479e91e'
  to: '0xf1bc368d19d1f535f0352a591d31cf7fe4a8931d'
  ok: false
  says: the owner's addAdmin(0x53881be3…, true) on this proxy failed
  for:
  - what
- id: addadmin-tx-b
  tx: '0xa6546bf5a56b600b4c1f430be84089e7e9f32563fb578245cdcec8de057f8917'
  to: '0xf1bc368d19d1f535f0352a591d31cf7fe4a8931d'
  ok: false
  says: the owner's addAdmin(0x0b9c906e…, true) on this proxy failed
  for:
  - what
- id: admin-c-false
  call: '0xf1bc368d19d1f535f0352a591d31cf7fe4a8931d'
  fn: admins(address)(bool)
  args:
  - '0x72313973ced437a221a84a4fddecd09201c81f45'
  is: 'false'
  says: an address named in the proxy setup data is not an admin at the block
  for:
  - justification
  - what
- id: admin-d-false
  call: '0xf1bc368d19d1f535f0352a591d31cf7fe4a8931d'
  fn: admins(address)(bool)
  args:
  - '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  is: 'false'
  says: an address named in the proxy setup data is not an admin at the block
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-109, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ORAI staking proxy (unverified implementation 0x1d8af11b): stake and unstake need an ECDSA signature
    from an address in the admins mapping, which only the live owner sets with addAdmin; PQ-17 migration notice,
    INFORMATIONAL. Correction on the refuter''s objection: no admin is known at the block (the owner''s addAdmin
    calls on this proxy all reverted, and admins() is false for the addresses they named, the owner and the two
    addresses in the setup data), so the card now calls signed staking dormant, reopenable by the owner, and the
    author''s two questions are answered (no admin found; nothing staked).'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The code checks the recovered signer against admins, which only the owner-gated addAdmin writes. The owner sent both failed addAdmin calls; every named admin reads false: dormant."
  claims: "1baa4dbb4442aa9b426eb6bb3c332b4a3fd90194eeb540cd2731004433437cc9"
related: []
---

## What happens

This proxy stakes ORAI only with a signature that recovers to an owner-marked admin. It is dormant: the owner's addAdmin calls failed, no known address is an admin and nothing is staked. The owner can add one. An admin whose account takes real code stops counting; a delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x1d8af11be0faa91fedb7dc42504d8054874fc85c#code) recovers the signer with ecrecover and accepts it only if the admins mapping marks it.
- [Owner](https://etherscan.io/address/0xf552a06eab837365b146c0afba49d4e0d6444ae2) is an account without code that has sent 83 transactions; only it can call addAdmin.

## Reviewer notes

### Mechanism

Unverified implementation 0x1d8af11b behind this EIP-1967 proxy. stake (0x20994228, entry 0x71f) and unstake (0xf2e0dbb9, entry 0x1a2b) both call the verify routine at 0x1562 and revert 'invalid signature!' unless it returns true. 0x1562 requires the deadline in the future, hashes (two arguments) with the Ethereum Signed Message prefix, recovers via STATICCALL to precompile 1 forwarding all gas (0x2222), and returns admins[recovered] (mapping slot 0x76, 0x1639). addAdmin(address,bool) (0xa4230bd5, 0x13a5) is onlyOwner (0x1eda, owner in slot 0x33) and writes admins[addr]=bool. stake pulls ORAI from the caller, mints scOrai to the caller, approves the Gravity bridge (0x09beee..., gravityId oraibridge-1) and sends to Cosmos. withdrawUnstaked needs no signature, after a delay. At the block no admin is known: the owner's addAdmin calls on this proxy (0x5f499b54, 0xa6546bf5 and two more) all reverted; admins() reads false for both addresses they named, for the owner, and for the two addresses in the proxy's setup data (0x72313973, 0x09beeedf). addAdmin emits no event, so the set cannot be listed; signed staking is dormant, and the live owner can reopen it with addAdmin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation code.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS, so nothing breaks unless a signer moves.
- Ruled out: the owner as signer: admins(owner) is false at the block; admins(0x0) is false, so a failed recovery does not pass.
- Ruled out: the implementation 0x1d8af11b itself: its row was settled removed as an uninitialized implementation; this proxy is the account in use (initialized, slot 0 = 1, owner set).
- Ruled out: a closed path: the owner is a live account without code and addAdmin is onlyOwner, so it can add an admin at any time.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
