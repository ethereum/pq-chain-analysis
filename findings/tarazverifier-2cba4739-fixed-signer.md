---
id: tarazverifier-2cba4739-fixed-signer
format: 2
title: Taraz verifier rejects all messages if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; fulfillers cannot make it vouch, and
  its key is fixed.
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
unfixed: third-party
action: Deploy a verifier with a new key and have SwiftDest's guardian point auctionVerifier at it before the
  tarazSigner account takes real code.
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
- id: fulfill
  source: '0xd78d199f8c402e7b5cc2abe278df0412400a3bae'
  file: src/swift/SwiftDest.sol
  line: 68
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = IWormhole(auctionVerifier).parseAndVerifyVM(encodedVm);
  says: SwiftDest calls this verifier from fulfillOrder, in the fulfiller's transaction
  for:
  - evidence-2
  - justification
  - what
- id: fulfill-public
  source: '0xd78d199f8c402e7b5cc2abe278df0412400a3bae'
  file: src/swift/SwiftDest.sol
  lines:
  - 60
  - 68
  has: function fulfillOrder(
  says: the checking call is reached through a public function any fulfiller can send
  for:
  - evidence-2
  - what
- id: setter
  source: '0xd78d199f8c402e7b5cc2abe278df0412400a3bae'
  file: src/swift/SwiftDest.sol
  lines:
  - 583
  - 590
  has: auctionVerifier = _auctionVerifier;
  says: the guardian's setAuctionConfig replaces the verifier used by fulfillOrder
  for:
  - action
  - evidence-2
  - notes
- id: setter-guard
  source: '0xd78d199f8c402e7b5cc2abe278df0412400a3bae'
  file: src/swift/SwiftDest.sol
  lines:
  - 583
  - 585
  has: if (msg.sender != guardian) {
  says: only the guardian can call setAuctionConfig
  for:
  - action
  - evidence-2
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: only the signer's own code can vouch where it ran first; a warm recovery still returns no address for
    an account with real code
  for:
  - justification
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
- who: "skylenet:T-01a29ab7-aea2-71b4-a488-973cd62fc552, Amazon Ergo"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fulfillOrder is sent by fulfillers and calls the fixed-key verifier; users lose, and only the signer's own code could vouch, so third-party fits"
  claims: "b385c4888aa04459a38a2784c17901c64b355a0ec68142e6ddfa1dead2b47db1"
- who: "skylenet:T-01a29ab7-aea2-71b4-a488-973cd62fc552, Amazon Ergo"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fulfillOrder is sent by fulfillers and calls the fixed-key verifier; users lose, and only the signer's own code could vouch, so third-party fits"
  claims: "174270d85568f11c3b51eeff0d5f19fb72dbe73e02c048da691992ddc80c37fe"
related: []
---

## What happens

Fulfillers send the checking call, not the fixed signer. If the signer takes real code, every SwiftDest fulfillment fails and users' orders cannot be fulfilled; an EIP-7702 delegation still works. Warming does not help, and only the signer's own code could vouch, which a fulfiller cannot run first.

## Evidence

- The [verified source](https://etherscan.io/address/0x2cba4739a9703ba57d5f50476d51c3a9bcc86de8#code) recovers the first signature with ecrecover and rejects any signer other than the immutable tarazSigner.
- [SwiftDest](https://etherscan.io/address/0xd78d199f8c402e7b5cc2abe278df0412400a3bae#code) calls this verifier in fulfillOrder, sent by the fulfiller; its guardian can replace the verifier.

## Reviewer notes

### Mechanism

parseAndVerifyVM (TarazVerifier.sol, lines 34-64) parses a Wormhole-style VAA, takes the first signature, adds 27 to v, calls ecrecover on the double keccak of the body (line 53) and returns valid=false with "Invalid signer" unless the result equals tarazSigner (line 59). tarazSigner is immutable (line 16), set once in the constructor (lines 22-25); the contract has no other state and no setter. At the block tarazSigner is 0x7aec…67ae, which has no code and nonce 0. SwiftDest 0xd78d…3bae calls this verifier from fulfillOrder (SwiftDest.sol line 68), a public function sent by a fulfiller, so the checking transaction is not the signer's. Under the amended EIP-8151 a signer with real code makes ecrecover return empty output, so every fulfillment reverts and users' orders cannot be fulfilled. Warming the signer only changes the gas price; the recovery stays empty. Only the signer's own code can vouch, and it must run earlier in the same transaction, which a fulfiller cannot make happen: unfixed third-party. The consumer's guardian can replace the verifier with setAuctionConfig (lines 583-590), a simple update in another contract, not coverage at this address.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: ERC-1271 or another path for a signer with code: the contract has none (lines 34-64).
- Ruled out: a vouch by the fulfiller: only the signer's own code can write the vouch slot, and the checking call runs in the fulfiller's transaction.
- Ruled out: warming as a fix: the amended EIP charges 3,000 gas warm but still returns no address for an account with real code.
- Ruled out: a key setter on this verifier: tarazSigner is immutable and only the constructor writes it; the consumer's setAuctionConfig changes a pointer in another contract.
- Ruled out: Breaks by itself: the replay of 0x8c447bf4…5a5f under EIP-8151 alone succeeds; it reverts only with code at the signer. Not cited as evidence because the transaction's other steps were not read.
- Ruled out: an empty signer or one that already has code: tarazSigner is 0x7aec…67ae with empty code at the block.
- Ruled out: Other copies of this code (6 addresses in the family) are separate rows; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: re-read for the amended EIP-8151: coverage is judged at this address, where the key is fixed; moved back to findings/ with unfixed: third-party.
