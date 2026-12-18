---
id: koredao-e8b88c83-signed-shortcut-lost
format: 2
title: KoreDAO voters whose accounts take real code lose the signed ballot path
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed vote path, and only by moving its account to real code; the direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  name: KoreDAO
  code: verified
  code_url: https://etherscan.io/address/0xe8b88c83573f09b4b1a8e522ef1304735526af31#code
  copies: 2
  family: 6985f325663fbe919370a48735ed0905
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters that a signed ballot stops once their account takes real code; a direct vote call from the account
  keeps working.
evidence_level: source
checks:
- id: name
  call: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  fn: name()(string)
  is: KoreDAO
  says: the governor deployed at this address is named KoreDAO
  for:
  - what
- id: token
  call: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  fn: token()(address)
  is: '0x7b48825edc8478e5367627d2181738b967370bec'
  says: the governor reads its voting weight from the token at 0x7b48825e
  for:
  - what
- id: tokenname
  call: '0x7b48825edc8478e5367627d2181738b967370bec'
  fn: name()(string)
  is: KoreCoin
  says: that token's name is KoreCoin
  for:
  - what
- id: timelock
  call: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  fn: timelock()(address)
  is: '0x0e05ae091d74e922f55c32b071757471e5cd9299'
  says: passed proposals execute through the timelock at 0x0e05ae09
  for:
  - notes
- id: min-delay
  call: '0x0e05ae091d74e922f55c32b071757471e5cd9299'
  fn: getMinDelay()(uint256)
  is: 172800
  says: the timelock's minimum delay is 172800 seconds (two days)
  for:
  - notes
- id: code-governor
  code: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  is: contract
  bytes: 16587
  says: the address holds the deployed 16,587-byte governor code
  for:
  - notes
- id: sel-bysig
  selector: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  says: the deployed code has the signed ballot function
  for:
  - notes
- id: sel-bysig2
  selector: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  fn: castVoteWithReasonAndParamsBySig(uint256,uint8,string,bytes,uint8,bytes32,bytes32)
  says: the deployed code has the second signed ballot function
  for:
  - notes
- id: sel-castvote
  selector: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  fn: castVote(uint256,uint8)
  says: the deployed code has the direct vote function
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  has: 1626ba7e
  absent: true
  says: no final ERC-1271 isValidSignature selector is in the code
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector is in the code
  for:
  - evidence-1
- id: bysig-public
  source: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 496
  - 502
  has: ) public virtual override returns (uint256) {
  says: 'castVoteBySig is public: anyone may submit a signed ballot'
  for:
  - what
- id: bysig-recover
  source: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 503
  has: address voter = ECDSA.recover(
  says: the signed ballot's signer is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 503
  - 510
  has: return _castVote(proposalId, voter, support, "");
  says: the vote is counted for the recovered signer in the same call
  for:
  - evidence-1
  - what
- id: bysig2-recover
  source: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 524
  has: address voter = ECDSA.recover(
  says: the second ballot function recovers the signer the same way
  for:
  - what
- id: direct
  source: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 463
  - 466
  has: address voter = _msgSender();
  says: castVote takes the voter from the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: votecounts
  source: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 565
  - 584
  has: _countVote(proposalId, account, support, weight, params);
  says: a vote counts the voter's own voting weight from the token
  for:
  - what
- id: precompile
  source: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile directly
  for:
  - what
- id: zero-invalid
  source: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 140
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is treated as an invalid signature
  for:
  - what
- id: recover-reverts
  source: '0xe8b88c83573f09b4b1a8e522ef1304735526af31'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 151
  - 154
  has: _throwError(error);
  says: recover reverts on that error, so the signed vote fails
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
- who: r-0xe8b88c83, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KoreDAO, an OpenZeppelin Governor wired to the KoreCoin token: a holder votes by a signed ballot
    anyone submits (castVoteBySig recovers with ecrecover and counts the ballot for whoever recovers) or by a direct
    castVote, so a holder whose account takes real code loses only the signed path; an EIP-7702 delegation still
    recovers, and neither ERC-1271 selector is in the deployed code. PQ-19 (signed-shortcut-lost) re-rated LOW to
    INFORMATIONAL as a migration notice. Use is not established and the card claims nothing about whether ballots
    were ever relayed; the wired KoreCoin token carries its own PQ-19 card for permit and delegateBySig, a separate
    contract. The row counts one more address on this code that no table names, so the card covers this address
    alone. Author and refuter agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief's node checks and the verified source settle each claim: the ballot recovers with ecrecover (Governor.sol:503), castVote votes from msg.sender (464), and no ERC-1271 or pause path exists."
  claims: "609cb1bca180765250c49d669dd587e9eef7a87cce2956120e87fb28012ca984"
related: []
---

## What happens

KoreCoin holders vote on KoreDAO proposals. A holder votes by a call from its own account or by a signed ballot anyone submits. The ballot is recovered with ecrecover; an account that takes real code loses the signed path (an EIP-7702 delegation keeps working), and its direct call still works.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xe8b88c83573f09b4b1a8e522ef1304735526af31#code) recovers the ballot with ECDSA and counts the vote for whoever signed; no ERC-1271 path beside it.
- [castVote](https://etherscan.io/address/0xe8b88c83573f09b4b1a8e522ef1304735526af31#code) casts the caller's own vote with no signature, so the direct path survives the change.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol, lines 496-510) is public: anyone may submit a signed ballot. It recovers the signer with ECDSA.recover (line 503), which calls the ecrecover precompile (ECDSA.sol, line 139) and reverts when the recovery returns zero (lines 140-141, raised through recover at lines 151-154). The vote is then counted for the recovered address in the same call (line 509 into _castVote, lines 565-584), with the signer's own voting weight from the token. castVoteWithReasonAndParamsBySig (lines 515-542) recovers the same way (line 524, counted at line 541). Under EIP-8151 the precompile returns nothing for an account with real code, so that account's ballot reverts; an EIP-7702 delegation still recovers. The direct functions castVote, castVoteWithReason and castVoteWithReasonAndParams take the voter from msg.sender (lines 463-491), so an account with code keeps voting by calling from itself; ballots count only while a proposal is active (line 573), and any holder above the proposal threshold can create one (line 279). Proposals execute through a timelock (timelock() = 0x0E05aE091D74E922f55c32b071757471E5CD9299, minimum delay 172800 seconds). No other function in the verified source recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an account with code: neither isValidSignature selector is in the runtime code, and the ballot's signature is recovered with ECDSA and counted in the same call, never asked from the signer's account.
- Ruled out: a stored key or signer set the recovery is compared with: the vote counts for whatever address the recovery returns, and the contract stores no signer.
- Ruled out: a signature another party holds and this contract checks later: the ballot is recovered and counted inside the call that submits it, so no one relies on it first.
- Ruled out: a failure with nobody migrating: the recovery is a plain ecrecover call with no fixed gas amount in the source, and the dossier records no replay or real failing transaction for this address.
- Ruled out: an implementation-only address: the scaffold found no proxy slot and no delegatecall, and the code check shows the governor's 16,587-byte runtime code deployed here; one more address runs the same code and is its own row.
- Ruled out: a closed path: ballots are accepted whenever a proposal is active, and any holder above the proposal threshold can create one, so nothing here is paused or ended.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
