---
id: nounsdaoproxy-5d2c31ce-signed-shortcut-lost
format: 2
title: DAO voters whose accounts take real code lose voting by signature
status: confirmed
severity: INFORMATIONAL
justification: Only the signed vote is lost for an account with real code; a direct vote from the account still
  counts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d2c31ce16924c2a71d317e5bbfd5ce387854039'
  name: NounsDAOProxy
  label: 'deployed by LilNoun: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x2f8ef1baf51da1f0a6c5fa10337926321a823a1d#code
  proxy_of: '0x2f8ef1baf51da1f0a6c5fa10337926321a823a1d'
  copies: 2
  family: a3bcf4a7e4399f583f74721a89948f3f
  upgradeable: 'yes'
  admin: '0xd5f279ff9eb21c6d40c8f345a66f2751c4eea1fb'
value:
  usd: 3586
  basis: held
activity:
  txs_90d: 89
impact: liveness
action: Tell voters to vote directly with castVote, not by signature, once their accounts take real code.
evidence_level: source
checks:
- id: bysig
  source: '0x2f8ef1baf51da1f0a6c5fa10337926321a823a1d'
  file: NounsDAOLogicV2.sol
  line: 599
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the voter from an ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: emit
  source: '0x2f8ef1baf51da1f0a6c5fa10337926321a823a1d'
  file: NounsDAOLogicV2.sol
  line: 601
  has: castVoteInternal(signatory, proposalId, support)
  says: the vote is cast for the recovered address
  for:
  - what
- id: direct
  source: '0x2f8ef1baf51da1f0a6c5fa10337926321a823a1d'
  file: NounsDAOLogicV2.sol
  lines:
  - 512
  - 513
  has: castVoteInternal(msg.sender, proposalId, support)
  says: castVote lets the holder cast the same vote directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: impl
  call: '0x5d2c31ce16924c2a71d317e5bbfd5ce387854039'
  fn: implementation()(address)
  is: '0x2f8ef1baf51da1f0a6c5fa10337926321a823a1d'
  says: the proxy runs this implementation at the block
  for:
  - proxy_of
  - upgradeable
- id: count
  call: '0x5d2c31ce16924c2a71d317e5bbfd5ce387854039'
  fn: proposalCount()(uint256)
  is: '401'
  says: the DAO has 401 proposals
  for:
  - notes
- id: setimpl
  source: '0x5d2c31ce16924c2a71d317e5bbfd5ce387854039'
  file: contracts/governance/NounsDAOProxy.sol
  lines:
  - 78
  - 79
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
- who: r-5d2c31ce, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Lil Nouns DAO governor proxy (NounsDAOProxy, implementation NounsDAOLogicV2 0x2f8e.., admin a
    2-day timelock run by the DAO): castVoteBySig is the only signed path (no ERC-1271); castVote, castVoteWithReason
    and castRefundableVote take the caller as voter, so a voter whose account takes real code still votes directly.
    Re-rated from LOW to INFORMATIONAL PQ-19. Its 1.99 ETH is vote-refund money no signed path moves. The refuter
    agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers the voter via ecrecover (line 599) while castVote (512-513) votes for msg.sender, so a migrated voter loses only the signed path: PQ-19, INFORMATIONAL, liveness, with every claim backed by passing checks."
  claims: "614f9f6a780235f2025a2e93215e83ccd3a75cc46bc28f9d38c414a45c429c6f"
related: []
---

## What happens

This DAO governor lets a token holder vote directly or by an ECDSA signature that anyone submits; the vote counts for the recovered address. A voter whose account takes real code loses the signed vote and keeps the direct one; an EIP-7702 delegation keeps working.

## Evidence

- [castVoteBySig](https://sourcify.dev/#/lookup/0x2f8ef1baf51da1f0a6c5fa10337926321a823a1d) recovers the voter with ecrecover; castVote takes the caller as the voter.

## Reviewer notes

### Mechanism

The proxy delegates every call to its implementation (slot 2). castVoteBySig (NounsDAOLogicV2.sol, lines 587-602) builds an EIP-712 digest of proposalId and support, recovers the signatory with the ecrecover built-in (all gas forwarded), requires a non-zero result and calls castVoteInternal(signatory, ...). castVote (line 512) and castVoteWithReason and castRefundableVote call castVoteInternal with msg.sender, so the holder can cast the same vote directly. Votes are read from the token's prior votes of the voter, so nothing is held or locked by the signed path. The DAO has 401 proposals and was called 89 times in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig has none (lines 587-602).
- Ruled out: a fixed gas amount for the recovery: it uses the Solidity ecrecover built-in, which forwards all gas.
- Ruled out: an implementation not in use: the proxy's implementation() returns 0x2f8ef1ba... at the block, and the DAO has 401 proposals.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
