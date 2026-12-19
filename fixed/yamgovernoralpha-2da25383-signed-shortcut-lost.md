---
id: yamgovernoralpha-2da25383-signed-shortcut-lost
format: 2
title: YAM holders whose accounts take real code lose the vote-by-signature path
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account takes real code loses the signed vote; castVote and an EIP-7702 delegation
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2da253835967d6e721c6c077157f9c9742934aea'
  name: YamGovernorAlpha
  project: yam-finance
  code: verified
  code_url: https://etherscan.io/address/0x2da253835967d6e721c6c077157f9c9742934aea#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Vote by calling castVote from the account once it takes real code; the signed ballot stops working there.
evidence_level: source
checks:
- id: sig
  source: '0x2da253835967d6e721c6c077157f9c9742934aea'
  file: YamGovernorAlpha.sol
  lines:
  - 598
  - 600
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the ballot's signer with ecrecover and records the vote for that address
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x2da253835967d6e721c6c077157f9c9742934aea'
  file: YamGovernorAlpha.sol
  lines:
  - 558
  - 561
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote records the caller's own vote through the same _castVote, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x2da253835967d6e721c6c077157f9c9742934aea'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector, so an account with code is never asked for a signature through
    its code
  for:
  - justification
  - what
- id: invalid
  call: '0x2da253835967d6e721c6c077157f9c9742934aea'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)()
  args:
  - 0
  - false
  - 0
  - '0x1122334455667788990011223344556677889900112233445566778899001122'
  - '0x1122334455667788990011223344556677889900112233445566778899001122'
  reverts_with: 'GovernorAlpha::castVoteBySig: invalid signature'
  says: a ballot whose signature recovers nothing is rejected before any vote is recorded
  for:
  - action
  - what
- id: yamtok
  call: '0x2da253835967d6e721c6c077157f9c9742934aea'
  fn: yam()(address)
  is: '0x0aacfbec6a24756c20d41914f2caba817c0d8521'
  says: the governor reads voting weight from the YAM token it stores
  for:
  - what
- id: priorvotes
  source: '0x2da253835967d6e721c6c077157f9c9742934aea'
  file: YamGovernorAlpha.sol
  lines:
  - 612
  - 614
  has: uint256 votes = getPriorVotes(voter, proposal.startBlock);
  says: _castVote reads the voter's weight from the token's votes at the proposal's start block
  for:
  - what
- id: count
  call: '0x2da253835967d6e721c6c077157f9c9742934aea'
  fn: proposalCount()(uint256)
  is: 45
  says: 45 proposals have been created through this governor, the 45th the latest
  for:
  - notes
