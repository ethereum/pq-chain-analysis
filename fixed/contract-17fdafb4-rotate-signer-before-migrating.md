---
id: contract-17fdafb4-rotate-signer-before-migrating
format: 2
title: Signed requests stop if the stored signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17fdafb44736e7a88348fc560d8b738da73d8f68'
  code: decompiled
  code_url: code/0x6d1916d96905e9c3fd21b17ac184d4a099750c733bb88fa4cec3a71413d091d4.sol
  copies: 1
  admin: '0x5b8c76e2a97746f375f629bdbf54b0e4ff19b803'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6106
impact: liveness
action: Set a new signer with the owner's signer setter before the current signer's account takes real code.
evidence_level: executed
checks:
- id: cmp
  bytecode: '0x17fdafb44736e7a88348fc560d8b738da73d8f68'
  has: 6001549091506001600160a01b0380831691161461082e57
  says: the recovered address is compared with storage slot 1 and the call continues only if they are equal
  for:
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0x17fdafb44736e7a88348fc560d8b738da73d8f68'
  has: 5369676e617475726520646f6573206e6f74206d617463682072657175657374
  says: the mismatch branch reverts with "Signature does not match request"
  for:
  - evidence-1
  - what
- id: ecgas
  bytecode: '0x17fdafb44736e7a88348fc560d8b738da73d8f68'
  has: 019060a0016020604051602081039080840390855afa15801561194257
  says: the call to the ecrecover precompile forwards all remaining gas
  for:
  - notes
- id: slot1
  storage: '0x17fdafb44736e7a88348fc560d8b738da73d8f68'
  slot: '0x1'
  is: '0x000000000000000000000000b052295d73b80f040b84af66763ba31868714400'
  says: the stored signer is 0xb052…4400
  for:
  - evidence-1
  - what
- id: signer
  code: '0xb052295d73b80f040b84af66763ba31868714400'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: setter
  bytecode: '0x17fdafb44736e7a88348fc560d8b738da73d8f68'
  has: 6104726112d1565b600180546001600160a01b031916
  says: the setter runs the owner check and then overwrites the signer in slot 1
  for:
  - action
  - evidence-3
  - justification
  - what
- id: selset
  bytecode: '0x17fdafb44736e7a88348fc560d8b738da73d8f68'
  has: 6361bb41a7
  says: the dispatcher routes selector 0x61bb41a7 to the signer setter
  for:
  - action
  - evidence-3
- id: ownercheck
  bytecode: '0x17fdafb44736e7a88348fc560d8b738da73d8f68'
  has: 5f546001600160a01b031633146104d7
  says: the owner check compares slot 0 with the caller
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x17fdafb44736e7a88348fc560d8b738da73d8f68'
  fn: owner()(address)
  is: '0x5b8c76e2a97746f375f629bdbf54b0e4ff19b803'
  says: the owner is 0x5b8c…b803
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safe
  call: '0x5b8c76e2a97746f375f629bdbf54b0e4ff19b803'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - evidence-3
  - what
- id: rtoday
  replay: '0x397bfbfeded36d62bd5a40432b4ef930b1c54b7e75862e52033e776bffb5d4e2'
  run: eip8151
  ok: true
  says: the request, sent straight to this contract, succeeds under EIP-8151 with nobody migrating
  for:
  - evidence-2
- id: rcode
  replay: '0x397bfbfeded36d62bd5a40432b4ef930b1c54b7e75862e52033e776bffb5d4e2'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer the request reverts
  for:
  - evidence-2
  - what
- id: rdeleg
  replay: '0x397bfbfeded36d62bd5a40432b4ef930b1c54b7e75862e52033e776bffb5d4e2'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer the request succeeds
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x17fdafb44736e7a88348fc560d8b738da73d8f68'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-17fdafb4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x17fdafb4 is an unverified contract (6,106 transactions in 90 days) whose signed requests (selector
    0xbd384806) run only when the ECDSA signature recovers the one signer stored in slot 1, a key with no code at
    the block, with no ERC-1271 path; the replays show a request fails with real code at the signer and works with
    an EIP-7702 delegation. Its owner, a 1-of-3 Safe, replaces the signer through an owner-only setter (selector
    0x61bb41a7). PQ-17, INFORMATIONAL (re-rated from LOW), judged from bytecode and replays. Refuter agrees; no
    corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: cmp+slot1 settle the signer comparison, rcode/rdeleg replays settle revert-with-code vs delegation, setter/owner/safe settle the rotation path; no other finding filed"
  claims: "d4df70e8715dfd5363469a92d872089ec9ffa52234de952b6ba4ef0f35a3204f"
related: []
---

## What happens

This contract runs a signed request only when the ECDSA signature recovers the one signer address kept in its storage. If that signer's account takes real code, every request reverts; an EIP-7702 delegation keeps working. Its owner, a Safe, can set a new signer.

## Evidence

- The [contract code](https://etherscan.io/address/0x17fdafb44736e7a88348fc560d8b738da73d8f68#code) compares the recovered address with the stored signer and reverts with "Signature does not match request".
- A [real request](https://etherscan.io/tx/0x397bfbfeded36d62bd5a40432b4ef930b1c54b7e75862e52033e776bffb5d4e2) reverts when replayed with real code at the signer, and succeeds with an EIP-7702 delegation.
- The [owner](https://etherscan.io/address/0x5b8c76e2a97746f375f629bdbf54b0e4ff19b803), a Safe, can replace the signer through an owner-only setter.

## Reviewer notes

### Mechanism

Unverified code. Selector 0xbd384806 (signed request, also gated on tx.origin being an approved operator and on an expiry) builds a digest and recovers it with an ECDSA library that forwards all gas to the precompile (0x1923-0x1933). At 0x7cf it loads slot 1 and compares it with the recovered address; on a mismatch it reverts with "Signature does not match request". Selector 0x61bb41a7 runs the owner check at 0x12d1 (slot 0 equals the caller) and then writes a new address into slot 1 (0x46a-0x490). Getter 0x61acbdcb returns slot 1. Slot 0, the owner, is a Safe 1.4.1 with threshold 1 of 3.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e does not appear in the code, and the only check of the recovered address is the equality with slot 1.
- Ruled out: a fixed gas amount: the recovery call passes GAS (all remaining gas); the replay under EIP-8151 alone succeeds.
- Ruled out: an unset or already-migrated key: slot 1 holds 0xb052295d73b80f040b84af66763ba31868714400, which has no code at the block and is the address recovered in the study's window.
- Ruled out: a stuck owner: owner() is a live Safe 1.4.1 (threshold 1); nothing shows it cannot act.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
