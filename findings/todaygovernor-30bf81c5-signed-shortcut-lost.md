---
id: todaygovernor-30bf81c5-signed-shortcut-lost
format: 2
title: Today DAO voters lose signed votes if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed votes stop counting for a voter whose account takes real code; castVote from that account
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30bf81c54488096ac75e3adc83ee9d6cb18a266e'
  name: TodayGovernor
  code: verified
  code_url: https://etherscan.io/address/0xb9fca7efcb7f3cde81df91ceedc37e8367e89cd3#code
  proxy_of: '0xb9fca7efcb7f3cde81df91ceedc37e8367e89cd3'
  copies: 2
  family: b6cc16c8ccb07ce778855c9795bd74df
  upgradeable: 'yes'
  admin: '0xc9319672d58a0bada08d8393c0506e3c0966af2b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Tell voters to vote with castVote from their own account, not castVoteBySig, before that account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xb9fca7efcb7f3cde81df91ceedc37e8367e89cd3'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 327
  - 332
  has: address voter = ECDSAUpgradeable.recover(
  says: castVoteBySig takes the voter from the recovered ECDSA signer
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  source: '0xb9fca7efcb7f3cde81df91ceedc37e8367e89cd3'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile
  for:
  - justification
  - what
- id: direct
  source: '0xb9fca7efcb7f3cde81df91ceedc37e8367e89cd3'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 300
  - 302
  has: address voter = _msgSender();
  says: castVote votes as the caller, with no signature
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30bf81c5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Today DAO governor: castVoteBySig takes the voter from ecrecover with no ERC-1271 path; castVote
    votes as the caller. PQ-19 INFORMATIONAL (a voter whose account takes real code loses signed votes only), was
    LOW; fix: vote directly before migrating. The card makes no claim about what the governor holds. Refuter agreed;
    no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig takes the voter from ECDSA recover (GovernorUpgradeable.sol 327-332) with no ERC-1271 path; castVote (300-302) uses _msgSender(), matching PQ-19."
  claims: "90d8e777d194baa50f7b85c24362c5095b68a301d78c73da398650b3875ff35f"
- who: "skylenet:T-01a264c0-4d6e-76d1-84f9-c207fa419123, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig takes voter from ECDSAUpgradeable.recover (GovernorUpgradeable 327-332), castVote uses _msgSender; TodayGovernor overrides neither; proposalCount 18"
  claims: "90d8e777d194baa50f7b85c24362c5095b68a301d78c73da398650b3875ff35f"
related: []
---

## What happens

Today DAO's governor counts a vote cast with castVoteBySig for whoever the ECDSA signature recovers to. A voter whose account takes real code can no longer vote this way; an EIP-7702 delegation keeps working, and castVote from the account still works.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xb9fca7efcb7f3cde81df91ceedc37e8367e89cd3#code) takes the voter from ECDSA recover, with no ERC-1271 path.

## Reviewer notes

### Mechanism

castVoteBySig (GovernorUpgradeable.sol 320-333) sets voter = ECDSAUpgradeable.recover(typed-data hash, v, r, s), which calls ecrecover (ECDSAUpgradeable.sol 173) and reverts on a zero result. The voter is then passed to _castVote. castVote (line 300) takes the voter from _msgSender(). TodayGovernor does not override either function.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: castVoteBySig has no code-size branch or isValidSignature call (lines 320-333).
- Ruled out: Direct path: castVote(proposalId, support) votes as the caller (line 300), so no vote is lost for a voter that sends the transaction itself.
- Ruled out: Unused code: the proxy is used; 16 calls in the 90 days to the block and 18 proposals (proposalCount).
- Ruled out: Gas: no fixed gas amount is given to the recovery; the library calls ecrecover directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
