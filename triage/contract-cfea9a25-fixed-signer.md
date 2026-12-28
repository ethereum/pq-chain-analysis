---
id: contract-cfea9a25-fixed-signer
format: 2
title: 'Deposited TAP locks if the pool''s fixed governance signer takes real code'
status: candidate
severity: CRITICAL
justification: 'If the fixed signer takes real code, no payout root passes; depositors can''t make it vouch and nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28'
  name: MayhemInferencePool
  code: decompiled
  code_url: code/0xde4d718457a07daf0ad9cf9bc9b0079bf633aa874340e225e5dd92b28de987e3.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x3f9404848cc6e13bdd9a59150aa8d26481566acd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 23
impact: funds-locked
unfixed: third-party
action: 'Pay depositors out before the governance signer''s account takes real code, and move to a pool whose signer can be replaced.'
evidence_level: bytecode
checks:
- id: sigcmp
  bytecode: '0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28'
  has: 000000000000000000000000199e54a7dfe9dcfd4567fd635a298e2902d0f8b36001600160a01b0316816001600160a01b031614611dbd5760405162461bcd60e51b
  says: the recovered address must equal the constant governance signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by the precompile with all gas
  for:
  - evidence-1
  - justification
  - what
- id: owngate
  bytecode: '0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28'
  has: 6000546001600160a01b03163314611296
  says: proposals require the owner in slot 0 as caller
  for:
  - what
- id: owner
  call: '0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28'
  fn: owner()(address)
  is: '0x3f9404848cc6e13bdd9a59150aa8d26481566acd'
  says: the owner is 0x3f940484...
  for:
  - what
- id: gcode
  code: '0x199e54a7dfe9dcfd4567fd635a298e2902d0f8b3'
  is: empty
  says: the governance signer has no code
  for:
  - justification
- id: gnonce
  nonce: '0x199e54a7dfe9dcfd4567fd635a298e2902d0f8b3'
  is: 0
  says: the governance signer has sent no transaction
  for:
  - justification
- id: bal
  call: '0x5e7f6e008c6d9d7ad4c7eb75bd4ce62864cc7454'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28'
  is: '2207151915080542381752'
  says: the pool holds 2,207 TAP
  for:
  - action
  - what
- id: spent
  call: '0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28'
  fn: cumulativeSpent()(uint256)
  is: '62426713350795848086'
  says: posted roots cover 62.4 TAP of spend
  for:
  - what
- id: deposited
  call: '0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28'
  fn: totalDeposited()(uint256)
  is: '2222758593418241343774'
  says: 2,222.8 TAP were deposited in all
  for:
  - what
- id: surplusfn
  bytecode: '0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28'
  has: 6000601a54601954601854601754611acd919061278c565b611ad7919061278c565b611ae1919061278c565b9050808211611af157
  says: 'a rescue is capped at the surplus: the balance minus what deposits are still owed'
  for:
  - action
- id: rescue1
  call: '0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28'
  data: '0xa01ed07e0000000000000000000000003f9404848cc6e13bdd9a59150aa8d26481566acd000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3f9404848cc6e13bdd9a59150aa8d26481566acd'
  reverts_with: exceeds surplus
  says: 'the owner cannot even propose a 1-wei rescue: the surplus is 0 at the block'
  for:
  - action
- id: "who-sends"
  tx: "0x7bd1e2f9abd6ede5d4a02ca7666e01379723d8a851cf22ae69e0fe29dd4ed956"
  to: "0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28"
  ok: true
  says: "the owner, not the key, sent this root proposal with the signature"
  for:
  - what
  - justification
  - notes
- id: "user-in"
  tx: "0x05a65c7c1238b42731b725271eb9a2b8c7ed633bfd17e05f2d042257d45fdd7d"
  to: "0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28"
  ok: true
  says: "an account that is not the owner deposited TAP"
  for:
  - notes
  - what
- id: deposits-all
  logs: "0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28"
  topic: "0xe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c"
  from: 25547000
  count: 21
  says: "21 deposits in all, up to the block"
  for: [what, justification, notes]
