---
id: vault-b8e63c43-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account moves to real code can no longer use permit, but still approves directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8e63c43c99738625c82dc5c6df7b26316b79215'
  name: Vault
  code: bytecode
  code_url: https://etherscan.io/address/0xb8e63c43c99738625c82dc5c6df7b26316b79215#code
  copies: 155
  family: 754583190663ac39624a35f2f340f2ec
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve with the direct call, not a permit signature, before moving the holder's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5940611b5d6f16ea670f032f13e8a09567a8dff5'
  file: lib/solady/src/tokens/ERC20.sol
  line: 351
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ECDSA precompile
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  source: '0x5940611b5d6f16ea670f032f13e8a09567a8dff5'
  file: lib/solady/src/tokens/ERC20.sol
  line: 357
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit refuses when the recovered address is not the owner
  for:
  - evidence-1
  - justification
  - what
- id: cname
  source: '0x5940611b5d6f16ea670f032f13e8a09567a8dff5'
  file: src/staking/Vault.sol
  line: 15
  has: contract Vault is ERC20, Clone {
  says: the implementation contract is named Vault
  for:
  - name
- id: clone
  bytecode: '0xb8e63c43c99738625c82dc5c6df7b26316b79215'
  has: 735940611b5d6f16ea670f032f13e8a09567a8dff55af4
  says: this address's code delegates to the implementation whose source is read
  for:
  - evidence-1
- id: supply
  call: '0xb8e63c43c99738625c82dc5c6df7b26316b79215'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply read at the block
  for:
  - what
- id: live
  call: '0xb8e63c43c99738625c82dc5c6df7b26316b79215'
  data: '0xd505accf0000000000000000000000007a94cb514365099d22296c62fedce505eec56a08000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bff4cbf67b185866cb22878825d96dfba179188b8ae54f6b49833c5d4fd5a83a43703cb6307c0c61505238ed32de0dc80d0fb11cd088336c2b2531c696a5feb52'
  is: 0x
  says: permit with a valid signature by the owner's key runs without reverting
  for:
  - what
- id: plain-refused
  call: '0xb8e63c43c99738625c82dc5c6df7b26316b79215'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7a94cb514365099d22296c62fedce505eec56a08'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 2000000000
  - 27
  - '0xff4cbf67b185866cb22878825d96dfba179188b8ae54f6b49833c5d4fd5a83a4'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xddafbaef'
  says: a bad signature is refused with the invalid-permit error
  for:
  - justification
  - what
- id: stub-refused
  call: '0xb8e63c43c99738625c82dc5c6df7b26316b79215'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7a94cb514365099d22296c62fedce505eec56a08'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 2000000000
  - 27
  - '0xff4cbf67b185866cb22878825d96dfba179188b8ae54f6b49833c5d4fd5a83a4'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xddafbaef'
  override:
    '0x7a94cb514365099d22296c62fedce505eec56a08':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same bad signature is refused the same way when the owner holds code that answers the ERC-1271 magic
    value
  for:
  - action
  - justification
  - what
- id: direct
  call: '0xb8e63c43c99738625c82dc5c6df7b26316b79215'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x7a94cb514365099d22296c62fedce505eec56a08'
  is: true
  says: the holder's direct approve call succeeds
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb8e63c43, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via staticcall(gas(),1,...) (ERC20.sol:351) and requires equality with owner (357); stub-refused shows an ERC-1271 stub owner changes nothing; direct approve succeeds."
  claims: "a4c95a6bf9fa3b689ac076d102c6b8f67a81b9e5ca87747acd1616ea3d2ac276"
related: []
---

## What happens

The token's permit recovers the signer with the ECDSA precompile and compares it with the owner. An owner whose account takes real code is not asked through ERC-1271. Total supply reads 0 and a valid permit passes; approve works directly.

## Evidence

- [permit](https://etherscan.io/address/0x5940611b5d6f16ea670f032f13e8a09567a8dff5#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

recover and owner-eq show permit's only signature check is the ECDSA precompile result compared with the owner. plain-refused and stub-refused show the same bad signature reverts with the same error with and without code at the owner that answers the ERC-1271 magic value. live and direct show the signed and direct paths run. clone shows this address delegates to the implementation read in the source checks.

### Checks

- Header facts: this address alone, at block 26,438,999; 155 addresses run this code.
- Ruled out: An ERC-1271 branch: recover and owner-eq show the ECDSA comparison alone, and stub-refused shows the refusal.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
