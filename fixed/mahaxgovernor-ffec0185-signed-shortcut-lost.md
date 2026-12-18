---
id: mahaxgovernor-ffec0185-signed-shortcut-lost
format: 2
title: MAHAX governor voters whose accounts take real code lose the signed ballot
status: confirmed
severity: INFORMATIONAL
justification: A voter loses only the signed ballot, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  name: MAHAXGovernor
  project: mahadao
  code: verified
  code_url: https://etherscan.io/address/0xffec018583152ab5f056c5323f1f68b701bf1bc5#code
  copies: 2
  family: 50ebc0d4f4136b9ded28c9075abf20c4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters that castVoteBySig stops once their account takes real code; a direct castVote call keeps working.
evidence_level: source
checks:
- id: bysig-selector
  selector: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  says: the deployed code has the signed ballot
  for:
  - action
  - what
- id: bysig-ext-selector
  selector: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  fn: castVoteWithReasonAndParamsBySig(uint256,uint8,string,bytes,uint8,bytes32,bytes32)
  says: the deployed code has the extended signed ballot
  for:
  - notes
- id: direct-selector
  selector: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  fn: castVote(uint256,uint8)
  says: the deployed code has the direct vote
  for:
  - action
  - evidence-2
  - what
- id: direct-params-selector
  selector: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  fn: castVoteWithReasonAndParams(uint256,uint8,string,bytes)
  says: the deployed code has the direct vote with reason and params
  for:
  - notes
- id: no-erc1271
  selector: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the deployed code has no ERC-1271 isValidSignature
  for:
  - what
