---
id: rogbotkingdom-0df7ccaf-rotate-signer-before-migrating
format: 2
title: RogbotKingdom's ticket signer must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: A stored signer on real code stops being recognised; the owner can replace the key, and minting is
  dormant now.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  name: RogbotKingdom
  code: verified
  code_url: https://etherscan.io/address/0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf7f12a276d52331f8907555ae0a80c22d539c8f0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Have the owner replace the signing key with updateSignerAddress before that key's account takes real code.
evidence_level: source
checks:
- id: name
  call: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  fn: name()(string)
  is: RogbotKingdom
  says: the contract's name() returns RogbotKingdom
  for:
  - name
- id: decl
  source: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  line: 31
  file: contracts/RogbotKingdom.sol
  has: contract RogbotKingdom is
  says: the verified source declares the contract RogbotKingdom
  for:
  - name
- id: recover
  source: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  line: 38
  file: contracts/ext/WithSignatureControl.sol
  has: return signer == hash.recover(_signature);
  says: a ticket is accepted when the address ECDSA recovers from it equals the signer passed in; there is no other
    branch for a signer with code
  for:
  - evidence-1
  - justification
  - what
- id: mintcheck
  source: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  lines:
  - 112
  - 118
  file: contracts/RogbotKingdom.sol
  has: isSignedBySigner(
  says: mint passes the stored signer address to that check
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  lines:
  - 23
  - 25
  file: contracts/ext/WithSignatureControl.sol
  has: function updateSignerAddress(address _address) external onlyOwner
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-3
  - justification
- id: bypass
  source: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  lines:
  - 18
  - 20
  file: contracts/ext/WithSignatureControl.sol
  has: function updateBypassSignatureChecking(bool _status) external onlyOwner
  says: the owner can also switch ticket checking off
  for:
  - notes
- id: salegate
  source: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  lines:
  - 86
  - 89
  file: contracts/RogbotKingdom.sol
  has: Sale not started
  says: mint refuses unless the project state is one of the three sale states
  for:
  - evidence-2
  - what
- id: setstate
  source: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  lines:
  - 23
  - 25
  file: contracts/ext/WithStateControl.sol
  has: function updateProjectState(ProjectState _newState) external onlyOwner
  says: the owner can change the project state
  for:
  - what
- id: signer
  call: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  fn: signerAddress()(address)
  is: '0xc2CCBA0B95D4dd4E7515E1522206E6A5Dff6CfeD'
  says: the stored signer is this address
  for:
  - evidence-1
  - what
- id: signercode
  code: '0xc2ccba0b95d4dd4e7515e1522206e6a5dff6cfed'
  is: empty
  says: the signer's account holds no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0xc2ccba0b95d4dd4e7515e1522206e6a5dff6cfed'
  is: 0
  says: the signer account has sent no transaction at the block
  for:
  - notes
- id: owner
  call: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  fn: owner()(address)
  is: '0xF7F12A276d52331f8907555aE0A80C22D539c8F0'
  says: the owner is this address
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0xf7f12a276d52331f8907555ae0a80c22d539c8f0'
  is: empty
  says: the owner's account holds no code
  for:
  - action
- id: ownernonce
  nonce: '0xf7f12a276d52331f8907555ae0a80c22d539c8f0'
  min: 1
  says: the owner's account has sent transactions, so it is in use
  for:
  - action
- id: state
  call: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  fn: state()(uint8)
  is: 0
  says: the project state is 0, the first of seven states, which is not a sale state
  for:
  - evidence-2
  - what
- id: word
  storage: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  slot: 13
  is: '0x000000000000000000000000c2ccba0b95d4dd4e7515e1522206e6a5dff6cfed00'
  says: the same word holds the stored signer, the ticket-check bypass flag at 0 (checking on) and the project state
    at 0
  for:
  - notes
- id: closed
  call: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  data: '0xa3cba09a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Sale not started
  says: a mint from an ordinary account is refused now with Sale not started
  for:
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  fn: totalSupply()(uint256)
  is: 5555
  says: 5555 tokens are minted
  for:
  - notes
- id: cap
  call: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  fn: stageSupplyLimit(uint8)(uint256)
  args:
  - 5
  is: 10000
  says: the public sale stage allows 10000 tokens, so room is left once the owner opens a sale
  for:
  - notes
- id: openok
  call: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  data: '0xa3cba09a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418890e5be14e4b213c6d555f0eae007ac15c7365230d7bff61c9cf9ffe5d5be7a4dfca1dcaa110244987170a0dc51da87b96e5eb6fde72e6d309fb61016295a861c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x00000000000000000000001563915e194d8cfba1943570603f7606a311550805'
  is: 0x
  says: with the state set to a sale state in a simulation and a signer whose key signed the sender and ticket,
    a mint succeeds
  for:
  - what
- id: openjunk
  call: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  data: '0xa3cba09a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x00000000000000000000001563915e194d8cfba1943570603f7606a311550805'
  reverts_with: 'ECDSA: invalid signature'
  says: in the same simulation a signature that is not that key's is refused
  for:
  - notes
- id: open1271
  call: '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44'
  data: '0xa3cba09a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000555555555555555555555555555555555555555505'
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a signer with code that answers the ERC-1271 magic value is still refused: the contract does not ask it'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0df7ccaf, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-settled under the gate''s rule on confirmed cards (#2224): the draft keeps the same text and
    checks; value.whose stays empty because no check shows whose money is at stake, so the card carries that as
    a question and is a candidate; the author''s, refuter''s and reviewer''s earlier verdicts on the claims stand
    (a new reviewer verdict is recorded for the candidate).'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint checks only ECDSA recover == signerAddress (WithSignatureControl.sol:38); state 0 is Prepare, not a sale state, so the path is dormant; owner can updateSignerAddress."
  claims: "010a8b99b0bf0e89ffbe9f1dc54c81792344198659441d1b3f10cc0b0576cbf1"
related: []
---

## What happens

RogbotKingdom's mint checks each buyer's ticket against one stored signer key, with ECDSA alone. Minting is dormant: the project state is not a sale state, so mint is refused until the owner changes it. A signer that moves to real code stops being recognised; every ticket is then refused.

## Evidence

- [isSignedBySigner](https://etherscan.io/address/0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44#code) compares the address ECDSA recovers from the ticket with the stored signer.
- [mint](https://etherscan.io/address/0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44#code) refuses with Sale not started while the project state is 0.
- [updateSignerAddress](https://etherscan.io/address/0x0df7ccaf88b983c10b9cd0d6da9f7b75eec4cb44#code) lets the owner replace the stored signer.

## Reviewer notes

### Mechanism

recover: mint hands the stored signer to a check that compares it with the ECDSA-recovered address. openok / openjunk: with a sale state and a known signer in a simulation, that key's signature passes and another is refused. open1271: a signer with code that answers the ERC-1271 magic value is refused too. setter, owner, ownercode, ownernonce: the owner is an account in use and can replace the signer. signer, signercode, signernonce: the signer is an account with no code that has sent nothing. state, salegate, closed, word: the sale is not open and ticket checking is on.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: bypass: the owner can switch ticket checking off, a second path that needs no signer.
- Ruled out: supply, cap: tokens remain mintable (5555 of 10000) once the owner opens a sale; the path is dormant, not closed (setstate).
- Ruled out: ERC-1271 path for a signer with code: none (open1271).

### Questions

- Whose money is at stake is not established: no check shows who holds the token or relies on the contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
