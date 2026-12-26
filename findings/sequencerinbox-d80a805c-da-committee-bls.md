---
id: sequencerinbox-d80a805c-da-committee-bls
format: 2
title: "SX Network batches rest on a one-of-two BLS committee quantum can forge"
status: confirmed
severity: LOW
justification: "A forged committee key hides the chain's data; the rollup's owner can end the committee path with one setting."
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
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Invalidate the keyset with invalidateKeysetHash before any attack, and make the batch poster send its data in calldata."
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
    for: [evidence-3, what]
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
  - id: keyset-threshold
    logs: "0xd80a805c86c14c879420ec6acb366d04d318fc0c"
    topic: "0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722"
    from: 26344330
    to: 26344430
    has: "0x000000000000000200000000000000020121"
    says: the event data holds assumedHonest=2, numKeys=2 and two 289-byte key entries, a one-of-two committee (K = N + 1 - H = 1)
    for: [what, justification]
  - id: escrow-holder
    call: "0xd80a805c86c14c879420ec6acb366d04d318fc0c"
    fn: "bridge()(address)"
    is: "0xa104c0426e95a5538e89131dbb4163d230c35f86"
    says: the rollup's bridge, whose escrow the value names
    for: [notes]
  - id: escrow-balance
    call: "0xbe9f61555f50dd6167f2772e9cf7519790d96624"
    fn: "balanceOf(address)(uint256)"
    args: ["0xa104c0426e95a5538e89131dbb4163d230c35f86"]
    is: 894573788513408363770714466
    says: the bridge escrows 894,573,789 SX, the rollup's own token, at 18 decimals
    for: [notes]
  - id: invalidate
    source: "0xaed84b70be8117112a5aa0d93a7fbff463a03b18"
    file: src/bridge/SequencerInbox.sol
    line: 770
    has: "function invalidateKeysetHash(bytes32 ksHash) external onlyRollupOwner {"
    says: the rollup owner can also invalidate a registered keyset
    for: [action]
  - id: switch
    call: "0xd80a805c86c14c879420ec6acb366d04d318fc0c"
    data: "0x84420860a75212779a97c6923f914d96c5391390063dc940f0324398c52f74736ec544aa"
    from: "0x44ec40d86b4643bd5110ed07be188f8473ad2d3a"
    is: "0x"
    says: "the rollup's owner can invalidate the committee's keyset at the block"
    for: [justification, action, what, evidence-3]
  - id: switch-other
    call: "0xd80a805c86c14c879420ec6acb366d04d318fc0c"
    data: "0x84420860a75212779a97c6923f914d96c5391390063dc940f0324398c52f74736ec544aa"
    from: "0x1111111111111111111111111111111111111111"
    reverts: true
    says: "another account cannot"
    for: [notes]
  - id: poster
    call: "0xd80a805c86c14c879420ec6acb366d04d318fc0c"
    fn: "isBatchPoster(address)(bool)"
    args: ["0x2ea9bb3d1022b8e63366ae3ea48ada4e2cd2ac46"]
    is: true
    says: "this account posts the batches"
    for: [what, notes]
  - id: poster-key
    code: "0x2ea9bb3d1022b8e63366ae3ea48ada4e2cd2ac46"
    is: "empty"
    says: "the batch poster is an account without code, so an ECDSA key"
    for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: the live keyset, its decoded one-of-two threshold, the owner-only set and invalidate paths and the December batch re-read at the block settle every claim"
  claims: "86e20b47424fe46bb353658b13a90a56e8658eb82ae419e7aa4a3edc45ebb15e"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show a live 1-of-2 BLS keyset (assumedHonest 2) on SX's inbox gated by NoSuchKeyset, an ECDSA poster, and owner invalidation; no other card covers this address."
  claims: "8a3d2a903cb5ac2c5b7620dcdbd3bb07f6b7a00690c0646817ecda35bbe8c4da"
