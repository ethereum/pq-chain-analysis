---
id: contract-47bcd03a-rotate-signer-before-migrating
format: 2
title: Fluffy signature checker's operator must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the operator's account takes real code; the owner can replace the operator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47bcd03a0b66a9d01f4c4db709b8debb462900e6'
  code: bytecode
  code_url: https://etherscan.io/address/0x47bcd03a0b66a9d01f4c4db709b8debb462900e6#code
  proxy_of: '0x1fb0c4deac032df07021ddcdc0f09740ce53047d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1bf444f9260739ce2de30cd94a4a46ce8b1bef83'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the operator with setoperators before the operator's account moves to real code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0x1fb0c4deac032df07021ddcdc0f09740ce53047d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x1fb0c4deac032df07021ddcdc0f09740ce53047d'
  has: 816001600160a01b0316816001600160a01b031614610c9057
  says: the recovered address is compared with the stored operator at the same index
  for:
  - evidence-1
  - justification
  - what
- id: len
  bytecode: '0x1fb0c4deac032df07021ddcdc0f09740ce53047d'
  has: 466c756666794f6666636861696e3a20494e56414c4944205349474e41545552
  says: the code carries the FluffyOffchain invalid-signatures revert
  for:
  - evidence-1
  - what
- id: token-name
  call: '0xc2a2e9b87b37938d934fd51cfec0c5fd5cb14c31'
  fn: name()(string)
  args: []
  is: FLUFFY TOKEN
  says: the token this checker consults is named FLUFFY TOKEN
  for:
  - what
- id: only-fluffy
  call: '0x47bcd03a0b66a9d01f4c4db709b8debb462900e6'
  data: '0x69a5278600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041b552b5ed3495fea1bc0613f107664cde81f4d17f51b8b9afc6bbbad3fb46ef776b650ee4b7fd7a60dd2c2816ddb83b11afbc1cae9e791506e2686de864ad27bb1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000021234000000000000000000000000000000000000000000000000000000000000'
  from: '0x0dba393497f75cc8bfecbfc1df539c5811bc1d7e'
  reverts_with: 'FluffyRewards: ONLY FLUFFY CONTRACT'
  says: only a contract the token lists may call the signature check
  for:
  - what
- id: sig-bad
  call: '0x47bcd03a0b66a9d01f4c4db709b8debb462900e6'
  data: '0x69a5278600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041b552b5ed3495fea1bc0613f107664cde81f4d17f51b8b9afc6bbbad3fb46ef776b650ee4b7fd7a60dd2c2816ddb83b11afbc1cae9e791506e2686de864ad27bb1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000021234000000000000000000000000000000000000000000000000000000000000'
  from: '0x9e611aba892e76ce0daf52f807dce0e34d77f160'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a signature by a key other than the stored operator is refused
  for:
  - evidence-1
  - what
- id: sig-ok
  call: '0x47bcd03a0b66a9d01f4c4db709b8debb462900e6'
  data: '0x69a5278600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041b552b5ed3495fea1bc0613f107664cde81f4d17f51b8b9afc6bbbad3fb46ef776b650ee4b7fd7a60dd2c2816ddb83b11afbc1cae9e791506e2686de864ad27bb1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000021234000000000000000000000000000000000000000000000000000000000000'
  from: '0x9e611aba892e76ce0daf52f807dce0e34d77f160'
  override:
    '0x47bcd03a0b66a9d01f4c4db709b8debb462900e6':
      stateDiff:
        '0x42d72674974f694b5f5159593243114d38a5c39c89d6b62fee061ff523240ee1': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'with the stored operator replaced by a test key, that key''s signature is accepted: the check compares
    with the stored operator'
  for:
  - evidence-1
  - what
- id: op0
  call: '0x47bcd03a0b66a9d01f4c4db709b8debb462900e6'
  fn: operators(uint256)(address)
  args:
  - 0
  is: '0x0dba393497f75cc8bfecbfc1df539c5811bc1d7e'
  says: the first stored operator
  for:
  - evidence-2
  - what
