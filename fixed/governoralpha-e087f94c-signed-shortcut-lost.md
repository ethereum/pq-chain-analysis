---
id: governoralpha-e087f94c-signed-shortcut-lost
format: 2
title: Fei governance voters whose accounts take real code lose signed voting
status: confirmed
severity: INFORMATIONAL
justification: A voter loses only the signed way, and only by moving its account to real code; the direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  name: GovernorAlpha
  project: fei-protocol
  code: verified
  code_url: https://etherscan.io/address/0xe087f94c3081e1832dc7a22b48c6f2b5faae579b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell TRIBE voters that signed voting stops once their account takes real code; a direct castVote call keeps
  working.
evidence_level: source
checks:
- id: bysig-fn
  selector: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  says: the code has the signed vote function
  for:
  - what
- id: vote-fn
  selector: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  fn: castVote(uint256,bool)
  says: the code has a direct vote call
  for:
  - what
- id: vote-body
  source: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  file: GovernorAlpha.sol
  line: 254
  has: return _castVote(msg.sender, proposalId, support);
  says: the direct call votes with the caller's own address, no signature
  for:
  - action
  - evidence-2
  - justification
- id: bysig-recover
  source: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  file: GovernorAlpha.sol
  line: 261
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signed vote recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-require
  source: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  file: GovernorAlpha.sol
  line: 262
  has: 'require(signatory != address(0), "GovernorAlpha: invalid signature");'
  says: a recovery that returns nothing fails this check and the signed vote reverts
  for:
  - what
- id: bysig-acts
  source: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  file: GovernorAlpha.sol
  line: 263
  has: return _castVote(signatory, proposalId, support);
  says: the vote is cast for the recovered signer
  for:
  - evidence-1
- id: votes-source
  source: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  file: GovernorAlpha.sol
  line: 271
  has: uint96 votes = tribe.getPriorVotes(voter, proposal.startBlock);
  says: a vote counts the voter's delegated TRIBE votes
  for:
  - what
- id: sig-reverts
  call: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  args:
  - 1
  - true
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'GovernorAlpha: invalid signature'
  says: the deployed signed vote recovers and refuses a signature that recovers nobody
  for:
  - what
- id: vote-reverts
  call: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  fn: castVote(uint256,bool)
  args:
  - 1
  - true
  reverts_with: 'GovernorAlpha: voting is closed'
  says: the deployed direct vote runs the counting path and is refused outside an active vote
  for:
  - notes
- id: no-1271
  bytecode: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: latest-state
  call: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  fn: state(uint256)(uint8)
  args:
  - 23
  is: 7
  says: the 23rd and latest proposal is in the executed state
  for:
  - evidence-3
  - what
