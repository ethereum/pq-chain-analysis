---
id: governoralpha-a3cf4d03-signed-shortcut-lost
format: 2
title: Veniceswap voters with real code lose the signed vote, keep castVote
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: a voter whose account takes real code loses only the signed vote and keeps castVote.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  name: GovernorAlpha
  project: veniceswap
  code: verified
  code_url: https://etherscan.io/address/0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters who move their accounts to real code to call castVote directly instead of signing.
evidence_level: source
checks:
- id: name-src
  source: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  file: contracts/GovernorAlpha.sol
  line: 6
  has: string public constant name = "Veniceswap Governor Alpha";
  says: the verified source names the governor Veniceswap Governor Alpha
  for:
  - project
- id: name-call
  call: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  fn: name()(string)
  is: Veniceswap Governor Alpha
  says: the runtime answers with the source's name
  for:
  - what
- id: bysig-recover
  source: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  file: contracts/GovernorAlpha.sol
  line: 252
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the ballot signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-vote
  source: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  file: contracts/GovernorAlpha.sol
  line: 254
  has: return _castVote(signatory, proposalId, support);
  says: the recovered address casts the vote
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  file: contracts/GovernorAlpha.sol
  lines:
  - 244
  - 246
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote casts the vote for msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: internal
  source: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  file: contracts/GovernorAlpha.sol
  lines:
  - 257
  - 262
  has: uint96 votes = veni.getPriorVotes(voter, proposal.startBlock);
  says: both paths share _castVote, which requires Active and counts the voter's prior votes
  for:
  - evidence-2
  - what
- id: selector-bysig
  selector: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  says: the runtime code carries castVoteBySig's selector
  for:
  - evidence-1
- id: selector-vote
  selector: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  fn: castVote(uint256,bool)
  says: the runtime code carries castVote's selector
  for:
  - evidence-2
- id: no1271
  bytecode: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 magic-value selector
  for:
  - justification
  - what
- id: gas-call
  bytecode: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  has: 600060018288888860405160008152602001604052604051610dbe9493929190613400565b6020604051602081039080840390855afa
  says: the ecrecover call pushes address 1 and forwards GAS to STATICCALL
  for:
  - notes
- id: count
  call: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  fn: proposalCount()(uint256)
  is: 0
  says: no proposal has been created
  for:
  - evidence-3
  - what
- id: state-req
  source: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  file: contracts/GovernorAlpha.sol
  line: 223
  has: 'require(proposalCount >= proposalId && proposalId > 0, "GovernorAlpha::state: invalid proposal id");'
  says: state reverts for any proposal id while proposalCount is 0
  for:
  - evidence-3
- id: sig-valid
  call: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  args:
  - 1
  - true
  - 28
  - '0x3bd72a45495cdfb57de94bfe3dc4c18628e27c8dee95e56d2a6d23702d370f05'
  - '0x7e51d611c09989316cab03ec10ab314a31b541df916ed1b3368ec72d87571e01'
  reverts_with: 'GovernorAlpha::state: invalid proposal id'
  says: a built valid ballot signature for proposal 1 passes the signature check and reaches the state check
  for:
  - evidence-3
- id: sig-bad
  call: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  args:
  - 1
  - true
  - 28
  - '0x0000000000000000000000000000000000000000000000000000000000000005'
  - '0x7e51d611c09989316cab03ec10ab314a31b541df916ed1b3368ec72d87571e01'
  reverts_with: 'GovernorAlpha::castVoteBySig: invalid signature'
  says: the same ballot with a changed r reverts at the signature check
  for:
  - notes
- id: direct-call
  call: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  fn: castVote(uint256,bool)
  args:
  - 1
  - true
  from: '0x00a4c48021d669f77e0d2f246d442ee3a7a37f85'
  reverts_with: 'GovernorAlpha::state: invalid proposal id'
  says: castVote with no signature reaches the same state check
  for:
  - notes
- id: threshold-call
  call: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  fn: proposalThreshold()(uint256)
  is: 10000000000000000000000000
  says: a proposal needs prior votes above 10,000,000 VENI
  for:
  - what
- id: propose-req
  source: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  file: contracts/GovernorAlpha.sol
  line: 133
  has: 'require(veni.getPriorVotes(msg.sender, sub256(block.number, 1)) > proposalThreshold(), "GovernorAlpha::propose:
    proposer votes below proposal threshold");'
  says: propose requires prior votes above the threshold
  for:
  - what
- id: latest
  call: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  fn: latestProposalIds(address)(uint256)
  args:
  - '0x00a4c48021d669f77e0d2f246d442ee3a7a37f85'
  is: 0
  says: the VENI holder has no earlier proposal
  for:
  - what
- id: veni-addr
  call: '0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7'
  fn: veni()(address)
  is: '0x4258180645c87271da6a76dcc9a3080ca3508e3c'
  says: the governor's veni() is the VENI token
  for:
  - what
- id: veni-supply
  call: '0x4258180645c87271da6a76dcc9a3080ca3508e3c'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: VENI's total supply is 1 billion tokens
  for:
  - what
- id: veni-holder
  call: '0x4258180645c87271da6a76dcc9a3080ca3508e3c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00a4c48021d669f77e0d2f246d442ee3a7a37f85'
  is: 1000000000000000000000000000
  says: one account holds the whole VENI supply
  for:
  - what
