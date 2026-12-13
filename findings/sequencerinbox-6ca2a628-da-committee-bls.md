---
id: sequencerinbox-6ca2a628-da-committee-bls
format: 2
title: "Reya batch data rests on a one-member BLS committee quantum can forge"
status: confirmed
severity: MEDIUM
justification: BLS12-381 committee keys fall to a quantum attacker; a fix needs PQ node software and a new keyset from the owner.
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
  usd: 73891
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
    for: [evidence-3, what]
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
  - id: keyset-threshold
    logs: "0x6ca2a628fb690bd431f4aa608655ce37c66aff9d"
    topic: "0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722"
    from: 25688112
    to: 25688212
    has: "0x000000000000000100000000000000010121"
    says: the event data holds assumedHonest=1, numKeys=1 and one 289-byte key entry, a one-of-one committee (K = N + 1 - H = 1)
    for: [what, justification]
  - id: escrow-holder
    call: "0x6ca2a628fb690bd431f4aa608655ce37c66aff9d"
    fn: "bridge()(address)"
    is: "0x383c03c4eff819e73409dbc690755a9992393814"
    says: the rollup's bridge, whose escrow the value names
    for: [notes]
  - id: escrow-balance
    call: "0xca11bde05977b3631167028862be2a173976ca11"
    fn: "getEthBalance(address)(uint256)"
    args: ["0x383c03c4eff819e73409dbc690755a9992393814"]
    is: 51114842700109954267
    says: the bridge escrows 51.114843 ETH of users' bridged funds
    for: [notes]
  - id: invalidate
    source: "0xe4be5495054fe4fa4ea5972219484984927681e3"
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
  claims: "955b7eaf7e87f12704b2ad0140e7c5c975fc2c34f018a933cf75f1414a30c587"
---

## What happens

Reya posts sequencer batches as data-availability attestations under a one-member BLS12-381 committee. A quantum attacker forges that key's signature and attests fake batch data. The inbox contract checks only that the batch names a registered keyset, never the signature itself.

## Evidence

- [Keyset registration](https://etherscan.io/tx/0x4b308d22f79739982c91519aa3c52257188b47326c0826006b3d9e4b172a22a2): SetValidKeyset stores a 1-of-1 BLS committee (assumedHonest 1, numKeys 1).
- [Live batch](https://etherscan.io/tx/0x6c40544eba5dd173e0a0715beded3cdc855b30f5a61bbedc273369a442f6bf36): a batch posted 2026-12-12 carries the DAS header naming this keyset hash.
- [Keyset gate in code](https://eth.blockscout.com/address/0xe4be5495054fe4fa4ea5972219484984927681e3): the inbox requires a registered keyset hash for every DAS batch.

## Reviewer notes

### Mechanism

The L1 SequencerInbox (proxy 0x6ca2…, implementation 0xe4be…, Nitro) lets the rollup owner register BLS12-381 committee keysets with `setValidKeyset` (onlyRollupOwner, lines 106/824). Every batch posted with the DAS header (data payload starts with byte 0x88, the DAS flag OR the tree flag) must name a registered keyset hash or it reverts (`NoSuchKeyset`, line 634). The contract stores the keyset and its hash; it never verifies the aggregate BLS signature itself — that check happens in the node's state transition, where a wrong signature is only challengeable on L1. The registered keyset (read from the SetValidKeyset event data, nitro format: assumedHonest u64, numKeys u64, then per key a u16 length and its bytes) is assumedHonest=1, numKeys=1, so one signature from one BLS12-381 key attests batch data; K = N + 1 − H = 1.

### Checks

- `call isValidKeysetHash(0xc2c0…cadf)` on the proxy at block 26,610,000 returns true: the committee is the live one as of the pinned block.
- `logs SetValidKeyset` in blocks 25,688,112–25,688,212 returns 1 log whose event data contains that keyset hash: the registration is real and matches the tx.
- `tx 0x4b30…2a2` to the proxy succeeded (the registration).
- `tx 0x6c40…f36` to the proxy succeeded: a batch posted 2026-12-12 whose calldata carries the DAS header byte 0x88, this keyset hash and a 64-byte signature — the committee is still in use.
- `source` lines 634/824/106 of the verified implementation show the keyset gate, the owner-only registration and the owner check that names who can change the committee.
- Ruled out: the implementation contains no pairing or BLS verification in SequencerInbox.sol — the aggregate signature is checked off-chain in node software, so forgery is not blocked by this contract.
- The keyset bytes the `keyset-log` check returns decode as the node's `DeserializeKeyset` reads them: assumedHonest=1, numKeys=1, then one entry of u16 length 289 (a length byte, a 96-byte G1 proof of possession, a 192-byte G2 key); check `keyset-threshold` pins those bytes in the log.
- Value basis escrow: the chain's bridge escrow, 51.114843 ETH of users' bridged funds (check `escrow-balance`), priced by the ETH/USD feed at the block ($1,445.60): $73,891; the bridge also holds 1e-7 WETH, dust. The inbox holds nothing itself.
- Who can change the committee: `rollup()` at the block is 0xb55002d2…, owned by 0x07390626…, a 2,147-byte Nitro UpgradeExecutor that the registration tx drove with `executeCall(inbox, setValidKeyset(...))`; `invalidateKeysetHash` (line 843) is also onlyRollupOwner.

### History

- 2026-12-12: filed by parithosh (ai-assisted) from the DA-committee discover task (#2183), committee and usage read at block 26,610,000.
- 2026-12-13: confirmed by skylenet:T-01a26cca-0a9d-77ba-84a8-8f584e8d64ea: facts re-read at the block, value re-based to the bridge escrow.