- id: latest-proposal
  call: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  fn: proposals(uint256)(uint256,address,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - 23
  is:
  - 23
  - '0xe0ac4559739bd36f0913fb0a3f5bfc19bcbacd52'
  - 1633578823
  - 13353037
  - 13363037
  - 32335066211378055990842957
  - 0
  - false
  - true
  says: the latest proposal's execution time was 1633578823, 7 October 2021, and it is marked executed
  for:
  - what
- id: proposal-count
  call: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  fn: proposalCount()(uint256)
  is: 23
  says: 23 proposals have been created in total
  for:
  - evidence-3
- id: timelock-admin
  call: '0x639572471f2f318464dc01066a56867130e45e25'
  fn: admin()(address)
  is: '0xd51dba7a94e1adea403553a8235c302cebf41a3c'
  says: the timelock's admin is another address, not this governor
  for:
  - evidence-3
  - what
- id: admin-code
  code: '0xd51dba7a94e1adea403553a8235c302cebf41a3c'
  is: contract
  says: the address that administers the timelock holds contract code
  for:
  - what
- id: new-admin-delay
  call: '0xd51dba7a94e1adea403553a8235c302cebf41a3c'
  fn: delay()(uint256)
  is: 86400
  says: the timelock's admin is itself a timelock with a one-day delay
  for:
  - notes
- id: guardian-zero
  call: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  fn: guardian()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the guardian role is unset
  for:
  - notes
- id: tribe-addr
  call: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  fn: tribe()(address)
  is: '0xc7283b66eb1eb5fb86327f08e1b5816b0720212b'
  says: the governor counts votes on the token at this address
  for:
  - what
- id: tribe-symbol
  call: '0xc7283b66eb1eb5fb86327f08e1b5816b0720212b'
  fn: symbol()(string)
  is: TRIBE
  says: that token's symbol is TRIBE
  for:
  - what
- id: team-name
  source: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  file: GovernorAlpha.sol
  line: 9
  has: string public constant name = "Fei Governor Alpha";
  says: the contract's own name says it is Fei's governor
  for:
  - project
- id: team-config
  ref: https://github.com/fei-protocol/fei-protocol-core/blob/662cdb6cfc8da876814170803a9a80a9b61fec59/protocol-configuration/mainnetAddresses.ts#L2551
  says: Fei's own configuration names this address its governorAlpha and marks it deprecated
  for:
  - project
  - what
- id: propose-open
  source: '0xe087f94c3081e1832dc7a22b48c6f2b5faae579b'
  file: GovernorAlpha.sol
  line: 140
  has: tribe.getPriorVotes(msg.sender, sub256(block.number, 1)) > proposalThreshold()
  says: any address with more TRIBE votes than the threshold can still create a proposal here
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xe087f94c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Fei''s GovernorAlpha: castVoteBySig recovers the voter with plain ecrecover (no ERC-1271 selector)
    and requires it to equal the signer named in the ballot, while castVote reads the caller directly, so a voter
    whose account takes real code loses only the signed path. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL
    as a migration notice. Dormant, not closed: all 23 proposals finished long ago (state 7, executed 7 Oct 2021),
    the guardian is unset, the timelock''s admin is now another 1-day timelock contract, and Fei''s own config marks
    this governor Deprecated; propose stays permissionless, so the path can come back. The project name fei is backed
    by Fei''s repository naming this address governorAlpha at a pinned commit. Author and refuter agree (the refuter
    re-ran a valid EIP-712 ballot against the deployed code: it passes the signature check for a codeless signer
    and reaches ''voting is closed'', so the loss is specific to an account taking code); no correction was needed.'
- who: "reader-123"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every cited source line matches, the node re-runs back the on-chain claims, propose keeps the vote path reopenable (dormant holds), no ERC-1271 or duplicate: PQ-19 fits."
  claims: "3fa3c9f508e4c3af09562b7060a45e9bc4db28ff7e5d1df67bd9655fe77ef449"
related: []
---

## What happens

TRIBE holders vote on this Fei governor with a signed message or with a direct call. A voter whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. It is dormant: its last proposal executed in October 2021 and its timelock's admin is another contract.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xe087f94c3081e1832dc7a22b48c6f2b5faae579b#code) recovers the signer with ECDSA and casts the vote as that signer; the code never asks the signer's account.
- [castVote](https://etherscan.io/address/0xe087f94c3081e1832dc7a22b48c6f2b5faae579b#code) casts the caller's own vote without a signature.
- The [timelock](https://etherscan.io/address/0x639572471f2f318464dc01066a56867130e45E25#code) it points to is administered by another contract; the governor's 23rd and latest proposal was executed in October 2021.

## Reviewer notes

### Mechanism

castVoteBySig (line 257) rebuilds the EIP-712 ballot digest from this chain's id and this address, recovers the signatory with ecrecover (line 261) and requires it to be non-zero (line 262), then casts the recovered address's vote (line 263). _castVote (line 266) requires the proposal to be Active (line 267), refuses a second vote by the same voter (line 270), counts the voter's delegated TRIBE votes through the token's getPriorVotes (line 271) and records the receipt. castVote (line 253) runs the same counting for msg.sender. The signed ballot carries no nonce; the one-receipt-per-voter check is the only reuse guard. Under EIP-8151 the recovery returns nothing for an account that holds real code, so line 262's require fails and the signed vote is refused; an account with an EIP-7702 delegation still recovers, and the direct call needs no signature. State at the block: 23 proposals exist, the 23rd and latest is executed (its execution time was 7 October 2021), the guardian role is unset, and the timelock the governor points to is administered by another contract, itself a timelock with a one-day delay, so a proposal that passed here could no longer be queued unless that admin returns control; propose (line 139) stays open to any address whose delegated TRIBE votes exceed the 2.5 million threshold, so the signed path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: neither isValidSignature selector is in the code, and the source never calls the signer's account.
- Ruled out: another signed path: ecrecover appears once in the verified source, inside castVoteBySig (line 261).
- Ruled out: a fixed gas amount: the recovery is Solidity's own ecrecover call, which sends all remaining gas; no constant gas stipend is set anywhere in the source.
- Ruled out: a re-checked signature another party holds (the re-check pattern): the ballot is checked and counted in the same call that recovers it, and a voter whose ballot fails can cast the same vote directly, so nobody relies on a past recovery.
- Ruled out: a closed path: the latest of the 23 proposals is executed and its voting window ended at block 13,363,037, before this card's block, but propose is permissionless above the vote threshold, so the vote path can reopen.
- Ruled out: the deployed code differing from the verified source: the deployed code holds the source's selectors and revert strings, and a call to the signed vote reverts with the source's message when the signature recovers nobody.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