- id: veni-delegates
  call: '0x4258180645c87271da6a76dcc9a3080ca3508e3c'
  fn: delegates(address)(address)
  args:
  - '0x00a4c48021d669f77e0d2f246d442ee3a7a37f85'
  is: '0x0000000000000000000000000000000000000000'
  says: the VENI holder has not delegated its votes
  for:
  - what
- id: veni-prior
  call: '0x4258180645c87271da6a76dcc9a3080ca3508e3c'
  fn: getPriorVotes(address,uint256)(uint96)
  args:
  - '0x00a4c48021d669f77e0d2f246d442ee3a7a37f85'
  - 26438998
  is: 0
  says: the VENI holder has no prior votes
  for:
  - what
- id: veni-delegate-src
  source: '0x4258180645c87271da6a76dcc9a3080ca3508e3c'
  file: contracts/veni.sol
  lines:
  - 425
  - 427
  has: return _delegate(msg.sender, delegatee);
  says: VENI's delegate lets a holder delegate its votes
  for:
  - what
- id: veni-move-src
  source: '0x4258180645c87271da6a76dcc9a3080ca3508e3c'
  file: contracts/veni.sol
  lines:
  - 500
  - 508
  has: _moveDelegates(currentDelegate, delegatee, delegatorBalance);
  says: delegating moves the holder's token balance into votes
  for:
  - what
- id: holder-code
  code: '0x00a4c48021d669f77e0d2f246d442ee3a7a37f85'
  is: empty
  says: the VENI holder has no code
  for:
  - what
- id: holder-nonce
  nonce: '0x00a4c48021d669f77e0d2f246d442ee3a7a37f85'
  min: 1
  says: the VENI holder has sent transactions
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
- who: r-a3cf4d03, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address runs Veniceswap''s GovernorAlpha: castVoteBySig recovers the voter with ecrecover
    and casts that account''s vote, with no ERC-1271 selector in the runtime code; castVote casts the vote for msg.sender
    with no signature. A voter whose account takes real code loses the signed vote; an EIP-7702 delegation keeps
    both. Migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced). The governor is dormant at the
    block: proposalCount is 0 and no vote is open, but the account holding all 1e27 VENI can delegate and propose,
    so the path is dormant, not closed. The fix is a notice: use castVote directly once the account takes real code.
    The refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks settle it: castVoteBySig recovers with ecrecover and casts the signer's vote with no ERC-1271 path, castVote counts msg.sender, and proposalCount is 0 with a live VENI holder."
  claims: "e7803cacf1c46939c8d53250b21d838bb729f2fb1724ac92dbb0e49c902cfcc1"
related: []
---

## What happens

Veniceswap's governor counts a vote from the voter's own castVote call or a signed ballot recovered by castVoteBySig. A voter whose account takes real code loses the signed vote and keeps castVote; a 7702 delegation keeps both. No proposal exists yet; the holder of all VENI can delegate and propose.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7#code) recovers the signer with ecrecover and casts that account's vote.
- [castVote](https://etherscan.io/address/0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7#code) casts the vote for msg.sender, so a voter with real code still votes directly.
- [GovernorAlpha](https://etherscan.io/address/0xa3cf4d03b8f73226288f1bf2afb6f604a48bbbd7#code) has no proposal yet: proposalCount reads 0 and a valid ballot for proposal 1 reverts at the state check.

## Reviewer notes

### Mechanism

castVoteBySig (GovernorAlpha.sol lines 248-255) builds an EIP-712 ballot digest, recovers the signer with ecrecover, requires a non-zero address and calls _castVote(signatory, proposalId, support). castVote (lines 244-246) calls the same _castVote with msg.sender. _castVote (lines 257-275) requires the proposal to be Active and the voter not to have voted, counts veni.getPriorVotes(voter, proposal.startBlock) and records the receipt. No ERC-1271 call is made: castVoteBySig recovers with ecrecover only, so a voter whose account takes real code recovers nothing under EIP-8151 and castVoteBySig reverts at its signature check, while castVote still records the caller's vote. At block 26,438,999 proposalCount is 0, so state(1) reverts at its proposal-id check; a built valid signature for proposal 1 passes the ecrecover line and reverts there, while a changed r reverts at the signature line. The account 0x00a4c48021d669f77e0d2f246d442ee3a7a37f85 holds the whole VENI supply (1e27 = totalSupply), has no code and has sent transactions, has not delegated (delegates = 0, prior votes = 0), and VENI's delegate(address) moves its balance into votes; propose needs prior votes above 10,000,000 VENI, so it can delegate and propose. The signed path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path for a voter with real code: castVoteBySig calls ecrecover only (lines 248-255) and the runtime code has no ERC-1271 selector.
- Ruled out: Not a fixed-gas recovery: the runtime bytecode pushes address 1 and forwards GAS to the STATICCALL, not a fixed amount.
- Ruled out: No stored or fixed signer to rotate: the recovered address is the voter itself (lines 252-254), not compared with a stored key.
- Ruled out: The direct vote stays open: castVote passes msg.sender to the same internal vote function and reaches the same state check without a signature.
- Ruled out: Dormant, not closed: proposalCount is 0; the account holding all VENI has no code, has sent transactions, has not delegated, and can delegate and propose.
- Ruled out: The verified source matches the runtime code: both vote functions' selectors are in the runtime bytecode and name() returns the source's name.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
