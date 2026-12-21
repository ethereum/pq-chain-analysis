---
id: contract-05777be2-rotate-signer-before-migrating
format: 2
title: Validator keys must be rotated before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: A validator whose account takes real code stops counting; the owner can replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05777be2d1a1135af6e6314705c238da7d07c542'
  code: bytecode
  code_url: https://etherscan.io/address/0x05777be2d1a1135af6e6314705c238da7d07c542#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Add the new key with setValidator, then remove the old one, before a validator's account takes real code.
evidence_level: bytecode
checks:
- id: ec
  bytecode: '0x05777be2d1a1135af6e6314705c238da7d07c542'
  has: 60015afa15
  says: the code calls the precompile at address 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: valchk
  bytecode: '0x05777be2d1a1135af6e6314705c238da7d07c542'
  has: 6001600160a01b03811687526020879052604087205460ff1615610dd0
  says: the recovered address is looked up in the validator mapping and refused when false
  for:
  - evidence-1
  - justification
  - what
- id: setval
  bytecode: '0x05777be2d1a1135af6e6314705c238da7d07c542'
  has: 6003546001600160a01b0391906106c7908316331461113756
  says: setValidator compares the caller with the owner stored in slot 3
  for:
  - action
  - evidence-3
  - justification
  - what
- id: quorum
  bytecode: '0x05777be2d1a1135af6e6314705c238da7d07c542'
  has: 576f756c6420627265616b2071756f72756d
  says: removing a validator below the threshold reverts with 'Would break quorum'
  for:
  - action
- id: val1
  call: '0x05777be2d1a1135af6e6314705c238da7d07c542'
  fn: isValidator(address)(bool)
  args:
  - '0x66f4384e6c3626b4bf7272dcf36cb8318b22bc05'
  is: true
  says: the first validator is listed
  for:
  - what
- id: val2
  call: '0x05777be2d1a1135af6e6314705c238da7d07c542'
  fn: isValidator(address)(bool)
  args:
  - '0x6e1e8ec9cc0af7776d85ac58e76616bc53d2b15a'
  is: true
  says: the second validator is listed
  for:
  - what
- id: count
  call: '0x05777be2d1a1135af6e6314705c238da7d07c542'
  fn: validatorCount()(uint256)
  is: '2'
  says: two validators are listed
  for:
  - what
- id: thr
  call: '0x05777be2d1a1135af6e6314705c238da7d07c542'
  fn: threshold()(uint256)
  is: '2'
  says: the threshold is 2
  for:
  - what
- id: val1code
  code: '0x66f4384e6c3626b4bf7272dcf36cb8318b22bc05'
  is: empty
  says: the first validator's account has no code at the block
  for:
  - what
- id: val2code
  code: '0x6e1e8ec9cc0af7776d85ac58e76616bc53d2b15a'
  is: empty
  says: the second validator's account has no code at the block
  for:
  - what
- id: owner
  call: '0x05777be2d1a1135af6e6314705c238da7d07c542'
  fn: owner()(address)
  is: '0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6'
  says: the owner is this account
  for:
  - evidence-3
  - what
- id: ownerlive
  nonce: '0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6'
  min: 1
  says: the owner account has sent transactions, so its key is live
  for:
  - action
  - evidence-3
  - justification
  - what
- id: use
  tx: '0x3fab171d56e58287b8e9d142153367fb96543ef12c9cd15607ee5a985e6dba54'
  to: '0x05777be2d1a1135af6e6314705c238da7d07c542'
  ok: true
  says: a call to the contract's signed function succeeded in October 2026
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-05777be2, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Validator keys must be rotated before their accounts move to real code. It counts ECDSA signatures
    from validator keys it stores; the threshold is 2 and it has 2 validators. A validator whose account takes real
    code stops counting; an EIP-7702 delegation keeps working. Its owner can add and remove validators with setValidator.
    Add the new key with setValidator, then remove the old one, before a validator''s account takes real code. INFORMATIONAL
    PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

It counts ECDSA signatures from validator keys it stores; the threshold is 2 and it has 2 validators. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working. Its owner can add and remove validators with setValidator.

## Evidence

- [The deployed bytecode](https://etherscan.io/address/0x05777be2d1a1135af6e6314705c238da7d07c542#code) recovers signers with the ecrecover precompile and checks each against the stored validator set.
- [A call in October 2026](https://etherscan.io/tx/0x3fab171d56e58287b8e9d142153367fb96543ef12c9cd15607ee5a985e6dba54) to the signed function succeeded.
- [The owner](https://etherscan.io/address/0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6) has no code and has sent transactions; setValidator accepts only the owner.

## Reviewer notes

### Mechanism

Read from the bytecode (unverified). The function with selector 0x2f2fda7c takes three dynamic arguments and runs an OpenZeppelin-style ECDSA recover (65-byte signatures, low-s) on each signature. The loop at 0xd37-0xdc5 requires each recovered address to be greater than the previous one and to be marked true in the validator mapping (slot 0), then counts it. setValidator(address,bool) (selector 0x4623c91d) requires the caller to equal the owner in storage slot 3; removal reverts with 'Would break quorum: lower threshold first' when the count would fall below the threshold (slot 2), so the owner adds a key before removing one. The contract has five STATICCALL sites (SP1 verifier, two price feeds, a decimals read, the precompile at address 1) and no CALL or DELEGATECALL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: the only STATICCALL to a signer-shaped target is the precompile at address 1; none of the other four sites reads a validator.
- Ruled out: a direct-call path for the same act without a signature: the contract's functions show none; the signed function is the only one that runs the loop.
- Ruled out: key state: both validators (0x66f4384e6c3626b4bf7272dcf36cb8318b22bc05, 0x6e1e8ec9cc0af7776d85ac58e76616bc53d2b15a) are listed and have no code at the block, so nothing has stopped counting yet.
- Ruled out: setter: the owner is an account with no code, which has sent 21 transactions; it is not a zero or dead address.

### Questions

- Who holds the two validator keys, and what depends on this contract's results (who reads isConsumed or the emitted events)? The source is unverified and logs cannot be read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
