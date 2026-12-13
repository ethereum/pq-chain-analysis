---
id: sequencerinbox-85ec1b91-da-committee-bls
format: 2
title: "Plume batch data rests on a one-member BLS committee quantum can forge"
status: confirmed
severity: MEDIUM
justification: BLS12-381 committee keys fall to a quantum attacker; a fix needs PQ node software and a new keyset from the owner.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-11
block: 26610000
contract:
  address: '0x85ec1b9138a8b9659a51e2b51bb0861901040b59'
  name: SequencerInbox
  project:
  label:
  code: verified
  code_url: https://sourcify.dev/#/chain/1/address/0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324
  proxy_of: '0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324'
  copies:
  upgradeable: yes
  admin: '0xb90fe445014e74ea5aa7681291212bfea37031cc'
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Register a post-quantum committee keyset with setValidKeyset once node software verifies PQ signatures, and invalidate the BLS keyset."
evidence_level: source
primitive: bls12381
duplicate_of:
repro:
checks:
  - id: keyset-live
    call: "0x85ec1b9138a8b9659a51e2b51bb0861901040b59"
    fn: "isValidKeysetHash(bytes32)(bool)"
    args: ["0xc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"]
    is: true
    says: this committee is the live one at the pinned block
    for: [what]
  - id: keyset-tx
    tx: "0x61ed440431d1c18ced33f58cafde6c475a4c1915e625e9db8d5b6db39abb1773"
    to: "0xd688dabdbb14d673898689135a23a174560c8c04"
    ok: true
    says: the keyset registration transaction succeeded
    for: [evidence-1]
  - id: keyset-log
    logs: "0x85ec1b9138a8b9659a51e2b51bb0861901040b59"
    topic: "0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722"
    from: 21886959
    to: 21887059
    count: 1
    has: "0xc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"
    says: the SetValidKeyset event stored this keyset and its hash
    for: [evidence-1, what]
  - id: das-gate
    source: "0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324"
    file: src/bridge/SequencerInbox.sol
    line: 634
    has: "if (!dasKeySetInfo[dasKeysetHash].isValidKeyset) revert NoSuchKeyset(dasKeysetHash);"
    says: every DAS batch must name a registered keyset hash
    for: [evidence-3, what]
  - id: set-keyset
    source: "0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324"
    file: src/bridge/SequencerInbox.sol
    line: 824
    has: "function setValidKeyset("
    says: the rollup owner registers committee keysets on the inbox
    for: [what, justification]
  - id: owner-check
    source: "0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324"
    file: src/bridge/SequencerInbox.sol
    line: 106
    has: "if (msg.sender != rollup.owner()) revert NotOwner(msg.sender, rollup.owner());"
    says: onlyRollupOwner means rollup.owner() can change the committee
    for: [action, justification]
  - id: batch-tx
    tx: "0x3abdec2617f077eb7c626e0bd9cf7a6f2a45b547bb289ea82a2cca3e7df4c82e"
    to: "0x85ec1b9138a8b9659a51e2b51bb0861901040b59"
    ok: true
    says: batches are still posted through this inbox in December 2026
    for: [evidence-2]
  - id: keyset-threshold
    logs: "0x85ec1b9138a8b9659a51e2b51bb0861901040b59"
    topic: "0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722"
    from: 21886959
    to: 21887059
    has: "0x000000000000000100000000000000010121"
    says: the event data holds assumedHonest=1, numKeys=1 and one 289-byte key entry, a one-of-one committee (K = N + 1 - H = 1)
    for: [what, justification]
  - id: escrow-holder
    call: "0x85ec1b9138a8b9659a51e2b51bb0861901040b59"
    fn: "bridge()(address)"
    is: "0x35381f63091926750f43b2a7401b083263adef83"
    says: the rollup's bridge, whose escrow the value names
    for: [notes]
  - id: escrow-balance
    call: "0x4c1746a800d224393fe2470c70a35717ed4ea5f1"
    fn: "balanceOf(address)(uint256)"
    args: ["0x35381f63091926750f43b2a7401b083263adef83"]
    is: 4508823935039248993854284284
    says: the bridge escrows 4,508,823,935 PLUME, the rollup's own token, at 18 decimals
    for: [notes]
  - id: invalidate
    source: "0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324"
    file: src/bridge/SequencerInbox.sol
    line: 843
    has: "function invalidateKeysetHash("
    says: the rollup owner can also invalidate a registered keyset
    for: [action]
