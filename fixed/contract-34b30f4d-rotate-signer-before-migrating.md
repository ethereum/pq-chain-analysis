---
id: contract-34b30f4d-rotate-signer-before-migrating
format: 2
title: Swap executor's signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed swaps stop if the signer's account takes real code; the admin Safe can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34b30f4d1a4ad909cd58610e5c9a552b5c9b28d3'
  code: bytecode
  code_url: https://etherscan.io/address/0x34b30f4d1a4ad909cd58610e5c9a552b5c9b28d3#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 177
impact: liveness
action: Use the admin Safe to call setSigner with a new key before the current signer's account moves to real code.
evidence_level: executed
checks:
- id: ecdsa
  bytecode: '0x34b30f4d1a4ad909cd58610e5c9a552b5c9b28d3'
  has: 5b838052039060015afa15611d9957611d9696611d91611d705f516112a4565b611d8b611d85611d80600161160b565b610184565b91610184565b1461167156
  says: the code calls the recovery precompile with all gas and requires the recovered address to equal storage
    slot 1
  for:
  - evidence-1
  - justification
  - what
- id: sigmsg
  bytecode: '0x34b30f4d1a4ad909cd58610e5c9a552b5c9b28d3'
  has: 7f696e76616c6964207369676e6174757265
  says: the failed comparison reverts with the text "invalid signature"
  for:
  - evidence-1
- id: slot1
  storage: '0x34b30f4d1a4ad909cd58610e5c9a552b5c9b28d3'
  slot: '0x1'
  is: '0x000000000000000000000000b222da0f9c22ad2addcb0b0d6b150f398e44157a'
  says: storage slot 1 holds the one signer key
  for:
  - evidence-1
  - what
- id: signer-get
  call: '0x34b30f4d1a4ad909cd58610e5c9a552b5c9b28d3'
  fn: signer()(address)
  is: '0xb222da0f9c22ad2addcb0b0d6b150f398e44157a'
  says: signer() returns the stored key
  for:
  - what
- id: signer-code
  code: '0xb222da0f9c22ad2addcb0b0d6b150f398e44157a'
  is: delegation
  target: '0xaec9d6a9fb5446627debfcbbcda8bbc851541ef7'
  says: the signer account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: rotate
  bytecode: '0x34b30f4d1a4ad909cd58610e5c9a552b5c9b28d3'
  has: 3361132161131b7f00000000000000000000000026c82fefc09f391a52a5e493581b0e9644b8fbd0610184565b91610184565b14611299565b60016112c756
  says: setSigner requires the caller to be the fixed admin address and writes the new key to slot 1
  for:
  - action
  - evidence-3
  - justification
- id: rotate-sel
  selector: '0x34b30f4d1a4ad909cd58610e5c9a552b5c9b28d3'
  fn: setSigner(address)
  says: the code dispatches setSigner(address)
  for:
  - action
  - evidence-3
- id: safe-threshold
  call: '0x26c82fefc09f391a52a5e493581b0e9644b8fbd0'
  fn: getThreshold()(uint256)
  is: '2'
  says: the admin is a Safe that needs two signatures
  for:
  - action
  - evidence-3
  - justification
- id: safe-owners
  call: '0x26c82fefc09f391a52a5e493581b0e9644b8fbd0'
  fn: getOwners()(address[])
  is:
  - '0x0833b82f58bb52b52b7200b38c67652a8536599b'
  - '0xec9a9fe433ba5b3bbc71acfbeb8a57e2376e25f2'
  - '0x2ecb1cd5d2657477aa622ccf1c556ebcade6edef'
  says: the admin Safe has three owners
  for:
  - action
  - evidence-3
- id: safe-nonce
  call: '0x26c82fefc09f391a52a5e493581b0e9644b8fbd0'
  fn: nonce()(uint256)
  is: '38'
  says: the admin Safe has executed 38 transactions, so it is in use
  for:
  - justification
- id: tx
  tx: '0xd03db9d1de454ba4ab9a4bad4bd410e0a529538916f7da31857941c8e336f281'
  to: '0x67ed85de672537808db45bef823e19621f127240'
  ok: true
  says: a router transaction that calls execute on this contract succeeded
  for:
  - evidence-2
