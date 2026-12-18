---
id: paymentrouter-067d5144-rotate-signer-before-migrating
format: 2
title: Payment router signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The stored signer is checked with ECDSA recovery; the owner can replace it before its account takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x067d51447dded949ee4e8f0e4cd7a21835d6603b'
  name: PaymentRouter
  code: verified
  code_url: https://etherscan.io/address/0x067d51447dded949ee4e8f0e4cd7a21835d6603b#code
  copies: 2
  family: a7b51b564099b1c742d999e631e1c345
  upgradeable: 'no'
  admin: '0xb6bb80d3737bd98a07d424e7fdde95eae40dbab8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with changeSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x067d51447dded949ee4e8f0e4cd7a21835d6603b'
  file: src/PaymentRouter.sol
  line: 13
  has: contract PaymentRouter is
  says: the contract declaration
  for:
  - name
  - what
- id: cmp
  source: '0x067d51447dded949ee4e8f0e4cd7a21835d6603b'
  file: src/PaymentRouter.sol
  line: 89
  has: require(recovered == signer, InvalidSignature());
  says: payERC20 compares the recovered address with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x067d51447dded949ee4e8f0e4cd7a21835d6603b'
  file: src/PaymentRouter.sol
  lines:
  - 121
  - 123
  has: return ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: recover returns the ECDSA recovery of the typed hash and signature
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x067d51447dded949ee4e8f0e4cd7a21835d6603b'
  file: src/PaymentRouter.sol
  lines:
  - 109
  - 112
  has: function changeSigner(address newSigner) external onlyOwner {
  says: changeSigner stores a new signer and is guarded by onlyOwner
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x067d51447dded949ee4e8f0e4cd7a21835d6603b'
  fn: owner()(address)
  is: '0xB6bB80d3737Bd98A07d424e7fdde95EAE40DbaB8'
  says: the owner at the block
  for:
  - action
  - what
- id: signer
  call: '0x067d51447dded949ee4e8f0e4cd7a21835d6603b'
  fn: signer()(address)
  is: '0x92d7CcF47E7b431718456D5e270AE3CEd07C17f6'
  says: the stored signer at the block
  for:
  - action
  - what
- id: scode
  code: '0x92d7ccf47e7b431718456d5e270ae3ced07c17f6'
  is: empty
  says: the signer holds no code
  for:
  - what
- id: snonce
  nonce: '0x92d7ccf47e7b431718456d5e270ae3ced07c17f6'
  is: 0
  says: the signer has sent no transaction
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
- who: r-0x067d5144, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer is checked with ECDSA recovery; the owner can replace
    it before its account takes real code.; the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payERC20 requires ECDSA recovery (PaymentRouter.sol:89,121-123) to equal signer; changeSigner is onlyOwner (109-112); signer has empty code, nonce 0; no 1271 path."
  claims: "57146c4bec302b2b2138d263b1b811c58d539b468150eacd0b7abf6d539f94cc"
related: []
---

## What happens

PaymentRouter checks that a payment signature recovers, with ECDSA, to the stored signer. The signer account holds no code and has sent no transaction; the owner can replace it with changeSigner.

## Evidence

- [payERC20](https://etherscan.io/address/0x067d51447dded949ee4e8f0e4cd7a21835d6603b#code) requires the recovered address to equal the stored signer.

## Reviewer notes

### Mechanism

cmp shows the recovered address compared with the stored signer; rec shows the recovery; setter shows changeSigner guarded by onlyOwner; owner reads the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: signer reads a nonzero address (signer); scode and snonce read its code and nonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