---

## What happens

SX Network posts its batch data as votes of a two-member BLS12-381 committee; one vote suffices. A quantum attacker with either member's key and the batch poster's can post a vote for data nobody has, and withdrawals would then stop. The owner can end this with one call, if it comes first.

## Evidence

- [Keyset registration](https://etherscan.io/tx/0xdd3f0d62efbf37a0169d2547ff5ae87edda463b5421f9706ce7d265cb3efa864): SetValidKeyset stores a 1-of-2 BLS committee (assumedHonest 2, numKeys 2).
- [Live batch](https://etherscan.io/tx/0xdf95b05910381783e0193451aefdc8d8aa2d6e85a641376119da2eeeea99d76b): a batch posted 2026-12-12 carries the DAS header naming this keyset hash.
- In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/f92b59b28ca29f79a7ebf16bc7ccb555b6c09e3b/keyset-switch/README.md), the [inbox](https://etherscan.io/address/0xd80a805c86c14c879420ec6acb366d04d318fc0c#code) took a vote for invented data. After the owner's call it refused every vote, still took data in calldata, and withdrawals still paid.

## Reviewer notes

### Mechanism

The L1 SequencerInbox (proxy 0xd80a…, implementation 0xaed84…, an older Nitro build) lets the rollup owner register BLS12-381 committee keysets with `setValidKeyset` (onlyRollupOwner, lines 99/751). Every batch posted with the DAS header (data payload starts with byte 0x88) must name a registered keyset hash or it reverts (`NoSuchKeyset`, line 598). The contract stores the keyset and its hash; it never verifies the aggregate BLS signature itself — that check happens in the node's state transition, where a wrong signature is only challengeable on L1. The registered keyset (read from the SetValidKeyset event data, nitro format: assumedHonest u64, numKeys u64, then per key a u16 length and its bytes) is assumedHonest=2, numKeys=2, so one signature from either of two BLS12-381 keys attests batch data; K = N + 1 − H = 1.

### Checks

- Ruled out: the implementation contains no pairing or BLS verification in SequencerInbox.sol — the aggregate signature is checked off-chain in node software, so forgery is not blocked by this contract.
- Value basis escrow: the chain's bridge escrow, 894,573,789 SX of users' bridged funds (check `escrow-balance`). SX, the rollup's own token, is not in tools/tokens.json, so value.usd prices it at $0; the inbox holds nothing itself.
- Who can change the committee: `rollup()` at the block is 0x36c6c69a…, owned by 0x44ec40d8…, a 2,147-byte Nitro UpgradeExecutor; the registration tx was a Safe (0xa4c325e2…, `execTransaction`) driving it with `executeCall(inbox, setValidKeyset(...))`. `invalidateKeysetHash` (line 770) is also onlyRollupOwner.
- Fork run at block 26,700,000: before the owner's invalidateKeysetHash the inbox took a vote for invented data from the batch poster 0x2ea9bb3d; after it, NoSuchKeyset. Data in calldata still landed, and a withdrawal under a root written into the Outbox for the test still paid.
- The guards: a forger also needs the batch poster's key, a plain ECDSA account. The owner's call must come before an attack: a vote already accepted stays in the chain's history.
- The fallback step: the operator then has its poster send data in calldata, its own configuration. Withdrawals wait for the next such batch; nothing is stranded for good. How its node software does this was not tested.

### History

- 2026-12-12: filed by parithosh (ai-assisted) from the DA-committee discover task (#2183), committee and usage read at block 26,610,000.
- 2026-12-13: confirmed by skylenet:T-01a26cca-0a9d-77ba-84a8-8f584e8d64ea: facts re-read at the block, value re-based to the bridge escrow, an unbacked sentence removed.
- 2026-12-26: MEDIUM to LOW (the owner's census session, 2026-12-26): one operator's setting, invalidateKeysetHash, ends the committee path and strands nothing for good.
