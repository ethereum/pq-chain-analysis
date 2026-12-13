---
id: sequencerinbox-661b39a5-da-committee-bls
format: 2
title: "LaserNet batch data rests on a one-member BLS committee quantum can forge"
status: confirmed
severity: MEDIUM
justification: BLS12-381 committee keys fall to a quantum attacker; a fix needs PQ node software and a new keyset from the owner.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-11
block: 26610000
contract:
  address: '0x661b39a5eb200dfcbb436d98453bdbf88da02aa1'
  name: SequencerInbox
  project:
  label:
  code: verified
  code_url: https://sourcify.dev/#/chain/1/address/0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324
  proxy_of: '0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324'
  copies:
  upgradeable: yes
  admin: '0xf815c4c8a671395daf5706dcb917cfa60de7b3f9'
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
    call: "0x661b39a5eb200dfcbb436d98453bdbf88da02aa1"
    fn: "isValidKeysetHash(bytes32)(bool)"
    args: ["0xc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"]
    is: true
    says: this committee is the live one at the pinned block
    for: [what]
  - id: keyset-tx
    tx: "0x271bfbb1c87f9d1320075778784d4b4fbaa2c2dcec01442fab58f9eff42b6f68"
    to: "0x0f8cf337d5a0a45e61559f6ab1999ff8aa0eacd5"
    ok: true
    says: the keyset registration transaction succeeded
    for: [evidence-1]
  - id: keyset-log
    logs: "0x661b39a5eb200dfcbb436d98453bdbf88da02aa1"
    topic: "0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722"
    from: 22045816
    to: 22045916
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
    tx: "0x4a60ff5654b75121888bfd252aa49f0ca583c27aedc4cfc6c0715c527736510c"
    to: "0x661b39a5eb200dfcbb436d98453bdbf88da02aa1"
    ok: true
    says: batches are still posted through this inbox in December 2026
    for: [evidence-2]
  - id: keyset-threshold
    logs: "0x661b39a5eb200dfcbb436d98453bdbf88da02aa1"
    topic: "0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722"
    from: 22045816
    to: 22045916
    has: "0x000000000000000100000000000000010121"
    says: the event data holds assumedHonest=1, numKeys=1 and one 289-byte key entry, a one-of-one committee (K = N + 1 - H = 1)
    for: [what, justification]
  - id: escrow-holder
    call: "0x661b39a5eb200dfcbb436d98453bdbf88da02aa1"
    fn: "bridge()(address)"
    is: "0x1eee9b9f024188e54930d2927d7a28e66e7649a7"
    says: the rollup's bridge, whose escrow the value names
    for: [notes]
  - id: escrow-balance
    call: "0x84ca8bc7997272c7cfb4d0cd3d55cd942b3c9419"
    fn: "balanceOf(address)(uint256)"
    args: ["0x1eee9b9f024188e54930d2927d7a28e66e7649a7"]
    is: 5063058883301371318206785
    says: the bridge escrows 5,063,059 DIA, the rollup's own token, at 18 decimals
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
  claims: "3dc6a5bd1c289c7eabb5c026caae1363ebd290a32800712aeef1f2b52a0bec9b"
---

## What happens

LaserNet posts sequencer batches as data-availability attestations under a one-member BLS12-381 committee. A quantum attacker forges that key's signature and attests fake batch data. The inbox contract checks only that the batch names a registered keyset, never the signature itself.

## Evidence

- [Keyset registration](https://etherscan.io/tx/0x271bfbb1c87f9d1320075778784d4b4fbaa2c2dcec01442fab58f9eff42b6f68): SetValidKeyset stores a 1-of-1 BLS committee (assumedHonest 1, numKeys 1).
- [Live batch](https://etherscan.io/tx/0x4a60ff5654b75121888bfd252aa49f0ca583c27aedc4cfc6c0715c527736510c): a batch posted 2026-12-12 carries the DAS header naming this keyset hash.
- [Keyset gate in code](https://sourcify.dev/#/chain/1/address/0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324): the inbox requires a registered keyset hash for every DAS batch.

## Reviewer notes

### Mechanism

The L1 SequencerInbox (proxy 0x661b…, implementation 0x6f2e…, Nitro) lets the rollup owner register BLS12-381 committee keysets with `setValidKeyset` (onlyRollupOwner, lines 106/824). Every batch posted with the DAS header (data payload starts with byte 0x88, the DAS flag OR the tree flag) must name a registered keyset hash or it reverts (`NoSuchKeyset`, line 634). The contract stores the keyset and its hash; it never verifies the aggregate BLS signature itself — that check happens in the node's state transition, where a wrong signature is only challengeable on L1. The registered keyset (read from the SetValidKeyset event data, nitro format: assumedHonest u64, numKeys u64, then per key a u16 length and its bytes) is assumedHonest=1, numKeys=1, so one signature from one BLS12-381 key attests batch data; K = N + 1 − H = 1.

### Checks

- `call isValidKeysetHash(0xc2c0…cadf)` on the proxy at block 26,610,000 returns true: the committee is the live one as of the pinned block.
- `logs SetValidKeyset` in blocks 22,045,816–22,045,916 returns 1 log whose event data contains that keyset hash: the registration is real and matches the tx.
- `tx 0x271b…f68` to the proxy succeeded (the registration).
- `tx 0x4a60…10c` to the proxy succeeded: a batch posted 2026-12-12 whose calldata carries the DAS header byte 0x88, this keyset hash and a 64-byte signature — the committee is still in use.
- `source` lines 634/824/106 of the verified implementation show the keyset gate, the owner-only registration and the owner check that names who can change the committee.
- Ruled out: the implementation contains no pairing or BLS verification in SequencerInbox.sol — the aggregate signature is checked off-chain in node software, so forgery is not blocked by this contract.
- The keyset bytes the `keyset-log` check returns decode as the node's `DeserializeKeyset` reads them: assumedHonest=1, numKeys=1, then one entry of u16 length 289 (a length byte, a 96-byte G1 proof of possession, a 192-byte G2 key); check `keyset-threshold` pins those bytes in the log.
- Value basis escrow: the chain's bridge escrow, 5,063,059 DIA of users' bridged funds (check `escrow-balance`). DIA, the rollup's own token, is not in tools/tokens.json, so value.usd prices it at $0; the inbox holds nothing itself.
- Who can change the committee: `rollup()` at the block is 0x769b70b6…, owned by 0x0f8cf337…, a 2,147-byte Nitro UpgradeExecutor that the registration tx drove with `executeCall(inbox, setValidKeyset(...))`; `invalidateKeysetHash` (line 843) is also onlyRollupOwner.

### History

- 2026-12-12: filed by parithosh (ai-assisted) from the DA-committee discover task (#2183), committee and usage read at block 26,610,000.
- 2026-12-13: confirmed by skylenet:T-01a26cca-0a9d-77ba-84a8-8f584e8d64ea: facts re-read at the block, value re-based to the bridge escrow.

