---
id: contract-f60708ad-rotate-signer-before-migrating
format: 2
title: Signed discount calls trust one stored signer key, so it must be rotated first
status: candidate
severity: INFORMATIONAL
justification: A signature is checked with ECDSA against one stored address.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf60708adcca823b9aae7a56fb806e7e6b04975dd'
  code: bytecode
  code_url: https://etherscan.io/address/0xf60708adcca823b9aae7a56fb806e7e6b04975dd#code
  proxy_of: '0x712549744b386a7d7a58e2482572755334d0e48b'
  copies: 1
  upgradeable: 'yes'
  admin: '0xed8ab4d469020d74ba7b42bbfb83403d0c41e954'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xf60708adcca823b9aae7a56fb806e7e6b04975dd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000712549744b386a7d7a58e2482572755334d0e48b'
  says: the proxy's EIP-1967 implementation slot holds the address that has no verified source
  for:
  - evidence-2
- id: signer-get
  call: '0xf60708adcca823b9aae7a56fb806e7e6b04975dd'
  fn: getSignerAddress()(address)
  is: '0x12B69Ef32FAc5321b7D2C915c111BFb3Db997596'
  says: the proxy reads a stored signer address
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x12b69ef32fac5321b7d2c915c111bfb3db997596'
  is: empty
  says: the stored signer address has no code
  for:
  - evidence-1
  - what
- id: signer-nonce
  nonce: '0x12b69ef32fac5321b7d2c915c111bfb3db997596'
  is: 0
  says: the stored signer address has sent no transaction
  for:
  - what
- id: sig-ok
  call: '0xf60708adcca823b9aae7a56fb806e7e6b04975dd'
  data: '0xa5fcd56200000000000000000000000000000000000000000000000000000000000000b100000000000000000000000000000000000000000000000000000000000000c2000000000000000000000000000000000000000000000000000000000007a120000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000419163b13d206a66772687b54d0f69a9a7861cb4a949a40eb97801c237f67004012ee85e2d685cafb14866d7202f9d34e0b6589401d394024868a36f510cce5c411c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf60708adcca823b9aae7a56fb806e7e6b04975dd':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000036': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
    '0x00000000000000000000000000000000000000b1':
      code: '0x600160005260206000f3'
  reverts_with: fees should not be 0
  says: with the signer slot set to a test key's address, that key's signature passes the signature check; a later
    revert follows
  for:
  - justification
  - what
- id: sig-real
  call: '0xf60708adcca823b9aae7a56fb806e7e6b04975dd'
  data: '0xa5fcd56200000000000000000000000000000000000000000000000000000000000000b100000000000000000000000000000000000000000000000000000000000000c2000000000000000000000000000000000000000000000000000000000007a120000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000419163b13d206a66772687b54d0f69a9a7861cb4a949a40eb97801c237f67004012ee85e2d685cafb14866d7202f9d34e0b6589401d394024868a36f510cce5c411c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x00000000000000000000000000000000000000b1':
      code: '0x600160005260206000f3'
  reverts_with: Invalid discount signature
  says: 'the same call with the stored signer reverts with the signature message: a signature by another key is
    refused'
  for:
  - justification
  - what
- id: sig-st-nocode
  call: '0xf60708adcca823b9aae7a56fb806e7e6b04975dd'
  data: '0xa5fcd56200000000000000000000000000000000000000000000000000000000000000b100000000000000000000000000000000000000000000000000000000000000c2000000000000000000000000000000000000000000000000000000000007a12000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041b7cd369268b0ea8d8c74de0897d878f6fae31af1eb98f0487b83637678d89bf23802b055d8385bd6b1519e050ebf1c2d38f8921b35b466707554464ce7d6af191c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf60708adcca823b9aae7a56fb806e7e6b04975dd':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000036': '0x00000000000000000000000000000000000000000000000000000000000000d3'
    '0x00000000000000000000000000000000000000b1':
      code: '0x600160005260206000f3'
  reverts_with: Invalid discount signature
  says: with a signer address without code, another key's signature reverts with the signature message
  for:
  - notes
- id: sig-st-1271
  call: '0xf60708adcca823b9aae7a56fb806e7e6b04975dd'
  data: '0xa5fcd56200000000000000000000000000000000000000000000000000000000000000b100000000000000000000000000000000000000000000000000000000000000c2000000000000000000000000000000000000000000000000000000000007a12000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041b7cd369268b0ea8d8c74de0897d878f6fae31af1eb98f0487b83637678d89bf23802b055d8385bd6b1519e050ebf1c2d38f8921b35b466707554464ce7d6af191c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf60708adcca823b9aae7a56fb806e7e6b04975dd':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000036': '0x00000000000000000000000000000000000000000000000000000000000000d3'
    '0x00000000000000000000000000000000000000b1':
      code: '0x600160005260206000f3'
    '0x00000000000000000000000000000000000000d3':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Invalid discount signature
  says: the same call with code at the signer address that answers the ERC-1271 magic value reverts with the same
    message
  for:
  - notes
- id: set-other
  call: '0xf60708adcca823b9aae7a56fb806e7e6b04975dd'
  data: '0x046dc16600000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  from: '0x00000000000000000000000000000000000a11ce'
  says: a call to the signer setter from the probe address reverts with that data
  reverts_with: '0x118cdaa7'
  for:
  - what
- id: set-selector
  selector: '0x712549744b386a7d7a58e2482572755334d0e48b'
  fn: setSignerAddress(address)
  says: the implementation's runtime code has the selector of setSignerAddress(address)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xf60708ad, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signature is checked with ECDSA against one stored address. (candidate);
    the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: signer-get/signer-code/signer-nonce (stored signer, no code, nonce 0), sig-ok vs sig-real (one-variable differential on the signer slot: different revert messages), set-selector/set-other (selector present, probe call reverts 0x118cdaa7), impl-slot (unverified implementation). Rule 6: the signed path's liveness (real token/amount) and the setter's effect/caller are stated as open questions of a candidate, and the card claims only the signature check."
  claims: "938bd0a62dfa692a770c7f7c523ab3414c512a1693dbf2d473140495f7d92b7b"
related: []
---

## What happens

The stored signer is an address with no code that has sent no transaction. A signed discount call gets past its signature check for the stored signer's key and reverts for another key. The code has the signer setter selector; a call to it from the probe address reverts with 0x118cdaa7.

## Evidence

- [The proxy](https://etherscan.io/address/0xf60708adcca823b9aae7a56fb806e7e6b04975dd#readProxyContract) reads a stored signer address that has no code.
- [The code behind it](https://etherscan.io/address/0x712549744b386a7d7a58e2482572755334d0e48b#code) is not verified; the proxy's implementation slot holds its address.

## Reviewer notes

### Mechanism

impl-slot: the proxy runs unverified code. sig-ok and sig-real: the same signed call passes the signature check with the signer slot set to the key's address and reverts with the stored signer. sig-st-nocode and sig-st-1271: code at the signer address that answers the ERC-1271 magic value does not change the reverting call. set-selector and set-other: the selector is in the code; the probe call reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: sig-st-nocode and sig-st-1271 differ by code at the signer address and give the same revert message.

### Questions

- Whether a real token and amount can satisfy the balance and fee reads on the signed call is not read: the token is a caller input. The card states the signature check.
- Whether the setter whose selector is in the code replaces the stored signer, and who can call it, is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
