---
id: sequencerinbox-d80a805c-da-committee-bls
format: 2
title: "SX Network batches rest on a one-of-two BLS committee quantum can forge"
status: candidate
severity: MEDIUM
justification: BLS12-381 committee keys fall to a quantum attacker; MEDIUM because the rollup owner can register a new keyset.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-11
block: 26610000
contract:
  address: '0xd80a805c86c14c879420ec6acb366d04d318fc0c'
  name: SequencerInbox
  project:
  label:
  code: verified
  code_url: https://eth.blockscout.com/address/0xaed84b70be8117112a5aa0d93a7fbff463a03b18
  proxy_of: '0xaed84b70be8117112a5aa0d93a7fbff463a03b18'
  copies:
  upgradeable: yes
  admin: '0xe8606a55d105ef857f187c32ae0e9a168af8f497'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Move sequencer batch attestations and keyset handling to a post-quantum signature before a quantum attacker can forge them"
evidence_level: source
primitive: bls12381
duplicate_of:
repro:
checks:
  - id: keyset-live
    call: "0xd80a805c86c14c879420ec6acb366d04d318fc0c"
    fn: "isValidKeysetHash(bytes32)(bool)"
    args: ["0xa75212779a97c6923f914d96c5391390063dc940f0324398c52f74736ec544aa"]
    is: true
    says: this committee is the live one at the pinned block
    for: [what]
  - id: keyset-tx
    tx: "0xdd3f0d62efbf37a0169d2547ff5ae87edda463b5421f9706ce7d265cb3efa864"
    to: "0xa4c325e25215c1fb2405eb28d81d2dfdbfc8d24c"
    ok: true
    says: the keyset registration transaction succeeded
    for: [evidence-1]
  - id: keyset-log
    logs: "0xd80a805c86c14c879420ec6acb366d04d318fc0c"
    topic: "0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722"
    from: 26344330
    to: 26344430
    count: 1
    has: "0xa75212779a97c6923f914d96c5391390063dc940f0324398c52f74736ec544aa"
    says: the SetValidKeyset event stored this keyset and its hash
    for: [evidence-1, what]
  - id: das-gate
    source: "0xaed84b70be8117112a5aa0d93a7fbff463a03b18"
    file: src/bridge/SequencerInbox.sol
    line: 598
    has: "if (!dasKeySetInfo[dasKeysetHash].isValidKeyset) revert NoSuchKeyset(dasKeysetHash);"
    says: every DAS batch must name a registered keyset hash
    for: [what]
  - id: set-keyset
    source: "0xaed84b70be8117112a5aa0d93a7fbff463a03b18"
    file: src/bridge/SequencerInbox.sol
    line: 751
    has: "function setValidKeyset(bytes calldata keysetBytes) external onlyRollupOwner {"
    says: the rollup owner registers committee keysets on the inbox
    for: [what, justification]
  - id: owner-check
    source: "0xaed84b70be8117112a5aa0d93a7fbff463a03b18"
    file: src/bridge/SequencerInbox.sol
    line: 99
    has: "if (msg.sender != rollup.owner()) revert NotOwner(msg.sender, rollup.owner());"
    says: onlyRollupOwner means rollup.owner() can change the committee
    for: [action, justification]
  - id: batch-tx
    tx: "0xdf95b05910381783e0193451aefdc8d8aa2d6e85a641376119da2eeeea99d76b"
    to: "0xd80a805c86c14c879420ec6acb366d04d318fc0c"
    ok: true
    says: batches are still posted through this inbox in December 2026
    for: [evidence-2]
sources:
  - who: parithosh
    date: 2026-12-12
    by: ai-assisted
    verdict: reported
    rating: MEDIUM
    pattern: PQ-6
related:
---

## What happens

SX Network posts sequencer batches as data-availability attestations under a two-member BLS12-381 committee where one signature suffices. A quantum attacker forges either member's key and attests fake batch data. The inbox checks only that the batch names a registered keyset, never the signature.

## Evidence

- [Keyset registration](https://etherscan.io/tx/0xdd3f0d62efbf37a0169d2547ff5ae87edda463b5421f9706ce7d265cb3efa864): SetValidKeyset stores a 1-of-2 BLS committee (assumedHonest 2, numKeys 2).
- [Live batch](https://etherscan.io/tx/0xdf95b05910381783e0193451aefdc8d8aa2d6e85a641376119da2eeeea99d76b): a batch posted 2026-12-12 carries the DAS header naming this keyset hash.
- [Keyset gate in code](https://eth.blockscout.com/address/0xaed84b70be8117112a5aa0d93a7fbff463a03b18): the inbox requires a registered keyset hash for every DAS batch.

## Reviewer notes

### Mechanism

The L1 SequencerInbox (proxy 0xd80a…, implementation 0xaed84…, an older Nitro build) lets the rollup owner register BLS12-381 committee keysets with `setValidKeyset` (onlyRollupOwner, lines 99/751). Every batch posted with the DAS header (data payload starts with byte 0x88) must name a registered keyset hash or it reverts (`NoSuchKeyset`, line 598). The contract stores the keyset and its hash; it never verifies the aggregate BLS signature itself — that check happens in the node's state transition, where a wrong signature is only challengeable on L1. The registered keyset (read from the SetValidKeyset event data, nitro AnyTrust format: assumedHonest u64 | numKeys u64 | 289-byte BLS pubkeys) is assumedHonest=2, numKeys=2, so one signature from either of two BLS12-381 keys attests batch data; K = N + 1 − H = 1. Earlier SX keysets were two 2-of-2 and one 1-of-1.

### Checks

- `call isValidKeysetHash(0xa752…44aa)` on the proxy at block 26,610,000 returns true: the committee is the live one as of the pinned block.
- `logs SetValidKeyset` in blocks 26,344,330–26,344,430 returns 1 log whose event data contains that keyset hash: the registration is real and matches the tx.
- `tx 0xdd3f…864` to the proxy succeeded (the registration).
- `tx 0xdf95…76b` to the proxy succeeded: a batch posted 2026-12-12 (input starts 0x8f111f3c, data payload begins with the DAS header byte 0x88 followed by the registered keyset hash and a 64-byte signature — parsed from the Etherscan txlist input) shows the committee is still in use.
- `source` lines 598/751/99 of the verified implementation show the keyset gate, the owner-only registration and the owner check that names who can change the committee.
- Ruled out: the implementation contains no pairing or BLS verification in SequencerInbox.sol — the aggregate signature is checked off-chain in node software, so forgery is not blocked by this contract.

### History

- 2026-12-12: filed by parithosh (ai-assisted) from the DA-committee discover task (#2183), committee and usage read at block 26,610,000.

### Questions
