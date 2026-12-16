---
id: governoralpha-291bc8ed-signed-shortcut-lost
format: 2
title: Vote-by-signature stops for voters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A signed vote stops for such voters; the holder's direct castVote call still casts the vote.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x291bc8edfe98155224502282444cc2e98d80d2d5'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0x291bc8edfe98155224502282444cc2e98d80d2d5#code
  copies: 3
  family: 92692c37809d21c9abb37f7a632fba75
  upgradeable: 'no'
  admin: '0xf038c1cfadace2c0e5963ab5c0794b9575e1d2c2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Cast votes with castVote from the account itself before moving that account to real code.
evidence_level: source
checks:
- id: name
  source: '0x291bc8edfe98155224502282444cc2e98d80d2d5'
  file: contracts/flattened/GovernorAlpha.sol
  line: 543
  has: contract GovernorAlpha is Initializable, Ownable {
  says: the contract is declared GovernorAlpha
  for:
  - name
- id: head
  source: '0x291bc8edfe98155224502282444cc2e98d80d2d5'
  file: contracts/flattened/GovernorAlpha.sol
  line: 937
  has: function castVoteBySig(
  says: the signed vote function is castVoteBySig
  for:
  - what
- id: whole
  source: '0x291bc8edfe98155224502282444cc2e98d80d2d5'
  file: contracts/flattened/GovernorAlpha.sol
  lines:
  - 937
  - 964
  has: address signatory = ecrecover(digest, v, r, s);
  says: the whole castVoteBySig body recovers the signatory with ecrecover and has no isValidSignature call
  for:
  - evidence-1
  - justification
  - what
- id: nozero
  source: '0x291bc8edfe98155224502282444cc2e98d80d2d5'
  file: contracts/flattened/GovernorAlpha.sol
  lines:
  - 959
  - 962
  has: signatory != address(0)
  says: the call requires the recovered address to differ from the zero address
  for:
  - evidence-1
  - what
- id: act
  source: '0x291bc8edfe98155224502282444cc2e98d80d2d5'
  file: contracts/flattened/GovernorAlpha.sol
  line: 963
  has: return _castVote(signatory, proposalId, support);
  says: the vote is cast for the recovered address
  for:
  - what
- id: cv-head
  source: '0x291bc8edfe98155224502282444cc2e98d80d2d5'
  file: contracts/flattened/GovernorAlpha.sol
  line: 933
  has: function castVote(
  says: the direct vote function is castVote
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cv-act
  source: '0x291bc8edfe98155224502282444cc2e98d80d2d5'
  file: contracts/flattened/GovernorAlpha.sol
  line: 934
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote casts the vote for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x291bc8edfe98155224502282444cc2e98d80d2d5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no isValidSignature selector
  for:
  - what
- id: count
  call: '0x291bc8edfe98155224502282444cc2e98d80d2d5'
  fn: proposalCount()(uint256)
  is: 0
  says: the proposal count reads 0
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
- who: r-0x291bc8ed, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A signed vote stops for such voters; the holder''s direct castVote call
    still casts the vote.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig (GovernorAlpha.sol:937-964) recovers with ecrecover and calls _castVote(signatory); castVote (933-934) casts msg.sender's vote; isValidSignature absent; proposalCount reads 0."
  claims: "eb5fb7af0418d24c631fd03e33e1ff1c41798973055a0df5b13877728dabdbcd"
related: []
---

## What happens

castVoteBySig recovers the voter with ecrecover and casts that address's vote. It has no ERC-1271 branch, so a voter whose account takes real code can no longer vote this way. The holder's own castVote call casts the vote. The proposal count reads 0.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x291bc8edfe98155224502282444cc2e98d80d2d5#code) recovers the signer with ecrecover and rejects the zero address.
- [castVote](https://etherscan.io/address/0x291bc8edfe98155224502282444cc2e98d80d2d5#code) casts the sender's own vote through the same internal function.

## Reviewer notes

### Mechanism

whole shows castVoteBySig recovering the signatory with ecrecover; nozero shows the call reverts on a zero address; act passes the signatory to _castVote; cv-act passes the sender to the same function; no1271 shows the ERC-1271 selector absent from the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 branch: whole shows none in castVoteBySig and no1271 shows the selector absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
