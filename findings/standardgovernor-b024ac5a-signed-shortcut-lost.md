---
id: standardgovernor-b024ac5a-signed-shortcut-lost
format: 2
title: M^0 voters whose accounts take real code lose some signed standard votes
status: confirmed
severity: INFORMATIONAL
justification: A voter loses only the v, r, s signed vote, and only by moving its account to real code; castVote
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb024ac5a7c6bc92fbacc8c3387e628a07e1da016'
  name: StandardGovernor
  project: m0
  code: verified
  code_url: https://etherscan.io/address/0xb024ac5a7c6bc92fbacc8c3387e628a07e1da016#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell POWER voters that castVoteBySig with v, r, s stops once their account takes real code; castVote keeps
  working.
evidence_level: source
checks:
- id: bysig-vrs
  source: '0xb024ac5a7c6bc92fbacc8c3387e628a07e1da016'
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
  source: '0xb024ac5a7c6bc92fbacc8c3387e628a07e1da016'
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
  source: '0xb024ac5a7c6bc92fbacc8c3387e628a07e1da016'
  file: lib/ttg/lib/common/src/libs/SignatureChecker.sol
  line: 190
  has: signer = ecrecover(digest, v, r, s);
  says: recovery uses the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: bysig-bytes
  source: '0xb024ac5a7c6bc92fbacc8c3387e628a07e1da016'
  file: lib/ttg/src/abstract/BatchGovernor.sol
  line: 159
  has: _revertIfInvalidSignature(voter_, _getBallotDigest(proposalId_, support_), signature_);
  says: castVoteBySig naming the voter checks the signature against that voter
  for:
  - evidence-2
  - what
- id: erc1271
  source: '0xb024ac5a7c6bc92fbacc8c3387e628a07e1da016'
  file: lib/ttg/lib/common/src/ERC712Extended.sol
  lines:
  - 125
  - 129
  has: if (SignatureChecker.isValidERC1271Signature(signer_, digest_, signature_)) return;
  says: the named-voter check tries ECDSA, then asks the voter by ERC-1271 with the full signature
  for:
  - evidence-2
  - what
- id: direct
  source: '0xb024ac5a7c6bc92fbacc8c3387e628a07e1da016'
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
- id: live
  call: '0x119fbeedd4f4f4298fb59b720d5654442b81ae2c'
  fn: standardGovernor()(address)
  is: '0xb024ac5a7c6bc92fbacc8c3387e628a07e1da016'
  says: the M^0 Registrar names this address its standard governor at the block
  for:
  - what
- id: token
  call: '0xb024ac5a7c6bc92fbacc8c3387e628a07e1da016'
  fn: voteToken()(address)
  is: '0x5983b89fa184f14917013b9c3062afd9434c5b03'
  says: votes are weighted by the POWER token
  for:
  - action
  - what
- id: author
  source: '0xb024ac5a7c6bc92fbacc8c3387e628a07e1da016'
  file: lib/ttg/src/StandardGovernor.sol
  line: 18
  has: '@author M^0 Labs'
  says: the verified source names M^0 Labs as its author
  for:
  - project
  - what
- id: symbol
  call: '0x5983b89fa184f14917013b9c3062afd9434c5b03'
  fn: symbol()(string)
  is: POWER
  says: the vote token's symbol is POWER
  for:
  - action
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
- who: r-b024ac5a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "c20f1554fa928f324981670aa49a7cbab273b4f513d8f2ee0067ba5ac8b39485"
related: []
---

## What happens

M^0's live standard governor counts POWER holders' votes cast directly or by a signature anyone submits. The v, r, s forms count the vote for whatever address ECDSA recovers, so a voter whose account takes real code loses them; the forms naming the voter ask its code by ERC-1271.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xb024ac5a7c6bc92fbacc8c3387e628a07e1da016#code) with v, r, s votes for the address ECDSA recovers, with no other check.
- [castVoteBySig](https://etherscan.io/address/0xb024ac5a7c6bc92fbacc8c3387e628a07e1da016#code) naming the voter tries ECDSA, then asks the voter's code by ERC-1271.
- [castVote](https://etherscan.io/address/0xb024ac5a7c6bc92fbacc8c3387e628a07e1da016#code) counts the caller's own vote and takes no signature.

## Reviewer notes

### Mechanism

castVoteBySig(proposalId,support,v,r,s) (BatchGovernor lines 136-150), and likewise castVotesBySig and castVoteWithReasonBySig with v, r, s, pass the address returned by _getSignerAndRevertIfInvalidSignature (ERC712Extended lines 142-153) to _castVote as the voter. Recovery is ecrecover (SignatureChecker line 190); under EIP-8151 it returns zero for an account with real code, which reverts with InvalidSignature, so such a voter cannot vote this way. The overloads that name the voter and take a bytes signature (line 153 on) call _revertIfInvalidSignature (ERC712Extended lines 124-131): ECDSA first, then the voter's isValidSignature with the full signature bytes. castVote, castVotes and the WithReason forms (lines 105-133) vote for msg.sender with no signature. Guards on every form: the proposal must be Active (StandardGovernor line 365), the voter must have POWER at the previous epoch and must not have voted (BatchGovernor lines 477-478); there is no pause flag or role check. A voter who votes on all proposals of an epoch is marked as participating in POWER and minted ZERO (StandardGovernor lines 373-383), by either path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the v, r, s overloads: they have none (ERC712Extended lines 142-153); the overloads that name the voter do (lines 124-131), so the notice covers only the v, r, s forms.
- Ruled out: a fixed gas amount: ecrecover is called from Solidity with all gas (SignatureChecker line 190), so nothing breaks with nobody migrating.
- Ruled out: a retired governor: the M^0 Registrar's standardGovernor() returns this address at the block.
- Ruled out: copies: the dossier lists none.
- Ruled out: whose money: the address holds nothing priced at the block (value 0); what is at stake is POWER holders' votes and their ZERO rewards, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
