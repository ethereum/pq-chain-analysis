---
id: contract-976c324c-rotate-signer-before-migrating
format: 2
title: Signature check trusts one stored signer key that must rotate before real code
status: candidate
severity: INFORMATIONAL
justification: Signatures of the stored signer stop counting once its account takes real code; the owner can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x976c324c4285a6f653281ab14cbfa505e5047195'
  code: bytecode
  code_url: https://etherscan.io/address/0x976c324c4285a6f653281ab14cbfa505e5047195#code
  copies: 1
  admin: '0x95688e211e78cc2ba96b100e5bc1de39ed35e0e9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Have the owner replace the signer key through its owner-only setter before the signer's account takes real
  code.
evidence_level: bytecode
checks:
- id: ok
  call: '0x976c324c4285a6f653281ab14cbfa505e5047195'
  data: '0x0c0b7c4f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041939ac9e7b44f74aff955a8289a08750723018cf1abfbf2a7cdfb0c927c9a84227ce15b1e200c1e7dfc4f6b0ba658ab079c31f4da69fe70d504d958ba8765e4161c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x976c324c4285a6f653281ab14cbfa505e5047195':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the stored signer set to a throwaway key, a signature by that key over four numbers is accepted
  for:
  - evidence-1
  - justification
  - what
- id: wrong
  call: '0x976c324c4285a6f653281ab14cbfa505e5047195'
  data: '0x0c0b7c4f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041a4d635b64a469324985dde454106abeeb53650185119a6ef2f9303c986da8f365595b126c4e8659f2ef04d940d4360dfb1ae37cefdd9f37290ab44431b36756a1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x976c324c4285a6f653281ab14cbfa505e5047195':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same call with a signature by another key is refused
  for:
  - evidence-1
  - justification
  - what
- id: none
  call: '0x976c324c4285a6f653281ab14cbfa505e5047195'
  data: '0x0c0b7c4f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041939ac9e7b44f74aff955a8289a08750723018cf1abfbf2a7cdfb0c927c9a84227ce15b1e200c1e7dfc4f6b0ba658ab079c31f4da69fe70d504d958ba8765e4161c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same signature without the replaced signer is refused, so the answer depends on the stored signer
  for:
  - evidence-1
  - what
- id: slot
  storage: '0x976c324c4285a6f653281ab14cbfa505e5047195'
  slot: '0x2'
  is: '0x6a3b9b35b9b33bdbff43c158e8c42242a0d1a5c5'
  says: the stored signer is this address
  for:
  - what
- id: signer
  call: '0x976c324c4285a6f653281ab14cbfa505e5047195'
  data: '0xf74d5480'
  is: '0x0000000000000000000000006a3b9b35b9b33bdbff43c158e8c42242a0d1a5c5'
  says: the contract returns the stored signer
  for:
  - what
- id: signer-code
  code: '0x6a3b9b35b9b33bdbff43c158e8c42242a0d1a5c5'
  is: empty
  says: the signer's account holds no code
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x6a3b9b35b9b33bdbff43c158e8c42242a0d1a5c5'
  is: 0
  says: the signer's account has sent no transaction
  for:
  - evidence-2
- id: owner
  call: '0x976c324c4285a6f653281ab14cbfa505e5047195'
  data: '0x8da5cb5b'
  is: '0x00000000000000000000000095688e211e78cc2ba96b100e5bc1de39ed35e0e9'
  says: the contract returns its owner
  for:
  - action
  - what
- id: set-refused
  call: '0x976c324c4285a6f653281ab14cbfa505e5047195'
  data: '0x6c19e783000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  from: '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  reverts_with: '0x118cdaa7'
  says: an account that is not the owner is refused when it replaces the signer
  for:
  - action
  - justification
  - what
- id: set-owner
  call: '0x976c324c4285a6f653281ab14cbfa505e5047195'
  data: '0x6c19e783000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  from: '0x95688e211e78cc2ba96b100e5bc1de39ed35e0e9'
  is: 0x
  says: the same call from the owner is accepted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0x976c324c4285a6f653281ab14cbfa505e5047195'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the half-order constant of ECDSA signature recovery
  for:
  - what
- id: no1271
  bytecode: '0x976c324c4285a6f653281ab14cbfa505e5047195'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL candidate at bytecode level: the signature check follows a stored signer
    which the owner can replace (differentials with a throwaway key); the refuter answered unsure only because it
    could not read the consumer''s wiring to the verifier; the card makes no claim about what the verifier gates.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ok/wrong/none with slot 2 override show only the stored signer passes; set-refused/set-owner show an owner-only setter; signer-code/nonce read empty and 0; no1271 finds no selector."
  claims: "2e026da2eb0afceab286d119ae83656088b929a3bba31bffded26c32793dd5b4"
related: []
---

## What happens

This contract answers true when a signature over four numbers comes from its one stored signer address. If that signer's account takes real code its signatures stop counting; the owner can replace the key first.

## Evidence

- [Contract code](https://etherscan.io/address/0x976c324c4285a6f653281ab14cbfa505e5047195#code) accepts a signature only from the stored signer, and the owner can replace that signer.
- [Signer account](https://etherscan.io/address/0x6a3b9b35b9b33bdbff43c158e8c42242a0d1a5c5) holds no code and has sent no transaction at the block.

## Reviewer notes

### Mechanism

ok, wrong and none show the answer follows the stored signer (slot, signer). ecdsa shows ECDSA recovery code. set-refused and set-owner show an owner-only replacement; owner names the owner. no1271 shows no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: no1271 finds no such selector in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
