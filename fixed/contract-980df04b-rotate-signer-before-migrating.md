---
id: contract-980df04b-rotate-signer-before-migrating
format: 2
title: Signature validator stops approving if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can register a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x980df04b4e8c40bc728198f998459700d97f083b'
  code: bytecode
  code_url: https://etherscan.io/address/0x980df04b4e8c40bc728198f998459700d97f083b#code
  copies: 2
  family: e510516c791a394704b7733b86b0d0df
  upgradeable: 'no'
  admin: '0xb8a663951791a0586e9edd8677d7489cfb7fdeb0'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2056
impact: liveness
action: Register a new signer with addVerifyingSigner and remove the old one before the current signer's account
  takes real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x980df04b4e8c40bc728198f998459700d97f083b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code staticcalls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0x980df04b4e8c40bc728198f998459700d97f083b'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the hash is prefixed with the eth_sign message header before recovery
  for:
  - evidence-1
- id: setmap
  bytecode: '0x980df04b4e8c40bc728198f998459700d97f083b'
  has: 6001602052604090205460ff16
  says: the recovered address is looked up in the signer mapping at slot 1
  for:
  - evidence-1
  - what
- id: mode
  storage: '0x980df04b4e8c40bc728198f998459700d97f083b'
  slot: 2
  is: 0
  says: 'the mode byte is 0: signatures are checked against the signer set'
  for:
  - what
- id: isset
  call: '0x980df04b4e8c40bc728198f998459700d97f083b'
  fn: isVerifyingSigner(address)(bool)
  args:
  - '0x9ff3c744db7ea31eb38689482ea7cb38438865c6'
  is: true
  says: the signer recovered in real transactions is in the set
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x9ff3c744db7ea31eb38689482ea7cb38438865c6'
  is: empty
  says: the registered signer has no code at the block
  for:
  - what
- id: add
  call: '0x980df04b4e8c40bc728198f998459700d97f083b'
  data: '0x451263f4000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xb8a663951791a0586e9edd8677d7489cfb7fdeb0'
  is: 0x
  says: addVerifyingSigner called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  call: '0x980df04b4e8c40bc728198f998459700d97f083b'
  data: '0x252fe48f0000000000000000000000009ff3c744db7ea31eb38689482ea7cb38438865c6'
  from: '0xb8a663951791a0586e9edd8677d7489cfb7fdeb0'
  is: 0x
  says: removeVerifyingSigner of the current signer, called by the owner, succeeds at the block
  for:
  - action
  - evidence-2
- id: notowner
  call: '0x980df04b4e8c40bc728198f998459700d97f083b'
  data: '0x451263f4000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: anyone else calling addVerifyingSigner is refused as not the owner
  for:
  - evidence-2
- id: owner
  call: '0x980df04b4e8c40bc728198f998459700d97f083b'
  fn: owner()(address)
  is: '0xb8a663951791a0586e9edd8677d7489cfb7fdeb0'
  says: the owner that manages the signer set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe
  call: '0xb8a663951791a0586e9edd8677d7489cfb7fdeb0'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two signatures
  for:
  - evidence-2
- id: acct
  bytecode: '0x13e00e089f81ad9f36b655c9e9a07c6bf1489a5a'
  has: 7f000000000000000000000000980df04b4e8c40bc728198f998459700d97f083b1690631626ba7e
  says: the account delegation code calls this validator's isValidSignature
  for:
  - what
  - whose
- id: user
  code: '0xf1f80b0b9f99c1370c0cff7b7587c94216f80df5'
  is: delegation
  target: '0x13e00e089f81ad9f36b655c9e9a07c6bf1489a5a'
  says: a user account that sent operations through this validator is delegated to that code
  for:
  - what
  - whose
- id: replay8151
  replay: '0x3524ee7460eb33cede39a08e792b20caf37176b400827c2602fbf4660fd35aa1'
  run: eip8151
  ok: true
  says: a real operation validated here still succeeds under EIP-8151 when nobody migrates
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-980df04b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified validator: a signature counts when ECDSA recovers a signer it has stored (its only
    outside call is the ecrecover precompile; no ERC-1271 and no code-size check). The one registered signer 0x9ff3...65c6
    has no code; the stored mode is the signer-set check (an owner-only mode that accepts any signature exists but
    is off at the block). Replays: a real operation passes under EIP-8151 alone and with a 7702-delegated signer,
    failing only with real code at the signer. Re-rated LOW to INFORMATIONAL, PQ-17: the owner, a Safe with threshold
    2, can call addVerifyingSigner and removeVerifyingSigner at the block, others are refused. Users are EIP-7702
    accounts delegated to 0x13e0...9a5a, which holds this address as a constant. Candidate on bytecode. Refuter
    agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: ecrecover, signer map slot 1, mode 0; owner Safe (threshold 2) add/remove calls succeed; eip8151 replay succeeds"
  claims: "dbe58120374887e9ade67c0edd2f04dc4bae897dd2a4349dc59b548f6fc58edd"
related: []
---

## What happens

This validator approves a signature when ECDSA recovers a signer in its stored set; account code that EIP-7702 accounts delegate to asks it. If the registered signer's account takes real code, its signatures stop counting until the owner adds another signer.

## Evidence

- The [contract code](https://etherscan.io/address/0x980df04b4e8c40bc728198f998459700d97f083b#code) recovers each signature with ECDSA and accepts it when the signer is in its stored set.
- Its [owner](https://etherscan.io/address/0xb8a663951791a0586e9edd8677d7489cfb7fdeb0), a Safe with threshold 2, can add and remove signers.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. isValidSignature(bytes32,bytes) reads a mode byte in slot 2 (0 at the block). In mode 0 it hashes with the eth_sign prefix, recovers with the ecrecover precompile (all gas forwarded) and returns true when the recovered address is marked in the mapping at slot 1; otherwise it repeats with the raw hash. Mode 2 rejects everything and mode 1 returns true; setMode (owner only) changes the mode and starts a 3,600-second delay before the next owner change. addVerifyingSigner and removeVerifyingSigner (owner only, reverting with OwnableUnauthorizedAccount for others) edit the mapping; an eth_call from the owner Safe succeeds for both at the block. The delegation code at 0x13e00e089f81ad9f36b655c9e9a07c6bf1489a5a holds this address as a constant and staticcalls its isValidSignature; account 0xf1f80b0b9f99c1370c0cff7b7587c94216f80df5 is delegated to it. The signer recovered in real transactions, 0x9ff3c744db7ea31eb38689482ea7cb38438865c6, is registered and has no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the bytecode has one STATICCALL, to the ecrecover precompile.
- Ruled out: a break under EIP-8151 alone: the replay of 0x3524ee7460eb33cede39a08e792b20caf37176b400827c2602fbf4660fd35aa1 succeeds under EIP-8151 with the signer unchanged; with code at the signer it reverts, but that run is not cited because the transaction's paymaster was not read and could check the same key.
- Ruled out: an unreachable owner: owner() is a Safe 1.4.1 proxy with threshold 2, and eth_calls of addVerifyingSigner and removeVerifyingSigner from it succeed at the block.
- Ruled out: the other address running this code was not read; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
