---
id: zerogovernor-a0dafaee-signed-shortcut-lost
format: 2
title: M^0 voters whose accounts take real code lose some signed ZeroGovernor votes
status: confirmed
severity: INFORMATIONAL
justification: A voter loses only the v, r, s signed vote by taking real code; an EIP-7702 delegation still signs,
  castVote stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  name: ZeroGovernor
  project: m0
  code: verified
  code_url: https://etherscan.io/address/0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell ZERO voters that castVoteBySig with v, r, s stops once their account takes real code; castVote keeps
  working.
evidence_level: source
checks:
- id: bysig-vrs
  source: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  file: lib/ttg/src/abstract/BatchGovernor.sol
  line: 145
  has: _getSignerAndRevertIfInvalidSignature(_getBallotDigest(proposalId_, support_), v_, r_, s_),
  says: castVoteBySig with v, r, s casts the vote for the recovered signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  file: lib/ttg/lib/common/src/ERC712Extended.sol
  line: 150
  has: (error_, signer_) = SignatureChecker.recoverECDSASigner(digest_, v_, r_, s_);
  says: the signer is taken from ECDSA recovery alone
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  file: lib/ttg/lib/common/src/libs/SignatureChecker.sol
  line: 190
  has: signer = ecrecover(digest, v, r, s);
  says: recovery uses the ecrecover precompile with all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  file: lib/ttg/lib/common/src/libs/SignatureChecker.sol
  line: 192
  has: (signer == address(0)) ? (Error.InvalidSignature, address(0))
  says: a recovery that returns nothing is an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  file: lib/ttg/lib/common/src/ERC712Extended.sol
  line: 190
  has: if (error_ == SignatureChecker.Error.InvalidSignature) revert InvalidSignature();
  says: an empty recovery reverts with InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: bysig-bytes
  source: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  file: lib/ttg/src/abstract/BatchGovernor.sol
  line: 159
  has: _revertIfInvalidSignature(voter_, _getBallotDigest(proposalId_, support_), signature_);
  says: castVoteBySig naming the voter checks the signature against that voter
  for:
  - evidence-2
  - what
- id: erc1271
  source: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  file: lib/ttg/lib/common/src/ERC712Extended.sol
  lines:
  - 125
  - 129
  has: if (SignatureChecker.isValidERC1271Signature(signer_, digest_, signature_)) return;
  says: the named-voter check tries ECDSA, then asks the voter by ERC-1271
  for:
  - evidence-2
  - what
- id: direct
  source: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  file: lib/ttg/src/abstract/BatchGovernor.sol
  lines:
  - 105
  - 106
  has: return _castVote(msg.sender, proposalId_, support_, "");
  says: castVote votes for the caller with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: weight
  source: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  file: lib/ttg/src/abstract/BatchGovernor.sol
  line: 456
  has: weight_ = getVotes(voter_, _proposals[proposalId_].voteStart - 1);
  says: a vote's weight is the voter's ZERO votes at the snapshot
  for:
  - what
- id: getvotes
  source: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  file: lib/ttg/src/abstract/BatchGovernor.sol
  lines:
  - 390
  - 391
  has: return IEpochBasedVoteToken(voteToken).getPastVotes(account_, timepoint_);
  says: getVotes reads the voter's past votes from the vote token
  for:
  - what
- id: clock
  call: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  fn: clock()(uint48)
  is: 64
  says: the governor is in epoch 64 at the block
  for:
  - what
- id: token-name
  call: '0x988567fe094570cce1ffda29d1f2d842b70492be'
  fn: name()(string)
  is: Zero by M^0
  says: the vote token is Zero by M^0 (ZERO)
  for:
  - action
  - what
- id: live
  call: '0x119fbeedd4f4f4298fb59b720d5654442b81ae2c'
  fn: zeroGovernor()(address)
  is: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  says: the M^0 Registrar names this address its zero governor at the block
  for:
  - what
- id: token
  call: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  fn: voteToken()(address)
  is: '0x988567fe094570cce1ffda29d1f2d842b70492be'
  says: votes are weighted by the ZERO token
  for:
  - action
  - what
- id: supply
  call: '0x988567fe094570cce1ffda29d1f2d842b70492be'
  fn: pastTotalSupply(uint256)(uint256)
  args:
  - 63
  is: 1094766182833919
  says: ZERO total supply at epoch 63 is nonzero
  for:
  - what
- id: threshold
  call: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  fn: proposalThreshold()(uint256)
  is: 0
  says: anyone can open a proposal; the threshold is 0
  for:
  - what
