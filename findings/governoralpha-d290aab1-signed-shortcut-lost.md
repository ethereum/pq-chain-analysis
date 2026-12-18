---
id: governoralpha-d290aab1-signed-shortcut-lost
format: 2
title: CRT voters whose accounts take real code lose the signed ballot
status: candidate
severity: INFORMATIONAL
justification: A voter loses the signed ballot only by moving the voting account to real code, and castVote still
  casts it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  name: GovernorAlpha
  project: crt-finance
  code: verified
  code_url: https://etherscan.io/address/0xd290aab1875ffd9726a8b9b6f497b0648d859034#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Vote by calling castVote from the voting account itself once it takes real code; the signed ballot stops
  counting there.
evidence_level: source
checks:
- id: gov-name
  source: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  file: contracts/Governor.sol
  line: 8
  has: string public constant name = "Crt Governor Alpha";
  says: the governor's own name constant reads Crt Governor Alpha
  for:
  - project
- id: crt-token
  call: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  fn: crt()(address)
  is: '0xba0ef82a023de4223fd44b97f497ba2a89f28ac3'
  says: the token whose prior votes a ballot counts is the CRT token at this address
  for:
  - what
- id: crt-name
  call: '0xba0ef82a023de4223fd44b97f497ba2a89f28ac3'
  fn: name()(string)
  is: CRT Finance
  says: that token calls itself CRT Finance
  for:
  - project
- id: sig-header
  source: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  file: contracts/Governor.sol
  line: 250
  has: function castVoteBySig(uint proposalId, bool support, uint8 v, bytes32 r, bytes32 s) public
  says: castVoteBySig is declared here
  for:
  - evidence-1
  - what
- id: sig-recover
  source: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  file: contracts/Governor.sol
  line: 254
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the ballot's signer with the ecrecover builtin
  for:
  - evidence-1
  - justification
  - what
- id: sig-act
  source: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  file: contracts/Governor.sol
  line: 256
  has: return _castVote(signatory, proposalId, support);
  says: the recovered address is the voter whose ballot is cast
  for:
  - evidence-1
  - what
- id: twin-caller
  source: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  file: contracts/Governor.sol
  lines:
  - 246
  - 248
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote casts the ballot for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: guards
  source: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  file: contracts/Governor.sol
  line: 260
  has: 'require(state(proposalId) == ProposalState.Active, "GovernorAlpha::_castVote: voting is closed");'
  says: a ballot counts only while its proposal is active
  for:
  - action
- id: votes-of
  source: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  file: contracts/Governor.sol
  line: 264
  has: uint96 votes = crt.getPriorVotes(voter, proposal.startBlock);
  says: the ballot's weight is the voter's own prior votes in the CRT token
  for:
  - whose
