---
id: alpsdaoproxy-40a113d1-signed-shortcut-lost
format: 2
title: Alps DAO voters lose signed votes once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed votes fail for a voter whose account takes real code; voting by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40a113d1ffec298a95969eca1d8a52261a10dc53'
  name: AlpsDAOProxy
  code: verified
  code_url: https://etherscan.io/address/0x417a441ff4894ac0ee2cb854583df2206527caa7#code
  proxy_of: '0x417a441ff4894ac0ee2cb854583df2206527caa7'
  copies: 2
  family: d1ac031c3049ca9e92b40daef6104d58
  upgradeable: 'yes'
  admin: '0x4d4f73d111e43cf5864d18bc8e186de8094962b2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 33
impact: liveness
action: Tell voters whose accounts take real code to vote with castVote from their own address; their signed votes
  stop counting.
evidence_level: source
checks:
- id: sigvote
  source: '0x417a441ff4894ac0ee2cb854583df2206527caa7'
  file: contracts/governance/AlpsDAOLogicV1.sol
  lines:
  - 484
  - 486
  has: address signatory = ecrecover(digest, v, r, s);
  says: a signed vote is counted for the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x417a441ff4894ac0ee2cb854583df2206527caa7'
  file: contracts/governance/AlpsDAOLogicV1.sol
  lines:
  - 450
  - 451
  has: castVoteInternal(msg.sender, proposalId, support)
  says: castVote counts the caller's own vote without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: impl
  storage: '0x40a113d1ffec298a95969eca1d8a52261a10dc53'
  slot: '0x2'
  is: '0x000000000000000000000000417a441ff4894ac0ee2cb854583df2206527caa7'
  says: the proxy's implementation slot points at AlpsDAOLogicV1
  for:
  - evidence-1
  - proxy_of
  - what
- id: implcode
  code: '0x417a441ff4894ac0ee2cb854583df2206527caa7'
  is: contract
  says: the implementation holds code
  for:
  - proxy_of
- id: name
  call: '0x40a113d1ffec298a95969eca1d8a52261a10dc53'
  fn: name()(string)
  is: Alps DAO
  says: the governance names itself Alps DAO
  for:
  - what
- id: setimpl
  source: '0x40a113d1ffec298a95969eca1d8a52261a10dc53'
  file: contracts/governance/AlpsDAOProxy.sol
  lines:
  - 78
  - 83
  has: implementation = implementation_;
  says: the admin can replace the implementation
  for:
  - upgradeable
- id: admin
  call: '0x40a113d1ffec298a95969eca1d8a52261a10dc53'
  fn: admin()(address)
  is: '0x4d4f73d111e43cf5864d18bc8e186de8094962b2'
  says: the proxy's admin is set, to the DAO's timelock
  for:
  - upgradeable
- id: tladmin
  call: '0x4d4f73d111e43cf5864d18bc8e186de8094962b2'
  fn: admin()(address)
  is: '0x40a113d1ffec298a95969eca1d8a52261a10dc53'
  says: the timelock's admin is this governance
  for:
  - notes
- id: count
  call: '0x40a113d1ffec298a95969eca1d8a52261a10dc53'
  fn: proposalCount()(uint256)
  is: '12'
  says: twelve proposals have been made
  for:
  - notes
- id: last
  call: '0x40a113d1ffec298a95969eca1d8a52261a10dc53'
  fn: state(uint256)(uint8)
  args:
  - '12'
  is: '8'
  says: the latest proposal is in state Vetoed
  for:
  - notes
- id: no1271
  bytecode: '0x417a441ff4894ac0ee2cb854583df2206527caa7'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no1271s
  bytecode: '0x417a441ff4894ac0ee2cb854583df2206527caa7'
  has: 0b135d3f
  absent: true
  says: the implementation has no shifted ERC-1271 constant
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-40a113d1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AlpsDAO governance proxy (AlpsDAOLogicV1): castVoteBySig counts the vote of the address ecrecover
    returns, with no ERC-1271 path; a voter whose account takes real code can still vote with castVote. Votes can
    still be proposed (threshold 0). PQ-19, INFORMATIONAL. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig counts the ecrecover signatory (AlpsDAOLogicV1.sol:484-486) and castVote counts msg.sender (450-451); no ERC-1271; slot 2 and the timelock admin were read"
  claims: "9f51adb33ea9bcc5610387417a0c6266c895ddc44eb2ba553f53ab94ca3d66a0"
related: []
---

## What happens

Alps DAO's governance counts a vote the voter sends, or one signed with ECDSA and sent by anyone. A voter whose account takes real code loses the signed vote; an EIP-7702 delegation keeps working.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x417a441ff4894ac0ee2cb854583df2206527caa7#code) counts the vote of the address ecrecover returns; castVote counts the caller's own vote.

## Reviewer notes

### Mechanism

The address is a Compound-style delegator: its fallback delegatecalls the implementation stored in slot 2 (0x417a441f...). castVoteBySig (AlpsDAOLogicV1, lines 472-487) builds an EIP-712 digest of (proposalId, support), recovers the signer with ecrecover, requires it non-zero and calls castVoteInternal(signatory, ...). castVote (lines 450-452) calls castVoteInternal(msg.sender, ...), the same act without a signature. castVoteInternal requires the proposal Active and counts the voter's prior votes from the token. _setImplementation (proxy, lines 78-86) is admin only; the admin is the timelock 0x4d4f73d1..., whose own admin is this governance, so an upgrade needs a passed proposal. At the block there are 12 proposals; the latest, 12, is in state Vetoed, so no vote is open on it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig has none (lines 472-487), and the implementation's code holds neither 1626ba7e nor 0b135d3f.
- Ruled out: a fixed gas amount: the code is Solidity 0.8 and ecrecover is called with all gas; the dossier lists no replay and no fixed gas amount.
- Ruled out: unused implementation or wrong code: slot 2 of this address points at 0x417a441f..., whose verified source is AlpsDAOLogicV1, and this address answers name() as Alps DAO.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
