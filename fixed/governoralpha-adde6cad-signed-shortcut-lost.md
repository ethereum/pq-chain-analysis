---
id: governoralpha-adde6cad-signed-shortcut-lost
format: 2
title: Signed ballots rely on ECDSA recovery; a direct vote call exists
status: candidate
severity: INFORMATIONAL
justification: A signed ballot is counted for the address ecrecover returns, and a direct vote call takes the sender's
  vote.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xadde6cad00d2ad14ff7cfed5a8f9577baeba79c1'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0xadde6cad00d2ad14ff7cfed5a8f9577baeba79c1#code
  copies: 2
  family: 788c4a3bdfc42c7138fe7e820ab1a072
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xadde6cad00d2ad14ff7cfed5a8f9577baeba79c1'
  file: GovernorAlpha.sol
  line: 170
  has: contract GovernorAlpha {
  says: the contract is named GovernorAlpha
  for:
  - name
- id: sig-header
  source: '0xadde6cad00d2ad14ff7cfed5a8f9577baeba79c1'
  file: GovernorAlpha.sol
  line: 490
  has: function castVoteBySig(
  says: castVoteBySig is declared here
  for:
  - what
- id: sig-body
  source: '0xadde6cad00d2ad14ff7cfed5a8f9577baeba79c1'
  file: GovernorAlpha.sol
  lines:
  - 490
  - 527
  has: address signatory = ecrecover(digest, v, r, s);
  says: the whole castVoteBySig body recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sig-act
  source: '0xadde6cad00d2ad14ff7cfed5a8f9577baeba79c1'
  file: GovernorAlpha.sol
  line: 526
  has: return _castVote(signatory, proposalId, support);
  says: the vote is cast for the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: direct-header
  source: '0xadde6cad00d2ad14ff7cfed5a8f9577baeba79c1'
  file: GovernorAlpha.sol
  line: 484
  has: function castVote(uint256 proposalId, bool support)
  says: castVote is declared here
  for:
  - what
- id: direct-act
  source: '0xadde6cad00d2ad14ff7cfed5a8f9577baeba79c1'
  file: GovernorAlpha.sol
  line: 487
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote casts the vote for the sender
  for:
  - justification
  - what
- id: no1271
  bytecode: '0xadde6cad00d2ad14ff7cfed5a8f9577baeba79c1'
  has: 1626ba7e
  absent: true
  says: the runtime code has no 1626ba7e selector
  for:
  - what
- id: count
  call: '0xadde6cad00d2ad14ff7cfed5a8f9577baeba79c1'
  fn: proposalCount()(uint256)
  is: '0'
  says: proposalCount reads 0
  for:
  - what
- id: state-guard
  source: '0xadde6cad00d2ad14ff7cfed5a8f9577baeba79c1'
  file: GovernorAlpha.sol
  line: 463
  has: 'require(proposalCount >= proposalId && proposalId > 0, "GovernorAlpha::state: invalid proposal id");'
  says: state reverts with the invalid proposal id message when proposalCount is below the id
  for:
  - what
- id: reverts-valid
  call: '0xadde6cad00d2ad14ff7cfed5a8f9577baeba79c1'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  args:
  - '1'
  - 'true'
  - '28'
  - '0x8da44cf3286d9e999be33552172ea1aab992f993e6f044290e65ae8124cab69d'
  - '0x4c6870e8386376638ea5ec0f7cbc50d27004b900b29a883a96a1cf7793c7e255'
  reverts_with: 'GovernorAlpha::state: invalid proposal id'
  says: a valid signature from a throwaway key reaches the proposal id guard
  for:
  - what
- id: reverts-bad
  call: '0xadde6cad00d2ad14ff7cfed5a8f9577baeba79c1'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  args:
  - '1'
  - 'true'
  - '28'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'GovernorAlpha::castVoteBySig: invalid signature'
  says: a zero signature reverts earlier with the invalid signature message
  for:
  - notes
- id: reverts-direct
  call: '0xadde6cad00d2ad14ff7cfed5a8f9577baeba79c1'
  fn: castVote(uint256,bool)
  args:
  - '1'
  - 'true'
  from: '0x0000000000000000000000000000000000001111'
  reverts_with: 'GovernorAlpha::state: invalid proposal id'
  says: castVote reverts with the same message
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
- who: r-0xadde6cad, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A signed ballot is counted for the address ecrecover returns, and a direct
    vote call takes the sender''s vote. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both halves of PQ-19 are backed: sig-body/sig-act (castVoteBySig lines 490-527 recovers the signer with ecrecover and votes as that address, source-read) and direct-act (castVote votes as msg.sender, line 487); no1271 shows no 1626ba7e selector. Status stated from guards read: proposalCount 0, state guard line 463, reverts-valid reaches that guard (so ecrecover returned non-zero), reverts-direct reverts the same; whether anyone can propose is left as a stated open question of a candidate. Empty value.whose with usd 0 is correct."
  claims: "c3035c8a6f774e67ecba44e47610ef56693ab0b5ceb7a75257c71aa3a717fda4"
related: []
---

## What happens

castVoteBySig counts a vote for the address that ecrecover returns; castVote counts the sender's vote. The runtime code has no 1626ba7e selector. proposalCount reads 0; a vote call with a valid signature reverts with the invalid proposal id message.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xadde6cad00d2ad14ff7cfed5a8f9577baeba79c1#code) recovers the signer with ecrecover and votes as that address.

## Reviewer notes

### Mechanism

sig-body recovers the signer, sig-act votes as that address, direct-act votes as the sender; no1271 shows the 1626ba7e selector absent. state-guard and count show the vote call reverts while proposalCount reads 0 (reverts-valid, with a valid signature from a throwaway key; reverts-bad shows a zero signature stops earlier; reverts-direct shows castVote reverts the same way).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: reverts-bad: a zero signature reverts with the invalid signature message, a valid one reaches the proposal id guard.

### Questions

- Whether any account holds enough votes in the token to call propose is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
