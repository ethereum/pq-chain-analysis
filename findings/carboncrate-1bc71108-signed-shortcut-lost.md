---
id: carboncrate-1bc71108-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost for such a holder; the direct approve call from the holder still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bc71108e898586068caba9ee09397a2d275c092'
  name: CarbonCrate
  code: verified
  code_url: https://etherscan.io/address/0x1bc71108e898586068caba9ee09397a2d275c092#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6ca3623bb0ebb5729895dda0216e5285e4870e98'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Holders who plan to move their account to real code should set allowances by calling approve themselves,
  not by permit signatures.
evidence_level: source
checks:
- id: ecr
  source: '0x1bc71108e898586068caba9ee09397a2d275c092'
  file: contracts/erc404 - post audit/ERC404.sol
  line: 384
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x1bc71108e898586068caba9ee09397a2d275c092'
  file: contracts/erc404 - post audit/ERC404.sol
  line: 408
  has: recoveredAddress != owner_
  says: the recovered address must equal the stated owner
  for:
  - evidence-1
  - what
- id: supply
  call: '0x1bc71108e898586068caba9ee09397a2d275c092'
  fn: totalSupply()(uint256)
  args: []
  is: '8483000000000000000000'
  says: total supply at the block
  for:
  - what
- id: live
  call: '0x1bc71108e898586068caba9ee09397a2d275c092'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x0000000000000000000000000000000000001234'
  - '1'
  - '4102444800'
  - '28'
  - '0xe43e6440365647006df022b99443c6390abcaf45f42dedb5422cf9e4cdedf612'
  - '0x4cb7c7cd736b948b09de40eccbb623ffe90a8ae877f37f742a3cbb62d882b1cf'
  is: []
  says: a valid permit signature by a throwaway key runs without reverting
  for:
  - justification
  - what
- id: badplain
  call: '0x1bc71108e898586068caba9ee09397a2d275c092'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x0000000000000000000000000000000000001234'
  - '1'
  - '4102444800'
  - '27'
  - '0xe43e6440365647006df022b99443c6390abcaf45f42dedb5422cf9e4cdedf612'
  - '0x4cb7c7cd736b948b09de40eccbb623ffe90a8ae877f37f742a3cbb62d882b1cf'
  reverts_with: '0x815e1d64'
  says: a signature that does not recover to the owner reverts with the invalid-signer error
  for:
  - what
- id: badstub
  call: '0x1bc71108e898586068caba9ee09397a2d275c092'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x0000000000000000000000000000000000001234'
  - '1'
  - '4102444800'
  - '27'
  - '0xe43e6440365647006df022b99443c6390abcaf45f42dedb5422cf9e4cdedf612'
  - '0x4cb7c7cd736b948b09de40eccbb623ffe90a8ae877f37f742a3cbb62d882b1cf'
  reverts_with: '0x815e1d64'
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call with ERC-1271-answering code at the owner reverts the same way
  for:
  - what
- id: direct
  call: '0x1bc71108e898586068caba9ee09397a2d275c092'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1'
  from: '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  is: true
  says: approve called directly by a holder succeeds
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
- who: r-0x1bc71108, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    live (supply nonzero, a valid signature accepted); refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires recoveredAddress == owner_ (ERC404.sol:384,408); badstub reverts like badplain; live valid permit runs, supply read, direct approve ok"
  claims: "1ea8afc6a90f69532e4ad3fabe116e3fc778b604486bb61cd9d5048c26086f55"
related: []
---

## What happens

Permit accepts only a signature that recovers to the owner with ecrecover; it never asks the owner's account through ERC-1271. The path is live: a valid signature passes, and total supply is 8483000000000000000000. A holder whose account takes real code loses permit but can still call approve.

## Evidence

- [permit](https://etherscan.io/address/0x1bc71108e898586068caba9ee09397a2d275c092#code) recovers the signature with ecrecover and compares it to the owner.

## Reviewer notes

### Mechanism

ecr and cmp show permit recovers with ecrecover and reverts unless the result equals the owner. badplain and badstub are the same call, with and without ERC-1271-answering code at the owner, and revert the same way. live shows a valid signature passes; direct shows approve works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: badstub reverts exactly like badplain although the owner's code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
