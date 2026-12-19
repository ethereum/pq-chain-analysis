---
id: gitcoingovernor-1a84384e-signed-shortcut-lost
format: 2
title: Gitcoin voters whose accounts take real code lose the signed vote
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: a voter whose account takes real code still votes by calling castVote itself.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  name: GitcoinGovernor
  code: verified
  code_url: https://etherscan.io/address/0x1a84384e1f1b12d53e60c8c528178dc87767b488#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell GTC voters that once their accounts take real code they must vote here by calling castVote themselves.
evidence_level: source
checks:
- id: deployed
  code: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  is: contract
  bytes: 19144
  says: the address holds 19,144 bytes of contract code
  for:
  - notes
- id: name
  call: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  fn: name()(string)
  is: GTC Governor Bravo
  says: the governor names itself GTC Governor Bravo
  for:
  - action
  - what
- id: token
  call: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  fn: token()(address)
  is: '0xde30da39c46104798bb5aa3fe8b9e0e1f348163f'
  says: the governor reads voting weight from the GTC token
  for:
  - what
- id: gtc-name
  call: '0xde30da39c46104798bb5aa3fe8b9e0e1f348163f'
  fn: name()(string)
  is: Gitcoin
  says: the voting token names itself Gitcoin
  for:
  - what
- id: gtc-symbol
  call: '0xde30da39c46104798bb5aa3fe8b9e0e1f348163f'
  fn: symbol()(string)
  is: GTC
  says: the voting token's symbol is GTC
  for:
  - action
- id: direct
  source: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  file: GitcoinGovernor.sol
  lines:
  - 3158
  - 3160
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig
  source: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  file: GitcoinGovernor.sol
  lines:
  - 3191
  - 3205
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter from an ECDSA signature
  for:
  - evidence-1
  - what
