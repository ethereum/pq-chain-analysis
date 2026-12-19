---
id: sudogovernor-6853f886-signed-shortcut-lost
format: 2
title: SUDO voters whose accounts take real code can no longer vote by signature
status: confirmed
severity: INFORMATIONAL
justification: Only voting by signature stops for a voter whose account takes real code; a direct vote still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6853f8865ba8e9fbd9c8cce3155ce5023fb7eeb0'
  name: SudoGovernor
  code: verified
  code_url: https://etherscan.io/address/0x6853f8865ba8e9fbd9c8cce3155ce5023fb7eeb0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 30
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell SUDO voters to vote with castVote from their own account once their accounts take real code.
evidence_level: source
checks:
- id: version
  source: '0x6853f8865ba8e9fbd9c8cce3155ce5023fb7eeb0'
  file: SudoGovernor.sol
  line: 108
  has: OpenZeppelin Contracts (last updated v4.8.0) (utils/cryptography/ECDSA.sol)
  says: the signature library is OpenZeppelin ECDSA 4.8.0
  for:
  - notes
- id: ecrecover
  source: '0x6853f8865ba8e9fbd9c8cce3155ce5023fb7eeb0'
  file: SudoGovernor.sol
  line: 663
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover returns the address ecrecover gives, with no ERC-1271 call
  for:
  - justification
  - what
- id: sig-vote
  source: '0x6853f8865ba8e9fbd9c8cce3155ce5023fb7eeb0'
  file: SudoGovernor.sol
  lines:
  - 3187
  - 3201
  has: address voter = ECDSA.recover(
  says: castVoteBySig counts the vote for the address recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: sig-vote-params
  source: '0x6853f8865ba8e9fbd9c8cce3155ce5023fb7eeb0'
  file: SudoGovernor.sol
  lines:
  - 3206
  - 3233
  has: return _castVote(proposalId, voter, support, reason, params);
  says: castVoteWithReasonAndParamsBySig counts the vote for the recovered address
  for:
  - what
- id: direct-vote
  source: '0x6853f8865ba8e9fbd9c8cce3155ce5023fb7eeb0'
  file: SudoGovernor.sol
  lines:
  - 3154
  - 3157
  has: address voter = _msgSender();
  says: castVote counts the vote for the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-vote-params
  source: '0x6853f8865ba8e9fbd9c8cce3155ce5023fb7eeb0'
  file: SudoGovernor.sol
  lines:
  - 3174
  - 3182
  has: return _castVote(proposalId, voter, support, reason, params);
  says: castVoteWithReasonAndParams counts the caller's vote with reason and params, with no signature
  for:
  - action
  - what
- id: no-1271
  bytecode: '0x6853f8865ba8e9fbd9c8cce3155ce5023fb7eeb0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: token
  call: '0x6853f8865ba8e9fbd9c8cce3155ce5023fb7eeb0'
  fn: token()(address)
  is: '0x3446dd70b2d52a6bf4a5a192d9b0a161295ab7f9'
  says: the votes come from the SUDO token at 0x3446…b7f9
  for:
  - what
- id: token-symbol
  call: '0x3446dd70b2d52a6bf4a5a192d9b0a161295ab7f9'
  fn: symbol()(string)
  is: SUDO
  says: the voting token's symbol is SUDO
  for:
  - notes
- id: executor
  source: '0x6853f8865ba8e9fbd9c8cce3155ce5023fb7eeb0'
  file: SudoGovernor.sol
  lines:
  - 3297
  - 3299
  has: return address(this);
  says: the governor executes passed proposals itself
  for:
  - whose
- id: relay
  source: '0x6853f8865ba8e9fbd9c8cce3155ce5023fb7eeb0'
  file: SudoGovernor.sol
  lines:
  - 3284
  - 3288
  has: external payable virtual onlyGovernance
  says: the governor's funds move only through passed proposals
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6853f8865ba8e9fbd9c8cce3155ce5023fb7eeb0'
  is: '16735161959695215'
  says: the governor holds about 0.0167 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6853f886, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SUDO governor: vote by signature OZ 4.8 ECDSA, castVote stays; PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. SUDO governor: vote by signature OZ 4.8 ECDSA, castVote stays; PQ-19 INFORMATIONAL. Refuter agreed."
  claims: "f236abe89369d562f1d883a86605bad1082868a099849edcf624419b86620409"
related: []
---

## What happens

This governor counts SUDO holders' votes cast by a direct call or by an ECDSA signature that anyone submits. A voter whose account takes real code loses the signed vote and keeps the direct one; an EIP-7702 delegation keeps working.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x6853f8865ba8e9fbd9c8cce3155ce5023fb7eeb0#code) takes the voter from ECDSA.recover; castVote takes the caller.

## Reviewer notes

### Mechanism

SudoGovernor is OpenZeppelin Governor 4.8.0 with GovernorSettings, GovernorCountingSimple and GovernorVotesComp over the SUDO token (token() at the block). castVoteBySig (lines 3187-3201) and castVoteWithReasonAndParamsBySig (lines 3206-3233) take the voter from OpenZeppelin 4.8 ECDSA.recover, which calls ecrecover only (line 663); there is no ERC-1271 path or SignatureChecker, so there is no code-first check. castVote, castVoteWithReason and castVoteWithReasonAndParams (lines 3154-3182) take the voter from msg.sender and reach the same _castVote. Guards on the signed path: _castVote requires the proposal to be Active (line 3263) and _countVote refuses a second vote (line 3538); weight comes from token.getPriorVotes. Proposals open for anyone with 300,000 SUDO of votes (proposalThreshold at the block), so the signed path is not closed for good even when no proposal is active. Under EIP-8151 a voter whose account has real code recovers nothing and only the signed path is lost. The governor executes proposals itself (_executor is address(this)); its ETH moves only through passed proposals.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first check for voters with code: the vote functions use ECDSA.recover only (line 663), and the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: a proxy: the tool read no proxy and upgradeable no; GovernorSettings setters are onlyGovernance and do not touch signature checks.
- Ruled out: delegateBySig on the SUDO token is the token's own signed path, a separate contract, not this row.
- Ruled out: PQ-19 step 3 (patterns.md, Choosing between patterns): nothing fails with nobody migrating, no other party holds a vote signature it acted on, and the same vote stays open by a direct call, so it is PQ-19.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
