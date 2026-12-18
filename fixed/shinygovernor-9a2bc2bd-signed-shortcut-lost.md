---
id: shinygovernor-9a2bc2bd-signed-shortcut-lost
format: 2
title: Shiny Governor votes by signature fail for voters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a voter that moves its account to real code loses vote by signature; the direct vote stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  name: ShinyGovernor
  code: verified
  code_url: https://etherscan.io/address/0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Vote with the account's own castVote call, not by signature, once that account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  file: contracts/governance/ShinyGovernor.sol
  line: 32
  has: contract ShinyGovernor is
  says: the contract is named ShinyGovernor
  for:
  - name
- id: gname
  call: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  fn: name()(string)
  is: Shiny Governor
  says: the governor's name is Shiny Governor
  for:
  - what
- id: bysig
  source: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 503
  - 508
  has: address voter = ECDSA.recover(
  says: castVoteBySig takes the voter from an ECDSA recovery of the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - justification
  - what
- id: direct
  source: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 463
  - 466
  has: address voter = _msgSender();
  says: castVote takes the voter from the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: active
  source: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 573
  has: require(state(proposalId) == ProposalState.Active
  says: a vote, by signature or direct, needs the proposal to be active
  for:
  - notes
- id: state
  call: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  fn: state(uint256)(uint8)
  args:
  - '107560267326751992800775470465034847565716126717638729535628257504895006494698'
  is: '0'
  says: the proposal created in the 2,000 blocks before the block is pending (state 0)
  for:
  - what
- id: start
  call: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  fn: proposalSnapshot(uint256)(uint256)
  args:
  - '107560267326751992800775470465034847565716126717638729535628257504895006494698'
  is: '26444311'
  says: voting on it opens at block 26,444,311, after the block
  for:
  - what
- id: sigcall
  call: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)(uint256)
  args:
  - '107560267326751992800775470465034847565716126717638729535628257504895006494698'
  - '1'
  - '28'
  - '0x81eac7b224a0698cf39247bbbe33f3160db50aa6d5de3907fc6b6b4a59169957'
  - '0x71ebf0374abee975c1bf5c4bf33fb5a9e0a317b022b7f18f6a23a8a67c6b10af'
  reverts_with: 'Governor: vote not currently active'
  says: a signature by a throwaway key recovers and reaches the active-proposal check, which refuses now
  for:
  - notes
- id: dircall
  call: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  fn: castVote(uint256,uint8)(uint256)
  args:
  - '107560267326751992800775470465034847565716126717638729535628257504895006494698'
  - '1'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  reverts_with: 'Governor: vote not currently active'
  says: the direct vote from the same account reaches the same check, which refuses now
  for:
  - notes
- id: l0
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26437000
  to: 26438999
  count: 1
  says: 'proposals created in blocks 26437000 to 26438999: 1'
  for:
  - what
- id: l1
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26435000
  to: 26436999
  count: 0
  says: 'proposals created in blocks 26435000 to 26436999: 0'
  for:
  - what
- id: l2
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26433000
  to: 26434999
  count: 0
  says: 'proposals created in blocks 26433000 to 26434999: 0'
  for:
  - what
- id: l3
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26431000
  to: 26432999
  count: 0
  says: 'proposals created in blocks 26431000 to 26432999: 0'
  for:
  - what
- id: l4
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26429000
  to: 26430999
  count: 0
  says: 'proposals created in blocks 26429000 to 26430999: 0'
  for:
  - what
- id: l5
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26427000
  to: 26428999
  count: 0
  says: 'proposals created in blocks 26427000 to 26428999: 0'
  for:
  - what
- id: l6
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26425000
  to: 26426999
  count: 0
  says: 'proposals created in blocks 26425000 to 26426999: 0'
  for:
  - what
- id: l7
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26423000
  to: 26424999
  count: 0
  says: 'proposals created in blocks 26423000 to 26424999: 0'
  for:
  - what
- id: l8
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26421000
  to: 26422999
  count: 0
  says: 'proposals created in blocks 26421000 to 26422999: 0'
  for:
  - what
- id: l9
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26419000
  to: 26420999
  count: 0
  says: 'proposals created in blocks 26419000 to 26420999: 0'
  for:
  - what
- id: l10
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26417000
  to: 26418999
  count: 0
  says: 'proposals created in blocks 26417000 to 26418999: 0'
  for:
  - what
- id: l11
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26415000
  to: 26416999
  count: 0
  says: 'proposals created in blocks 26415000 to 26416999: 0'
  for:
  - what
- id: l12
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26413000
  to: 26414999
  count: 0
  says: 'proposals created in blocks 26413000 to 26414999: 0'
  for:
  - what
- id: l13
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26411000
  to: 26412999
  count: 0
  says: 'proposals created in blocks 26411000 to 26412999: 0'
  for:
  - what
- id: l14
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26409000
  to: 26410999
  count: 0
  says: 'proposals created in blocks 26409000 to 26410999: 0'
  for:
  - what
- id: l15
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26407000
  to: 26408999
  count: 0
  says: 'proposals created in blocks 26407000 to 26408999: 0'
  for:
  - what
- id: l16
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26405000
  to: 26406999
  count: 0
  says: 'proposals created in blocks 26405000 to 26406999: 0'
  for:
  - what
- id: l17
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26403000
  to: 26404999
  count: 0
  says: 'proposals created in blocks 26403000 to 26404999: 0'
  for:
  - what
- id: l18
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26401000
  to: 26402999
  count: 0
  says: 'proposals created in blocks 26401000 to 26402999: 0'
  for:
  - what
- id: l19
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26399000
  to: 26400999
  count: 0
  says: 'proposals created in blocks 26399000 to 26400999: 0'
  for:
  - what
- id: l20
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26397000
  to: 26398999
  count: 0
  says: 'proposals created in blocks 26397000 to 26398999: 0'
  for:
  - what
- id: l21
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26395000
  to: 26396999
  count: 0
  says: 'proposals created in blocks 26395000 to 26396999: 0'
  for:
  - what
- id: l22
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26393000
  to: 26394999
  count: 0
  says: 'proposals created in blocks 26393000 to 26394999: 0'
  for:
  - what
- id: l23
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26391000
  to: 26392999
  count: 0
  says: 'proposals created in blocks 26391000 to 26392999: 0'
  for:
  - what
- id: l24
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26389000
  to: 26390999
  count: 0
  says: 'proposals created in blocks 26389000 to 26390999: 0'
  for:
  - what
- id: l25
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26387000
  to: 26388999
  count: 0
  says: 'proposals created in blocks 26387000 to 26388999: 0'
  for:
  - what
- id: l26
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26385000
  to: 26386999
  count: 0
  says: 'proposals created in blocks 26385000 to 26386999: 0'
  for:
  - what
- id: l27
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26383000
  to: 26384999
  count: 0
  says: 'proposals created in blocks 26383000 to 26384999: 0'
  for:
  - what
- id: l28
  logs: '0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26381000
  to: 26382999
  count: 0
  says: 'proposals created in blocks 26381000 to 26382999: 0'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9a2bc2bd, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the author''s log checks cover 58,000 blocks (26,381,000 to 26,438,999), not 60,000;
    the card should say 58,000 or that a proposal stays open at most 57,600 blocks (delay 7,200 + period 50,400)
    (the card was edited after this answer)'
- who: reader-87, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: castVoteBySig recovers the voter with ECDSA, castVote uses the caller; dormant
    (the only proposal in the 58,000 blocks covered is pending). Reader correction after the refuter''s objection
    (disagree): the card said 60,000 blocks but the logs cover 29 windows of 2,000 blocks (58,000), now stated as
    58,000; refuter answer kept as refute-before-edit.json.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers voter via ECDSA.recover (Governor.sol:503-508, ecrecover at ECDSA.sol:139); castVote uses _msgSender (463-466); pending proposal, dormant state read."
  claims: "f1dda609448937a93d05d651278d887d0ab0343183d1b85957f4e1fd5cf8ec2b"
related: []
---

## What happens

Shiny Governor counts a signed vote for whoever the signature recovers to. A voter whose account takes real code stops being recovered, so its signed votes fail; its direct vote stays. No vote is open at the block: the only proposal made in the 58,000 blocks before it is still pending.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x9a2bc2bdca7c2a311f5f8a3b3ef00bfbc25b1582#code) recovers the voter with ECDSA; castVote uses the caller.

## Reviewer notes

### Mechanism

bysig: castVoteBySig recovers the voter with ECDSA. ecr: the recovery calls ecrecover. direct: castVote uses the caller. active: both reach the active check. sigcall and dircall: both reach it and are refused now. state and start: the proposal read is pending until its start. l0 to l28: one proposal made in the blocks covered.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The path is dormant, not closed: state and start show the proposal read opens later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