- id: params
  source: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  file: GitcoinGovernor.sol
  lines:
  - 3210
  - 3237
  has: address voter = ECDSA.recover(
  says: castVoteWithReasonAndParamsBySig recovers the voter from ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  file: GitcoinGovernor.sol
  line: 667
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover gets the signer from ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  file: GitcoinGovernor.sol
  lines:
  - 3260
  - 3271
  has: _countVote(proposalId, account, support, weight, params);
  says: the recovered or calling voter's GTC weight is counted
  for:
  - what
- id: votes
  source: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  file: GitcoinGovernor.sol
  lines:
  - 5046
  - 5052
  has: return token.getPriorVotes(account, blockNumber);
  says: voting weight is the voter's checkpointed GTC balance
  for:
  - what
- id: msg-sender
  source: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  file: GitcoinGovernor.sol
  lines:
  - 2411
  - 2413
  has: return msg.sender;
  says: _msgSender returns msg.sender
  for:
  - justification
  - what
- id: sel-bysig
  selector: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  says: the deployed governor exposes castVoteBySig
  for:
  - what
- id: sel-vote
  selector: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  fn: castVote(uint256,uint8)
  says: the deployed governor exposes castVote
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the deployed governor has no ERC-1271 signature check
  for:
  - what
- id: no-permit
  selector: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the deployed governor has no ERC-20 permit selector
  for:
  - notes
- id: no-delegate
  selector: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the deployed governor has no delegateBySig selector
  for:
  - notes
- id: timelock
  call: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  fn: timelock()(address)
  is: '0x57a8865cfb1ecef7253c27da6b4bc3daee5be518'
  says: the governor's timelock is the GitcoinDAO timelock
  for:
  - evidence-2
  - what
- id: admin
  call: '0x57a8865cfb1ecef7253c27da6b4bc3daee5be518'
  fn: admin()(address)
  is: '0xef41cbd211076e8b1901e214bf751d404cf06638'
  says: the timelock's admin at the block is 0xef41cbd211076e8b1901e214bf751d404cf06638
  for:
  - evidence-2
  - what
- id: charlie
  call: '0xef41cbd211076e8b1901e214bf751d404cf06638'
  fn: name()(string)
  is: Gitcoin Governor Charlie
  says: the timelock admin names itself Gitcoin Governor Charlie
  for:
  - evidence-2
  - what
- id: executor
  source: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  file: GitcoinGovernor.sol
  lines:
  - 5249
  - 5261
  has: _timelock.executeTransaction(targets[i], values[i], "", calldatas[i], eta);
  says: the governor executes proposals through the timelock
  for:
  - notes
- id: tl-admin
  source: '0x57a8865cfb1ecef7253c27da6b4bc3daee5be518'
  file: Timelock.sol
  line: 278
  has: 'require(msg.sender == admin, "Timelock::executeTransaction: Call must come from admin.");'
  says: the timelock executes only calls from its admin
  for:
  - notes
- id: tl-pending
  source: '0x57a8865cfb1ecef7253c27da6b4bc3daee5be518'
  file: Timelock.sol
  lines:
  - 250
  - 252
  has: 'require(msg.sender == address(this), "Timelock::setPendingAdmin: Call must come from Timelock.");'
  says: only the timelock itself can set a pending admin
  for:
  - evidence-3
  - what
- id: tl-accept
  source: '0x57a8865cfb1ecef7253c27da6b4bc3daee5be518'
  file: Timelock.sol
  lines:
  - 242
  - 245
  has: 'require(msg.sender == pendingAdmin, "Timelock::acceptAdmin: Call must come from pendingAdmin.");'
  says: the timelock makes its pending admin the admin on acceptAdmin
  for:
  - evidence-3
  - what
- id: accept-admin
  source: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  file: GitcoinGovernor.sol
  lines:
  - 5298
  - 5300
  has: function __acceptAdmin() public {
  says: the public __acceptAdmin calls the timelock's acceptAdmin
  for:
  - evidence-3
  - what
- id: tl-queue
  source: '0x57a8865cfb1ecef7253c27da6b4bc3daee5be518'
  file: Timelock.sol
  line: 258
  has: 'require(msg.sender == admin, "Timelock::queueTransaction: Call must come from admin.");'
  says: only the timelock's admin can queue a transaction
  for:
  - evidence-2
  - what
- id: tl-exec
  source: '0x57a8865cfb1ecef7253c27da6b4bc3daee5be518'
  file: Timelock.sol
  line: 278
  has: 'require(msg.sender == admin, "Timelock::executeTransaction: Call must come from admin.");'
  says: only the timelock's admin can execute a transaction
  for:
  - evidence-2
  - what
- id: noqueue
  call: '0x57a8865cfb1ecef7253c27da6b4bc3daee5be518'
  fn: queueTransaction(address,uint256,string,bytes,uint256)(bytes32)
  args:
  - '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  - 0
  - ''
  - 0x
  - 9999999999
  from: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  reverts_with: 'Timelock::queueTransaction: Call must come from admin.'
  says: the timelock refuses a queueTransaction call from this governor
  for:
  - evidence-2
  - what
- id: noexec
  call: '0x57a8865cfb1ecef7253c27da6b4bc3daee5be518'
  fn: executeTransaction(address,uint256,string,bytes,uint256)(bytes)
  args:
  - '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  - 0
  - ''
  - 0x
  - 9999999999
  from: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  reverts_with: 'Timelock::executeTransaction: Call must come from admin.'
  says: the timelock refuses an executeTransaction call from this governor
  for:
  - evidence-2
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  is: '0'
  says: the governor holds 0 ETH at the block
  for:
  - notes
- id: gtc-bal
  call: '0xde30da39c46104798bb5aa3fe8b9e0e1f348163f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  is: '0'
  says: the governor holds 0 GTC at the block
  for:
  - notes
- id: voting-period
  call: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  fn: votingPeriod()(uint256)
  is: '40320'
  says: the voting period is 40,320 blocks
  for:
  - notes
- id: pending-admin
  call: '0x57a8865cfb1ecef7253c27da6b4bc3daee5be518'
  fn: pendingAdmin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the timelock has no pending admin at the block
  for:
  - notes
- id: impl-slot
  storage: '0x1a84384e1f1b12d53e60c8c528178dc87767b488'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so this is not a proxy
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
- who: r-1a84384e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: it says this governor executes through the timelock, but the timelock''s admin is
    Gitcoin Governor Charlie and Timelock.queueTransaction/executeTransaction accept only the admin (Timelock.sol
    lines 258, 278), so calls from this governor revert; the bullet should say the governor is configured to use
    a timelock it cannot queue or execute through.; what-3: it states only that the timelock''s admin is Charlie,
    not this governor, without stating that this governor is dormant/retired from t (the card was edited after this
    answer)'
- who: reader-134, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gitcoin Governor Bravo: castVoteBySig and castVoteWithReasonAndParamsBySig recover the voter
    with ECDSA.recover (GitcoinGovernor.sol 3191-3237) beside direct castVote (3158-3186). LOW -> INFORMATIONAL
    PQ-19, liveness: a voter whose account takes real code loses only the signed vote. Resolved the refuter''s objections:
    what-3 and evidence-2 now state that the timelock''s admin is Gitcoin Governor Charlie and queueTransaction/executeTransaction
    accept only the admin (Timelock.sol 258, 278), so this governor is dormant and cannot queue or execute; a new
    evidence bullet states the hand-back (setPendingAdmin by the timelock, then the public __acceptAdmin). ''No
    vote is open at the block'' is not claimed because no check backs it (proposal ids are hashes; no counter).'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: GitcoinGovernor.sol 3191-3237 recover the voter with ECDSA.recover beside direct castVote (3158-3186); the timelock admin is Gitcoin Governor Charlie and queueTransaction/executeTransaction accept only the admin, so the governor is dormant from its timelock, while setPendingAdmin plus the public __acceptAdmin can hand it back. The PQ-19 migration notice holds."
  claims: "240fd6e12f22c5ea5fb71d54d6ea898eb8c0a8fcad4303769e38d0338d3dac39"
related: []
---

## What happens

Governor Bravo counts a vote from the voter's own call or an ECDSA signature. A voter whose account takes real code loses only the signed vote; an EIP-7702 delegation keeps both. The timelock's admin is Gitcoin Governor Charlie, so this governor cannot queue or execute; Charlie can hand it back.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x1a84384e1f1b12d53e60c8c528178dc87767b488#code) and the params variant take the voter from ECDSA.recover; castVote takes the caller.
- [The timelock](https://etherscan.io/address/0x57a8865cfb1ecef7253c27da6b4bc3daee5be518#code) is administered by Gitcoin Governor Charlie; this governor cannot queue or execute through it.
- [The timelock](https://etherscan.io/address/0x57a8865cfb1ecef7253c27da6b4bc3daee5be518#readContract) can set a pending admin, and this governor's public __acceptAdmin can accept it.

## Reviewer notes

### Mechanism

castVoteBySig (GitcoinGovernor.sol lines 3191-3205) and castVoteWithReasonAndParamsBySig (lines 3210-3237) recover the voter with ECDSA.recover, which calls ecrecover only (line 667), and pass that address to _castVote (lines 3260-3271), which reads the voter's GTC weight through token.getPriorVotes (lines 5046-5052). castVote, castVoteWithReason and castVoteWithReasonAndParams (lines 3158-3186) pass _msgSender() (msg.sender, lines 2411-2413) to the same _castVote. Under EIP-8151 ecrecover returns nothing for an account with real code, so only the two BySig paths fail for such a voter; an EIP-7702 delegation still recovers. At block 26,438,999 timelock() answers 0x57a8865cfb1ecef7253c27da6b4bc3daee5be518, whose admin() is 0xef41cbd211076e8b1901e214bf751d404cf06638 (Gitcoin Governor Charlie), not this governor; Timelock.sol lines 258 and 278 let only the admin call queueTransaction and executeTransaction, so this governor is dormant from its timelock and cannot queue or execute proposals through it. The timelock itself can set a pending admin (line 250) and anyone can call this governor's public __acceptAdmin (line 5298), so Charlie's governance can hand the timelock back.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with real code: the source has no isValidSignature, and its selector is absent from the deployed code.
- Ruled out: another signed function in this governor: the other ECDSA.recover calls in the flattened file belong to ERC20Permit and ERC20Votes, which GitcoinGovernor does not inherit; the deployed code has no permit or delegateBySig selector.
- Ruled out: the path closed for good: the governor is dormant from its timelock (admin Charlie; queueTransaction and executeTransaction accept only the admin), but the timelock itself can set a pending admin (Timelock.sol line 250) and anyone can call this governor's public __acceptAdmin (line 5298) to make it admin.
- Ruled out: a rated issue: ECDSA.recover forwards all gas to the ecrecover precompile, so no fixed-gas failure, and the dossier lists no replay of this code under EIP-8151.
- Ruled out: an unused implementation: the address is a standalone contract of 19,144 bytes, not a proxy or implementation; name(), token() and timelock() answer at the block.
- Ruled out: a direct-path failure: castVote counts the caller's own vote (line 3159), so a voter with real code keeps voting by direct call.
- Ruled out: whether any vote is open at the block: not claimed; proposal ids are hashes and the governor has no proposal counter, so no check reads it here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
