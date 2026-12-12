---
id: sequencerinbox-6ca2a628-da-committee-bls
format: 2
title: "Reya batch data rests on a one-member BLS committee quantum can forge"
status: candidate
severity: MEDIUM
justification: BLS12-381 committee keys fall to a quantum attacker; MEDIUM because the rollup owner can register a new keyset.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-11
block: 26610000
contract:
  address: '0x6ca2a628fb690bd431f4aa608655ce37c66aff9d'
  name: SequencerInbox
  project:
  label:
  code: verified
  code_url: https://eth.blockscout.com/address/0xe4be5495054fe4fa4ea5972219484984927681e3
  proxy_of: '0xe4be5495054fe4fa4ea5972219484984927681e3'
  copies:
  upgradeable: yes
  admin: '0x74627dd54fa6e94c87f12dbadaec275758f51df9'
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
    call: "0x6ca2a628fb690bd431f4aa608655ce37c66aff9d"
    fn: "isValidKeysetHash(bytes32)(bool)"
    args: ["0xc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"]
    is: true
    says: this committee is the live one at the pinned block
    for: [what]
  - id: keyset-tx
    tx: "0x4b308d22f79739982c91519aa3c52257188b47326c0826006b3d9e4b172a22a2"
    to: "0x07390626b8bc2c04b1d93c7d246a0629198d7868"
    ok: true
    says: the keyset registration transaction succeeded
    for: [evidence-1]
  - id: keyset-log
    logs: "0x6ca2a628fb690bd431f4aa608655ce37c66aff9d"
    topic: "0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722"
    from: 25688112
    to: 25688212
    count: 1
    has: "0xc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"
    says: the SetValidKeyset event stored this keyset and its hash
    for: [evidence-1, what]
  - id: das-gate
    source: "0xe4be5495054fe4fa4ea5972219484984927681e3"
    file: src/bridge/SequencerInbox.sol
    line: 634
    has: "if (!dasKeySetInfo[dasKeysetHash].isValidKeyset) revert NoSuchKeyset(dasKeysetHash);"
    says: every DAS batch must name a registered keyset hash
    for: [what]
  - id: set-keyset
    source: "0xe4be5495054fe4fa4ea5972219484984927681e3"
    file: src/bridge/SequencerInbox.sol
    line: 824
    has: "function setValidKeyset("
    says: the rollup owner registers committee keysets on the inbox
    for: [what, justification]
  - id: owner-check
    source: "0xe4be5495054fe4fa4ea5972219484984927681e3"
    file: src/bridge/SequencerInbox.sol
    line: 106
    has: "if (msg.sender != rollup.owner()) revert NotOwner(msg.sender, rollup.owner());"
    says: onlyRollupOwner means rollup.owner() can change the committee
    for: [action, justification]
  - id: batch-tx
    tx: "0x6c40544eba5dd173e0a0715beded3cdc855b30f5a61bbedc273369a442f6bf36"
    to: "0x6ca2a628fb690bd431f4aa608655ce37c66aff9d"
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

Reya posts sequencer batches as data-availability attestations under a one-member BLS12-381 committee. A quantum attacker forges that key's signature and attests fake batch data. The inbox contract checks only that the batch names a registered keyset, never the signature itself.

## Evidence

- [Keyset registration](https://etherscan.io/tx/0x4b308d22f79739982c91519aa3c52257188b47326c0826006b3d9e4b172a22a2): SetValidKeyset stores a 1-of-1 BLS committee (assumedHonest 1, numKeys 1).
- [Live batch](https://etherscan.io/tx/0x6c40544eba5dd173e0a0715beded3cdc855b30f5a61bbedc273369a442f6bf36): a batch posted 2026-12-12 carries the DAS header naming this keyset hash.
- [Keyset gate in code](https://eth.blockscout.com/address/0xe4be5495054fe4fa4ea5972219484984927681e3): the inbox requires a registered keyset hash for every DAS batch.

## Reviewer notes

### Mechanism

The L1 SequencerInbox (proxy 0x6ca2…, implementation 0xe4be…, Nitro) lets the rollup owner register BLS12-381 committee keysets with `setValidKeyset` (onlyRollupOwner, lines 106/824). Every batch posted with the DAS header (data payload starts with byte 0x88) must name a registered keyset hash or it reverts (`NoSuchKeyset`, line 634). The contract stores the keyset and its hash; it never verifies the aggregate BLS signature itself — that check happens in the node's state transition, where a wrong signature is only challengeable on L1. The registered keyset (read from the SetValidKeyset event data, nitro AnyTrust format: assumedHonest u64 | numKeys u64 | 289-byte BLS pubkeys) is assumedHonest=1, numKeys=1, so one signature from one BLS12-381 key attests batch data; K = N + 1 − H = 1.

### Checks

- `call isValidKeysetHash(0xc2c0…cadf)` on the proxy at block 26,610,000 returns true: the committee is the live one as of the pinned block.
- `logs SetValidKeyset` in blocks 25,688,112–25,688,212 returns 1 log whose event data contains that keyset hash: the registration is real and matches the tx.
- `tx 0x4b30…2a2` to the proxy succeeded (the registration).
- `tx 0x6c40…f36` to the proxy succeeded: a batch posted 2026-12-12 (input starts 0x8f111f3c, data payload begins with the DAS header byte 0x88 followed by the registered keyset hash and a 64-byte signature — parsed from the Etherscan txlist input) shows the committee is still in use.
- `source` lines 634/824/106 of the verified implementation show the keyset gate, the owner-only registration and the owner check that names who can change the committee.
- Ruled out: the implementation contains no pairing or BLS verification in SequencerInbox.sol — the aggregate signature is checked off-chain in node software, so forgery is not blocked by this contract.

### History

- 2026-12-12: filed by parithosh (ai-assisted) from the DA-committee discover task (#2183), committee and usage read at block 26,610,000.

### Questions
