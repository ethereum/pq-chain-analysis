---
id: nftsareforgirls-417d2c89-rotate-signer-before-migrating
format: 2
title: NFT presale signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x417d2c89153e11792dff00ea64d676079632678e'
  name: NFTsAreForGirls
  code: verified
  code_url: https://etherscan.io/address/0x417d2c89153e11792dff00ea64d676079632678e#code
  copies: 9
  family: a1112452bbc3cfda3a9c63e099a1da93
  admin: '0x7e28fb6c848afa75545c910c7cf99989380c826d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the presale signer with setPresaleSignerAddress before the signer's account takes real code.
evidence_level: source
checks:
- id: rec
  source: '0x417d2c89153e11792dff00ea64d676079632678e'
  file: NFTsAreForGirls.sol
  lines:
  - 344
  - 345
  has: presaleSignerAddress ==
  says: the stored signer is compared with the ECDSA-recovered address
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x417d2c89153e11792dff00ea64d676079632678e'
  file: NFTsAreForGirls.sol
  line: 383
  has: verifySignerAddress(messageHash, signature),
  says: presaleMint requires that signature check
  for:
  - what
- id: set
  source: '0x417d2c89153e11792dff00ea64d676079632678e'
  file: NFTsAreForGirls.sol
  lines:
  - 327
  - 333
  has: presaleSignerAddress = _presaleSignerAddress;
  says: setPresaleSignerAddress replaces the signer, owner only
  for:
  - action
  - evidence-2
  - justification
- id: slot
  storage: '0x417d2c89153e11792dff00ea64d676079632678e'
  slot: '0xd'
  is: '0x000000000000000000000000ec71b5698d7ca6d4c64c524c939ac7bc2d2cb9e8'
  says: the stored signer is 0xec71...b9e8
  for:
  - what
- id: sigcode
  code: '0xec71b5698d7ca6d4c64c524c939ac7bc2d2cb9e8'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: owner
  call: '0x417d2c89153e11792dff00ea64d676079632678e'
  fn: owner()(address)
  is: '0x7E28Fb6c848AfA75545c910c7cf99989380C826d'
  says: the owner is 0x7e28...826d
  for:
  - action
  - evidence-2
  - justification
- id: pre
  call: '0x417d2c89153e11792dff00ea64d676079632678e'
  fn: isPresaleActive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - what
- id: pub
  call: '0x417d2c89153e11792dff00ea64d676079632678e'
  fn: isPublicSaleActive()(bool)
  is: true
  says: the public sale is on at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-417d2c89, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT presale: presaleMint needs a signature from the stored presale signer (owner-replaceable
    by setPresaleSignerAddress); presale off, public sale on at the block. PQ-17 INFORMATIONAL, was LOW. Refuter
    agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint (NFTsAreForGirls.sol:351,383) gates on verifySignerAddress (344-345, ECDSA recover vs stored signer); setPresaleSignerAddress is onlyOwner; presale off, public on at block."
  claims: "14a33a196fe0c983e9d9a0f958325e8d0162278597c8f259e80e1311424e3a60"
related: []
---

## What happens

NFTsAreForGirls accepts a presale mint only with an ECDSA signature from one stored signer address. If that signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The presale is off and public minting is on, so only a restarted presale is affected.

## Evidence

- [verifySignerAddress](https://etherscan.io/address/0x417d2c89153e11792dff00ea64d676079632678e#code) compares the stored signer with the ECDSA-recovered address.
- [setPresaleSignerAddress](https://etherscan.io/address/0x417d2c89153e11792dff00ea64d676079632678e#code) lets the owner replace the signer.

## Reviewer notes

### Mechanism

presaleMint (line 351) requires isPresaleActive, then verifySignerAddress (lines 338-346) recovers the signer from the signed hash with ECDSA and compares it with presaleSignerAddress, stored in slot 13 (0xec71...b9e8, no code at the block). There is no ERC-1271 path. setPresaleSignerAddress is onlyOwner; the owner is an account without code at the block. Presale is inactive and public sale is active at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: ERC-1271 path: verifySignerAddress has none (lines 338-346).
- Ruled out: Direct path: public mint needs no signature and is active, so minting continues; only the allowlist presale depends on the signature.
- Ruled out: The signer is unset: slot 13 holds 0xec71...b9e8.
- Ruled out: No ETH or unpriced-asset claim is made; the card does not say what the contract holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