- id: bysig-recover
  source: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 453
  - 458
  has: address voter = ECDSA.recover(
  says: the signed ballot recovers the voter with ECDSA over the ballot hash
  for:
  - evidence-1
  - justification
  - what
- id: bysig-casts-recovered
  source: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 459
  has: return _castVote(proposalId, voter, support, "");
  says: 'the vote is cast for the recovered address: whoever signs is the voter'
  for:
  - evidence-1
  - what
- id: bysig-ext
  source: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 474
  - 491
  has: address voter = ECDSA.recover(
  says: the extended signed ballot recovers the voter the same way and casts for it
  for:
  - justification
- id: ecrecover-raw
  source: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile called with (v, r, s)
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-zero
  source: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 171
  has: if (signer == address(0))
  says: a recovery that returns nothing is treated as an invalid signature and reverts
  for:
  - what
- id: direct-vote
  source: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 413
  - 417
  has: address voter = _msgSender();
  says: the direct vote takes the voter from the caller, with no signature
  for:
  - evidence-2
  - justification
  - what
- id: direct-params
  source: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 433
  - 441
  has: address voter = _msgSender();
  says: the direct vote with reason and params takes the voter from the caller too
  for:
  - notes
- id: registry-names-other
  call: '0x2684861ba9dada685a11c4e9e5aed8630f08afe0'
  fn: governor()(address)
  is: '0xe7D23C2B3E9148c46ceC796F018842ab72D5867F'
  says: the registry the governor reads names another address as its governor
  for:
  - what
- id: no-proposer-role
  call: '0xd9333e02a4d85611d0f0498b858b2ae3c29de6fb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  is: false
  says: the governor holds no proposer role on its timelock
  for:
  - what
- id: queue-reverts
  call: '0xd9333e02a4d85611d0f0498b858b2ae3c29de6fb'
  fn: scheduleBatch(address[],uint256[],bytes[],bytes32,bytes32,uint256)
  args:
  - - '0x608917F8392634428Ec71C6766F3eC3f5cc8f421'
  - - 0
  - - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 1036800
  from: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  reverts_with: 'AccessControl: account 0xffec018583152ab5f056c5323f1f68b701bf1bc5 is missing role 0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  says: 'a queue call from the governor to its timelock reverts: a passed proposal cannot be scheduled'
  for:
  - what
- id: proposer-at-deploy
  logs: '0xd9333e02a4d85611d0f0498b858b2ae3c29de6fb'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x00000000000000000000000067c569f960c1cc0b9a7979a851f5a67018c5a3b0'
  from: 15373067
  to: 15373067
  count: 1
  says: at its deployment the timelock granted its proposer role to 0x67c569f960c1cc0b9a7979a851f5a67018c5a3b0,
    not to the governor
  for:
  - notes
- id: proposer-gone
  call: '0xd9333e02a4d85611d0f0498b858b2ae3c29de6fb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x67c569f960c1cc0b9a7979a851f5a67018c5a3b0'
  is: false
  says: the deployment-time proposer holds the role no longer
  for:
  - notes
- id: weight-staker
  call: '0x2684861ba9dada685a11c4e9e5aed8630f08afe0'
  fn: staker()(address)
  is: '0x608917F8392634428Ec71C6766F3eC3f5cc8f421'
  says: the registry names this staking token as the source of voting weight
  for:
  - notes
- id: weight-votes
  source: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  file: contracts/MAHAXGovernor.sol
  line: 54
  has: IVotes(registry.staker()).getPastVotes(account, blockNumber)
  says: the vote weight is the staking token's past votes at the vote's snapshot
  for:
  - notes
- id: domain
  call: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  fn: name()(string)
  is: MAHAXGovernor
  says: the ballots sign over this governor's EIP-712 domain
  for:
  - notes
- id: domain-version
  call: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  fn: version()(string)
  is: '1'
  says: the EIP-712 domain version is 1
  for:
  - notes
- id: typehash
  call: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  fn: BALLOT_TYPEHASH()(bytes32)
  is: '0x150214d74d59b7d1e90c73fc22ef3d991dd0a76b046543d4d80ab92d2a50328f'
  says: the on-chain ballot type hash
  for:
  - notes
- id: project
  source: '0xffec018583152ab5f056c5323f1f68b701bf1bc5'
  file: contracts/MAHAXGovernor.sol
  line: 12
  has: security@mahadao.com
  says: the verified source names mahadao.com as the security contact
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xffec0185, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-123, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The second MAHAX governor copy: its signed ballots count for whoever ecrecover recovers, so a
    voter whose account takes real code loses the signed ballot while direct castVote and an EIP-7702 delegation
    keep working; no ERC-1271 selector in the code. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as
    a migration notice. The card states the copy''s retirement as read: the registry names the other already-filed
    copy (0xe7d23c2b) as its governor, this address holds no proposer role on its timelock, and its scheduleBatch
    queue call reverts with the AccessControl error. As the reader''s correction at settle I removed the draft''s
    two open questions from the card - whether any ballot was ever cast (a whole-life log scan) and whether any
    address still holds the timelock''s proposer role (the deployment-time holder does not) - both back no card
    sentence and stay noted on the task. Author and refuter agree.'
- who: "reader-123"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: castVoteBySig recovers via ECDSA.recover/ecrecover (Governor.sol:453-459, ECDSA.sol:169-171), the direct castVote survives, and all re-run node checks returned ok."
  claims: "c6b1dfa645385100bca22153916019f3c1155d34d1423fe7427f2442da5b6388"
related: []
---

## What happens

The governor counts a signed ballot for whoever signs it. A voter whose account takes real code loses the signed ballot; an EIP-7702 delegation keeps working, and the direct call still works. The registry names another governor, and a proposal passed on this one cannot be queued on its timelock.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xffec018583152ab5f056c5323f1f68b701bf1bc5#code) recovers the voter with ECDSA over the ballot hash, and casts the vote for that recovered address.
- [castVote](https://etherscan.io/address/0xffec018583152ab5f056c5323f1f68b701bf1bc5#code) takes the voter from the caller, so the direct call needs no signature.

## Reviewer notes

### Mechanism

propose starts a proposal; its ballots are cast either directly (castVote, castVoteWithReason, castVoteWithReasonAndParams take the voter from msg.sender) or by signature (castVoteBySig, castVoteWithReasonAndParamsBySig recover it with ECDSA.recover over the EIP-712 ballot hash of the domain MAHAXGovernor version 1). _castVote requires the proposal active, weighs the recovered address through IVotes(registry.staker()).getPastVotes at the vote's snapshot block, and counts the ballot for that address: whoever signs is the voter. Under EIP-8151 the ecrecover precompile returns nothing for an account holding real code, ECDSA.recover treats address(0) as an invalid signature, and the signed call reverts; an EIP-7702 delegation still recovers, and the direct call from the account itself needs no signature. The deployed code has no ERC-1271 isValidSignature, so a voter with code is never asked through it. A passed proposal reaches the timelock only through queue, which calls timelock.scheduleBatch, a call the timelock gates on its proposer role. At the block the governor holds none: the schedule call from the governor reverts with the AccessControl error, and the role went at the timelock's deployment to 0x67c569f960c1cc0b9a7979a851f5a67018c5a3b0, which holds it no longer. The registry, whose staker weighs the votes, names 0xe7d23c2b3e9148c46cec796f018842ab72d5867f as its governor instead.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path that would keep a voter with code working: the isValidSignature(bytes,bytes) selector is absent from the deployed code.
- Ruled out: use of this address: no VoteCast or ProposalCreated event in ten sampled 2,000-block windows across its life, and the dossier carries no use leads; whether any ballot was ever cast here stays open (questions).
- Ruled out: a second use of a signature in the code: only the two ballot functions recover; the timelock control and the settings extensions compare addresses and counters.
- Ruled out: a replay of a real transaction through this contract: the dossier's scan holds none, so none is cited.
- Ruled out: holds: the scaffold read 0.00 ETH and no priced tokens; no holding claim is made beyond that read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