- id: op1
  call: '0x47bcd03a0b66a9d01f4c4db709b8debb462900e6'
  fn: operators(uint256)(address)
  args:
  - 1
  reverts: true
  says: there is no second operator
  for:
  - evidence-2
  - what
- id: op-code
  code: '0x0dba393497f75cc8bfecbfc1df539c5811bc1d7e'
  is: empty
  says: the operator's account has no code at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x47bcd03a0b66a9d01f4c4db709b8debb462900e6'
  fn: owner()(address)
  args: []
  is: '0x1bf444f9260739ce2de30cd94a4a46ce8b1bef83'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0x1bf444f9260739ce2de30cd94a4a46ce8b1bef83'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x1bf444f9260739ce2de30cd94a4a46ce8b1bef83'
  min: 173
  says: the owner has sent transactions
  for:
  - action
  - justification
- id: set-owner
  call: '0x47bcd03a0b66a9d01f4c4db709b8debb462900e6'
  data: '0xf8e0788300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x1bf444f9260739ce2de30cd94a4a46ce8b1bef83'
  is: 0x
  says: the owner can call setoperators to replace the operator list
  for:
  - action
  - evidence-2
  - justification
- id: set-other
  call: '0x47bcd03a0b66a9d01f4c4db709b8debb462900e6'
  data: '0xf8e0788300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x0dba393497f75cc8bfecbfc1df539c5811bc1d7e'
  reverts_with: 'Ownable: caller is not the owner'
  says: setoperators is owner-only
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-47bcd03a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if the operator moves its account to code, and the owner can
    replace it with setoperators; stays a candidate on unverified code; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover compared with operators[i]; op0/op1/op-code show one codeless operator; set-owner/set-other show the owner alone can replace it with setoperators"
  claims: "5d5b9fe470bd26b19b1fde0e98ca9847d79c89fda56646747a868a8759c0d076"
related: []
---

## What happens

This contract checks signatures for contracts the FLUFFY TOKEN lists: a call passes only if each stored operator signs, matched by ECDSA recovery. One operator is stored. If its account moves to real code, its signatures stop matching; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x1fb0c4deac032df07021ddcdc0f09740ce53047d#code) recovers each signature with ecrecover and requires it to equal the operator stored at the same position.
- [The proxy](https://etherscan.io/address/0x47bcd03a0b66a9d01f4c4db709b8debb462900e6) stores one operator, an account with no code; its owner can replace it with setoperators.

## Reviewer notes

### Mechanism

Read from the implementation's disassembly (unverified). processGlobalSignatures(bytes[],bytes) (view) and processUserSignatures(address,bytes[],bytes) first require isFluffyContract(msg.sender) on the token at slot 0xc9 (revert 'FluffyRewards: ONLY FLUFFY CONTRACT'). They hash the data (the user variant adds the caller and the user's nonce) with the Ethereum signed-message prefix, then the internal check at 0x0b43 requires a non-empty signature list whose length equals the operators array (slot 0xca, at 0x0ba5) and, for each index, compares the ecrecover result (precompile 1, all gas forwarded, at 0x0e90) with operators[i] (0x0c6b); any mismatch returns false. processUserSignatures reverts on false ('FluffyOffchain: INVALID SIGNATURES') and then increments nonces[user]. setoperators(address[]) replaces the whole array and is owner-only (slot 0x97). A simulated call from a listed contract with the stored operator replaced by a test key returns true for that key's signature, and false at the real state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: the implementation has four static calls (two isFluffyContract, proxiableUUID in the upgrade path, ecrecover) and no other external call.
- Ruled out: a fixed gas amount: the ecrecover call forwards GAS (bytes 0x0e90 to 0x0ea6), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an unused implementation: the address is the initialized proxy, with an owner and one operator set at the block.

### Questions

- Which contracts the token lists through setFluffyContract, and whether any of them calls this checker: the list lives only in the token's logs, and the token's rewardsPool (an account with no code) is listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
