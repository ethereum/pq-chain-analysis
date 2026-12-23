---
id: artieseason02-43a407e9-rotate-signer-before-migrating
format: 2
title: Mint signer key must be rotated before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the stored signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43a407e9b89afaa28f4c0681468ed2c40206aec8'
  name: ArtieSeason02
  code: verified
  code_url: https://etherscan.io/address/0x43a407e9b89afaa28f4c0681468ed2c40206aec8#code
  copies: 1
  admin: '0xe2a7f3adb39c5b11acb35c02a80ea977d67e1ebc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x43a407e9b89afaa28f4c0681468ed2c40206aec8'
  file: contracts/ArtieSeason02.sol
  line: 42
  has: contract ArtieSeason02 is Ownable {
  says: the contract declaration
  for:
  - name
- id: mint
  source: '0x43a407e9b89afaa28f4c0681468ed2c40206aec8'
  file: contracts/ArtieSeason02.sol
  line: 119
  has: _verify(hashRequest(nonce, msg.sender, numberOfTokens, transactionNumber).toEthSignedMessageHash(), signature,
    signingAddress)
  says: mint checks the signature against signingAddress
  for:
  - evidence-1
  - what
- id: recover
  source: '0x43a407e9b89afaa28f4c0681468ed2c40206aec8'
  file: contracts/ArtieSeason02.sol
  lines:
  - 114
  - 116
  has: return hash.recover(signature) == validator;
  says: _verify compares the ECDSA recovery result with the signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x43a407e9b89afaa28f4c0681468ed2c40206aec8'
  file: contracts/ArtieSeason02.sol
  line: 170
  has: function setSignerAddress(address signer) external onlyOwner {
  says: the signer setter is owner-guarded
  for:
  - justification
  - what
- id: sale-guard
  source: '0x43a407e9b89afaa28f4c0681468ed2c40206aec8'
  file: contracts/ArtieSeason02.sol
  lines:
  - 95
  - 98
  has: require(saleStarted, "SALE_NOT_STARTED");
  says: the sale modifier requires the flag
  for:
  - notes
- id: signer
  call: '0x43a407e9b89afaa28f4c0681468ed2c40206aec8'
  fn: signingAddress()(address)
  is: '0x881c8db7044dfe4b3caf278d36b1a1919c1994e0'
  says: the stored signing address
  for:
  - what
- id: signer-code
  code: '0x881c8db7044dfe4b3caf278d36b1a1919c1994e0'
  is: empty
  says: the signing address holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0x881c8db7044dfe4b3caf278d36b1a1919c1994e0'
  is: 0
  says: the signing address has sent no transaction
  for:
  - what
- id: sale
  call: '0x43a407e9b89afaa28f4c0681468ed2c40206aec8'
  fn: saleStarted()(bool)
  is: false
  says: the sale flag reads false
  for:
  - what
- id: owner
  call: '0x43a407e9b89afaa28f4c0681468ed2c40206aec8'
  fn: owner()(address)
  is: '0xe2a7f3adb39c5b11acb35c02a80ea977d67e1ebc'
  says: the owner
  for:
  - what
- id: owner-eoa
  code: '0xe2a7f3adb39c5b11acb35c02a80ea977d67e1ebc'
  is: empty
  says: the owner holds no code
  for:
  - justification
  - what
- id: setter-body
  source: '0x43a407e9b89afaa28f4c0681468ed2c40206aec8'
  file: contracts/ArtieSeason02.sol
  lines:
  - 170
  - 172
  has: signingAddress = signer;
  says: setSignerAddress, guarded by onlyOwner, assigns the stored signing address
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
- who: r-0x43a407e9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Breaks only if the signer moves its account to real code; the owner can
    replace the stored signer first.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: mint (ArtieSeason02.sol:119) and _verify (114-116) compare ECDSA recovery with signingAddress; setSignerAddress is onlyOwner (170-172); signer has no code and nonce 0; saleStarted reads false."
  claims: "6831647a303902edb09835f12a9d40f2380f25bdc6b6dd82b862209019631842"
related: []
---

## What happens

Minting takes a signature that is recovered with ECDSA and compared with the stored signing address. That address reads as an account with no code that has sent no transaction; the sale flag reads false. A signer that moves to real code stops matching; the owner's setSignerAddress replaces it.

## Evidence

- [mint](https://etherscan.io/address/0x43a407e9b89afaa28f4c0681468ed2c40206aec8#code) verifies the signature against signingAddress with ECDSA recovery.

## Reviewer notes

### Mechanism

Checks mint, recover and setter show the signed path and the owner-guarded setter; sale and sale-guard show the sale flag read and the modifier that requires it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: recover is the whole signature comparison and compares the ECDSA result only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