- id: propose
  source: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  file: lib/ttg/src/abstract/ThresholdGovernor.sol
  lines:
  - 56
  - 63
  has: function propose(
  says: propose is external and has no caller restriction
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  is: 0
  says: the governor holds no ETH at the block
  for:
  - notes
- id: zero-bal
  call: '0x988567fe094570cce1ffda29d1f2d842b70492be'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  is: 0
  says: the governor holds no ZERO tokens at the block
  for:
  - notes
- id: sel-vrs
  selector: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  says: the runtime code exposes castVoteBySig with v, r, s
  for:
  - evidence-1
- id: sel-bytes
  selector: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  fn: castVoteBySig(address,uint256,uint8,bytes)
  says: the runtime code exposes castVoteBySig naming the voter
  for:
  - evidence-2
- id: sel-direct
  selector: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  fn: castVote(uint256,uint8)
  says: the runtime code exposes castVote
  for:
  - evidence-3
- id: author
  source: '0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe'
  file: lib/ttg/src/ZeroGovernor.sol
  line: 16
  has: '@author M^0 Labs'
  says: the verified source names M^0 Labs as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a0dafaee, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address is M^0''s live ZeroGovernor, which the Registrar names as the ZeroGovernor and whose
    ZERO holders vote directly or by signature. Its castVoteBySig overloads with v, r, s recover the voter with
    ECDSA only (no ERC-1271 fallback), so a voter whose account takes real code loses those forms; the overloads
    naming the voter try ECDSA and then ERC-1271. castVote counts the caller''s own vote with no signature. A voter
    loses only the signed form, and only by moving its account to real code; an EIP-7702 delegation still recovers.
    Migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced). The fix is a notice: use castVote directly
    once the account takes real code. The refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks settle it: the v, r, s castVoteBySig forms recover with ECDSA only, the voter-named bytes forms try ERC-1271, and castVote votes for the caller; the governor is live."
  claims: "a9154d1d98305a1b1cddb2708500706a5c8bd538f7f46730d8cc23878e936837"
related: []
---

## What happens

M^0's live ZeroGovernor counts ZERO holders' votes cast directly or by signature. The v, r, s forms count the vote for the address ECDSA recovers, so a voter whose account takes real code loses them; forms naming the voter also try ERC-1271. castVote counts the caller's own vote with no signature.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe#code) with v, r, s votes for the address ECDSA recovers, with no ERC-1271 fallback.
- [castVoteBySig](https://etherscan.io/address/0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe#code) naming the voter tries ECDSA, then asks the voter's code by ERC-1271.
- [castVote](https://etherscan.io/address/0xa0dafaeea4a1d44534e1b9227e19cae6358b80fe#code) counts the caller's own vote and takes no signature.

## Reviewer notes

### Mechanism

castVoteBySig(proposalId,support,v,r,s) (BatchGovernor lines 136-150), and likewise castVotesBySig, castVoteWithReasonBySig and castVotesWithReasonBySig with v, r, s (lines 165-187, 206-226, 242-266), pass the address recovered by _getSignerAndRevertIfInvalidSignature (ERC712Extended lines 142-153) to _castVote as the voter. Recovery is ecrecover (SignatureChecker line 190); under EIP-8151 it returns zero for an account with real code, which becomes InvalidSignature (line 192) and reverts (ERC712Extended line 190), so such a voter cannot vote this way. The overloads naming the voter and taking a bytes signature (BatchGovernor lines 153-162, 190-203, 229-239, 269-287) call _revertIfInvalidSignature (ERC712Extended lines 124-131): ECDSA first, then the voter's isValidSignature (ERC-1271). castVote, castVotes and the WithReason forms (lines 105-133) vote for msg.sender with no signature. A vote's weight is the voter's ZERO votes at the snapshot epoch (getVotes, line 390; _castVote, line 456).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the v, r, s overloads: none; ERC-1271 is called only from _revertIfInvalidSignature, used by the overloads that name the voter (ERC712Extended lines 124-131).
- Ruled out: a fixed gas amount: ecrecover is called from Solidity with all gas (SignatureChecker line 190), so nothing fails on activation day with nobody migrating; the dossier holds no replay.
- Ruled out: a retired governor: the M^0 Registrar's zeroGovernor() returns this address at the block; the row records no calls in the 90 days to the block, but anyone can open a proposal (proposalThreshold 0, propose has no caller restriction) and ZERO has voting supply at epoch 63, so the path is open.
- Ruled out: copies: the dossier lists none; this address alone answers name() as ZeroGovernor and runs the code.
- Ruled out: whose money: the tool reads value $0 at the block, with 0 ETH and 0 ZERO held; what is at stake is ZERO holders' votes on proposals that reset M^0's governors, so whose is left empty.
- Ruled out: another signature scheme for accounts with real code: the bytes overloads that name the voter fall back to ERC-1271, so they keep working for accounts that answer it; the notice is for the v, r, s overloads.
- Ruled out: a later check after others relied on a signature: a ballot signature is checked in the same call that casts the vote, and a failed check reverts, so nothing is locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
