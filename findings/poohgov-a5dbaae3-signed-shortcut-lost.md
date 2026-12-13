---
id: poohgov-a5dbaae3-signed-shortcut-lost
format: 2
title: PoohGov signed votes stop for voters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A voter loses only the signed vote; the direct vote from the voter's own account stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5dbaae3dad2784d6b61ef56f934768efe9d1336'
  name: PoohGov
  code: verified
  code_url: https://etherscan.io/address/0xa5dbaae3dad2784d6b61ef56f934768efe9d1336#code
  copies: 7
  family: dbea056befab8e3e97b6fa0c63b203ca
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Vote with a direct call from the voter's own account, not a signed vote, before moving that account to real
  code.
evidence_level: source
checks:
- id: cname
  source: '0xa5dbaae3dad2784d6b61ef56f934768efe9d1336'
  file: contracts/poohgov.sol
  line: 11
  has: contract PoohGov is Governor
  says: the contract is named PoohGov
  for:
  - name
- id: name
  call: '0xa5dbaae3dad2784d6b61ef56f934768efe9d1336'
  fn: name()(string)
  is: PoohGov
  says: the governor's name is PoohGov
  for:
  - what
- id: sig
  source: '0xa5dbaae3dad2784d6b61ef56f934768efe9d1336'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 446
  - 459
  has: address voter = ECDSA.recover(
  says: the signed vote takes the voter from an ECDSA recovery and then casts the vote for it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0xa5dbaae3dad2784d6b61ef56f934768efe9d1336'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover opcode
  for:
  - justification
  - what
- id: direct
  source: '0xa5dbaae3dad2784d6b61ef56f934768efe9d1336'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 413
  - 416
  has: address voter = _msgSender();
  says: the direct vote takes the voter from the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0xa5dbaae3dad2784d6b61ef56f934768efe9d1336'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: active
  source: '0xa5dbaae3dad2784d6b61ef56f934768efe9d1336'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 515
  - 526
  has: require(state(proposalId) == ProposalState.Active
  says: a vote is cast only while the proposal is active
  for:
  - what
- id: propose
  source: '0xa5dbaae3dad2784d6b61ef56f934768efe9d1336'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 245
  - 255
  has: getVotes(_msgSender(), block.number - 1) >= proposalThreshold()
  says: opening a proposal needs votes at or above the threshold
  for:
  - notes
- id: thr
  call: '0xa5dbaae3dad2784d6b61ef56f934768efe9d1336'
  fn: proposalThreshold()(uint256)
  is: '420690000000000000000000000000'
  says: the proposal threshold at the block
  for:
  - notes
- id: plogs
  logs: '0xa5dbaae3dad2784d6b61ef56f934768efe9d1336'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26378999
  to: 26438999
  count: 0
  says: no proposal was created in blocks 26378999 to 26438999
  for:
  - what
- id: vperiod
  call: '0xa5dbaae3dad2784d6b61ef56f934768efe9d1336'
  fn: votingPeriod()(uint256)
  is: '50400'
  says: a vote lasts 50400 blocks
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa5dbaae3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-87, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only permit or signed vote, direct call works; reader correction after
    a reviewer rejection (unproven: no live/dormant/closed statement): a state sentence was added with its checks
    (live: a valid permit executes; dormant: no ProposalCreated log in the 60,000 blocks before the block and a
    voting period of 50,400); refuter agreed on the earlier draft.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers via ECDSA (Governor.sol:446-459), castVote uses _msgSender (413-416), no 1271 selector; plogs 0 proposals in 60,000 blocks vs votingPeriod 50400 backs dormant"
  claims: "f3e88d0b57b7ee522d927b1de16b0f5c4b55a9349a6d0bcb9070750bc486afe7"
related: []
---

## What happens

PoohGov counts a vote sent by signed message or by a direct call. The signed vote never asks the voter's account, so a voter whose account takes real code loses it; the direct vote stays. Dormant: no proposal was created in the 60,000 blocks before the block, and a vote lasts 50,400 blocks.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xa5dbaae3dad2784d6b61ef56f934768efe9d1336#code) takes the voter from an ECDSA recovery of the signed message.
- [castVote](https://etherscan.io/address/0xa5dbaae3dad2784d6b61ef56f934768efe9d1336#code) takes the voter from the caller.

## Reviewer notes

### Mechanism

sig: the signed vote recovers the voter with ECDSA; rec: the library recovers with the ecrecover opcode; direct: the direct vote uses the caller; no1271: the runtime code holds no ERC-1271 selector; active and propose: a vote counts only on an active proposal, and proposing needs votes at the threshold read by thr.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: no1271 shows no isValidSignature selector in the code, and sig shows the signed vote has none.
- Ruled out: a closed path: the voting period and the proposal count are chain state a proposal can change (plogs, vperiod, active).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
