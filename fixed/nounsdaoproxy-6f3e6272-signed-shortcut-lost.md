---
id: nounsdaoproxy-6f3e6272-signed-shortcut-lost
format: 2
title: Nouns DAO voters whose accounts take real code lose castVoteBySig, keep castVote
status: confirmed
severity: INFORMATIONAL
justification: Only a voter that moves its account to real code loses the signed vote; castVote stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f3e6272a167e8accb32072d08e0957f9c79223d'
  name: NounsDAOProxy
  label: 'Nouns DAO: Nouns DAO Proxy'
  code: verified
  code_url: https://etherscan.io/address/0xa23e8a919d29d74ee24d909d80f4bc8778d656d1#code
  proxy_of: '0xa23e8a919d29d74ee24d909d80f4bc8778d656d1'
  copies: 3
  family: 115dce779a8eb0b063546df74c8b7d61
  upgradeable: 'yes'
  admin: '0xb1a32fc9f9d8b2cf86c068cae13108809547ef71'
value:
  usd: 16109
  basis: held
activity:
  txs_90d: 310
impact: liveness
action: Vote by calling castVote, and keep that call possible in the new code, before moving an account to real
  code.
evidence_level: source
checks:
- id: impl
  storage: '0x6f3e6272a167e8accb32072d08e0957f9c79223d'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000a23e8a919d29d74ee24d909d80f4bc8778d656d1'
  says: the proxy's implementation slot holds the NounsDAOLogicV4 address 0xa23e8a91
  for:
  - proxy_of
  - what
- id: fallback
  source: '0x6f3e6272a167e8accb32072d08e0957f9c79223d'
  file: contracts/governance/NounsDAOProxy.sol
  line: 110
  has: (bool success, ) = implementation.delegatecall(msg.data);
  says: the proxy delegatecalls every call to that implementation
  for:
  - proxy_of
- id: link
  bytecode: '0xa23e8a919d29d74ee24d909d80f4bc8778d656d1'
  has: 733e4e4d094a73aac69ff6592cda602b76134951d6
  says: the implementation's code links the NounsDAOVotes library at 0x3e4e4d09
  for:
  - what
- id: bysig
  selector: '0xa23e8a919d29d74ee24d909d80f4bc8778d656d1'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  says: the implementation exposes castVoteBySig
  for:
  - what
- id: recover
  source: '0x3e4e4d094a73aac69ff6592cda602b76134951d6'
  file: contracts/governance/NounsDAOVotes.sol
  line: 177
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig takes the voter from ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x3e4e4d094a73aac69ff6592cda602b76134951d6'
  file: contracts/governance/NounsDAOVotes.sol
  line: 178
  has: 'require(signatory != address(0), ''NounsDAO::castVoteBySig: invalid signature'');'
  says: an empty recovery reverts the signed vote
  for:
  - evidence-1
  - justification
  - what
- id: castvote
  source: '0x3e4e4d094a73aac69ff6592cda602b76134951d6'
  file: contracts/governance/NounsDAOVotes.sol
  line: 71
  has: emit VoteCast(msg.sender, proposalId, support, castVoteInternal(ds, msg.sender, proposalId, support, 0),
    '');
  says: castVote counts the caller's own vote
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x3e4e4d094a73aac69ff6592cda602b76134951d6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the voting library has no ERC-1271 function, so a voter's code is never asked
  for:
  - what
- id: admin
  storage: '0x6f3e6272a167e8accb32072d08e0957f9c79223d'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000b1a32fc9f9d8b2cf86c068cae13108809547ef71'
  says: the proxy's admin slot holds 0xb1a32fc9, a contract
  for:
  - upgradeable
- id: setimpl
  source: '0x6f3e6272a167e8accb32072d08e0957f9c79223d'
  file: contracts/governance/NounsDAOProxy.sol
  line: 79
  has: 'require(msg.sender == admin, ''NounsDAOProxy::_setImplementation: admin only'');'
  says: the admin can replace the implementation
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6f3e6272, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Nouns DAO proxy (in use: 310 forwarded castVoteBySig calls in 90 days per the refuter): castVoteBySig
    (NounsDAOVotes library, L164-181) recovers the voter with bare ecrecover and no ERC-1271 fallback, while castVote
    counts msg.sender, so only a migrating voter loses the signed path. The author stated proxy_of and upgradeable
    himself with checks (the tool read both as empty) and read the library at 0x3e4e4d09.., whose Sourcify copy
    matches. proposeBySigs asks the signer''s code through ERC-1271 and is not in the card. INFORMATIONAL PQ-19;
    refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: castVoteBySig uses raw ecrecover and reverts on zero (NounsDAOVotes.sol 177-178), castVote votes as msg.sender (l.71), no ERC-1271 in the library."
  claims: "8f5adc4587a2d3ca159f1297c412770ca372cc5abb96ab6cfe1e2d4f3dbde7ae"
related: []
---

## What happens

Nouns DAO's governor counts a vote cast with an ECDSA signature that anyone relays (castVoteBySig), or cast by the voter calling castVote. A voter whose account takes real code loses the signed vote and keeps castVote; an EIP-7702 delegation keeps both.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x3e4e4d094a73aac69ff6592cda602b76134951d6#code) votes as the address ecrecover returns and reverts when it returns none.
- [castVote](https://etherscan.io/address/0x3e4e4d094a73aac69ff6592cda602b76134951d6#code) counts the caller's own vote, with no signature.

## Reviewer notes

### Mechanism

The proxy (slot 2) delegatecalls every call to its implementation, NounsDAOLogicV4 at 0xa23e8a91. The implementation links the NounsDAOVotes library at 0x3e4e4d09 and calls it for votes. castVoteBySig (NounsDAOVotes.sol 164-181) builds the EIP-712 ballot digest, takes ecrecover's result as the voter and reverts when it is zero; under EIP-8151 an account with real code recovers as none, so the revert follows. castVote (line 70-71) votes as msg.sender, so a voter with real code that can send the call keeps its vote. The library has no ERC-1271 selector, so castVoteBySig never asks the voter's code. Proposal signatures (NounsDAOProposals.sol 991, library 0xac6eefcc) use SignatureChecker, which asks ERC-1271 on the signer after ECDSA fails; that is a separate path with no direct equivalent for a signer sponsoring another account's proposal, and is not part of this card.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for castVoteBySig: the library code has no isValidSignature selector (0x1626ba7e).
- Ruled out: a fixed gas amount for the recovery: castVoteBySig calls ecrecover in Solidity with the gas it has, so nothing fails under the change by itself.
- Ruled out: proposeBySigs: SignatureChecker asks the signer's new code through ERC-1271 after ECDSA fails, so it is not a direct-call shortcut; not covered here.
- Ruled out: token delegateBySig: that is the Nouns token, another address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
