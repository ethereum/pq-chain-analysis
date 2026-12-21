---
id: mystikonft-4d1bf08f-rotate-signer-before-migrating
format: 2
title: Mint signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The mint needs a signature from an address holding the signer role; the holder read is an account
  with no code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d1bf08fda1defa9d4d1668d84ef708aabef3197'
  name: MystikoNFT
  code: verified
  code_url: https://etherscan.io/address/0x564615cef184ea9ea9d4276b7f9a1617da48065e#code
  proxy_of: '0x564615cef184ea9ea9d4276b7f9a1617da48065e'
  copies: 4
  family: 4bfdf2bf6e736a7221ee6e005163c358
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x564615cef184ea9ea9d4276b7f9a1617da48065e'
  file: contracts/MystikoNFT.sol
  line: 12
  has: contract MystikoNFT is INFT, ERC721, Pausable {
  says: the contract is named MystikoNFT
  for:
  - notes
- id: mintfn
  source: '0x564615cef184ea9ea9d4276b7f9a1617da48065e'
  file: contracts/MystikoNFT.sol
  line: 91
  has: function mint(
  says: the signed mint function is named mint
  for:
  - evidence-1
- id: ecdsa
  source: '0x564615cef184ea9ea9d4276b7f9a1617da48065e'
  file: contracts/MystikoNFT.sol
  line: 97
  has: ECDSA.recover(
  says: the mint signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ask
  source: '0x564615cef184ea9ea9d4276b7f9a1617da48065e'
  file: contracts/MystikoNFT.sol
  line: 96
  has: FACTORY.isSignerOrAdmin(
  says: the recovered address is passed to the factory
  for:
  - evidence-1
  - justification
  - what
- id: factory
  call: '0x4d1bf08fda1defa9d4d1668d84ef708aabef3197'
  fn: FACTORY()(address)
  is: '0xefe19ba93c23163d4e8723a1b1c5ad5fdb42d91a'
  says: the factory address
  for:
  - notes
- id: role
  source: '0xefe19ba93c23163d4e8723a1b1c5ad5fdb42d91a'
  file: contracts/MystikoFactory.sol
  line: 105
  has: return (hasRole(SIGNER_ROLE, wallet), hasRole(DEFAULT_ADMIN_ROLE, wallet));
  says: the factory answers whether the address holds the signer role
  for:
  - justification
  - what
- id: grant
  logs: '0xefe19ba93c23163d4e8723a1b1c5ad5fdb42d91a'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  from: 18434051
  to: 18434051
  has: 2211c83a4011a780eda6b22b7a5825367d4cc5a0
  says: the signer role was granted to this account in block 18,434,051
  for:
  - notes
- id: hasrole
  call: '0xefe19ba93c23163d4e8723a1b1c5ad5fdb42d91a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x2211c83a4011a780eda6b22b7a5825367d4cc5a0'
  is: true
  says: that account holds the signer role at the block
  for:
  - justification
  - what
- id: holdercode
  code: '0x2211c83a4011a780eda6b22b7a5825367d4cc5a0'
  is: empty
  says: that account holds no code
  for:
  - justification
  - what
- id: holdernonce
  nonce: '0x2211c83a4011a780eda6b22b7a5825367d4cc5a0'
  is: 9
  says: that account has sent 9 transactions
  for:
  - what
- id: supply
  call: '0x4d1bf08fda1defa9d4d1668d84ef708aabef3197'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: limit
  call: '0x4d1bf08fda1defa9d4d1668d84ef708aabef3197'
  fn: supplyLimit()(uint256)
  is: 5
  says: the supply limit reads 5
  for:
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
- who: r-0x4d1bf08f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The mint needs a signature from an address holding the signer role; the
    holder read is an account with no code.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: mint (MystikoNFT.sol:91,96-97) recovers with ECDSA and asks FACTORY.isSignerOrAdmin; hasRole true, holder no code, nonce 9, supply 0, limit 5 all read."
  claims: "927aed3ec14af181ee6ffc0dd7b1f17aea077071e6e411174f8c0b714ecdda8a"
related: []
---

## What happens

The mint recovers a signature with ECDSA and asks the factory whether the recovered address holds the signer role. One role holder read has no code and a nonce of 9; total supply reads 0 and its limit reads 5.

## Evidence

- [mint](https://etherscan.io/address/0x564615cef184ea9ea9d4276b7f9a1617da48065e#code) recovers the signature with ECDSA and asks the factory about the recovered address.

## Reviewer notes

### Mechanism

ecdsa and ask show the recovery and the factory question; role shows the factory answers from the signer role; grant, hasrole, holdercode and holdernonce read one holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: only one holder was read; other holders of the role were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
