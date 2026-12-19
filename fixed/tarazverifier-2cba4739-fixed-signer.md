---
id: tarazverifier-2cba4739-fixed-signer
format: 2
title: Taraz verifier rejects all messages if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; its key is fixed, so a new verifier is
  the only fix.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cba4739a9703ba57d5f50476d51c3a9bcc86de8'
  name: TarazVerifier
  code: verified
  code_url: https://etherscan.io/address/0x2cba4739a9703ba57d5f50476d51c3a9bcc86de8#code
  copies: 6
  family: 175db25666961515e6629b34119d15bf
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 106211
impact: liveness
action: Deploy a verifier with a new key and switch to it before moving the tarazSigner account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2cba4739a9703ba57d5f50476d51c3a9bcc86de8'
  file: src/swift/TarazVerifier.sol
  line: 53
  has: address signer = ecrecover(vm.hash, v, sig.r, sig.s);
  says: the first signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0x2cba4739a9703ba57d5f50476d51c3a9bcc86de8'
  file: src/swift/TarazVerifier.sol
  lines:
  - 59
  - 61
  has: if (signer != tarazSigner) {
  says: any signer other than tarazSigner makes the message invalid
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x2cba4739a9703ba57d5f50476d51c3a9bcc86de8'
  file: src/swift/TarazVerifier.sol
  line: 16
  has: address public immutable tarazSigner;
  says: the signer is an immutable, fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x2cba4739a9703ba57d5f50476d51c3a9bcc86de8'
  file: src/swift/TarazVerifier.sol
  lines:
  - 22
  - 25
  has: tarazSigner = _tarazSigner;
  says: the signer is set only by the constructor
  for:
  - action
- id: signer
  call: '0x2cba4739a9703ba57d5f50476d51c3a9bcc86de8'
  fn: tarazSigner()(address)
  is: '0x7aec8515478a3e7dd1534d47abe8853577fa67ae'
  says: the fixed signer at the block
  for:
  - what
- id: signercode
  code: '0x7aec8515478a3e7dd1534d47abe8853577fa67ae'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: consumer
  storage: '0xd78d199f8c402e7b5cc2abe278df0412400a3bae'
  slot: 1
  is: '0x00000000000000000000a4552cba4739a9703ba57d5f50476d51c3a9bcc86de8'
  says: contract 0xd78d…3bae holds this verifier's address in slot 1
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2cba4739, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TarazVerifier accepts a message only when its first signature recovers to tarazSigner, an immutable
    key set by the constructor with no setter (0x7aec...67ae, no code at the block). Kept as an INFORMATIONAL PQ-17
    migration notice (fixed signer): if that account takes real code every message is rejected; the fix is a new
    verifier. The refuter agreed and also confirmed that the consumer 0xd78d...3bae points at this verifier and
    its guardian can switch it with setAuctionConfig; the card''s action does not name that setter, which stays
    true. No correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: claims settled by source and node: ecrecover at line 53 compared with immutable tarazSigner (lines 16, 59-61), no setter, signer 0x7aec\u202667ae has no code, consumer slot 1 holds this address"
  claims: "5842e4d379d1d950c080e8d5670d9dbe68d365ab72d5594c27cf3c0c90f6bf7b"
related: []
---

## What happens

This verifier accepts a message only when its first signature recovers to tarazSigner, a key set at deployment that no function can replace. If that account takes real code, every message is reported invalid; an EIP-7702 delegation keeps working. Contract 0xd78d…3bae stores this verifier's address.

## Evidence

- The [verified source](https://etherscan.io/address/0x2cba4739a9703ba57d5f50476d51c3a9bcc86de8#code) recovers the first signature with ecrecover and rejects any signer other than the immutable tarazSigner.

## Reviewer notes

### Mechanism

parseAndVerifyVM (TarazVerifier.sol, lines 34-64) parses a Wormhole-style VAA, takes the first signature, adds 27 to v, calls ecrecover on the double keccak of the body (line 53) and returns valid=false with "Invalid signer" unless the result equals tarazSigner (line 59). tarazSigner is immutable (line 16), set once in the constructor (lines 22-25); the contract has no other state and no setter. At the block tarazSigner is 0x7aec…67ae, which has no code and nonce 0. Under EIP-8151 a signer with real code makes ecrecover return zero, so every call returns valid=false. Contract 0xd78d…3bae holds this verifier's address in storage slot 1.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: ERC-1271 or another path for a signer with code: the contract has none (lines 34-64).
- Ruled out: Breaks by itself: the replay of 0x8c447bf4…5a5f under EIP-8151 alone succeeds; it reverts only with code at the signer. Not cited as evidence because the transaction's other steps were not read.
- Ruled out: Key unset or already code: tarazSigner is 0x7aec…67ae with empty code at the block.
- Ruled out: Other copies of this code (6 addresses in the family) are separate rows; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
