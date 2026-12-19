---
id: timithbeta-cc337697-rotate-signer-before-migrating
format: 2
title: TimithBeta signed mints need the stored signer rotated before it takes real code
status: candidate
severity: INFORMATIONAL
justification: The signed mint compares the recovered key with one stored signer, which a setter can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc337697e3a3365808c41c1dc015d4665cd41671'
  name: TimithBeta
  code: verified
  code_url: https://etherscan.io/address/0xcc337697e3a3365808c41c1dc015d4665cd41671#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3a98558db12296e4d48f5e26c8c3c09466216de6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the stored signer with setSignatureVerifier before the signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xcc337697e3a3365808c41c1dc015d4665cd41671'
  file: contracts/TimithBeta.sol
  lines:
  - 53
  - 68
  has: address signer = ECDSA.recover(messageHash, _signature);
  says: the mint function recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xcc337697e3a3365808c41c1dc015d4665cd41671'
  file: contracts/TimithBeta.sol
  line: 63
  has: require(signer == signatureVerifier, "Unrecognizable Hash");
  says: the recovered address must equal the stored signatureVerifier
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xcc337697e3a3365808c41c1dc015d4665cd41671'
  file: contracts/TimithBeta.sol
  lines:
  - 88
  - 93
  has: "function setSignatureVerifier(address _signatureVerifier)\n        external\n        onlyOwner"
  says: setSignatureVerifier replaces the stored signer and is guarded by onlyOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcc337697e3a3365808c41c1dc015d4665cd41671'
  fn: signatureVerifier()(address)
  is: '0xb3fd6c6ca4099438559deb3c9b2b0f6805762ad9'
  says: the stored signer at the block
  for:
  - what
- id: signer-eoa
  code: '0xb3fd6c6ca4099438559deb3c9b2b0f6805762ad9'
  is: empty
  says: the stored signer account holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0xb3fd6c6ca4099438559deb3c9b2b0f6805762ad9'
  min: 1
  says: the stored signer account has sent transactions
  for:
  - what
- id: owner
  call: '0xcc337697e3a3365808c41c1dc015d4665cd41671'
  fn: owner()(address)
  is: '0x3a98558db12296e4d48f5e26c8c3c09466216de6'
  says: the owner at the block
  for:
  - what
- id: name
  call: '0xcc337697e3a3365808c41c1dc015d4665cd41671'
  fn: name()(string)
  is: TimithBeta
  says: the contract's name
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
- who: r-0xcc337697, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed mint compares the recovered key with one stored signer, which
    a setter can replace. (candidate); the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: recover/compare/setter source checks cover the mint (hash of recipient, one-token _mint, one equality to signatureVerifier) and onlyOwner setter; signer, code-empty and nonce 342 checks back the signer facts. The mint has no pause/sale guard besides per-recipient hasMinted, so path is open; card states what it reads and keeps the owner-7702 reach as an open question of a candidate."
  claims: "9505e2e152246203460b0e946109da215322b20323d7f3fd37eb71ec5b1960bc"
related: []
---

## What happens

The mint function recovers the signer of the recipient's hash with ECDSA and requires it to equal the stored signatureVerifier before minting one token. The signer account holds no code and has sent transactions; the owner-only setter replaces it.

## Evidence

- [The mint](https://etherscan.io/address/0xcc337697e3a3365808c41c1dc015d4665cd41671#code) recovers the signature and compares it with the stored signer.
- [The setter](https://etherscan.io/address/0xcc337697e3a3365808c41c1dc015d4665cd41671#code) is guarded by onlyOwner.

## Reviewer notes

### Mechanism

recover and compare show the signed mint path; signer reads the stored signer; setter shows who may replace it; owner reads the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 call: the whole mint function (check body) has one recovery and one equality compare.

### Questions

- How the owner account (which holds an EIP-7702 delegation at the block) reaches the setter is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
