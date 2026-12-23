---
id: aavegovernancev2-ec568fff-signed-shortcut-lost
format: 2
title: Aave Governance v2 voters lose signed votes once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed votes fail for a voter whose account takes real code; voting by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec568fffba86c094cf06b22134b23074dfe2252c'
  name: AaveGovernanceV2
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0xec568fffba86c094cf06b22134b23074dfe2252c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x79426a1c24b2978d90d7a5070a46c65b07bc4299'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters whose accounts take real code to vote with submitVote from their own address; their signed votes
  stop counting.
evidence_level: source
checks:
- id: sigvote
  source: '0xec568fffba86c094cf06b22134b23074dfe2252c'
  file: AaveGovernanceV2.sol
  lines:
  - 1139
  - 1141
  has: address signer = ecrecover(digest, v, r, s);
  says: a signed vote is counted for the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xec568fffba86c094cf06b22134b23074dfe2252c'
  file: AaveGovernanceV2.sol
  lines:
  - 1113
  - 1114
  has: return _submitVote(msg.sender, proposalId, support);
  says: submitVote counts the caller's own vote without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: team
  source: '0xec568fffba86c094cf06b22134b23074dfe2252c'
  file: AaveGovernanceV2.sol
  line: 918
  has: string public constant NAME = 'Aave Governance v2';
  says: the verified source names the contract Aave Governance v2
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-ec568fff, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the long executor 0x61910ecd7e8e942136ce7fe7943f956cea1cc2f7 is still authorized and
    still answers to this governance (queueTransaction from it succeeds), so votes here can still be carried out;
    drop the sentence or say only the short executor and 0x79426a1c moved to other admins (the card was edited after
    this answer)'
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aave Governance V2: submitVoteBySignature recovers with ecrecover; submitVote is the direct path.
    PQ-19, INFORMATIONAL from LOW. The refuter''s one objection (a dormancy sentence contradicted by the long executor
    0x61910ecd) is removed with its checks.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitVoteBySignature recovers with ecrecover (line 1139); submitVote is the direct path (1113-1114); @author Aave"
  claims: "0053c8b09001ca3f74a35bcfc19becfb27943ad4c966d158c080eda6c3ef0795"
related: []
---

## What happens

Aave's old governance counts a vote the voter sends, or one signed with ECDSA and sent by anyone. A voter whose account takes real code loses the signed vote; an EIP-7702 delegation keeps working.

## Evidence

- [submitVoteBySignature](https://etherscan.io/address/0xec568fffba86c094cf06b22134b23074dfe2252c#code) recovers the voter with ecrecover; submitVote counts the caller's own vote.

## Reviewer notes

### Mechanism

submitVoteBySignature (lines 1125-1142) builds an EIP-712 digest of (proposalId, support), recovers the signer with ecrecover, requires it non-zero and calls _submitVote(signer, ...). submitVote (lines 1113-1115) calls _submitVote(msg.sender, ...), the same act without a signature. _submitVote (1327-1353) requires the proposal Active and adds the voter's power at the start block. At block 26,438,999 there are 417 proposals. The executor 0x61910ecd... is still authorized and its admin is still this governance (queueTransaction from it succeeds), so proposals can still be carried out; the short executor 0xee56... and 0x79426a1c... answer to other admins.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: submitVoteBySignature has none (lines 1125-1142).
- Ruled out: a separate forwarder: the recovery is in this address's own code (line 1139).
- Ruled out: a replay or fixed gas: the dossier lists no replay and no fixed gas amount; ecrecover is called with all gas.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
