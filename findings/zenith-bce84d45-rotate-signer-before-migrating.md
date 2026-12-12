---
id: zenith-bce84d45-rotate-signer-before-migrating
format: 2
title: Rollup blocks stop if their sequencer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Chain 519 idle since host block 24,944,209; a sequencer moving to real code stops it; the admin Safe
  can add a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbce84d45d7be8859bcbd838d4a7b3448b55e6869'
  name: Zenith
  project: init4
  code: verified
  code_url: https://etherscan.io/address/0xbce84d45d7be8859bcbd838d4a7b3448b55e6869#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve a new sequencer key with addSequencer, and remove the old one, before a sequencer's account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xbce84d45d7be8859bcbd838d4a7b3448b55e6869'
  file: src/Zenith.sol
  line: 111
  has: address sequencer = ecrecover(blockCommit, v, r, s);
  says: submitBlock recovers the header's signer with the ecrecover builtin
  for:
  - evidence-1
  - justification
  - what
- id: guard
  source: '0xbce84d45d7be8859bcbd838d4a7b3448b55e6869'
  file: src/Zenith.sol
  line: 114
  has: if (sequencer == address(0) || !isSequencer[sequencer]) revert BadSignature(sequencer);
  says: a zero recovery or a signer not in isSequencer reverts with BadSignature
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0xbce84d45d7be8859bcbd838d4a7b3448b55e6869'
  file: src/Zenith.sol
  lines:
  - 76
  - 81
  has: if (msg.sender != sequencerAdmin) revert OnlySequencerAdmin();
  says: addSequencer, callable only by sequencerAdmin, marks a new sequencer as approved
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0xbce84d45d7be8859bcbd838d4a7b3448b55e6869'
  file: src/Zenith.sol
  lines:
  - 87
  - 92
  has: delete isSequencer[sequencer];
  says: removeSequencer, callable only by sequencerAdmin, removes a sequencer
  for:
  - action
  - evidence-2
- id: admin
  call: '0xbce84d45d7be8859bcbd838d4a7b3448b55e6869'
  fn: sequencerAdmin()(address)
  is: '0x00d9b38f71d319923b4bfb008febf78f2bf5c3dd'
  says: the sequencer admin is 0x00d9…c3dd
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x00d9b38f71d319923b4bfb008febf78f2bf5c3dd'
  fn: getThreshold()(uint256)
  is: '2'
  says: the admin is a Safe that needs 2 owner signatures
  for:
  - evidence-2
  - justification
  - what
- id: isseq
  call: '0xbce84d45d7be8859bcbd838d4a7b3448b55e6869'
  fn: isSequencer(address)(bool)
  args:
  - '0xbd4e433e6bf152df40ce001de6b039c55a07dbd8'
  is: 'true'
  says: sequencer 0xbd4e…dbd8 is approved at the block
  for:
  - evidence-2
- id: seqcode
  code: '0xbd4e433e6bf152df40ce001de6b039c55a07dbd8'
  is: empty
  says: sequencer 0xbd4e…dbd8 holds no code
  for:
  - evidence-2
- id: last
  call: '0xbce84d45d7be8859bcbd838d4a7b3448b55e6869'
  fn: lastSubmittedAtBlock(uint256)(uint256)
  args:
  - '519'
  is: '24944209'
  says: the last block for rollup chain 519 was recorded at host block 24,944,209
  for:
  - evidence-2
  - justification
- id: lasttx
  tx: '0x847296a39a06524327b617ab4bcb8273c0db7df3ce9c08e633be4774c7f7da5d'
  to: '0xbce84d45d7be8859bcbd838d4a7b3448b55e6869'
  ok: true
  says: transaction 0x8472…da5d called submitBlock here and succeeded
  for:
  - evidence-2
- id: lastlog
  logs: '0xbce84d45d7be8859bcbd838d4a7b3448b55e6869'
  topic: '0xfe642e465ceaeb1c7f4cedaee76e84b12970fe1546683f8758525b3a0e2b4442'
  from: 24944209
  to: 24944209
  has: bd4e433e6bf152df40ce001de6b039c55a07dbd8
  says: the BlockSubmitted event at block 24,944,209 names sequencer 0xbd4e…dbd8 as the signer
  for:
  - evidence-2
