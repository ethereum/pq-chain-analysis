---
id: governoralpha-b59b31d9-signed-shortcut-lost
format: 2
title: Governor vote by signature has a direct vote twin
status: candidate
severity: INFORMATIONAL
justification: The signed vote recovers the voter with ecrecover; a direct vote call for the caller is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb59b31d93f5b64b46417f0d95317d3cfbb83c828'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0x32c1970560a604bcff4c4c82acf9f47161b5f428#code
  proxy_of: '0x32c1970560a604bcff4c4c82acf9f47161b5f428'
  copies: 1041
  family: 8bdeb1f78ec2e279c86417d9734dd28d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x32c1970560a604bcff4c4c82acf9f47161b5f428'
  file: contracts/AlchemyGovernorAlpha.sol
  line: 9
  has: contract GovernorAlpha {
  says: the contract declaration line
  for:
  - name
- id: bysig-header
  source: '0x32c1970560a604bcff4c4c82acf9f47161b5f428'
  file: contracts/AlchemyGovernorAlpha.sol
  line: 272
  has: function castVoteBySig(
  says: the signed vote function header
  for:
  - evidence-1
  - what
- id: bysig-body
  source: '0x32c1970560a604bcff4c4c82acf9f47161b5f428'
  file: contracts/AlchemyGovernorAlpha.sol
  lines:
  - 272
  - 279
  has: ecrecover(digest, v, r, s)
  says: the whole signed vote function recovers the signatory with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: bysig-voter
  source: '0x32c1970560a604bcff4c4c82acf9f47161b5f428'
  file: contracts/AlchemyGovernorAlpha.sol
  line: 278
  has: return _castVote(signatory, proposalId, support);
  says: the recovered address is passed on as the voter
  for:
  - evidence-1
  - justification
  - what
- id: vote-header
  source: '0x32c1970560a604bcff4c4c82acf9f47161b5f428'
  file: contracts/AlchemyGovernorAlpha.sol
  line: 268
  has: function castVote(
  says: the direct vote function header
  for:
  - evidence-2
  - what
- id: vote-caller
  source: '0x32c1970560a604bcff4c4c82acf9f47161b5f428'
  file: contracts/AlchemyGovernorAlpha.sol
  line: 269
  has: return _castVote(msg.sender, proposalId, support);
  says: the direct vote passes the caller as the voter
  for:
  - evidence-2
  - justification
  - what
- id: state-guard
  source: '0x32c1970560a604bcff4c4c82acf9f47161b5f428'
  file: contracts/AlchemyGovernorAlpha.sol
  line: 282
  has: 'require(state(proposalId) == ProposalState.Active, "GovernorAlpha::_castVote: voting is closed");'
  says: the vote function requires the proposal to be in the Active state
  for:
  - notes
- id: state-id
  source: '0x32c1970560a604bcff4c4c82acf9f47161b5f428'
  file: contracts/AlchemyGovernorAlpha.sol
  line: 247
  has: 'require(proposalCount >= proposalId && proposalId > 0, "GovernorAlpha::state: invalid proposal id");'
  says: state reverts for a proposal id above proposalCount
  for:
  - what
- id: propose-guard
  source: '0x32c1970560a604bcff4c4c82acf9f47161b5f428'
  file: contracts/AlchemyGovernorAlpha.sol
  line: 157
  has: require(nft.getPriorVotes(msg.sender, sub256(block.number, 1)) > proposalThreshold()
  says: propose requires prior votes above the threshold
  for:
  - notes
- id: no-1271
  bytecode: '0x32c1970560a604bcff4c4c82acf9f47161b5f428'
  has: 1626ba7e
  absent: true
  says: the code holds no 1626ba7e selector
  for:
  - what
- id: clone
  bytecode: '0xb59b31d93f5b64b46417f0d95317d3cfbb83c828'
  has: 32c1970560a604bcff4c4c82acf9f47161b5f428
  says: the runtime code of this address embeds the implementation address
  for:
  - notes
- id: count
  call: '0xb59b31d93f5b64b46417f0d95317d3cfbb83c828'
  fn: proposalCount()(uint256)
  is: '0'
  says: proposalCount reads 0
  for:
  - what
- id: supply
  call: '0xb59b31d93f5b64b46417f0d95317d3cfbb83c828'
  fn: totalSupply()(uint256)
  is: '1000000000000000000'
  says: totalSupply reads 1000000000000000000
  for:
  - what
- id: sig-call
  call: '0xb59b31d93f5b64b46417f0d95317d3cfbb83c828'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  args:
  - '1'
  - 'true'
  - '28'
  - '0x2fc94a6cc7a40b45810125e6d82c7648a4b52f873e0ebf466529aabd22b99034'
  - '0x296e4cd8b765295715cf4d3f31e51cdae493ea80cc80d05a895b5f7515aeda9d'
  reverts_with: 'GovernorAlpha::state: invalid proposal id'
  says: a valid signature of a throwaway key for proposal 1 passes the signature step and reverts at the proposal
    id check
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xb59b31d9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed vote recovers the voter with ecrecover; a direct vote call for
    the caller is declared. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: bysig-body/bysig-voter (ecrecover signatory becomes voter, lines 272-279, 278) and vote-header/vote-caller (direct twin passes msg.sender to the same _castVote); count, supply, no-1271 are word-for-word reads; guards read (state-guard, state-id, count, sig-call) show no proposal exists at the block, and whether anyone can propose is stated as an open question of a candidate."
  claims: "20fac56f0ab823b2301cba5e1521aa540cf9d6764ae85d3e04c778837a2c9540"
related: []
---

## What happens

castVoteBySig recovers the voter with ecrecover and casts that voter's vote. castVote casts the caller's vote. proposalCount reads 0 and totalSupply reads 1000000000000000000. The code holds no 1626ba7e selector.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x32c1970560a604bcff4c4c82acf9f47161b5f428#code) recovers the voter with ecrecover and votes for it.
- [castVote](https://etherscan.io/address/0x32c1970560a604bcff4c4c82acf9f47161b5f428#code) votes for the caller.

## Reviewer notes

### Mechanism

bysig-body and bysig-voter show the recovered address becomes the voter; vote-header and vote-caller show the direct twin; clone shows this address embeds the implementation read by the source checks; state-guard and state-id show the vote needs an existing Active proposal; count and sig-call show none exists at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,041 addresses run this code.
- Ruled out: no-1271 reads the selector absent in the implementation's code; no differential with an ERC-1271 stub was run.

### Questions

- Whether any account holds enough votes to create a proposal is not read (propose-guard reads the NFT contract's votes).
- Other signed functions of this code are not judged.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
