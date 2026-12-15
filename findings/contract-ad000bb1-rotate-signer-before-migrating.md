---
id: contract-ad000bb1-rotate-signer-before-migrating
format: 2
title: Signed call trusts one stored signer address, not ERC-1271 contracts
status: candidate
severity: INFORMATIONAL
justification: A bad signature still fails when the stored signer address holds ERC-1271 code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad000bb14f3a32c444d97cb8bedfe08e7d4b301e'
  code: bytecode
  code_url: https://etherscan.io/address/0xad000bb14f3a32c444d97cb8bedfe08e7d4b301e#code
  proxy_of: '0x0beb94b11285c0bd8e69fe0b691249a0c016edf5'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf704afd8432f508954212f47198c3015e182ddb6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: signer
  storage: '0xad000bb14f3a32c444d97cb8bedfe08e7d4b301e'
  slot: '0x3'
  is: '0x000000000000000000000000b93eee912b75db24b261058a8e128af8d888ad83'
  says: the stored signer address is the one read here
  for:
  - what
- id: accept
  call: '0xad000bb14f3a32c444d97cb8bedfe08e7d4b301e'
  data: '0x183c4ca50000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041163539a6204e95e4d2be89517f92f62bd98747f9e1afee0473c78eb9f4c65cd90f8c56349cf2ef5120cb7eb2c1716eff3ba93e14aad0edf1173fdf047c9330691b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  override:
    '0xad000bb14f3a32c444d97cb8bedfe08e7d4b301e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: with a test key stored as signer, a call signed by that key returns
  for:
  - what
- id: wrongkey
  call: '0xad000bb14f3a32c444d97cb8bedfe08e7d4b301e'
  data: '0x183c4ca500000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000412ce0fa0ac4f0751a229587854ed0ebf1812f491d3e4e5a1db2a5c66641b4b05e4c590ab991102d6692774540813dd99392ca49f34b267e42b23253117aa588a21b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: UnAuthed
  override:
    '0xad000bb14f3a32c444d97cb8bedfe08e7d4b301e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: the same call signed by another key reverts with UnAuthed
  for:
  - evidence-1
  - what
- id: stubfail
  call: '0xad000bb14f3a32c444d97cb8bedfe08e7d4b301e'
  data: '0x183c4ca500000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000412ce0fa0ac4f0751a229587854ed0ebf1812f491d3e4e5a1db2a5c66641b4b05e4c590ab991102d6692774540813dd99392ca49f34b267e42b23253117aa588a21b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: UnAuthed
  override:
    '0xad000bb14f3a32c444d97cb8bedfe08e7d4b301e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with ERC-1271-answering code at the signer address it still reverts
  for:
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0xb93eee912b75db24b261058a8e128af8d888ad83'
  is: empty
  says: the stored signer address has no code
  for:
  - evidence-2
  - what
- id: signernonce
  nonce: '0xb93eee912b75db24b261058a8e128af8d888ad83'
  is: 0
  says: the stored signer address has sent no transaction
  for:
  - evidence-2
  - what
- id: setown
  call: '0xad000bb14f3a32c444d97cb8bedfe08e7d4b301e'
  data: '0x8da5cb5b'
  is: '0x0000000000000000000000000f8f39dc16215e3102c31f04fc130ce043ee66fb'
  says: the owner getter answers the owner address
  for:
  - notes
- id: setok
  call: '0xad000bb14f3a32c444d97cb8bedfe08e7d4b301e'
  data: '0x896f017100000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x0f8F39dC16215e3102c31F04fc130cE043eE66fb'
  is: 0x
  says: a call to selector 0x896f0171 from the owner address returns
  for:
  - notes
- id: setno
  call: '0xad000bb14f3a32c444d97cb8bedfe08e7d4b301e'
  data: '0x896f017100000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '!HasSettingAuth'
  says: the same call from another address reverts with !HasSettingAuth
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xad000bb1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A bad signature still fails when the stored signer address holds ERC-1271
    code. (candidate); the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: slot 3 read, swapped-in key passes (accept), wrong key reverts UnAuthed with and without ERC-1271 stub at the signer (wrongkey, stubfail), signer has no code and nonce 0."
  claims: "4b2fbde80efed9c1c24889b9a90ba226f96a48567cc050541f8641cc90deb6f3"
related: []
---

## What happens

The contract stores one signer address and checks a signed call against it. A bad signature fails even when that address holds code answering ERC-1271. That address has no code and has sent no transactions. With a test key swapped in, a signed call with 1099511627776 and 3 returns.

## Evidence

- [Implementation code](https://etherscan.io/address/0x0beb94b11285c0bd8e69fe0b691249a0c016edf5#code): a wrong signature reverts with UnAuthed, with or without ERC-1271 code at the signer address.
- [Signer address](https://etherscan.io/address/0xb93eee912b75db24b261058a8e128af8d888ad83): no code and no transactions at the block.

## Reviewer notes

### Mechanism

signer shows the stored address; accept shows a valid signature by a swapped-in key passes; wrongkey and stubfail show a bad signature fails with and without ERC-1271-answering code at that address; signercode and signernonce read the signer; setok and setno read one call to a selector that replaces nothing observable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stubfail: an ERC-1271 branch for a signer with code did not accept a bad signature.

### Questions

- Which function replaces the stored signer address and who may call it is not read: the implementation is not verified; selector 0x896f0171 returns for the owner address and reverts with !HasSettingAuth for another (setok, setno), but its effect on the signer is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
