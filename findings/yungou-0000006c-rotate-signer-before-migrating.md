---
id: yungou-0000006c-rotate-signer-before-migrating
format: 2
title: Order approval key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures from the stored key stop counting if its account takes real code; the owner can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000006c517ed32ff128b33f137bb4ac31b0c6dd'
  name: YunGou
  code: verified
  code_url: https://etherscan.io/address/0x00000e14b01bffc5e55e11ff92b6d6b1156c5796#code
  proxy_of: '0x00000e14b01bffc5e55e11ff92b6d6b1156c5796'
  copies: 2
  family: e1ad0132c6575ee1ecb52f7bfb3ac5c3
  upgradeable: 'yes'
  admin: '0xc07d62085ea1a66de2377e12a49e2410203d0a46'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored key with setSystemVerifier before moving that key's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x00000e14b01bffc5e55e11ff92b6d6b1156c5796'
  file: contracts/YunGouExchange_2_0/YunGou.sol
  line: 6
  has: contract YunGou is Consideration {
  says: the contract is named YunGou
  for:
  - name
- id: ecdsa
  source: '0x00000e14b01bffc5e55e11ff92b6d6b1156c5796'
  file: contracts/YunGouExchange_2_0/lib/Validator.sol
  lines:
  - 182
  - 184
  has: address signer = ECDSAUpgradeable.recover(hash, systemSignature);
  says: the system signature is recovered with ECDSA and compared with the stored key
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x00000e14b01bffc5e55e11ff92b6d6b1156c5796'
  file: contracts/YunGouExchange_2_0/YunGou.sol
  line: 27
  has: function setSystemVerifier(address _systemVerifier) external onlyOwner {
  says: the owner can replace the stored key
  for:
  - action
  - evidence-2
  - justification
- id: guard
  source: '0x00000e14b01bffc5e55e11ff92b6d6b1156c5796'
  file: contracts/YunGouExchange_2_0/YunGou.sol
  line: 56
  has: whenNotPaused
  says: the order function runs only while not paused
  for:
  - what
- id: paused
  call: '0x0000006c517ed32ff128b33f137bb4ac31b0c6dd'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: owner
  call: '0x0000006c517ed32ff128b33f137bb4ac31b0c6dd'
  fn: owner()(address)
  is: '0xc675897bb91797eaea7584f025a5533dbb13a000'
  says: the owner address
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xc675897bb91797eaea7584f025a5533dbb13a000'
  is: empty
  says: the owner's account holds no code
  for:
  - action
  - justification
- id: verifier
  call: '0x0000006c517ed32ff128b33f137bb4ac31b0c6dd'
  fn: getSystemVerifier()(address)
  from: '0xc675897bb91797eaea7584f025a5533dbb13a000'
  is: '0x0dd31386ebaf3d17fe65b73d683753b83d305bbb'
  says: the stored key
  for:
  - what
- id: vcode
  code: '0x0dd31386ebaf3d17fe65b73d683753b83d305bbb'
  is: empty
  says: the stored key's account holds no code
  for:
  - what
- id: vnonce
  nonce: '0x0dd31386ebaf3d17fe65b73d683753b83d305bbb'
  is: 0
  says: the stored key's account has sent no transaction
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
- who: r-0x0000006c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential); refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Validator.sol:182-184 recovers the system signature and compares it to systemVerifier; setSystemVerifier is onlyOwner (YunGou.sol:27); paused() false and whenNotPaused read, key has no code or nonce."
  claims: "bdb659c8209fea6c60ac2ea0607a37a47073a9492f6da9621ab8f8d0f2d225f7"
related: []
---

## What happens

Each order needs a signature that recovers to the stored system verifier key. The key's account holds no code and has sent nothing. A key whose account takes real code stops counting. The path is open: the contract is not paused.

## Evidence

- [Validator.sol](https://etherscan.io/address/0x00000e14b01bffc5e55e11ff92b6d6b1156c5796#code) recovers the signature and compares it with the stored key.
- [The setter](https://etherscan.io/address/0x00000e14b01bffc5e55e11ff92b6d6b1156c5796#code) lets the owner replace that key.

## Reviewer notes

### Mechanism

ecdsa shows the system signature recovered and compared with the stored key; setter shows the owner-only replacement; owner and ownercode show the owner and that its account holds no code; verifier, vcode and vnonce show the stored key and its account state; paused and guard show the path is open.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ecdsa shows a direct recovery and comparison at those lines, with no other branch in them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
