---
id: miraiitem-023416a7-rotate-signer-before-migrating
format: 2
title: Burn signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the stored signer takes real code; an admin-role holder can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x023416a7d2b116ef387a0de1912959d2f1a318d0'
  name: MiraiItem
  code: verified
  code_url: https://etherscan.io/address/0x023416a7d2b116ef387a0de1912959d2f1a318d0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the stored signer with setSignatureGenerator before its account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x023416a7d2b116ef387a0de1912959d2f1a318d0'
  file: contracts/MiraiItem.sol
  line: 101
  has: address signer = digest.recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x023416a7d2b116ef387a0de1912959d2f1a318d0'
  file: contracts/MiraiItem.sol
  line: 102
  has: 'require(signer == signature_generator, "MiraiItem: invalid signature");'
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0x023416a7d2b116ef387a0de1912959d2f1a318d0'
  file: contracts/MiraiItem.sol
  line: 114
  has: function setSignatureGenerator(address _signature_generator) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the stored signer is replaced by a function that needs the admin role
  for:
  - action
  - evidence-2
  - justification
- id: slot
  storage: '0x023416a7d2b116ef387a0de1912959d2f1a318d0'
  slot: '0x6'
  is: '0x00000000000000000000000088935e6394c62aaca273b6950b5ee4fbfe82d0f6'
  says: the storage slot read holds this address
  for:
  - justification
  - what
- id: nocode
  code: '0x88935e6394c62aaca273b6950b5ee4fbfe82d0f6'
  is: empty
  says: that address holds no code at the block
  for:
  - justification
  - what
- id: nonce
  nonce: '0x88935e6394c62aaca273b6950b5ee4fbfe82d0f6'
  min: 1
  says: that address has sent transactions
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
- who: r-0x023416a7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the stored signer takes real code; an admin-role holder can
    replace it first.; the refuter was agree with no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MiraiItem.sol:101-102 recover then require(signer == signature_generator); setSignatureGenerator (l.114, onlyRole(DEFAULT_ADMIN_ROLE)) replaces it; slot 6 signer has no code, nonce 20."
  claims: "080831279e11ff7a0861dc76ae771d59da3b534cd9f74e5fccebdc68b83d2b6f"
related: []
---

## What happens

burnBatch recovers a signature with ECDSA and requires it to match one stored signer. That signer holds no code and has sent transactions. If it takes real code, its signatures stop matching.

## Evidence

- [burnBatch](https://etherscan.io/address/0x023416a7d2b116ef387a0de1912959d2f1a318d0#code) recovers the signer with ECDSA and compares it to the stored signer.
- [setSignatureGenerator](https://etherscan.io/address/0x023416a7d2b116ef387a0de1912959d2f1a318d0#code) replaces the stored signer and needs the admin role.

## Reviewer notes

### Mechanism

ecdsa and compare: burnBatch recovers the signer and requires it to equal the stored signer. setter: the stored signer is replaced by a function that requires the admin role. slot: the stored value read. nocode and nonce: the account at that value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovery in ecdsa is followed by a plain equality compare in compare, with no other branch cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
