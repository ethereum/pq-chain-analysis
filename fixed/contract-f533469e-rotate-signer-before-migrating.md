---
id: contract-f533469e-rotate-signer-before-migrating
format: 2
title: Attester keys must be rotated before an attester's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until an attester moves to real code; the attester manager can then swap that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf533469e24bb0cf75301c1c315d71c63122eca70'
  code: bytecode
  code_url: https://etherscan.io/address/0xf533469e24bb0cf75301c1c315d71c63122eca70#code
  proxy_of: '0xe8fbfa24bb89a04d1c566f78c398c5ef18d26f18'
  copies: 1
  upgradeable: 'yes'
  admin: '0x04d237a38503df2b98304050b234a0b6e9dbbe7d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Swap an attester's key with enableAttester and disableAttester before that attester's account moves to real
  code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xe8fbfa24bb89a04d1c566f78c398c5ef18d26f18'
  has: 45434453413a20696e76616c6964207369676e6174757265202773272076616c7565
  says: the implementation carries OpenZeppelin ECDSA's s-value check, used before each recovery
  for:
  - evidence-1
  - what
- id: recover-call
  bytecode: '0xe8fbfa24bb89a04d1c566f78c398c5ef18d26f18'
  has: 6020604051602081039080840390855afa158015
  says: the recovery's STATICCALL forwards all remaining gas, not a fixed amount
  for:
  - evidence-1
  - what
- id: not-attester
  bytecode: '0xe8fbfa24bb89a04d1c566f78c398c5ef18d26f18'
  has: 496e76616c6964207369676e61747572653a206e6f74206174746573746572
  says: 'a recovered address that is not an enabled attester is rejected with ''Invalid signature: not attester'''
  for:
  - evidence-1
  - justification
  - what
- id: att-length
  bytecode: '0xe8fbfa24bb89a04d1c566f78c398c5ef18d26f18'
  has: 496e76616c6964206174746573746174696f6e206c656e677468
  says: the attestation length is checked against the signature threshold
  for:
  - what
- id: no1271
  selector: '0xe8fbfa24bb89a04d1c566f78c398c5ef18d26f18'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer with code through ERC-1271
  for:
  - evidence-1
  - what
- id: count
  call: '0xf533469e24bb0cf75301c1c315d71c63122eca70'
  fn: getNumEnabledAttesters()(uint256)
  is: 3
  says: three attesters are enabled at the block
  for:
  - what
- id: threshold
  call: '0xf533469e24bb0cf75301c1c315d71c63122eca70'
  fn: signatureThreshold()(uint256)
  is: 2
  says: two attester signatures are required
  for:
  - what
- id: att0
  call: '0xf533469e24bb0cf75301c1c315d71c63122eca70'
  fn: getEnabledAttester(uint256)(address)
  args:
  - 0
  is: '0xae417eddbc78534950bce02256b3a2146413b26c'
  says: attester 0
  for:
  - what
- id: att1
  call: '0xf533469e24bb0cf75301c1c315d71c63122eca70'
  fn: getEnabledAttester(uint256)(address)
  args:
  - 1
  is: '0x3c4248a9b8ea602ff74a613e860e6bb66a05301e'
  says: attester 1
  for:
  - what
- id: att2
  call: '0xf533469e24bb0cf75301c1c315d71c63122eca70'
  fn: getEnabledAttester(uint256)(address)
  args:
  - 2
  is: '0x6246ceddd5f65ab4bf2b614ef723f4b7935b9cab'
  says: attester 2
  for:
  - what
- id: att0-code
  code: '0xae417eddbc78534950bce02256b3a2146413b26c'
  is: empty
  says: attester 0 has no code
  for:
  - what
- id: att1-code
  code: '0x3c4248a9b8ea602ff74a613e860e6bb66a05301e'
  is: empty
  says: attester 1 has no code
  for:
  - what
- id: att2-code
  code: '0x6246ceddd5f65ab4bf2b614ef723f4b7935b9cab'
  is: empty
  says: attester 2 has no code
  for:
  - what
