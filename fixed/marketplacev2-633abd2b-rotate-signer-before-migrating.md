---
id: marketplacev2-633abd2b-rotate-signer-before-migrating
format: 2
title: Order signing key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Order creation checks a stored ECDSA key; the owner can replace it with setValidator.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x633abd2b22f9acc015989f7504cf86b1ffcad37d'
  name: MarketplaceV2
  code: verified
  code_url: https://etherscan.io/address/0x633abd2b22f9acc015989f7504cf86b1ffcad37d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6fe0cca7cafabaa52b49e8c9591bbd234aea4a3e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the validator with setValidator before moving the validator's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x633abd2b22f9acc015989f7504cf86b1ffcad37d'
  file: contracts/MarketplaceV2.sol
  line: 114
  has: contract MarketplaceV2 is
  says: the contract is named MarketplaceV2
  for:
  - name
- id: modifier
  source: '0x633abd2b22f9acc015989f7504cf86b1ffcad37d'
  file: contracts/MarketplaceV2.sol
  lines:
  - 145
  - 150
  has: require(_hash.recover(_signature) == validator
  says: checkSigner recovers the signature with ECDSA and requires it to equal validator
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x633abd2b22f9acc015989f7504cf86b1ffcad37d'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  lines:
  - 26
  - 46
  has: function recover(bytes32 hash, bytes memory signature)
  says: the recovery function takes a 65-byte signature and returns ecrecover's result
  for:
  - evidence-1
- id: create
  source: '0x633abd2b22f9acc015989f7504cf86b1ffcad37d'
  file: contracts/MarketplaceV2.sol
  lines:
  - 218
  - 222
  has: checkSigner(_signature
  says: createOrder applies checkSigner and whenNotPaused
  for:
  - what
- id: create-int
  source: '0x633abd2b22f9acc015989f7504cf86b1ffcad37d'
  file: contracts/MarketplaceV2.sol
  lines:
  - 226
  - 242
  has: function createOrderInternal(
  says: createOrderInternal applies checkSigner
  for:
  - what
- id: setter
  source: '0x633abd2b22f9acc015989f7504cf86b1ffcad37d'
  file: contracts/MarketplaceV2.sol
  lines:
  - 197
  - 202
  has: function setValidator(address _validator) external onlyOwner
  says: setValidator replaces validator and is onlyOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-guard
  source: '0x633abd2b22f9acc015989f7504cf86b1ffcad37d'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 42
  - 45
  has: owner() == _msgSender()
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-read
  call: '0x633abd2b22f9acc015989f7504cf86b1ffcad37d'
  fn: owner()(address)
  is: '0x6fe0cca7cafabaa52b49e8c9591bbd234aea4a3e'
  says: owner() reads 0x6fe0…4a3e at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x6fe0cca7cafabaa52b49e8c9591bbd234aea4a3e'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: validator
  call: '0x633abd2b22f9acc015989f7504cf86b1ffcad37d'
  fn: validator()(address)
  is: '0x8fb13a640c957152b70d4f876867a4c89d9de460'
  says: validator() reads 0x8fb1…e460
  for:
  - what
- id: val-code
  code: '0x8fb13a640c957152b70d4f876867a4c89d9de460'
  is: empty
  says: the validator has no code at the block
  for:
  - what
- id: val-nonce
  nonce: '0x8fb13a640c957152b70d4f876867a4c89d9de460'
  is: 0
  says: the validator has sent no transaction at the block
  for:
  - what
- id: paused
  call: '0x633abd2b22f9acc015989f7504cf86b1ffcad37d'
  fn: paused()(bool)
  is: false
  says: paused() reads false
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
- who: r-0x633abd2b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Order creation checks a stored ECDSA key; the owner can replace it with
    setValidator.; the refuter was agree, with no objections.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSigner (MarketplaceV2.sol:145-150) requires recover==validator, applied by createOrder and createOrderInternal; setValidator (197-202) is onlyOwner; owner and validator have no code."
  claims: "ff51de6cd5aec963a2ca1a8795bd725f7987f824599bbed77a9658311e953e36"
related: []
---

## What happens

createOrder and createOrderInternal accept an order only if its ECDSA signature recovers to the stored validator. That validator has no code and has sent no transaction. The owner, an account without code, can replace it.

## Evidence

- [checkSigner](https://etherscan.io/address/0x633abd2b22f9acc015989f7504cf86b1ffcad37d#code) recovers the signature and compares it with the validator.
- [setValidator](https://etherscan.io/address/0x633abd2b22f9acc015989f7504cf86b1ffcad37d#code) is restricted to the owner.

## Reviewer notes

### Mechanism

modifier: checkSigner recovers the signature and requires the result to equal validator; create and create-int apply it; setter replaces validator; owner-guard restricts it; recover shows the ECDSA recovery; paused reads false, validator, val-code, val-nonce, owner-read and owner-code give the state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: recover is the whole recovery function (lines 26-46) and the modifier has no other branch (modifier).
- Ruled out: A paused order path: paused reads false; whitelist, currency and ownership guards of the order were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
