---
id: token-26d6360a-signed-shortcut-lost
format: 2
title: Token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; approve from the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26d6360af2b1b703981056ec86a9f2bd60e71197'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x26d6360af2b1b703981056ec86a9f2bd60e71197#code
  copies: 15
  family: 4683c97fb478fbaf32f3f6ec31b5e708
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: permit-src
  source: '0x26d6360af2b1b703981056ec86a9f2bd60e71197'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer from the signature
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-only
  source: '0x26d6360af2b1b703981056ec86a9f2bd60e71197'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover opcode
  for:
  - evidence-1
  - justification
  - what
- id: valid-permit
  call: '0x26d6360af2b1b703981056ec86a9f2bd60e71197'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '4102444800'
  - '28'
  - '0x4e8bda10bfa5f27595b6d2c972064a894aa772f56665f6d1d1e19da498e2ab47'
  - '0x2ae76a5070c6820a0a396485ce739aee9e16018c8d9197bd2cf94cd3ee3d75a8'
  says: permit runs for a valid signature of the owner (a throwaway key)
  is: ''
  for:
  - what
- id: wrong-permit
  call: '0x26d6360af2b1b703981056ec86a9f2bd60e71197'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '4102444800'
  - '27'
  - '0x5d999e01f26376c9dd291b331bdd639ea6b2161c298bf0c7c3121553b57fd722'
  - '0x5ac48989b675f97f65f6407c76948d79023476aebb52b631e7d0464b6828645e'
  reverts_with: 'ERC20Permit: invalid signature'
  says: permit refuses a signature of another key
  for:
  - what
- id: stub-1271
  call: '0x26d6360af2b1b703981056ec86a9f2bd60e71197'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '4102444800'
  - '27'
  - '0x5d999e01f26376c9dd291b331bdd639ea6b2161c298bf0c7c3121553b57fd722'
  - '0x5ac48989b675f97f65f6407c76948d79023476aebb52b631e7d0464b6828645e'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: an owner with code that answers the ERC-1271 magic value does not make a bad signature pass
  for:
  - justification
  - what
- id: approve-direct
  call: '0x26d6360af2b1b703981056ec86a9f2bd60e71197'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 'true'
  says: a holder can call approve itself
  for:
  - justification
  - what
- id: supply
  call: '0x26d6360af2b1b703981056ec86a9f2bd60e71197'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-26d6360a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: permit recovers by ECDSA only, no ERC-1271 branch; a direct
    approve works; dormant as read (total supply 0, a mint could revive it).'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover/ecrecover only (draft-ERC20Permit.sol:64, ECDSA.sol:152); stub-1271 shows no 1271 branch, approve works directly, totalSupply is 0 at the block."
  claims: "77d23e434e36591c5ad385e9e19fbc2eb7804778b7850f7828ea905a2ce4c35d"
related: []
---

## What happens

permit accepts a signature only if ECDSA recovers the owner; it never asks the owner's account through ERC-1271. A holder whose account takes real code can no longer use permit, but can still call approve itself. Its total supply is zero, so no one holds tokens and the path is dormant.

## Evidence

- [permit](https://etherscan.io/address/0x26d6360af2b1b703981056ec86a9f2bd60e71197#code) requires the recovered signer to equal the owner.

## Reviewer notes

### Mechanism

permit-src: permit recovers the signer and compares it with the owner. ecrecover-only: the recovery is the ecrecover opcode. valid-permit and wrong-permit: a valid signature passes and another key's is refused. stub-1271: an owner with code answering the ERC-1271 magic value does not make a bad signature pass. approve-direct: approve works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: an ERC-1271 branch: stub-1271 shows none.
- Ruled out: other copies of this code: not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
