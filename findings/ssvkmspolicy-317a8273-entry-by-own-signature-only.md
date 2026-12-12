---
id: ssvkmspolicy-317a8273-entry-by-own-signature-only
format: 2
title: New dKMS keys must register here before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Registering a key needs that key's own ECDSA signature; a key whose account has real code can no
  longer register.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x317a827344e6892b5c43c330bda7d515bcd42932'
  name: SSVKMSPolicy
  code: verified
  code_url: https://etherscan.io/address/0x317a827344e6892b5c43c330bda7d515bcd42932#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Have the operators register each new key before its address takes real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: committee
  source: '0x317a827344e6892b5c43c330bda7d515bcd42932'
  file: src/SSVKMSPolicy.sol
  line: 8
  has: A dKMS key is a threshold key held by a committee of SSV operators
  says: the keys are threshold keys held by committees of SSV operators
  for:
  - action
  - what
- id: register
  source: '0x317a827344e6892b5c43c330bda7d515bcd42932'
  file: src/SSVKMSPolicy.sol
  lines:
  - 241
  - 248
  has: recover(registrationDigest(key, owner, nonce), keySignature) != key
  says: registerKey accepts a key only when the signature recovers to the key itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x317a827344e6892b5c43c330bda7d515bcd42932'
  file: src/SSVKMSPolicy.sol
  lines:
  - 807
  - 816
  has: return ecrecover(digest, v, r, s);
  says: recover is a plain ecrecover with no ERC-1271 fallback
  for:
  - evidence-1
  - justification
  - what
- id: import
  source: '0x317a827344e6892b5c43c330bda7d515bcd42932'
  file: src/SSVKMSPolicy.sol
  lines:
  - 253
  - 259
  has: previous.ownerOf(key)
  says: importKey copies a key's owner from the previous policy contract without a signature
  for:
  - what
- id: previous
  call: '0x317a827344e6892b5c43c330bda7d515bcd42932'
  fn: previous()(address)
  is: '0x9f81a7FC9172862d434563a73aC4dc399bd1cfa2'
  says: a previous policy contract is set, so import is open for its keys
  for:
  - what
- id: inuse
  call: '0x317a827344e6892b5c43c330bda7d515bcd42932'
  fn: ownerOf(address)(address)
  args:
  - '0x73bcd117f3daa9619721d4de99964cb62366e9bb'
  is: '0xB3A51B9f305df157F94e7d904D3F7d491BE4f538'
  says: a key is registered here with an owner at the block
  for:
  - what
- id: erc1271
  source: '0x317a827344e6892b5c43c330bda7d515bcd42932'
  file: src/SSVKMSPolicy.sol
  lines:
  - 735
  - 739
  has: if (signer.code.length > 0) {
  says: owner, agent and signer signatures from accounts with code are asked through ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-317a8273, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-21: registerKey needs the key''s own ECDSA signature, while owner, agent and signer
    messages already go through ERC-1271. Same as the card on the previous policy contract 0x9f81. Refuter agrees.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: registerKey requires the signature to recover to the key itself (241-248) through a plain ecrecover (807-816), importKey copies owners from the previous policy contract that previous() names (253-259), the source says the keys are SSV operator committee keys (line 8), and owner/agent/signer messages already have an ERC-1271 branch (735-739), so PQ-21 fits."
  claims: "968181aed415323d7339bf203d68836b6a038ce293f5a661f322921be6d6d626"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registerKey sets ownerOf[key] only when recover(registrationDigest(key, owner, nonce), keySignature) equals the key itself (SSVKMSPolicy.sol:241-248) via plain ecrecover with no ERC-1271 fallback (807-816); importKey copies owners from previous() = 0x9f81\u2026 without a signature and a key is registered here with an owner at the block; after registration _useSignature asks accounts with code through ERC-1271 (735-739), so only the entry path needs the key's own pre-quantum signature"
  claims: "968181aed415323d7339bf203d68836b6a038ce293f5a661f322921be6d6d626"
related: []
---

## What happens

This contract sets what SSV dKMS keys may sign. A new key is registered for its owner with an ECDSA signature by the key itself, or imported from the previous policy contract. A key whose account has real code can no longer register; keys already registered need no new signature of their own.

## Evidence

- [registerKey](https://etherscan.io/address/0x317a827344e6892b5c43c330bda7d515bcd42932#code) accepts a key only if the signature recovers to the key's own address, with no other check for an account with code.

## Reviewer notes

### Mechanism

registerKey (lines 241-248) sets ownerOf[key] only if recover(registrationDigest(key, owner, nonce), keySignature) equals key; recover (lines 807-816) calls ecrecover. Under EIP-8151 ecrecover returns nothing for an address with real code, so such a key cannot register. importKey (lines 253-259) copies the owner from the previous policy contract (previous() = 0x9f81a7fc9172862d434563a73ac4dc399bd1cfa2) without a signature, which only serves keys registered there. No function registers a key by a direct call from the key. After registration the key's own signature is never checked again: owner, agent and signer messages go through _useSignature, which asks an account with code through ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's claim that a stored signer must rotate first: _useSignature (lines 735-739) asks an owner, agent or signer that has code through ERC-1271 isValidSignature, and the owner also has direct calls (setSigner, transferOwnership); so those keys keep working after they take real code if their new code answers ERC-1271.
- Ruled out: a fixed gas amount: recover uses Solidity's ecrecover, which forwards the gas it needs; the latest traced transactions (signerApproveBySig, configureBySig) recovered EOA signers with no code at the block.
- Ruled out: dormancy: key 0x73bcd117f3daa9619721d4de99964cb62366e9bb has an owner here at the block, and transactions in October 2026 configured it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