- id: deposits-a
  logs: "0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28"
  topic: "0xe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c"
  topics: ["0x000000000000000000000000db79386bf88d25538c0213dbf887459ff71863af"]
  from: 25547000
  count: 15
  says: "15 of them came from 0xdb79386b, which is not the owner"
  for: [what, justification, notes]
- id: deposits-b
  logs: "0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28"
  topic: "0xe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c"
  topics: ["0x00000000000000000000000048885e37a54506dc4a193cbda0b812f812f171a7"]
  from: 25547000
  count: 4
  says: "4 of them came from 0x48885e37, which is not the owner"
  for: [what, justification, notes]
- id: deposits-c
  logs: "0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28"
  topic: "0xe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c"
  topics: ["0x0000000000000000000000000afebca4008b3290565fddb508366d94144f67e6"]
  from: 25547000
  count: 2
  says: "2 of them came from 0x0afebca4, which is not the owner"
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-cfea9a25, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: rescue is capped at surplus (balance minus deposits net of slots 0x18-0x1a), 0 at the
    block; a 1-wei rescue reverts ''exceeds surplus''. The card should say the unreleased TAP can leave only through
    roots posted before migrating (capped per epoch by maxEpochDelta), not a rescue (the card was edited after this
    answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified TAP pool (2,207 TAP): posting claim roots, changing the epoch cap and rescues need
    an ECDSA signature of a governance signer fixed in the code (no code, never sent a transaction); posted roots
    cover 62.4 TAP. Re-rated HIGH to INFORMATIONAL, PQ-17. The refuter showed a rescue takes only the surplus (0
    at the block; a 1-wei rescue reverts), so the reader rewrote the action: post roots that release the deposits
    before the signer migrates. Candidate: who deposited needs the Deposit logs.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: every function that recovers the governance signer (proposeMaxEpochDelta, proposeRoot, proposeRescue: MayhemInferencePool.sol 195, 253, 395, all onlyOwner; check owngate) is sent only by the operator's owner key, which calls the governance signer's wallet first so it vouches in that transaction; claims against posted roots and burn need no signature. The name is filled from the now-verified source. Read by #3445."
related: []
---

## What happens

This pool pays deposited TAP out only against roots the owner posts with an ECDSA signature of a signer fixed in the code. If that signer takes real code, no root, cap change or rescue passes: of 2,207 TAP held, all but what posted roots cover stays locked. Nobody can make it vouch.

## Evidence

- [The pool's code](https://etherscan.io/address/0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28#code) reverts with "bad governance signature" unless the recovered address is the constant signer.

## Reviewer notes

### Mechanism

Unverified code read from the runtime and decompiler. The root proposal (0x1f27734a), the epoch-cap change (0x4d15c753) and the rescue proposal (0xa01ed07e) require the owner as caller and a signature that a shared routine recovers with the precompile (all gas) and compares with the constant 0x199e54a7... (bytes at 0x1d3e), reverting with 'bad governance signature'. Executions (0x51303620, 0xa104045e, 0x94c12786) apply them after a delay. Roots record cumulative spend, which must stay at or below total deposited; claims pay against posted roots, and withdrawOperator is capped at 15% of cumulative spend. transferOwnership refuses the governance signer as owner. The signer is a code constant; the contract is not a proxy. Who loses: whoever deposited the TAP or is owed it. The owner sends the call and can't replace the signer. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated CRITICAL: others' funds would lock for good, and no update path exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the signer: the only CALLER comparisons are with the owner in slot 0 and the pending owner; the signer is compared only with the recovered address.
- Ruled out: an ERC-1271 path: neither ERC-1271 selector is in the runtime.
- Ruled out: the signer already having code: empty account, nonce 0 at the block.
- Who deposited: three accounts, none of them the owner, sent all 2,222.8 TAP: 0xdb79386b 2,052.7, 0x48885e37 100.1 and 0x0afebca4 70.0. Whether one of them belongs to the owner's team is not established; the TAP has no price here, so `whose` stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to CRITICAL: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: the open questions were answered or stated as not established, so the card can be confirmed (#6034).
