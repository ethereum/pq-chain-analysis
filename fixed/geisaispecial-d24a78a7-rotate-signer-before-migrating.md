---
id: geisaispecial-d24a78a7-rotate-signer-before-migrating
format: 2
title: The signer of a signed mint must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: The stored signer can be replaced with setSigner, so it can be rotated before its account takes real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd24a78a7c8088692c209e92737756b94c2bc1091'
  name: GeisaiSpecial
  code: verified
  code_url: https://etherscan.io/address/0x4f1be6c19f6c866316289ef2341cadcb24dba3a9#code
  proxy_of: '0x4f1be6c19f6c866316289ef2341cadcb24dba3a9'
  copies: 1
  upgradeable: 'yes'
  admin: '0x41aeded67f12adcab0f509b4db3a116b47195458'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setSigner with a new key before the current signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x4f1be6c19f6c866316289ef2341cadcb24dba3a9'
  file: contracts/GeisaiSpecial.sol
  line: 17
  has: contract GeisaiSpecial is
  says: the implementation is named GeisaiSpecial
  for:
  - name
- id: implslot
  storage: '0xd24a78a7c8088692c209e92737756b94c2bc1091'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004f1be6c19f6c866316289ef2341cadcb24dba3a9'
  says: the proxy's implementation slot holds the implementation
  for:
  - proxy_of
- id: adminslot
  storage: '0xd24a78a7c8088692c209e92737756b94c2bc1091'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000041aeded67f12adcab0f509b4db3a116b47195458'
  says: the proxy's admin slot holds that admin
  for:
  - admin
- id: upg
  source: '0xd24a78a7c8088692c209e92737756b94c2bc1091'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 95
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy's admin can upgrade it
  for:
  - upgradeable
- id: mint
  source: '0x4f1be6c19f6c866316289ef2341cadcb24dba3a9'
  file: contracts/GeisaiSpecial.sol
  line: 155
  has: function mintSpecial(
  says: mintSpecial is the signed mint
  for:
  - what
- id: onlyactive
  source: '0x4f1be6c19f6c866316289ef2341cadcb24dba3a9'
  file: contracts/GeisaiSpecial.sol
  line: 158
  has: ) external onlyActive {
  says: mintSpecial runs through the onlyActive modifier
  for:
  - what
- id: recover
  source: '0x4f1be6c19f6c866316289ef2341cadcb24dba3a9'
  file: contracts/GeisaiSpecial.sol
  line: 177
  has: .recover(signature) == layout.signer,
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: layout
  source: '0x4f1be6c19f6c866316289ef2341cadcb24dba3a9'
  file: contracts/libraries/GeisaiSpecialStorage.sol
  line: 19
  has: address signer;
  says: the layout holds the signer address
  for:
  - notes
- id: slot
  storage: '0xd24a78a7c8088692c209e92737756b94c2bc1091'
  slot: '0x543b1b3f2931bdfd7bcad5781d8ebccc486445b42a9c50ea791ae1be526b972a'
  is: '0x000000000000000000000001fe32d3fa9e8658a6be1dc74af343205827c59c63'
  says: the layout's signer field reads the address ending c59c63
  for:
  - what
- id: signercode
  code: '0xfe32d3fa9e8658a6be1dc74af343205827c59c63'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: signernonce
  nonce: '0xfe32d3fa9e8658a6be1dc74af343205827c59c63'
  is: 0
  says: the signer's account has sent no transaction
  for:
  - what
- id: active
  call: '0xd24a78a7c8088692c209e92737756b94c2bc1091'
  fn: active()(bool)
  is: false
  says: active() reads false
  for:
  - what
- id: setter
  source: '0x4f1be6c19f6c866316289ef2341cadcb24dba3a9'
  file: contracts/GeisaiSpecial.sol
  line: 98
  has: function setSigner(
  says: setSigner replaces the stored signer
  for:
  - action
  - justification
- id: guard
  source: '0x4f1be6c19f6c866316289ef2341cadcb24dba3a9'
  file: contracts/GeisaiSpecial.sol
  line: 100
  has: ) external onlyRolesOrOwner(GeisaiSpecialStorage.ADMIN_ROLE) {
  says: setSigner is guarded by owner-or-admin-role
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
- who: r-0xd24a78a7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording (minor): what-1 omits the other mint conditions (stake count, expiry, supply); what-2 states
    active() false but does not say setActive can reopen it'
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer can be replaced with setSigner, so it can be rotated before
    its account takes real code.; the refuter was agree, with these remarks the reader accepted as wording or stated
    limits: wording (minor): what-1 omits the other mint conditions (stake count, expiry, supply); what-2 states
    active() false but does not say setActive can reopen it.'
- who: "reader-127"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintSpecial recovers with ECDSA against layout.signer (GeisaiSpecial.sol:177); signer slot, empty code, nonce 0, active() false and setSigner's guard were all read."
  claims: "f8a8f8a3b941621a7ed113af0fc3128efdae9021f1b0c9df6beb80d5524627fc"
related: []
---

## What happens

mintSpecial mints a token when the signature recovers with ECDSA to the stored signer. The stored signer's account has no code and has sent no transaction; active() reads false.

## Evidence

- [mintSpecial](https://etherscan.io/address/0x4f1be6c19f6c866316289ef2341cadcb24dba3a9#code) recovers the signature with ECDSA and compares it with the stored signer.

## Reviewer notes

### Mechanism

mint and recover show the signed mint recovering with ECDSA and comparing with the stored signer; slot and layout show the stored signer; setter and guard show the replace function and who may call it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signercode and signernonce read the stored signer's account: no code, no sent transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