- id: replay-code
  replay: '0xd03db9d1de454ba4ab9a4bad4bd410e0a529538916f7da31857941c8e336f281'
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the signer, the signed swap reverts
  for:
  - evidence-2
  - justification
  - what
- id: replay-delegated
  replay: '0xd03db9d1de454ba4ab9a4bad4bd410e0a529538916f7da31857941c8e336f281'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer, it still succeeds
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0xd03db9d1de454ba4ab9a4bad4bd410e0a529538916f7da31857941c8e336f281'
  run: eip8151
  ok: true
  says: under EIP-8151 alone, with nobody migrating, it succeeds
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34b30f4d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified swap executor: signed execute and executeEth run only if the all-gas ecrecover equals
    the signer in slot 1, no ERC-1271; the fixed admin, a live 2-of-3 Safe 1.3.0, can replace it with setSigner.
    Replays: signed swap succeeds under EIP-8151 and with a delegation, reverts with real code at the signer. PQ-17,
    INFORMATIONAL (re-rated from LOW), confirmed (executed). Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Recovery at 0x1d5a goes straight to EQ with slot 1 (b222da0f\u2026157a), else revert; the cited tx's execute signature recovers to it; only setSigner (Safe-gated) writes slot 1"
  claims: "19ae57b0cf605169a1554e5624cbea5bbde06bddef1479342a710521e0275201"
related: []
---

## What happens

This contract runs a batch of swap calls when it carries an ECDSA signature from the one signer key it stores. If that signer's account takes real code, every signed batch reverts; an EIP-7702 delegation, which it has today, keeps working.

## Evidence

- The [deployed code](https://etherscan.io/address/0x34b30f4d1a4ad909cd58610e5c9a552b5c9b28d3#code) recovers the signer and reverts with "invalid signature" unless it is the stored key.
- A real [signed swap](https://etherscan.io/tx/0xd03db9d1de454ba4ab9a4bad4bd410e0a529538916f7da31857941c8e336f281) replayed with real code at the signer reverts; with a delegation it succeeds.
- setSigner, callable by a 2-of-3 [Safe](https://etherscan.io/address/0x26c82fefc09f391a52a5e493581b0e9644b8fbd0) fixed in the code, replaces the stored key.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. execute((address,bytes)[],uint256,bytes32,uint256,bytes32) (0xd8b46189) hashes the calldata without its last 65 bytes, reads r, s and v from those bytes, calls the precompile at 0x01 with all gas (0x1d51-0x1d90) and requires the result to equal storage slot 1, the value signer() returns, else reverts "invalid signature". It then checks a nonce mapping ("Already executed") and a deadline ("deadline hit") and delegatecalls each listed target, which must be on the allowlist ("target not allowed"). setSigner(address) (0x6c19e783, body at 0x12e7) requires msg.sender to be the immutable 0x26c82fef...fbd0 and writes slot 1; it is the only function in this code that writes slot 1 (one SSTORE helper, called once with slot 1). That address is a Safe 1.3.0 proxy with threshold 2 of 3 owners and Safe nonce 38. The current signer 0xb222da0f...157a holds an EIP-7702 delegation to 0xaec9d6a9...1ef7. In the cited transaction a router (0x67ed85...7240) calls execute; its last 65 bytes are the signature; the dossier records 33 recoveries of this signer by this address in two weeks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: the recovery result goes straight to the equality check with slot 1 (0x1d51-0x1d90); no other call of the signer is made.
- Ruled out: a fixed or tight gas amount: the precompile call forwards all gas (GAS STATICCALL); the replay under EIP-8151 alone succeeds.
- Ruled out: a dead admin: the Safe has three owners, threshold 2 and has executed 38 transactions.
- Ruled out: a direct path: executeEth (0xbbdfe799) runs the same allowlisted call loop without a signature, after wrapping the caller's own ETH (the signature routine at 0x1cc1 is reached only from execute); the signed execute path is the one that stops.
- Ruled out: another step of the replayed transaction checking the same signer: its other calls are this contract's own input and output and one allowlisted pool call (0x79ffae0d...1c26); the dossier's window shows one recovery per transaction, by this address, of this signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: the mechanical pass's probed caller was the stored signer (slot 1), not the fixed admin Safe (0x26c82fef...) the setter checks against (check rotate); properly gated, executed evidence already on file. Holds.
