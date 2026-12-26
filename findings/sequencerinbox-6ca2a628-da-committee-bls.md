---
id: sequencerinbox-6ca2a628-da-committee-bls
format: 2
title: "Reya batch data rests on a one-member BLS committee quantum can forge"
status: confirmed
severity: LOW
justification: "A forged committee key hides the chain's data; the rollup's owner can end the committee path with one setting."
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
  code: bytecode
  code_url: https://etherscan.io/address/0xe4be5495054fe4fa4ea5972219484984927681e3#code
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
action: "Invalidate both registered keysets with invalidateKeysetHash before any attack, and make the batch poster send its data in calldata."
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
  - id: name
    source: "0xe4be5495054fe4fa4ea5972219484984927681e3"
    file: src/bridge/SequencerInbox.sol
    line: 64
    has: "contract SequencerInbox is"
    says: "the source Etherscan shows for this code, a Similar Match, names it"
    for: [name]
  - id: switch
    call: "0x6ca2a628fb690bd431f4aa608655ce37c66aff9d"
    data: "0x84420860c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"
    from: "0x07390626b8bc2c04b1d93c7d246a0629198d7868"
    is: "0x"
    says: "the rollup's owner can invalidate the committee's keyset at the block"
    for: [justification, action, what, evidence-3]
  - id: switch-other
    call: "0x6ca2a628fb690bd431f4aa608655ce37c66aff9d"
    data: "0x84420860c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"
    from: "0x1111111111111111111111111111111111111111"
    reverts: true
    says: "another account cannot"
    for: [notes]
  - id: poster
    call: "0x6ca2a628fb690bd431f4aa608655ce37c66aff9d"
    fn: "isBatchPoster(address)(bool)"
    args: ["0x312f51c032ea949b824381acb7b3f2c712593802"]
    is: true
    says: "this account posts the batches"
    for: [what, notes]
  - id: poster-key
    code: "0x312f51c032ea949b824381acb7b3f2c712593802"
    is: "empty"
    says: "the batch poster is an account without code, so an ECDSA key"
    for: [what, notes]
  - id: keyset-old
    call: "0x6ca2a628fb690bd431f4aa608655ce37c66aff9d"
    fn: "isValidKeysetHash(bytes32)(bool)"
    args: ["0x327553d670221748afdebbd9f69c2155af3a7d250cde02114be771aa303dafdd"]
    is: true
    says: "a keyset registered in March 2024 is still valid too"
    for: [what, action, notes]
  - id: switch-old
    call: "0x6ca2a628fb690bd431f4aa608655ce37c66aff9d"
    data: "0x84420860327553d670221748afdebbd9f69c2155af3a7d250cde02114be771aa303dafdd"
    from: "0x07390626b8bc2c04b1d93c7d246a0629198d7868"
    is: "0x"
    says: "the owner can invalidate that one as well"
    for: [action, notes]
  - id: shared-gen
    call: "0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4"
    fn: "isValidKeysetHash(bytes32)(bool)"
    args: ["0xc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"]
    is: true
    says: "GEN's inbox accepts the same committee's keyset"
    for: [notes]
  - id: shared-plume
    call: "0x85ec1b9138a8b9659a51e2b51bb0861901040b59"
    fn: "isValidKeysetHash(bytes32)(bool)"
    args: ["0xc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"]
    is: true
    says: "Plume's inbox accepts the same committee's keyset"
    for: [notes]
  - id: shared-lasernet
    call: "0x661b39a5eb200dfcbb436d98453bdbf88da02aa1"
    fn: "isValidKeysetHash(bytes32)(bool)"
    args: ["0xc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"]
    is: true
    says: "LaserNet's inbox accepts the same committee's keyset"
    for: [notes]
  - id: keyset-run
    ref: "https://github.com/ethereum/pq-chain-analysis/blob/f92b59b28ca29f79a7ebf16bc7ccb555b6c09e3b/keyset-switch/README.md"
    says: "the record of the fork run, with its script and output"
    for: [justification, action, evidence-3, what, notes]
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
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show a live 1-of-1 BLS keyset on Reya's inbox gated by NoSuchKeyset, an ECDSA poster, and owner invalidation of both keysets; no other card covers this address."
  claims: "58ca768ce0bda3f88febc78c8f007549d9e84e1bce2cba3e927dcd28349644c1"
