---
id: keysofgoldnfts-58f262f4-signed-shortcut-lost
format: 2
title: Relayed calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Relayed calls stop for such users while direct calls still work; a valid signature is accepted today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x58f262f49fa48d48e8f2c89e2ba169043f4cf75f'
  name: KeysOfGoldNFTs
  code: verified
  code_url: https://etherscan.io/address/0x58f262f49fa48d48e8f2c89e2ba169043f4cf75f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell users to make their calls directly instead of through a relayer before moving their account to real
  code.
evidence_level: source
checks:
- id: ecrec
  source: '0x58f262f49fa48d48e8f2c89e2ba169043f4cf75f'
  file: KeysOfGoldNFTs.sol
  lines:
  - 1216
  - 1224
  has: signer ==
  says: the relayed call is accepted only if ecrecover returns the named user
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x58f262f49fa48d48e8f2c89e2ba169043f4cf75f'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x2c7536E3605D9C16a7a3D7b1898e529396a65c23'
  - '0xa22cb4650000000000000000000000000000000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000001'
  - '0x47b45c77b76f2f57f152a3ca6981aae791f55b467a559448d2d691ec6a554c4e'
  - '0x73887a719df2717a7353048b027d69321f69d661b40a79c654099ccd20aa8cb6'
  - 28
  is: 0x
  says: a valid signature by a key with no code makes the relayed call succeed
  for:
  - justification
  - what
- id: stub-bad
  call: '0x58f262f49fa48d48e8f2c89e2ba169043f4cf75f'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x2c7536E3605D9C16a7a3D7b1898e529396a65c23'
  - '0xa22cb4650000000000000000000000000000000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000001'
  - '0x47b45c77b76f2f57f152a3ca6981aae791f55b467a559448d2d691ec6a554c4e'
  - '0x73887a719df2717a7353048b027d69321f69d661b40a79c654099ccd20aa8cb6'
  - 27
  reverts_with: Signer and signature do not match
  override:
    '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with a stub answering the ERC-1271 magic value at the user, a signature that recovers to another address
    still reverts
  for:
  - what
- id: plain-bad
  call: '0x58f262f49fa48d48e8f2c89e2ba169043f4cf75f'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x2c7536E3605D9C16a7a3D7b1898e529396a65c23'
  - '0xa22cb4650000000000000000000000000000000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000001'
  - '0x47b45c77b76f2f57f152a3ca6981aae791f55b467a559448d2d691ec6a554c4e'
  - '0x73887a719df2717a7353048b027d69321f69d661b40a79c654099ccd20aa8cb6'
  - 27
  reverts_with: Signer and signature do not match
  says: the same call without the stub reverts the same way
  for:
  - what
- id: direct
  call: '0x58f262f49fa48d48e8f2c89e2ba169043f4cf75f'
  from: '0x2c7536E3605D9C16a7a3D7b1898e529396a65c23'
  says: the same approval made directly by the holder succeeds
  data: '0xa22cb4650000000000000000000000000000000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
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
- who: r-0x58f262f4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: a relayed call accepts only an ECDSA recovery equal to the user, the holder''s
    direct approval works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (KeysOfGoldNFTs.sol:1216-1224) requires signer == ecrecover; valid signature passes, stub-bad reverts like plain-bad, direct setApprovalForAll by the holder succeeds."
  claims: "c5a4f4c8a67fb8c9471f9b25372d44d1785cde6617ce9f851f38dc4986ca3409"
related: []
---

## What happens

A relayed call runs only if ECDSA recovery returns the named user's address; an owner with ERC-1271 code is not asked. A valid signature is accepted at the block, and the same approval made directly by the holder works.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x58f262f49fa48d48e8f2c89e2ba169043f4cf75f#code) accepts the call only if the recovered address equals the user.

## Reviewer notes

### Mechanism

ecrec shows the comparison of the recovered address with the user. stub-bad and plain-bad revert alike, so a stub at the user changes nothing. valid shows a correct signature passes; direct shows the holder's own call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: stub-bad reverts like plain-bad with the stub in place.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
