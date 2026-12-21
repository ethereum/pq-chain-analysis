---
id: otocogovernor-024aeddc-signed-shortcut-lost
format: 2
title: OtoCo governor voters lose signed votes once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed votes fail for a voter whose account takes real code; voting by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x024aeddcd61f0e7079f8759c402c1939ac1a3611'
  name: OtoCoGovernor
  project: otoco
  code: verified
  code_url: https://etherscan.io/address/0x06005fd505b752797a99392908efe67721c26683#code
  proxy_of: '0x06005fd505b752797a99392908efe67721c26683'
  copies: 58
  family: 80809063d4c1f1beaf447b4f4749b803
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters whose accounts take real code to vote with castVote from their own address; their signed votes
  stop counting.
evidence_level: source
checks:
- id: clone
  bytecode: '0x024aeddcd61f0e7079f8759c402c1939ac1a3611'
  has: '0x06005fd505b752797a99392908efe67721c26683'
  says: this address is a minimal proxy whose code forwards to the implementation the source was verified at
  for:
  - evidence-1
  - what
- id: sigvote
  source: '0x06005fd505b752797a99392908efe67721c26683'
  file: OtoCoGovernor.sol
  lines:
  - 1962
  - 1975
  has: address voter = ECDSA.recover(
  says: castVoteBySig is public and counts the vote for the address ECDSA recovers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x06005fd505b752797a99392908efe67721c26683'
  file: OtoCoGovernor.sol
  lines:
  - 1135
  - 1137
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: weight
  source: '0x06005fd505b752797a99392908efe67721c26683'
  file: OtoCoGovernor.sol
  line: 1171
  has: uint256 weight = getVotes(account, proposal.voteStart.getDeadline());
  says: a vote's weight is the voting token's recorded balance for the voter
  for:
  - whose
- id: company
  call: '0x024aeddcd61f0e7079f8759c402c1939ac1a3611'
  fn: name()(string)
  is: KBLRCOIN
  says: the proxy is an initialized governor named for the KBLRCOIN company
  for:
  - what
- id: token
  call: '0x024aeddcd61f0e7079f8759c402c1939ac1a3611'
  fn: token()(address)
  is: '0x4E126276bbB69888bF4657722A624F71bC2770D0'
  says: the governor counts votes from this company token
  for:
  - whose
- id: team
  ref: https://github.com/otoco-io/SmartContract/blob/56e95d2d22e3d0cd9cc11115a22d2457b044dd9e/contracts/utils/OtoCoGovernor.sol#L193
  says: OtoCo's own repository holds contracts/utils/OtoCoGovernor.sol with the same require message as the verified governor source
  for:
  - project
- id: team-source
  source: '0x06005fd505b752797a99392908efe67721c26683'
  file: OtoCoGovernor.sol
  line: 2537
  has: 'OtocoGovernor: Only manager itself could resign'
  says: the verified governor source carries the message that OtoCo's repository holds at line 193 of its OtoCoGovernor.sol
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-024aeddc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept, re-rated LOW to INFORMATIONAL under the migration-notice rubric. The OtoCo governor clone 0x024a…3611
    (45-byte minimal proxy to verified 0x0600…6683, initialized for the KBLRCOIN company, token 0x4E12…70D0 read
    at the block) takes votes by direct castVote (counts _msgSender) or by ECDSA-signed castVoteBySig; under EIP-8151
    the recovery returns address(0) for an account with real code and recover() reverts, so the voter loses only
    the signed vote — the act stays open by direct call (PQ-19). The card states the signed path is live at the
    block from the initialization read (name and token read), per verify_card step 6. My check of the card accepted
    (stamped, recorded in its reviews); my refuter agreed after 13 re-runnable checks — ERC-1271 selector absent,
    one ecrecover site, this is the clone in use — with no objections.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source settles it: castVoteBySig recovers with ECDSA, castVote stays open as the direct path, and the proxy is initialized at the block (KBLRCOIN), so the signed path is live."
  claims: "7708d2e30a7e97ab5d2558f57c79c071249e36b4b2e1ed91e4a32ed2b9cf041b"
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: project otoco is backed: OtoCo's repo at the pinned commit has the same require message at line 193; the verified source carries it at line 2537 (team-source ok); History is true."
  claims: "4dbcdeb9733582dc107208168a4d421528a2211ef88666eabbc3bc216ca0301e"
related: []
---

## What happens

The governor of the KBLRCOIN company counts a vote the voter sends from their own account, or one signed with ECDSA that anyone delivers. A voter whose account takes real code loses the signed vote; an EIP-7702 delegation keeps working.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x06005fd505b752797a99392908efe67721c26683#code) recovers the voter with ECDSA; castVote counts the caller's own vote.

## Reviewer notes

### Mechanism

castVoteBySig (lines 1962-1976) is public: it builds the EIP-712 digest of (proposalId, support), recovers the signer with ECDSA.recover and counts the vote for the recovered address through _castVote. ECDSA.recover (lines 1438-1441) calls ecrecover with no ERC-1271 branch; under EIP-8151 the recovery returns no address for an account with real code, so address(0) comes back at line 1439, recover() reverts with 'ECDSA: invalid signature', and the vote is not counted; a delegated account still recovers. castVote (lines 1135-1138) counts the caller's own vote through the same _castVote, so the same act stays open without a signature. _castVote (lines 1162-1177) requires the proposal Active and reads the voter's weight from the token's snapshot (line 1171). This address is a 45-byte minimal proxy delegating to the verified implementation 0x06005fd505b752797a99392908efe67721c26683; at block 26,438,999 it is initialized for the company named KBLRCOIN and reads votes from token 0x4E126276bbB69888bF4657722A624F71bC2770D0 (name and token read at the block).

### Checks

- Header facts: this address alone, at block 26,438,999; 58 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: the signed vote has none; the only recovery site is castVoteBySig (lines 1962-1976) and no isValidSignature selector is read anywhere in the source.
- Ruled out: an unused or retired copy: the proxy is initialized at the block (its name reads KBLRCOIN and its voting token is set), so the signed path is live here.
- Ruled out: a replay or fixed gas: the dossier lists no replay of this address and no fixed gas amount; the recovery runs with all gas.
- Ruled out: a signature checked in a later call (a voucher re-checked on chain): the signed vote is counted in the call that recovers it, so this stays a notice.
- Ruled out: a second signed path: the only signature-taking function is castVoteBySig; propose, cancel and the manager's paths check the sender, not a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: #2024: team name otoco backed: OtoCo's own repository (otoco-io/SmartContract, pinned commit) holds contracts/utils/OtoCoGovernor.sol, and the verified source of this clone's implementation carries the same require message (check team-source). The old README reference documented the contract but listed no address.
