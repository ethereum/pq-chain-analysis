---
id: pixelducks-22fb65d0-rotate-signer-before-migrating
format: 2
title: Presale signing key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The presale is not active now; if the key's account takes real code, the owner must replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22fb65d0b36cba23a467a43c4b13e6d69efaf4fc'
  name: PixelDucks
  code: verified
  code_url: https://etherscan.io/address/0x22fb65d0b36cba23a467a43c4b13e6d69efaf4fc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the signing key with setSignerAddress before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x22fb65d0b36cba23a467a43c4b13e6d69efaf4fc'
  file: PixelDucks.sol
  lines:
  - 1112
  - 1113
  has: ecrecover(
  says: the stored signer is compared with the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: presale-req
  source: '0x22fb65d0b36cba23a467a43c4b13e6d69efaf4fc'
  file: PixelDucks.sol
  line: 1148
  has: isValidAccessMessage(v, r, s)
  says: the presale mint requires the signature check
  for:
  - what
- id: setter
  source: '0x22fb65d0b36cba23a467a43c4b13e6d69efaf4fc'
  file: PixelDucks.sol
  line: 1083
  has: function setSignerAddress(address addr) external onlyOwner
  says: only the owner can replace the signer
  for:
  - action
  - justification
  - what
- id: set-pre
  source: '0x22fb65d0b36cba23a467a43c4b13e6d69efaf4fc'
  file: PixelDucks.sol
  line: 1087
  has: function setPreSaleStart(uint32 timestamp) public onlyOwner
  says: the owner can set the presale start
  for:
  - notes
- id: owner
  call: '0x22fb65d0b36cba23a467a43c4b13e6d69efaf4fc'
  fn: owner()(address)
  is: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: presale-off
  call: '0x22fb65d0b36cba23a467a43c4b13e6d69efaf4fc'
  fn: preSaleIsActive()(bool)
  is: false
  says: the presale is not active
  for:
  - justification
  - what
- id: start-pre
  call: '0x22fb65d0b36cba23a467a43c4b13e6d69efaf4fc'
  fn: preSaleStart()(uint32)
  is: 2023729594
  says: the presale start time
  for:
  - what
- id: start-pub
  call: '0x22fb65d0b36cba23a467a43c4b13e6d69efaf4fc'
  fn: publicSaleStart()(uint32)
  is: 2023729594
  says: the public sale start time, the same value
  for:
  - what
- id: sig-code
  code: '0x15e26e65bc8cbd81488bfd7697005e1533c593d3'
  is: empty
  says: the signing key's account has no code
  for:
  - justification
- id: sig-nonce
  nonce: '0x15e26e65bc8cbd81488bfd7697005e1533c593d3'
  is: 0
  says: the signing key's account has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x22fb65d0, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: the presale mint trusts one stored signing key through a direct ecrecover
    comparison that the owner can replace; the presale is not active at the block (preSaleIsActive false); reader
    corrections after two reviewer rejections (unbacked notes: the cap sentence, the start times in the future,
    the reset); refuter agreed on the earlier draft.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every sentence is backed: ecrecover compared with signerAddress (PixelDucks.sol:1112), presale mint requires it (1148), only setSignerAddress (1083) onlyOwner sets it, preSaleIsActive false"
  claims: "a68657ae93a2e46bf35053569297bab1e6591af9316bb3a1571e33e2f3c2d93b"
related: []
---

## What happens

The presale mint checks that the caller's signature recovers to the stored signing key. The presale is not active at this block. The owner can replace the key.

## Evidence

- [The signature check](https://etherscan.io/address/0x22fb65d0b36cba23a467a43c4b13e6d69efaf4fc#code) compares the stored key with the recovered address.

## Reviewer notes

### Mechanism

recover: the recovered address is compared with the stored signing key. presale-req: the presale mint requires that check. setter, owner: only the owner replaces the key. presale-off: preSaleIsActive reads false; start-pre and start-pub read the two start times. set-pre: the owner can set the presale start. sig-code, sig-nonce: the key's account has no code and has sent nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A path that asks the signer through ERC-1271: the recover check shows a direct comparison with the recovered address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