- id: propose-open
  source: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  file: contracts/Governor.sol
  line: 135
  has: require(crt.getPriorVotes(msg.sender, sub256(block.number, 1)) > proposalThreshold()
  says: creating a proposal needs no approval, only prior votes above the threshold, so voting can open again
  for:
  - what
- id: no1271
  bytecode: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: sig-selector
  selector: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  says: castVoteBySig's selector is in the deployed runtime code
  for:
  - notes
- id: twin-selector
  selector: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  fn: castVote(uint256,bool)
  says: castVote's selector is in the deployed runtime code
  for:
  - evidence-2
  - what
- id: count
  call: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  fn: proposalCount()(uint256)
  is: '1'
  says: 'proposalCount reads 1: one proposal has ever been created'
  for:
  - what
- id: state-exec
  call: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  fn: state(uint256)(uint8)
  args:
  - '1'
  is: '7'
  says: the only proposal's state is 7, Executed
  for:
  - what
- id: prop1-raw
  call: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  data: '0x013cf08b0000000000000000000000000000000000000000000000000000000000000001'
  is: 0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000829367601dd3546c73e7c8e418535f61e5d4670c00000000000000000000000000000000000000000000000000000000614eb54a0000000000000000000000000000000000000000000000000000000000ca5e4f0000000000000000000000000000000000000000000000000000000000caa1cf00000000000000000000000000000000000000000000006c7974123f64a40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001
  says: 'the sole proposal''s fields as read: proposer, eta 25 September 2021, for-votes 2,001 tokens, executed'
  for:
  - notes
- id: quorum
  call: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  fn: quorumVotes()(uint256)
  is: '2000000000000000000000'
  says: the quorum is 2,000 votes, which the sole proposal's 2,001 for-votes passed alone
  for:
  - notes
- id: get-actions
  call: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  fn: getActions(uint256)(address[],uint256[],string[],bytes[])
  args:
  - '1'
  is:
  - - '0xba0ef82a023de4223fd44b97f497ba2a89f28ac3'
  - - '0'
  - - setOwner(address)
  - - '0x000000000000000000000000829367601dd3546c73e7c8e418535f61e5d4670c'
  says: the sole proposal's one action was setOwner on the CRT token, to the proposing address
  for:
  - notes
- id: diff-valid
  call: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  args:
  - '1'
  - 'true'
  - '28'
  - '0xa2e24484b442938686ffa9f22d64788434afd945bc92c503e5101772a8fb535e'
  - '0x0439753d41bf48d0a105dbebcc03478c3f932eb4ab2fd8319756688754610b50'
  reverts_with: 'GovernorAlpha::_castVote: voting is closed'
  says: a signature over the ballot digest passes the recovery line and reverts only at the closed-vote line
  for:
  - evidence-1
- id: diff-badv
  call: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  args:
  - '1'
  - 'true'
  - '33'
  - '0xa2e24484b442938686ffa9f22d64788434afd945bc92c503e5101772a8fb535e'
  - '0x0439753d41bf48d0a105dbebcc03478c3f932eb4ab2fd8319756688754610b50'
  reverts_with: 'GovernorAlpha::castVoteBySig: invalid signature'
  says: the same call with an invalid v reverts at the signature line
  for:
  - notes
- id: no-owner
  call: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  fn: owner()(address)
  reverts: true
  says: the contract has no owner getter; nobody can set its vote rules
  for:
  - notes
- id: timelock-admin
  call: '0x692186ab4cb0ef00854935d5850c5d47e59a091f'
  fn: admin()(address)
  is: '0xd290aab1875ffd9726a8b9b6f497b0648d859034'
  says: the governor administers the timelock its proposals execute through
  for:
  - notes
- id: voter-now
  call: '0xba0ef82a023de4223fd44b97f497ba2a89f28ac3'
  fn: getPriorVotes(address,uint256)(uint96)
  args:
  - '0x829367601dd3546c73e7c8e418535f61e5d4670c'
  - '26438998'
  is: '0'
  says: the one address known to have voted holds no votes now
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
- who: r-d290aab1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as an INFORMATIONAL PQ-19 migration notice: Crt Governor Alpha (governs the CRT Finance token)
    casts ballots through castVoteBySig ecrecover (Governor.sol:254-256; an empty recovery reverts invalid signature)
    while direct castVote votes for the caller. Dormancy stated: proposalCount 1 and its sole proposal Executed
    (state 7); a well-formed signature reverts only at voting-is-closed, and propose needs no approval above the
    400-vote threshold, so voting can reopen; no owner getter, no ERC-1271. project: crt-finance rests on the governor
    name constant and the token calling itself CRT Finance on chain, flagged as no verified team source and left
    as a question on the card. Refuter agreed, 16 checks.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok at the block and the card states its dormancy: one proposal ever, executed, the signed path reverts only at voting-is-closed, propose reopens it above the 400-vote threshold with no approval, and castVote votes for the caller with no signature. An INFORMATIONAL PQ-19 migration notice is the right rating."
  claims: "5e285125b2bfedfa47b5c79b082969f67ce055af380defc6f5963ca74aa40e71"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers with ecrecover and casts the named account ballot; the direct castVote votes for the caller; one proposal ever, executed; the voting can reopen"
  claims: "5e285125b2bfedfa47b5c79b082969f67ce055af380defc6f5963ca74aa40e71"
related: []
---

## What happens

A CRT holder votes by signature: castVoteBySig recovers the signer with ecrecover and casts that vote. A voter whose account takes real code (an EIP-7702 delegation still recovers) loses the signed ballot; castVote still votes for the caller. One proposal has ever been created, and it is executed.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xd290aab1875ffd9726a8b9b6f497b0648d859034#code) recovers the signer with ecrecover and casts that account's ballot; it never asks the account itself.
- [castVote](https://etherscan.io/address/0xd290aab1875ffd9726a8b9b6f497b0648d859034#code) casts the ballot for the caller with no signature.

## Reviewer notes

### Mechanism

castVoteBySig (lines 250-257) builds the EIP-712 digest from the contract's own name, the chain id and its address, recovers the signatory with ecrecover, requires it to be non-zero, and casts that address's ballot. _castVote (lines 259-277) requires the proposal to be Active and the voter not to have voted, and weighs the ballot with the voter's own prior votes in the CRT token (line 264). castVote (lines 246-248) casts the same ballot for msg.sender. At the block the checks diff-valid and diff-badv ran: a signature over the ballot digest passes the recovery line and reverts with 'voting is closed' because the one proposal is executed, while the same call with an invalid v reverts at the signature line. The contract has no owner function (no-owner); its authority sits behind the Timelock its constructor deployed, whose admin is this governor (timelock-admin). The sole proposal's eta was 25 September 2021 and it passed with 2,001 of the 2,000 votes the quorum needs (prop1-raw, quorum), then executed one action: setOwner on the CRT token, to the proposing address (get-actions).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path for voters with code: the runtime code does not contain the ERC-1271 selector (no1271) and the castVoteBySig body (sig-header, sig-recover, sig-act) has no other acceptance branch.
- Ruled out: Not a signature another party checks later (PQ-15): the ballot is weighed in the same call that verifies the signature (sig-act, guards, votes-of); nobody holds it for a later on-chain check.
- Ruled out: Nothing fails on activation day: the recovery is the compiler's ecrecover builtin (sig-recover), not a call with a fixed gas amount, and with no signer moving, diff-valid reverts only at the closed-vote line.
- Ruled out: The signed path is not closed for good: propose needs no approval beyond prior votes above the threshold (propose-open), so voting can open again; this address is not implementation code (not a proxy, and it holds its own proposal history, count).
- Ruled out: The card describes the code that runs: the selectors of both vote functions are in the deployed runtime code (sig-selector, twin-selector), and the source is verified.
- Ruled out: No owner or admin function exists that could change the vote rules: owner() reverts (no-owner) and the verified source has no setter for them.

### Questions

- Whether any address still holds enough CRT voting power to create a proposal, so that a signed ballot could be cast again, is not read here; the one address known to have voted holds no votes now (voter-now).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