- id: prop45
  call: '0x2da253835967d6e721c6c077157f9c9742934aea'
  fn: proposals(uint256)(uint256,address,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - 45
  is:
  - 45
  - '0x26881eacc00bcccd7c4ebe14bd7840dd989bf982'
  - 1788877319
  - 25884998
  - 25897343
  - '201664062636824099514174674941'
  - 0
  - false
  - true
  says: 'proposal 45 is executed: 201,664.06 YAM of for-votes, none against, eta 1788877319 (2026-09-08)'
  for:
  - evidence-2
  - what
- id: receipt45
  call: '0x2da253835967d6e721c6c077157f9c9742934aea'
  fn: getReceipt(uint256,address)(bool,bool,uint256)
  args:
  - 45
  - '0x26881eacc00bcccd7c4ebe14bd7840dd989bf982'
  is:
  - true
  - true
  - '201664062636824099514174674941'
  says: the proposer's ballot receipt holds 201,664.06 YAM, the proposal's whole for-tally, cast in support
  for:
  - what
- id: actions45
  call: '0x2da253835967d6e721c6c077157f9c9742934aea'
  fn: getActions(uint256)(address[],uint256[],string[],bytes[])
  args:
  - 45
  is:
  - - '0x8b4f1616751117c38a0f84f9a146cca191ea3ec5'
  - - 0
  - - setPendingAdmin(address)
  - - '0x00000000000000000000000026881eacc00bcccd7c4ebe14bd7840dd989bf982'
  says: proposal 45's single action sets the timelock's pendingAdmin to its proposer
  for:
  - evidence-2
- id: vote45
  tx: '0x5156628950d5c8504aa910cdb3ffed21304f27c781d72b53389f411d66434ced'
  to: '0x2da253835967d6e721c6c077157f9c9742934aea'
  ok: true
  says: the proposer's vote was this transaction to the governor, which succeeded; its calldata selects castVote(uint256,bool)
  for:
  - what
- id: exec45
  tx: '0xc04a9c36ce5775276878c6ea9143bab3b0a1fcaefbd0eebbe3adb598bde750fa'
  to: '0x2da253835967d6e721c6c077157f9c9742934aea'
  ok: true
  says: the execution of proposal 45 was sent to this governor and succeeded, in block 25,933,213 (2026-09-08)
  for:
  - what
- id: tladmin
  call: '0x8b4f1616751117c38a0f84f9a146cca191ea3ec5'
  fn: admin()(address)
  is: '0x26881eacc00bcccd7c4ebe14bd7840dd989bf982'
  says: the timelock's admin at the block is the proposer of proposal 45
  for:
  - evidence-2
  - what
- id: tldelay
  call: '0x8b4f1616751117c38a0f84f9a146cca191ea3ec5'
  fn: delay()(uint256)
  is: 43200
  says: the timelock's delay is 43,200 seconds (12 hours) at the block
  for:
  - notes
- id: quorum
  call: '0x2da253835967d6e721c6c077157f9c9742934aea'
  fn: quorumVotes()(uint256)
  is: '200000000000000000000000000000'
  says: the quorum the one vote cleared is the constant 200,000 YAM
  for:
  - notes
- id: code
  code: '0x2da253835967d6e721c6c077157f9c9742934aea'
  is: contract
  bytes: 14792
  says: the address runs 14,792 bytes of contract code, the verified source the card cites
  for:
  - notes
- id: team
  ref: https://github.com/yam-finance/yamV3/blob/4208d585137cb4b6bfd3296cc83c7746fb84d4fe/contracts/governance/YamGovernorAlpha.sol
  says: Yam Finance's own repository holds this contract's source, identical to the deployed contract
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2da25383, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-88, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YamGovernorAlpha (verified source, project yam-finance from its own repository): the only signature
    check is the plain ecrecover in castVoteBySig (line 598, signatory != 0, voting as the recovered signatory)
    beside the signature-free castVote (lines 558-561) — the PQ-19 shape, with no ERC-1271 selector in the runtime
    code and the signature checked in the same call that records the vote. Re-rated LOW to INFORMATIONAL: PQ-19
    migration notice — a YAM holder whose account takes real code loses the vote-by-signature path but keeps voting
    by calling castVote directly; an EIP-7702 delegation keeps the signed path working. Governance state stated
    as found: proposal 45 (September 2026) passed on one account''s 201,664-YAM receipt against zero, just over
    the constant 200,000 quorum, and set the timelock''s pendingAdmin to the proposer — admin() at the block is
    that account (public incident write-ups tie it to a ~48 WETH drain of the legacy UMA farms; the card states
    the on-chain state, not the incident). The signed path looks unused (all 50 explorer transactions are direct
    calls; log-only, stated). 0 ETH held. Author and refuter agree (15 re-run checks including the 9-field proposal
    tuple); no correction to the draft. Re-settled for the lead''s wording fix on one ruled-out line; no claim changed.'
- who: "reader-88"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims settled: source lines 598-600 and 558-561 show the ecrecover ballot beside signature-free castVote; node re-ran them at the block; no ERC-1271; proposal 45 receipt and timelock admin match; no other card for this address."
  claims: "c0a855492086ea2c7c5845160b75441497f402833276ec562dd0119617036526"
related: []
---

## What happens

YAM holders vote by calling castVote or by a signed ballot anyone submits through castVoteBySig. A ballot is checked with ecrecover only: a holder whose account takes real code loses the signed vote. Proposal 45 (September 2026) passed on one account's vote and made its voter the timelock's admin.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x2da253835967d6e721c6c077157f9c9742934aea#code) recovers the ballot's signer with ecrecover and votes as that address; castVote votes as msg.sender.
- [Proposal 45](https://etherscan.io/tx/0xc04a9c36ce5775276878c6ea9143bab3b0a1fcaefbd0eebbe3adb598bde750fa) set the timelock's pendingAdmin to its proposer; that address is the admin at the block.

## Reviewer notes

### Mechanism

castVote (lines 558-562) casts the caller's ballot through _castVote; castVoteBySig (lines 564-601) rebuilds the EIP-712 ballot digest, recovers its signer with the ecrecover precompile (line 598), reverts on a zero recovery (line 599) and records the vote for the recovered address (line 600). _castVote (lines 603-627) requires an Active proposal, stores one receipt per voter and reads the voter's weight through getPriorVotes (lines 349-361), from the stored YAM token and one LP-staking incentivizer. The code holds no ERC-1271 selector and no SignatureChecker: a plain ecrecover is the only signature check.

Under EIP-8151 a ballot from an account with real code recovers nothing, so castVoteBySig reverts for that holder; the holder still votes by calling castVote, and an EIP-7702 delegation keeps both paths.

State at the block: 45 proposals exist. Proposal 45 was one action, Timelock.setPendingAdmin(0x26881eacc00bcccd7c4ebe14bd7840dd989bf982); its for-tally of 201,664.06 YAM is that proposer's single receipt, against-votes 0, just over the constant 200,000-YAM quorum. It ran from block 25,884,997 (proposed) to 25,933,213 (executed, 2026-09-08); the timelock's admin is that address at the block, its delay 12 hours. The explorer's 50 transactions to this address are all direct calls, none castVoteBySig; I cannot scan logs to rule out an older signed vote.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the runtime code holds no isValidSignature selector (no1271); the only recovery is the precompile call at line 598.
- Ruled out: A fixed-gas finding: Solidity 0.5.15 gives the precompile all remaining gas, and the study's scan lists no constant gas amount.
- Ruled out: The address not in use: five transactions called it in the 90 days before the block, all proposal 45's; the timelock's admin is its proposer at the block.
- Ruled out: A signature another party rechecks later: the ballot is checked only where it is cast, so this stays a migration notice.
- Ruled out: A stored key to rotate: there is none; the ballot is checked against whatever address it recovers.
- Ruled out: The recovery living in other code: the only ecrecover is this contract's own (line 598), on the 14,792 bytes of code the address runs (code).
- Ruled out: A sender-gas-limit failure: no replay of this address is recorded, and proposal 45's four transactions call functions with no recovery.
- Ruled out: What the address holds: no ETH and no priced tokens (value 0); the stake is the vote itself and the timelock executed proposals act through.
- Ruled out: The row's old note describes a Nouns template with SignatureChecker (ECDSA, then ERC-1271); this contract has one plain ecrecover, so the note's mechanism is not this code's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