- id: zero
  call: '0xbce84d45d7be8859bcbd838d4a7b3448b55e6869'
  data: '0x88b673d300000000000000000000000000000000000000000000000000000000000002070000000000000000000000000000000000000000000000000000000001936d570000000000000000000000000000000000000000000000000000000001c9c38000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x9a7d38d90000000000000000000000000000000000000000000000000000000000000000'
  says: a submitBlock for the current host block whose signature recovers zero reverts with BadSignature(0x0)
  for:
  - what
- id: team
  source: '0xbce84d45d7be8859bcbd838d4a7b3448b55e6869'
  file: src/Zenith.sol
  line: 131
  has: '"init4.sequencer.v0",'
  says: the signed commitment is tagged init4.sequencer.v0, naming init4
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-bce84d45, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title and justification: the rollup is dormant. lastSubmittedAtBlock(519) is host block 24,944,209
    (23 April 2026), and this address has emitted no log since, so no block for any chain and no sequencer change.
    The card speaks as if blocks were being recorded. It should state that no rollup block has been recorded since
    host block 24,944,209, and that the approved sequencer 0xbd4e…dbd8 (or any key the admin Safe approves) can
    restart it at any time. (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Zenith (init4): submitBlock records a rollup block only when ecrecover returns an approved sequencer
    (line 114 refuses zero), so a sequencer whose account takes code is refused with BadSignature(0x0). The 2-of-3
    Safe admin can add a new key. Approved sequencer 0xbd4e has no code; chain 519''s last block was at host block
    24,944,209. LOW -> INFORMATIONAL PQ-17, liveness. The refuter objected that the card read as if the rollup were
    active; I corrected the justification to say chain 519 has been idle since host block 24,944,209 (check lastSubmittedAtBlock),
    and resubmitted.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Zenith.sol:105-124 and pinned checks establish a live ECDSA-only sequencer path; the Safe can rotate keys, PQ-17 fits, and no duplicate is listed."
  claims: "de616a5279866c5369088aa33701dfa43f225e04bcdd2cbe783db0f7260b337c"
related: []
---

## What happens

Zenith records a rollup block only when an approved sequencer signs its header with ECDSA. If that sequencer's account takes real code, its signature recovers zero and its blocks are refused until the admin Safe approves a new key. An EIP-7702 delegation keeps working.

## Evidence

- [submitBlock](https://etherscan.io/address/0xbce84d45d7be8859bcbd838d4a7b3448b55e6869#code) reverts with BadSignature unless ecrecover returns a nonzero, approved sequencer.
- The [last block for chain 519](https://etherscan.io/tx/0x847296a39a06524327b617ab4bcb8273c0db7df3ce9c08e633be4774c7f7da5d) was signed by approved sequencer 0xbd4e…dbd8; a Safe needing 2 signatures adds and removes sequencers.

## Reviewer notes

### Mechanism

submitBlock (lines 105-124) first requires the header's hostBlockNumber to equal the current block, then recovers the signer of the header commitment with the ecrecover builtin, which forwards all remaining gas. It reverts with BadSignature(signer) when the recovered address is zero or not marked in isSequencer, and allows one block per rollup chain per host block. msg.sender is never read: only the sequencer's signature counts. Under EIP-8151 a sequencer whose account has real code recovers zero, so the call reverts with BadSignature(0x0), as a simulated call with a signature that recovers zero shows at the block. addSequencer and removeSequencer (lines 76-92) set isSequencer and can be called only by sequencerAdmin, an immutable set at deployment: the Safe 0x00d9…c3dd, whose getThreshold reads 2. At the block, sequencer 0xbd4e…dbd8 is approved and its account holds no code; it signed the last block for rollup chain 519, recorded at host block 24,944,209 by transaction 0x8472…da5d. The signed path is live: its only guards are the host block number, the sequencer list and the one-block-per-host-block rule.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a sequencer with real code: submitBlock has none (lines 105-124).
- Ruled out: a direct call by the sequencer: submitBlock never reads msg.sender, so the signature is the only way in.
- Ruled out: a rechecked signature: the header must name the current host block (line 107), so a signature is checked in the same block it is used and nobody holds an older one that a migration voids.
- Ruled out: a fixed gas amount: the ecrecover builtin forwards all remaining gas.
- Ruled out: a closed path: sequencerAdmin is a Safe with threshold 2 and sequencer 0xbd4e…dbd8 is approved at the block.
- Ruled out: an unused implementation: the address is not a proxy, holds its own sequencer list and recorded blocks itself.
- Ruled out: other approved sequencers and rollup chains were not enumerated: their SequencerSet and BlockSubmitted logs need a wider scan than allowed; the card names only the sequencer read at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
