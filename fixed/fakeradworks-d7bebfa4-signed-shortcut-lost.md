---
id: fakeradworks-d7bebfa4-signed-shortcut-lost
format: 2
title: Test governor's only voter loses signed voting if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code; castVote stays open, and an EIP-7702 delegation keeps
  signing.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7bebfa4ecf5df8bf92fca35d0ce7995db2e2e96'
  name: FakeRadworks
  code: verified
  code_url: https://etherscan.io/address/0xd7bebfa4ecf5df8bf92fca35d0ce7995db2e2e96#code
  copies: 1
  upgradeable: 'no'
  admin: '0xef4b994f97092fd22b8a880c47f053910788471b'
value:
  usd: 17
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Vote with castVote from the owner account, not castVoteBySig, before or after moving that account to real
  code.
evidence_level: source
checks:
- id: bysig
  source: '0xd7bebfa4ecf5df8bf92fca35d0ce7995db2e2e96'
  file: lib/openzeppelin-contracts/contracts/governance/Governor.sol
  lines:
  - 503
  - 509
  has: address voter = ECDSA.recover(
  says: castVoteBySig counts the vote of the address ECDSA recovers from the ballot signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig2
  source: '0xd7bebfa4ecf5df8bf92fca35d0ce7995db2e2e96'
  file: lib/openzeppelin-contracts/contracts/governance/Governor.sol
  lines:
  - 524
  - 541
  has: return _castVote(proposalId, voter, support, reason, params);
  says: castVoteWithReasonAndParamsBySig does the same with a reason and params
  for:
  - what
- id: recover
  source: '0xd7bebfa4ecf5df8bf92fca35d0ce7995db2e2e96'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the voter is recovered with the ecrecover precompile, called with all gas
  for:
  - evidence-1
  - what
- id: zero
  source: '0xd7bebfa4ecf5df8bf92fca35d0ce7995db2e2e96'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 140
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns nothing is an invalid signature, and recover reverts
  for:
  - justification
  - what
- id: direct
  source: '0xd7bebfa4ecf5df8bf92fca35d0ce7995db2e2e96'
  file: lib/openzeppelin-contracts/contracts/governance/Governor.sol
  lines:
  - 463
  - 465
  has: address voter = _msgSender();
  says: castVote counts the caller's vote with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: votes-src
  source: '0xd7bebfa4ecf5df8bf92fca35d0ce7995db2e2e96'
  file: script/utils/FakeRadworks.sol
  line: 25
  has: if (account == owner) votes = 1;
  says: only the owner has voting weight
  for:
  - evidence-3
  - what
  - whose
- id: owner-src
  source: '0xd7bebfa4ecf5df8bf92fca35d0ce7995db2e2e96'
  file: script/utils/FakeRadworks.sol
  line: 9
  has: address public immutable owner = msg.sender;
  says: the owner is the deployer, fixed in the code
  for:
  - evidence-3
  - what
- id: owner
  call: '0xd7bebfa4ecf5df8bf92fca35d0ce7995db2e2e96'
  fn: owner()(address)
  args: []
  is: '0xEF4B994f97092fD22B8a880c47F053910788471b'
  says: the owner at the block
  for:
  - action
  - what
  - whose
- id: owner-eoa
  code: '0xef4b994f97092fd22b8a880c47f053910788471b'
  is: empty
  says: the owner's account has no code, so its signatures recover today
  for:
  - what
- id: votes-owner
  call: '0xd7bebfa4ecf5df8bf92fca35d0ce7995db2e2e96'
  fn: getVotes(address,uint256)(uint256)
  args:
  - '0xEF4B994f97092fD22B8a880c47F053910788471b'
  - '1'
  is: '1'
  says: the owner has one vote
  for:
  - what
  - whose
- id: votes-other
  call: '0xd7bebfa4ecf5df8bf92fca35d0ce7995db2e2e96'
  fn: getVotes(address,uint256)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  is: '0'
  says: another address has no vote
  for:
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd7bebfa4ecf5df8bf92fca35d0ce7995db2e2e96'
  is: '9486096314122345'
  says: the governor holds about 0.0095 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-d7bebfa4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FakeRadworks test governor: castVoteBySig is ECDSA-only (OZ 4.9, no 1271); castVote is direct.
    PQ-19, INFORMATIONAL from LOW. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig uses ECDSA.recover only (OZ 4.9, no 1271 selector); castVote uses _msgSender; owner immutable and live"
  claims: "7de63a8072e5ab23906fd7c683d80e99346bee7f0d257d9480400f5fa9ca8928"
related: []
---

## What happens

This test governor gives one vote to its deployer, an immutable owner, and none to anyone else. The owner can vote by an ECDSA signature anyone submits, or by calling castVote itself. If the owner's account takes real code, the signed votes fail; the direct call keeps working.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xd7bebfa4ecf5df8bf92fca35d0ce7995db2e2e96#code) counts the vote of the address ECDSA recovers; there is no ERC-1271 path.
- [castVote](https://etherscan.io/address/0xd7bebfa4ecf5df8bf92fca35d0ce7995db2e2e96#code) counts the vote of the caller and takes no signature.
- [_getVotes](https://etherscan.io/address/0xd7bebfa4ecf5df8bf92fca35d0ce7995db2e2e96#code) gives a vote only to the immutable owner.

## Reviewer notes

### Mechanism

FakeRadworks is an OpenZeppelin 4.9 Governor with simple counting. _getVotes (FakeRadworks.sol line 25) returns 1 for the immutable owner (line 9, the deployer) and 0 for everyone else; quorum is 1. castVoteBySig (Governor lines 496-509) and castVoteWithReasonAndParamsBySig (515-541) recover the voter with ECDSA.recover, which calls ecrecover with all gas (ECDSA line 139) and reverts on a zero result (lines 140-141). Under EIP-8151 the owner's signed votes therefore revert if its account has real code. castVote, castVoteWithReason and castVoteWithReasonAndParams (Governor lines 463-490) count the vote of msg.sender with no signature, so the owner keeps voting directly. The governor holds about 0.0095 ETH, which only an executed proposal can move, and proposals pass only with the owner's vote.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: OpenZeppelin 4.9 Governor's signed votes use ECDSA.recover only.
- Ruled out: a fixed gas amount: ecrecover is called from Solidity with all gas (ECDSA line 139), so nothing breaks with nobody migrating.
- Ruled out: the key state: owner() is an EOA with no code and nonce 2653 at the block, so the signed path can still succeed today.
- Ruled out: a separate forwarder or implementation: the recovery is in this address's own code (inherited Governor); it is not a proxy.
- Ruled out: copies: the dossier lists none; the family has one address, this one.
- Ruled out: an upgrade path: no proxy and no admin function beyond governance itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
