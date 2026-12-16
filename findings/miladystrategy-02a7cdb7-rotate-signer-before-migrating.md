---
id: miladystrategy-02a7cdb7-rotate-signer-before-migrating
format: 2
title: The trusted signer must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The permit check compares the recovered address to a stored signer that the owner can replace, so
  it is rotated first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02a7cdb7af7dc9214a333ece4f024fd25b18c319'
  name: MiladyStrategy
  code: verified
  code_url: https://etherscan.io/address/0x02a7cdb7af7dc9214a333ece4f024fd25b18c319#code
  copies: 1
  upgradeable: 'no'
  admin: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setTrustedSigner with a new key before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x02a7cdb7af7dc9214a333ece4f024fd25b18c319'
  file: src/MiladyStrategy.sol
  line: 1173
  has: address recovered = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x02a7cdb7af7dc9214a333ece4f024fd25b18c319'
  file: src/MiladyStrategy.sol
  line: 1174
  has: recovered != trustedSigner
  says: the recovered address is compared to trustedSigner
  for:
  - evidence-1
  - what
- id: setter
  source: '0x02a7cdb7af7dc9214a333ece4f024fd25b18c319'
  file: src/MiladyStrategy.sol
  line: 466
  has: function setTrustedSigner(address _trustedSigner) external onlyOwner {
  says: setTrustedSigner is owner-only
  for:
  - action
  - justification
  - what
- id: name
  source: '0x02a7cdb7af7dc9214a333ece4f024fd25b18c319'
  file: src/MiladyStrategy.sol
  line: 37
  has: contract MiladyStrategy is
  says: the contract is named MiladyStrategy
  for:
  - name
- id: signer
  call: '0x02a7cdb7af7dc9214a333ece4f024fd25b18c319'
  fn: trustedSigner()(address)
  is: '0x36aAa286039982456c18Fbb2e0C074Dc1D29B690'
  says: the stored trusted signer
  for:
  - action
  - what
- id: owner
  call: '0x02a7cdb7af7dc9214a333ece4f024fd25b18c319'
  fn: owner()(address)
  is: '0x36aAa286039982456c18Fbb2e0C074Dc1D29B690'
  says: the owner is the same address as the signer
  for:
  - action
  - justification
  - what
- id: nocode
  code: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: nonce
  nonce: '0x36aaa286039982456c18fbb2e0c074dc1d29b690'
  min: 1
  says: the signer account has sent transactions
  for:
  - what
- id: body
  source: '0x02a7cdb7af7dc9214a333ece4f024fd25b18c319'
  file: src/MiladyStrategy.sol
  lines:
  - 1149
  - 1175
  has: if (signature.length != 65) revert InvalidSignature();
  says: the permit check takes a 65-byte signature, recovers it and compares it to trustedSigner
  for:
  - evidence-1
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
- who: r-02a7cdb7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The permit check compares the recovered address to a stored signer that
    the owner can replace, so it is rotated first.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ecrecover and != trustedSigner at lines 1173-1174, owner-only setTrustedSigner at line 466, signer==owner reads, empty code and nonce 356."
  claims: "2b33a01026ca60bd01ab3182855d280d151a30c6f32bf91538d7d2bb8f2644d7"
related: []
---

## What happens

The permit check recovers the signer with ECDSA from a 65-byte signature and compares it with the stored trustedSigner. The signer account has no code and has sent transactions; the owner, who can replace it, is the same address.

## Evidence

- [_verifyPermit](https://etherscan.io/address/0x02a7cdb7af7dc9214a333ece4f024fd25b18c319#code) recovers with ecrecover and compares the result to trustedSigner.

## Reviewer notes

### Mechanism

body: the whole permit check, lines 1149-1175. recover and cmp: its recovery and compare. setter: setTrustedSigner is owner-only. owner and signer: both read the same address.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
