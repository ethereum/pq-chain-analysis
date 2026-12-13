---
id: pong-379a77d9-signed-shortcut-lost
format: 2
title: Pong holders must stop signing transfers before their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed transfer works only while the holder's account has no real code; transfer keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x379a77d900f600cfb477e2aca3848be98d3b1397'
  name: Pong
  code: verified
  code_url: https://etherscan.io/address/0x379a77d900f600cfb477e2aca3848be98d3b1397#code
  copies: 1
  upgradeable: 'no'
  admin: '0x22896ff10be80e4384d1e49efbf0d224cf60063b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Send transfers with transfer, not signed authorizations, before moving an account to real code.
evidence_level: source
checks:
- id: name
  call: '0x379a77d900f600cfb477e2aca3848be98d3b1397'
  fn: name()(string)
  is: Pong
  says: the contract's name is Pong
  for:
  - what
- id: supply
  call: '0x379a77d900f600cfb477e2aca3848be98d3b1397'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply
  for:
  - notes
- id: signed
  source: '0x379a77d900f600cfb477e2aca3848be98d3b1397'
  file: PONG.sol
  lines:
  - 185
  - 202
  has: _requireValidSignature(from, structHash, v, r, s);
  says: the signed transfer calls the signature check
  for:
  - what
- id: recover
  source: '0x379a77d900f600cfb477e2aca3848be98d3b1397'
  file: PONG.sol
  lines:
  - 273
  - 274
  has: address signer = ECDSA.recover(digest, v, r, s); if (signer != expectedSigner)
  says: the signer is recovered with ECDSA and compared with the holder; no other branch
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x379a77d900f600cfb477e2aca3848be98d3b1397'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 0
  - 4000000000
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 28
  - '0x38294956f061b47c4a6964f66d22513e670c93148e6b77422d03309af1238bfe'
  - '0x0307a95fda889a3e62f4e0698c581c1b32b23cc20845b0ca931a1bba3ffa9f82'
  override:
    '0x379a77d900f600cfb477e2aca3848be98d3b1397':
      stateDiff:
        '0x4f3023ab66ce27b62950d9c11c45cdaffd2f3d837fccc21313b89f9d93d20dd1': '0x0000000000000000000000000000000000000000000000000000000000000005'
  is: true
  says: a valid signature by a throwaway key with a small balance executes
  for:
  - justification
  - what
- id: direct
  call: '0x379a77d900f600cfb477e2aca3848be98d3b1397'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  override:
    '0x379a77d900f600cfb477e2aca3848be98d3b1397':
      stateDiff:
        '0x4f3023ab66ce27b62950d9c11c45cdaffd2f3d837fccc21313b89f9d93d20dd1': '0x0000000000000000000000000000000000000000000000000000000000000005'
  is: true
  says: the holder's direct transfer executes
  for:
  - action
  - justification
  - what
- id: nocode
  call: '0x379a77d900f600cfb477e2aca3848be98d3b1397'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 0
  - 4000000000
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 28
  - '0x38294956f061b47c4a6964f66d22513e670c93148e6b77422d03309af1238bfe'
  - '0x0307a95fda889a3e62f4e0698c581c1b32b23cc20845b0ca931a1bba3ffa9f82'
  reverts_with: '0x7ba5ffb50000000000000000000000007b02e002cf03ca8a47d383a7d1c84b93f5abfcfa00000000000000000000000000000000000000000000000000000000000000a1'
  says: the signed call for another holder reverts
  for:
  - what
- id: stub
  call: '0x379a77d900f600cfb477e2aca3848be98d3b1397'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 0
  - 4000000000
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 28
  - '0x38294956f061b47c4a6964f66d22513e670c93148e6b77422d03309af1238bfe'
  - '0x0307a95fda889a3e62f4e0698c581c1b32b23cc20845b0ca931a1bba3ffa9f82'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x7ba5ffb50000000000000000000000007b02e002cf03ca8a47d383a7d1c84b93f5abfcfa00000000000000000000000000000000000000000000000000000000000000a1'
  says: the same call reverts with the same data when the holder has code answering the ERC-1271 magic value
  for:
  - action
  - what
- id: stubmagic
  call: '0x00000000000000000000000000000000000000a1'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 1626ba7e00000000000000000000000000000000000000000000000000000000
  says: the stub answers the ERC-1271 magic value
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x379a77d9, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Pong checks signed transfers, receives and cancels with ECDSA recovery alone
    while transfer keeps working; live (supply nonzero, a valid throwaway-key signature executes); refuter agreed,
    no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferWithAuthorization (PONG.sol:185-202) ends in _requireValidSignature, which only ECDSA-recovers and compares (273-274); the stub-vs-no-code revert data match and transfer still works."
  claims: "1e226aaeadf2175aa57961d650523083119c80679ad5ca66db6e0c92282de980"
related: []
---

## What happens

Pong lets a holder move tokens by a signed authorization, which the contract checks with ECDSA recovery alone. It never asks a signer that has code; a stub answering the ERC-1271 magic value is refused. A holder whose account takes real code loses the signed path; transfer still works.

## Evidence

- [The signature check](https://etherscan.io/address/0x379a77d900f600cfb477e2aca3848be98d3b1397#code) recovers the signer with ECDSA and compares it with the holder.

## Reviewer notes

### Mechanism

signed (lines 185-202) checks the time window, marks the nonce, then calls the signature check; recover (lines 273-274) recovers with ECDSA and compares. valid: a valid signature from a throwaway key with a funded balance succeeds. nocode and stub: the same refused call gives identical revert data with and without ERC-1271-answering code at the holder (stubmagic shows the stub answers). direct: transfer works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A second path for signers with code: stub and nocode show the same refusal with or without ERC-1271-answering code at the holder.
- Ruled out: A closed path: name and supply show the token exists with a supply; valid shows the signed call executes for a valid signature, and nocode shows it refuses another holder's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
