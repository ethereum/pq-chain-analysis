---
id: fraxgovernoromega-bcb25d75-signed-shortcut-lost
format: 2
title: Governor voters whose accounts take real code can no longer vote by signature
status: confirmed
severity: INFORMATIONAL
justification: Only voting by signature stops for a voter whose account takes real code; a direct vote still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcb25d7582d0738a77508096b05488d49181b255'
  name: FraxGovernorOmega
  code: verified
  code_url: https://etherscan.io/address/0xbcb25d7582d0738a77508096b05488d49181b255#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell stFLIP voters to vote with castVote from their own account once their accounts take real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xbcb25d7582d0738a77508096b05488d49181b255'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover returns the address ecrecover gives, with no ERC-1271 call
  for:
  - justification
  - what
- id: sig-vote
  source: '0xbcb25d7582d0738a77508096b05488d49181b255'
  file: lib/frax-governance/src/governor/Governor.sol
  lines:
  - 386
  - 388
  has: address voter = ECDSA.recover(
  says: castVoteBySig counts the vote for the address recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: sig-vote-fractional
  source: '0xbcb25d7582d0738a77508096b05488d49181b255'
  file: lib/frax-governance/src/governor/GovernorCountingFractional.sol
  lines:
  - 252
  - 273
  has: address voter = ECDSA.recover(
  says: castVoteWithReasonAndParamsBySig counts the vote for the recovered address
  for:
  - what
- id: direct-vote
  source: '0xbcb25d7582d0738a77508096b05488d49181b255'
  file: lib/frax-governance/src/governor/Governor.sol
  lines:
  - 362
  - 365
  has: address voter = _msgSender();
  says: castVote counts the vote for the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-vote-params
  source: '0xbcb25d7582d0738a77508096b05488d49181b255'
  file: lib/frax-governance/src/governor/Governor.sol
  lines:
  - 378
  - 381
  has: return _castVote(proposalId, voter, support, reason, params);
  says: castVoteWithReasonAndParams counts the caller's vote with reason and params, with no signature
  for:
  - action
- id: no-1271
  bytecode: '0xbcb25d7582d0738a77508096b05488d49181b255'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: token
  call: '0xbcb25d7582d0738a77508096b05488d49181b255'
  fn: token()(address)
  is: '0x961d4921e1718e633bac8ded88c4a1cae44b785a'
  says: voting weight comes from the token at 0x961d...785a
  for:
  - action
  - what
- id: token-symbol
  call: '0x961d4921e1718e633bac8ded88c4a1cae44b785a'
  fn: symbol()(string)
  is: stFLIP
  says: the voting token is stFLIP
  for:
  - action
  - what
- id: last-snapshot
  call: '0xbcb25d7582d0738a77508096b05488d49181b255'
  fn: lastSnapshotTime()(uint256)
  is: '1761798491'
  says: the latest proposal's vote snapshot is 1761798491, 2025-10-30
  for:
  - what
- id: last-snapshot-set
  source: '0xbcb25d7582d0738a77508096b05488d49181b255'
  file: lib/frax-governance/src/FraxGovernorOmega.sol
  line: 618
  has: lastSnapshotTime = snapshot;
  says: _propose records each new proposal's snapshot time
  for:
  - what
- id: allowlist
  call: '0xbcb25d7582d0738a77508096b05488d49181b255'
  fn: $safeAllowlist(address)(uint256)
  args:
  - '0xfbaa992a9e04e6a4fd1ba52d49c9c12baa0da3c6'
  is: '1'
  says: the Safe 0xfbaa...a3c6 may open proposals with addTransaction
  for:
  - notes
- id: safe-owner
  call: '0xfbaa992a9e04e6a4fd1ba52d49c9c12baa0da3c6'
  fn: isOwner(address)(bool)
  args:
  - '0xbcb25d7582d0738a77508096b05488d49181b255'
  is: 'true'
  says: this governor is an owner of the allowlisted Safe at the block
  for:
  - notes
- id: safe-threshold
  call: '0xfbaa992a9e04e6a4fd1ba52d49c9c12baa0da3c6'
  fn: getThreshold()(uint256)
  is: '3'
  says: the allowlisted Safe needs 3 signatures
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
- who: r-bcb25d75, the row's refuter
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
  claims: "0b43c684faf6c255a5bc927b0d00633cb6ff972be9126e6ecb6da36846101e17"
related: []
---

## What happens

This governor counts stFLIP voting power cast by a direct call or by an ECDSA signature anyone submits; its latest proposal opened for votes on 2025-10-30. A voter whose account takes real code loses the signed vote and keeps the direct one; an EIP-7702 delegation keeps working.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xbcb25d7582d0738a77508096b05488d49181b255#code) takes the voter from ECDSA.recover; castVote takes the caller.

## Reviewer notes

### Mechanism

FraxGovernorOmega is a fork of OpenZeppelin Governor with fractional counting, deployed here with token() and VE_FXS() both set to the stFLIP token 0x961d...785a (symbol stFLIP). Proposals are created only by addTransaction from an allowlisted Safe whose owners signed the Safe transaction; the Safe 0xfbaa...a3c6 (Safe 1.3.0, threshold 3) is allowlisted, has this governor as an owner, and is also its TIMELOCK_CONTROLLER. castVoteBySig (Governor.sol lines 386-388) and castVoteWithReasonAndParamsBySig (GovernorCountingFractional.sol lines 252-323, reached through FraxGovernorBase) take the voter from OpenZeppelin ECDSA.recover, which calls ecrecover only (ECDSA.sol line 139); there is no ERC-1271 path. castVote, castVoteWithReason and castVoteWithReasonAndParams (Governor.sol lines 362-381) take msg.sender and reach the same _castVote. Guards on the signed path: params of 0 or 64 bytes, the fractional nonce, and _castVote's require that the proposal is Active; none depends on the signer's code. Under EIP-8151 a voter whose account has real code recovers nothing, so only the signed path is lost. lastSnapshotTime, set in _propose (line 618), is 1761798491 (2025-10-30), so no proposal has opened since; the allowlisted Safe can still open new ones.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for voters with code: the vote functions use ECDSA.recover only (ECDSA.sol line 139) and the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: a path closed for good: the Safe 0xfbaa...a3c6 is on the safe allowlist and has this governor among its owners at the block, so addTransaction can still open proposals.
- Ruled out: a signature another party already holds and acted on: a vote signature is used once by whoever submits it and the voter can cast the same vote directly, so this is a notice, not a rated finding.
- Ruled out: the Safe owners' signatures checked in addTransaction: the Safe's checkNSignatures does that, not this contract's recovery; that is the Safe's own row, not this one.
- Ruled out: whose: the address holds 0 ETH and 0 priced tokens, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
