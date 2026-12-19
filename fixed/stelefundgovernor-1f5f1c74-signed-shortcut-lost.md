---
id: stelefundgovernor-1f5f1c74-signed-shortcut-lost
format: 2
title: SteleFundGovernor voters lose castVoteBySig once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed ballot stops, and only for a voter whose account takes real code; castVote keeps
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  name: SteleFundGovernor
  code: verified
  code_url: https://etherscan.io/address/0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters to cast ballots directly before moving their accounts to real code; castVoteBySig stops for
  them.
evidence_level: source
checks:
- id: sig-entry
  source: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 496
  has: function castVoteBySig(
  says: the governor has the signed ballot entry point castVoteBySig
  for:
  - evidence-1
  - what
- id: sig-recover
  source: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 503
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter from the signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-params-entry
  source: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 515
  has: function castVoteWithReasonAndParamsBySig(
  says: the governor has the second signed ballot entry point castVoteWithReasonAndParamsBySig
  for:
  - evidence-1
  - what
- id: sig-params-recover
  source: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 524
  has: address voter = ECDSA.recover(
  says: castVoteWithReasonAndParamsBySig recovers the voter with ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with no code check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: sel-sig
  selector: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  says: the deployed code has castVoteBySig
  for:
  - evidence-1
  - what
- id: sel-sig-params
  selector: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  fn: castVoteWithReasonAndParamsBySig(uint256,uint8,string,bytes,uint8,bytes32,bytes32)
  says: the deployed code has castVoteWithReasonAndParamsBySig
  for:
  - evidence-1
  - what
- id: direct-vote
  source: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 463
  has: function castVote(uint256 proposalId, uint8 support) public virtual override returns (uint256) {
  says: castVote is the direct ballot entry point
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-sender
  source: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 464
  has: address voter = _msgSender();
  says: castVote counts the caller as the voter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-msg
  source: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  file: '@openzeppelin/contracts/utils/Context.sol'
  line: 18
  has: return msg.sender;
  says: _msgSender returns msg.sender
  for:
  - evidence-2
  - justification
  - what
- id: sel-direct
  selector: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  fn: castVote(uint256,uint8)
  says: the deployed code has castVote
  for:
  - evidence-2
  - what
- id: direct-reason
  source: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 471
  has: function castVoteWithReason(
  says: castVoteWithReason is another direct ballot entry point
  for:
  - evidence-2
- id: direct-params
  source: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 483
  has: function castVoteWithReasonAndParams(
  says: castVoteWithReasonAndParams is another direct ballot entry point
  for:
  - evidence-2
- id: vote-body
  source: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 573
  - 576
  has: require(state(proposalId) == ProposalState.Active
  says: _castVote requires an active proposal and records the account's votes
  for:
  - what
- id: token
  call: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  fn: token()(address)
  is: '0xc4f1E00cCfdF3a068e2e6853565107ef59D96089'
  says: the governor takes voting weight from the Stele token
  for:
  - notes
- id: timelock
  call: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  fn: timelock()(address)
  is: '0x970eD260c7B201DAdCa22ea150E419b3EF1572B9'
  says: the governor executes through its timelock
  for:
  - notes
- id: voting-delay
  call: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  fn: votingDelay()(uint256)
  is: 1
  says: voting starts one block after a proposal
  for:
  - notes
- id: voting-period
  call: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  fn: votingPeriod()(uint256)
  is: 272
  says: voting lasts 272 blocks
  for:
  - notes
- id: quorum-num
  call: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  fn: quorumNumerator()(uint256)
  is: 4
  says: the quorum numerator is 4
  for:
  - notes
- id: quorum-den
  call: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  fn: quorumDenominator()(uint256)
  is: 100
  says: the quorum denominator is 100, so quorum is 4 percent
  for:
  - notes
- id: threshold
  call: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  fn: proposalThreshold()(uint256)
  is: 0
  says: the proposal threshold is 0
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  is: 0
  says: the governor holds no ETH at the block
  for:
  - notes
- id: no-proxy
  storage: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo selector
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
- who: r-1f5f1c74, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SteleFundGovernor at 0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c: castVoteBySig and castVoteWithReasonAndParamsBySig
    recover the voter with ECDSA/ecrecover and require the recovered address to equal the signer (Governor.sol lines
    463-524); no ERC-1271 path and no fixed-gas recovery. Direct castVote still counts the same ballot from the
    caller, and an EIP-7702 delegation keeps working. LOW -> INFORMATIONAL PQ-19, liveness: a voter whose account
    takes real code loses only the signed ballot. Not a proxy and not upgradeable; holds no ETH, USDC, WETH or USDT;
    configured with the Stele token and timelock, voting delay 1, voting period 272, quorum 4%, proposal threshold
    0. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: castVoteBySig and castVoteWithReasonAndParamsBySig recover via ECDSA with no ERC-1271 path; castVote and the other direct functions use _msgSender; the governor is not a proxy, holds no ETH or priced tokens, and its configuration reads as stated."
  claims: "eba37a6f2c32e0ccb520453d44b9eb04c388d63d16adef86affae6b5a02a09da"
related: []
---

## What happens

This governor lets a voter cast a ballot with an off-chain ECDSA signature or by a direct call. A voter whose account takes real code recovers nothing, so the signed ballots stop; an EIP-7702 delegation keeps working, and castVote still counts the same ballot.

## Evidence

- The [source](https://etherscan.io/address/0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c#code) recovers the voter with ECDSA in castVoteBySig and castVoteWithReasonAndParamsBySig; no ERC-1271 path.
- The [same source](https://etherscan.io/address/0x1f5f1c74ccba1cb3a0adf918e6538fd494a7fa6c#code) casts the same ballot from the caller in castVote, with no signature.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol lines 496-510) builds the EIP-712 ballot digest from BALLOT_TYPEHASH, proposalId and support, recovers the voter with ECDSA.recover at line 503, and calls _castVote for that address. castVoteWithReasonAndParamsBySig (lines 515-542) does the same with EXTENDED_BALLOT_TYPEHASH, reason and params at line 524. ECDSA.recover reaches ecrecover at ECDSA.sol line 139 with no code check and no ERC-1271 call. _castVote (lines 565-585) requires an active proposal, reads the account's votes at the proposal snapshot from the token and records the ballot. castVote (lines 463-466), castVoteWithReason (lines 471-478) and castVoteWithReasonAndParams (lines 483-491) use _msgSender() = msg.sender (Context.sol line 18) and cast the same ballot with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so its signed ballots revert; a direct call still votes from that account, and an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the voter is the ECDSA recovery, and neither isValidSignature selector is in the deployed code.
- Ruled out: a fixed gas amount or activation break: the recovery calls ecrecover with all remaining gas (ECDSA.sol line 139), and the dossier lists no replay for this contract.
- Ruled out: another signed function left out: the only ECDSA recoveries in the source are castVoteBySig and castVoteWithReasonAndParamsBySig (Governor.sol lines 503 and 524).
- Ruled out: a direct path missing: castVote, castVoteWithReason and castVoteWithReasonAndParams cast the same ballot from the caller with no signature.
- Ruled out: a closed or unconfigured governor: at the block the name is SteleFundGovernor, token 0xc4f1E00cCfdF3a068e2e6853565107ef59D96089, timelock 0x970eD260c7B201DAdCa22ea150E419b3EF1572B9, voting delay 1 block, voting period 272 blocks, quorum 4%, proposal threshold 0; the EIP-1967 slot is empty and the code has no upgradeTo selector.
- Ruled out: a fault usable today: the signed ballot only records the recovered signer's own vote on an active proposal; it moves no funds.
- Ruled out: copies: the dossier lists one address, this one, and no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
