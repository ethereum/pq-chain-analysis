---
id: skittoken-97686a3f-rotate-signer-before-migrating
format: 2
title: Mints and reserve updates stop if SKIT's signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: Mints and reserve attestations need one of two stored keys' ECDSA signature; the owner can replace
  both.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97686a3fd4d58581921fb452d6e8362cf2c8e76a'
  name: SKITToken
  code: verified
  code_url: https://etherscan.io/address/0x97686a3fd4d58581921fb452d6e8362cf2c8e76a#code
  copies: 2
  family: 91e64a2c28041d563d10c84d4c0af04c
  upgradeable: 'no'
  admin: '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the mint authorizer and the reserve signer with setMintAuthorizer and setReserveSigner before either
  key moves to real code.
evidence_level: source
checks:
- id: mint-check
  source: '0x97686a3fd4d58581921fb452d6e8362cf2c8e76a'
  file: src/SKITToken.sol
  line: 297
  has: require(_hashTypedDataV4(structHash).recover(authorizerSignature) == mintAuthorizer, "bad authorizer sig");
  says: the mint authorization must recover to the stored mint authorizer
  for:
  - evidence-1
  - justification
  - what
- id: reserve-check
  source: '0x97686a3fd4d58581921fb452d6e8362cf2c8e76a'
  file: src/SKITToken.sol
  line: 264
  has: require(_hashTypedDataV4(structHash).recover(signerSignature) == reserveSigner, "bad signature");
  says: the reserve attestation must recover to the stored reserve signer
  for:
  - justification
  - what
- id: setters
  source: '0x97686a3fd4d58581921fb452d6e8362cf2c8e76a'
  file: src/SKITToken.sol
  lines:
  - 183
  - 193
  has: function setMintAuthorizer(address v) external onlyOwner {
  says: the owner replaces both stored keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: keys-now
  call: '0x97686a3fd4d58581921fb452d6e8362cf2c8e76a'
  fn: mintAuthorizer()(address)
  is: '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa'
  says: the mint authorizer set at the block
  for:
  - evidence-2
- id: owner
  call: '0x97686a3fd4d58581921fb452d6e8362cf2c8e76a'
  fn: owner()(address)
  is: '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa'
  says: the owner that can rotate both keys
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-97686a3f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SKITToken checks two stored keys: a mint authorizer co-signs every mint authorization and a reserve
    signer signs reserve attestations, and setMintAuthorizer and setReserveSigner replace both under onlyOwner.
    PQ-17 migration notice, severity moved from the study''s LOW to INFORMATIONAL. The refuter agreed: both recovery
    sites are real, both keys and the owner are the same live account at the block, and the paths are open.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both the mint authorization and the reserve attestation recover to stored keys that setMintAuthorizer and setReserveSigner replace under a live owner"
  claims: "075d201feea7063f63711ffbd08858047e9354c2d3082d7b909d23fe9cb52fec"
related: []
---

## What happens

SKITToken checks two stored keys with ECDSA: a mint authorizer co-signs every mint authorization and a reserve signer signs reserve attestations. If either key's account takes real code its recovery returns nothing, so mints or reserve updates are refused until the owner sets a new key.

## Evidence

- [mint](https://etherscan.io/address/0x97686a3fd4d58581921fb452d6e8362cf2c8e76a#code) requires the authorization signature to recover to the stored mint authorizer.
- [setMintAuthorizer and setReserveSigner](https://etherscan.io/address/0x97686a3fd4d58581921fb452d6e8362cf2c8e76a#code) let the owner replace both keys; at the block both are 0x322A…3bAa.

## Reviewer notes

### Mechanism

SKITToken stores mintAuthorizer and reserveSigner as public addresses (src/SKITToken.sol lines 51-52), set in the constructor (lines 160-161). A mint authorization requires _hashTypedDataV4(structHash).recover(authorizerSignature) == mintAuthorizer (line 297); a reserve update requires the same recovery to equal reserveSigner (line 264). Both are replaced under onlyOwner: setMintAuthorizer (lines 183-187) and setReserveSigner (lines 189-193).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: both checks compare ECDSA recovery with the stored address and ask no signature check on it.
- Ruled out: no way to rotate: both setters are onlyOwner (lines 183-193), and owner() is a live address at the block.
- Ruled out: a closed path: the mint and reserve functions have no pause on these checks.
- Ruled out: a proxy or a retired copy: the address runs its own verified code; the dossier lists one more address of the same code, its own row.
- Ruled out: a fault usable today: both keys are plain accounts at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
