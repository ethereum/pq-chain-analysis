---
id: crosstowerstorefront-3f6cb1c8-rotate-signer-before-migrating
format: 2
title: Signed mints need the owner key rotated before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop only if the owner's account takes real code; the owner can hand over ownership
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f6cb1c89ddc8e02311d5319a055ef0a86fd71e9'
  name: CrossTowerStorefront
  code: verified
  code_url: https://etherscan.io/address/0x3f6cb1c89ddc8e02311d5319a055ef0a86fd71e9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x68adfc117f96f4e9d2ec91f2409a6fc1b544af4b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key before the owner's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x3f6cb1c89ddc8e02311d5319a055ef0a86fd71e9'
  file: CrossTowerStorefront.sol
  line: 633
  has: contract CrossTowerStorefront is ERC1155 {
  says: the contract declaration
  for:
  - name
- id: verify
  source: '0x3f6cb1c89ddc8e02311d5319a055ef0a86fd71e9'
  file: CrossTowerStorefront.sol
  lines:
  - 675
  - 678
  has: require(owner == ecrecover(
  says: verifySign requires the stored owner to equal the ecrecover result, in a function of four lines
  for:
  - evidence-1
  - justification
  - what
- id: rotate-src
  source: '0x3f6cb1c89ddc8e02311d5319a055ef0a86fd71e9'
  file: CrossTowerStorefront.sol
  line: 660
  has: function transferOwnership(address newOwner) external onlyOwner returns(bool){
  says: transferOwnership carries the onlyOwner modifier
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x3f6cb1c89ddc8e02311d5319a055ef0a86fd71e9'
  fn: owner()(address)
  is: '0x68adfc117f96f4e9d2ec91f2409a6fc1b544af4b'
  says: the stored owner at the block
  for:
  - action
  - what
- id: owner-eoa
  code: '0x68adfc117f96f4e9d2ec91f2409a6fc1b544af4b'
  is: empty
  says: the owner account holds no code at the block
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x68adfc117f96f4e9d2ec91f2409a6fc1b544af4b'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: rotate-guard
  call: '0x3f6cb1c89ddc8e02311d5319a055ef0a86fd71e9'
  fn: transferOwnership(address)
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner call to transferOwnership reverts with the owner-only message
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x3f6cb1c8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signed mints stop only if the owner''s account takes real code; the owner
    can hand over ownership first.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (CrossTowerStorefront.sol:680-683) calls verifySign (675-678): require(owner == ecrecover(...)), no ERC-1271; owner no code, nonce 12; transferOwnership onlyOwner (660), non-owner reverts."
  claims: "84ae618471b741f7eead8947b31553a0692501e744778a8913f4fc741569eb0f"
related: []
---

## What happens

Minting a token needs a signature that recovers to the stored owner address. The owner reads an address with no code. If that account takes real code, no signature recovers to it and signed mints revert.

## Evidence

- [verifySign](https://etherscan.io/address/0x3f6cb1c89ddc8e02311d5319a055ef0a86fd71e9#code) requires the stored owner to equal the ecrecover result of the signature.
- [transferOwnership](https://etherscan.io/address/0x3f6cb1c89ddc8e02311d5319a055ef0a86fd71e9#code) can be called by the owner to replace the key.

## Reviewer notes

### Mechanism

verify: verifySign compares the stored owner with the ecrecover result inside one function (lines 675-678). owner: the stored owner read at the block, owner-eoa: its code, owner-nonce: its transaction count. rotate-src and rotate-guard: transferOwnership is owner-gated and a non-owner call reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: verify: the whole verifySign function holds an ecrecover compare and no ERC-1271 call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