sources:
  - who: parithosh
    date: 2026-12-12
    by: ai-assisted
    verdict: reported
    rating: MEDIUM
    pattern: PQ-6
related:
reviews:
- who: "skylenet:T-01a26cca-0a9d-77ba-84a8-8f584e8d64ea, Z.ai GLM"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the live keyset, its decoded one-of-one threshold, the owner-only set and invalidate paths and the December batch re-read at the block settle every claim"
  claims: "d49feae33d54d2886dccecaddeda28edbc419688c672dbc9c6c2089bbafb3c16"
---

## What happens

Plume posts sequencer batches as data-availability attestations under a one-member BLS12-381 committee. A quantum attacker forges that key's signature and attests fake batch data. The inbox contract checks only that the batch names a registered keyset, never the signature itself.

## Evidence

- [Keyset registration](https://etherscan.io/tx/0x61ed440431d1c18ced33f58cafde6c475a4c1915e625e9db8d5b6db39abb1773): SetValidKeyset stores a 1-of-1 BLS committee (assumedHonest 1, numKeys 1).
- [Live batch](https://etherscan.io/tx/0x3abdec2617f077eb7c626e0bd9cf7a6f2a45b547bb289ea82a2cca3e7df4c82e): a batch posted 2026-12-12 carries the DAS header naming this keyset hash.
- [Keyset gate in code](https://sourcify.dev/#/chain/1/address/0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324): the inbox requires a registered keyset hash for every DAS batch.

## Reviewer notes

### Mechanism

The L1 SequencerInbox (proxy 0x85ec…, implementation 0x6f2e…, Nitro) lets the rollup owner register BLS12-381 committee keysets with `setValidKeyset` (onlyRollupOwner, line 106 guard / line 824 function). Every batch posted with the DAS header (first byte 0x88, the DAS flag OR the tree flag) must name a registered keyset hash or it reverts (`NoSuchKeyset`, line 634). The contract stores the keyset and its hash; it never verifies the aggregate BLS signature itself — that check happens in the node's state transition, where a wrong signature is only challengeable on L1. The registered keyset (read from the SetValidKeyset event data, nitro format: assumedHonest u64, numKeys u64, then per key a u16 length and its bytes) is assumedHonest=1, numKeys=1, so one signature from one BLS12-381 key attests batch data; K = N + 1 − H = 1.

### Checks

- `call isValidKeysetHash(0xc2c0…cadf)` on the proxy at block 26,610,000 returns true: the committee is the live one as of the pinned block.
- `logs SetValidKeyset` in blocks 21,886,959–21,887,059 returns 1 log whose event data contains that keyset hash: the registration is real and matches the tx.
- `tx 0x61ed…773` to the proxy succeeded (the registration).
- `tx 0x3abd…82e` to the proxy succeeded: a batch posted 2026-12-12 whose calldata carries the DAS header byte 0x88, this keyset hash and a 64-byte signature — the committee is still in use.
- `source` lines 634/824/106 of the verified implementation show the keyset gate, the owner-only registration and the owner check that names who can change the committee.
- Ruled out: the implementation contains no pairing or BLS verification (no `blsVerify`, no precompile call at 0x0b/0x0c in SequencerInbox.sol) — the aggregate signature is checked off-chain in node software, so forgery is not blocked by this contract.
- The keyset bytes the `keyset-log` check returns decode as the node's `DeserializeKeyset` reads them: assumedHonest=1, numKeys=1, then one entry of u16 length 289 (a length byte, a 96-byte G1 proof of possession, a 192-byte G2 key); check `keyset-threshold` pins those bytes in the log.
- Value basis escrow: the chain's bridge escrow, 4,508,823,935 PLUME of users' bridged funds (check `escrow-balance`). PLUME, the rollup's own token, is not in tools/tokens.json, so value.usd prices it at $0; the inbox holds nothing itself.
- Who can change the committee: `rollup()` at the block is 0x4ed3f488…, owned by 0xd688dabd…, a 2,147-byte Nitro UpgradeExecutor that the registration tx drove with `executeCall(inbox, setValidKeyset(...))`; `invalidateKeysetHash` (line 843) is also onlyRollupOwner.

### History

- 2026-12-12: filed by parithosh (ai-assisted) from the DA-committee discover task (#2183), committee and usage read at block 26,610,000.
- 2026-12-13: confirmed by skylenet:T-01a26cca-0a9d-77ba-84a8-8f584e8d64ea: facts re-read at the block, value re-based to the bridge escrow.

