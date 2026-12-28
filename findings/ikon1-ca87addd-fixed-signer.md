---
id: ikon1-ca87addd-fixed-signer
format: 2
title: Ikon1 mint approvals depend on one fixed signer key
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca87addd5cd072ee4f35870c9f244291fd73e39a'
  name: Ikon1
  code: verified
  code_url: https://etherscan.io/address/0xca87addd5cd072ee4f35870c9f244291fd73e39a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdd02df983fa12df5413ad43edb26b7afbec44df3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
unfixed: third-party
action: Keep the signing key a plain key, or redeploy the sale with a new signer before that key's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xca87addd5cd072ee4f35870c9f244291fd73e39a'
  file: contracts/CollectionBase.sol
  line: 134
  has: address signer = message.recover(signature);
  says: the purchase signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xca87addd5cd072ee4f35870c9f244291fd73e39a'
  file: contracts/CollectionBase.sol
  line: 135
  has: require(signer == _signingAddress, "Invalid signature");
  says: the recovered address must equal the stored signing address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init
  source: '0xca87addd5cd072ee4f35870c9f244291fd73e39a'
  file: contracts/ERC721CollectionBase.sol
  line: 60
  has: _signingAddress = signingAddress;
  says: the initializer stores the signing address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0xca87addd5cd072ee4f35870c9f244291fd73e39a'
  file: contracts/ikon-1.sol
  line: 77
  has: constructor(address signingAddress) ERC721("ikon-1", "IKON") {
  says: the constructor takes the signing address and passes it to the initializer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slot
  storage: '0xca87addd5cd072ee4f35870c9f244291fd73e39a'
  slot: '0x0'
  is: '0x0000000000000000000000000b670c096d475b2706034bcdbe98408592909236'
  says: storage slot 0 holds the signing address 0x0b67...9236
  for:
  - what
- id: nocode
  code: '0x0b670c096d475b2706034bcdbe98408592909236'
  is: empty
  says: the signing address has no code
  for:
  - what
- id: nonce
  nonce: '0x0b670c096d475b2706034bcdbe98408592909236'
  is: 0
  says: the signing address has sent no transaction
  for:
  - what
- id: gate
  source: '0xca87addd5cd072ee4f35870c9f244291fd73e39a'
  file: contracts/CollectionBase.sol
  line: 172
  has: require(active, "Inactive");
  says: a purchase needs the sale to be active
  for:
  - what
- id: inactive
  call: '0xca87addd5cd072ee4f35870c9f244291fd73e39a'
  fn: active()(bool)
  is: false
  says: the sale is inactive at the block
  for:
  - justification
  - what
- id: activate
  source: '0xca87addd5cd072ee4f35870c9f244291fd73e39a'
  file: contracts/ikon-1.sol
  line: 172
  has: ) external override adminRequired {
  says: activate is callable by an admin
  for:
  - what
- id: owner
  call: '0xca87addd5cd072ee4f35870c9f244291fd73e39a'
  fn: owner()(address)
  is: '0xDD02dF983Fa12dF5413AD43edb26B7AFbec44dF3'
  says: the owner at the block
  for:
  - what
- id: "who-sends"
  source: "0xca87addd5cd072ee4f35870c9f244291fd73e39a"
  file: "contracts/ERC721CollectionBase.sol"
  line: 205
  has: "_purchase(msg.sender, amount, message, signature, nonce);"
  says: "purchase acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ca87addd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: re-rated as fixed-signer (PQ-17): the sale signer key is
    set only in the constructor and no function in the verified source replaces it; the sale is inactive at the
    block and the owner or an admin can restart it (dormant).'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/cmp (CollectionBase.sol:134-135), ctor/init, slot 0, nocode, nonce 0, inactive and the owner-or-admin activate all pass; source has no signer setter."
  claims: "a395c9d3bf89e6a21b6fffc79f64b3779b412cd57c99a4024841f19a5cb203a1"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks re-ran ok; signed purchases are a refused act, nothing held; the signer is stored once by the constructor and the sale is inactive; buyers cannot make it vouch."
  claims: "ace56d3168d8e36c8be53d9e71c6a9364490a6ea4cae4456d61c899a59d2fe8b"
related: []
---

## What happens

Ikon1 mints only when a purchase carries a signature recovered to its stored signing address. That address is set in the constructor and has no code and no transactions. If it took real code, signed purchases would stop. Buyers cannot make it vouch; a 7702 delegation still works.

## Evidence

- [Signature check](https://etherscan.io/address/0xca87addd5cd072ee4f35870c9f244291fd73e39a#code) recovers the signer and requires it to equal the stored signing address.
- [Constructor](https://etherscan.io/address/0xca87addd5cd072ee4f35870c9f244291fd73e39a#code) passes the signing address to the initializer, which stores it.

## Reviewer notes

### Mechanism

recover and cmp: purchases recover the signer and compare it with the stored address. ctor and init: the address is stored by the constructor's initializer, which refuses to run once set. slot: storage slot 0 holds it. nocode and nonce: it has no code and has sent nothing. gate, inactive, activate, owner: purchases need the sale active; it is off; the owner or an admin can switch it on. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the check recovers with ECDSA only (recover, cmp).
- Ruled out: Sale state: inactive at the block (inactive); a live owner can restart it (activate, owner).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