- id: enable
  selector: '0xe8fbfa24bb89a04d1c566f78c398c5ef18d26f18'
  fn: enableAttester(address)
  says: the implementation has enableAttester
  for:
  - action
  - evidence-2
  - justification
- id: disable
  selector: '0xe8fbfa24bb89a04d1c566f78c398c5ef18d26f18'
  fn: disableAttester(address)
  says: the implementation has disableAttester
  for:
  - action
  - evidence-2
  - justification
- id: manager-guard
  bytecode: '0xe8fbfa24bb89a04d1c566f78c398c5ef18d26f18'
  has: 43616c6c6572206e6f74206174746573746572206d616e61676572
  says: the attester functions revert with 'Caller not attester manager' for any other caller
  for:
  - action
  - evidence-2
- id: manager
  call: '0xf533469e24bb0cf75301c1c315d71c63122eca70'
  fn: attesterManager()(address)
  is: '0xae417eddbc78534950bce02256b3a2146413b26c'
  says: the attester manager at the block
  for:
  - action
  - evidence-2
  - justification
- id: manager-code
  code: '0xae417eddbc78534950bce02256b3a2146413b26c'
  is: empty
  says: the attester manager is an account without code
  for:
  - evidence-2
  - justification
- id: manager-live
  nonce: '0xae417eddbc78534950bce02256b3a2146413b26c'
  min: 31
  says: the attester manager has sent transactions, so it is live
  for:
  - notes
- id: paused
  call: '0xf533469e24bb0cf75301c1c315d71c63122eca70'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: minter
  call: '0xf533469e24bb0cf75301c1c315d71c63122eca70'
  fn: isMinter(address)(bool)
  args:
  - '0x1920b5e092506bbeb0462fc57396b51a6a3028f0'
  is: true
  says: a registered minter calls the receive functions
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
- who: r-f533469e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (bytecode only): attestation proxy accepts 2 of 3 attester ECDSA signatures;
    the live attester manager can swap attesters. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signer check, the fix path, the dormancy stated and the rating rest on passing checks of the code and the node at the block."
  claims: "7ee48f61fb9ecaa53c1766b5f67c5372d3c1ba656a563f35bda3632200f22323"
related: []
---

## What happens

This contract accepts an incoming message when 2 of its 3 enabled attesters sign it with ECDSA; all three are plain keys today. An attester whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation code](https://etherscan.io/address/0xe8fbfa24bb89a04d1c566f78c398c5ef18d26f18#code) recovers each signature with ECDSA, rejects any that is not an attester's, and has no ERC-1271 call.
- The [attester manager](https://etherscan.io/address/0xae417eddbc78534950bce02256b3a2146413b26c), a plain key, can enable and disable attesters.

## Reviewer notes

### Mechanism

The proxy runs implementation 0xe8fbfa24 through its ZeppelinOS slot. Four receive functions (selectors 0x1deb89b3, 0x9dc8275a, 0x50d698db, 0x0005a357, read from decompiled bytecode) stop when paused (paused() is false at the block), require the caller to be a registered minter or burner, require the attestation to be 65 bytes times signatureThreshold, then recover each 65-byte signature with ECDSA (OpenZeppelin's s-value check, then a STATICCALL that forwards all remaining gas) and require the recovered address to be an enabled attester ('Invalid signature: not attester'). At the block three attesters are enabled, all accounts without code, and the threshold is 2. enableAttester, disableAttester and setSignatureThreshold are guarded by 'Caller not attester manager'; the manager is 0xae417edd, an account without code that has sent 31 transactions and is also attester 0. disableAttester requires more enabled attesters than the threshold, so the manager enables the new key first. A registered minter and burner is 0x1920b5e0, a proxy whose owner() is this proxy's owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery STATICCALL takes its gas from the GAS opcode (bytecode 6020604051602081039080840390855afa158015), so the higher price breaks nothing by itself.
- Ruled out: an ERC-1271 path for attesters with code: selector 0x1626ba7e is absent from the implementation.
- Ruled out: an unused address: the proxy is initialized, has three enabled attesters, a threshold of 2 and a registered minter and burner, and is not paused.
- Ruled out: a closed path: paused() is false and the attester manager is a live account (31 transactions).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