---

## What happens

Reya posts its batch data as votes of a one-member BLS12-381 committee. A quantum attacker with that member's key and the batch poster's can post a vote for data nobody has, and withdrawals would then stop. The rollup's owner can end this by invalidating two keysets, if it comes first.

## Evidence

- [Keyset registration](https://etherscan.io/tx/0x4b308d22f79739982c91519aa3c52257188b47326c0826006b3d9e4b172a22a2): SetValidKeyset stores a 1-of-1 BLS committee (assumedHonest 1, numKeys 1).
- [Live batch](https://etherscan.io/tx/0x6c40544eba5dd173e0a0715beded3cdc855b30f5a61bbedc273369a442f6bf36): a batch posted 2026-12-12 carries the DAS header naming this keyset hash.
- In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/f92b59b28ca29f79a7ebf16bc7ccb555b6c09e3b/keyset-switch/README.md), the [inbox](https://etherscan.io/address/0x6ca2a628fb690bd431f4aa608655ce37c66aff9d#code) took a vote for invented data. After the owner's call it refused every vote, still took data in calldata, and withdrawals still paid.

## Reviewer notes

### Mechanism

The L1 SequencerInbox (proxy 0x6ca2…, implementation 0xe4be…, Nitro) lets the rollup owner register BLS12-381 committee keysets with `setValidKeyset` (onlyRollupOwner, lines 106/824). Every batch posted with the DAS header (data payload starts with byte 0x88, the DAS flag OR the tree flag) must name a registered keyset hash or it reverts (`NoSuchKeyset`, line 634). The contract stores the keyset and its hash; it never verifies the aggregate BLS signature itself — that check happens in the node's state transition, where a wrong signature is only challengeable on L1. The registered keyset (read from the SetValidKeyset event data, nitro format: assumedHonest u64, numKeys u64, then per key a u16 length and its bytes) is assumedHonest=1, numKeys=1, so one signature from one BLS12-381 key attests batch data; K = N + 1 − H = 1.

### Checks

- Ruled out: the implementation contains no pairing or BLS verification in SequencerInbox.sol — the aggregate signature is checked off-chain in node software, so forgery is not blocked by this contract.
- Value basis escrow: the chain's bridge escrow, 51.114843 ETH of users' bridged funds (check `escrow-balance`), priced by the ETH/USD feed at the block ($1,445.60): $73,891. The inbox holds nothing itself.
- Who can change the committee: `rollup()` at the block is 0xb55002d2…, owned by 0x07390626…, a 2,147-byte Nitro UpgradeExecutor that the registration tx drove with `executeCall(inbox, setValidKeyset(...))`; `invalidateKeysetHash` (line 843) is also onlyRollupOwner.
- Fork run at block 26,700,000: before the owner's invalidateKeysetHash the inbox took a vote for invented data from the batch poster 0x312f51c0; after it, NoSuchKeyset. Data in calldata still landed, and a withdrawal under a root written into the Outbox for the test still paid.
- The guards: a forger also needs the batch poster's key, a plain ECDSA account. The owner's call must come before an attack: a vote already accepted stays in the chain's history.
- The fallback step: the operator then has its poster send data in calldata, its own configuration. Withdrawals wait for the next such batch; nothing is stranded for good. How its node software does this was not tested.
- Two keysets are valid at the block: c2c008db, in use, and 327553d6 from March 2024. The run invalidated both.
- GEN, Plume, Reya and LaserNet register the same committee keyset, so one forged member key serves all four chains.
- Implementation: only a Similar Match of 0x93dcfc7e, so code is bytecode.

### History

- 2026-12-12: filed by parithosh (ai-assisted) from the DA-committee discover task (#2183), committee and usage read at block 26,610,000.
- 2026-12-13: confirmed by skylenet:T-01a26cca-0a9d-77ba-84a8-8f584e8d64ea: facts re-read at the block, value re-based to the bridge escrow.
- 2026-12-26: MEDIUM to LOW (the owner's census session, 2026-12-26): one operator's setting, invalidateKeysetHash, ends the committee path and strands nothing for good.
