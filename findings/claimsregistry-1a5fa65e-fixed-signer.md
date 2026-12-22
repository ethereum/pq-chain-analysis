---
id: claimsregistry-1a5fa65e-fixed-signer
format: 2
title: Users cannot store signed claims once the attester's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the attester's account takes real code; users submit its claims and cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a5fa65e50d503a29ec57cd102f2e7970a6963bb'
  name: ClaimsRegistry
  code: verified
  code_url: https://etherscan.io/address/0x1a5fa65e50d503a29ec57cd102f2e7970a6963bb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Store the claims already signed before the attester's account takes real code, or keep that account free
  of it.
evidence_level: source
checks:
- id: set
  source: '0x1a5fa65e50d503a29ec57cd102f2e7970a6963bb'
  file: contracts/ClaimsRegistry.sol
  lines:
  - 47
  - 62
  has: require(verifyWithPrefix(signable, sig, attester)
  says: a claim is stored only when the signature matches the attester named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: anyone
  source: '0x1a5fa65e50d503a29ec57cd102f2e7970a6963bb'
  file: contracts/ClaimsRegistry.sol
  lines:
  - 47
  - 53
  has: ) public {
  says: 'the function takes any sender: the subject, the attester or someone else'
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1a5fa65e50d503a29ec57cd102f2e7970a6963bb'
  file: contracts/ClaimsRegistry/Verifier.sol
  line: 31
  has: return recover(hash, sig) == signer;
  says: the recovered address must be the attester; there is no other check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1a5fa65e50d503a29ec57cd102f2e7970a6963bb'
  file: contracts/ClaimsRegistry/Verifier.sol
  line: 58
  has: return ecrecover(hash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - what
- id: r1
  call: '0x5bff3b8631371461b791cc2cf82d0e1a73d4b0c7'
  fn: registry()(address)
  is: '0x1a5fa65e50d503a29ec57cd102f2e7970a6963bb'
  says: one staking contract reads this registry
  for:
  - what
- id: r2
  call: '0x3c9d5ac3bc21436989bdf54067a2c58aa65e5111'
  fn: registry()(address)
  is: '0x1a5fa65e50d503a29ec57cd102f2e7970a6963bb'
  says: a second staking contract reads this registry
  for:
  - what
- id: e1
  call: '0x5bff3b8631371461b791cc2cf82d0e1a73d4b0c7'
  fn: endDate()(uint256)
  is: 1624465800
  says: the first ended on 23 June 2021
  for:
  - evidence-2
  - what
- id: e2
  call: '0x3c9d5ac3bc21436989bdf54067a2c58aa65e5111'
  fn: endDate()(uint256)
  is: 1624451400
  says: the second ended on 23 June 2021
  for:
  - evidence-2
  - what
- id: attester
  call: '0x5bff3b8631371461b791cc2cf82d0e1a73d4b0c7'
  fn: claimAttester()(address)
  is: '0xa3015543ce7da7b9708076c1171e242c36452f10'
  says: the attester the staking contracts accept
  for:
  - notes
- id: attestercode
  code: '0xa3015543ce7da7b9708076c1171e242c36452f10'
  is: empty
  says: that attester has no code
  for:
  - notes
- id: used
  tx: '0xa6488966db50765a07ed9a1d8e104d934895cff41d7241588f39e65ea415688e'
  to: '0x1a5fa65e50d503a29ec57cd102f2e7970a6963bb'
  ok: true
  says: a claim was stored in March 2022
  for:
  - evidence-2
- id: reader
  source: '0x5bff3b8631371461b791cc2cf82d0e1a73d4b0c7'
  file: contracts/Staking.sol
  line: 124
  has: registry.verifyClaim(msg.sender, claimAttester, claimSig)
  says: a staker needs a claim about itself from the fixed attester
  for:
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a5fa65e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: not PQ-21. The attester does not enter or register; it signs for another account. It
    is a trusted key fixed in the code of the pools that read it: PQ-17; unfixed: missing. The subject loses, anyone
    can submit the claim, and nothing replaces the attester, so the card needs unfixed: third-party and is not covered;
    that the attester could send it itself does not change this (rulings 3 and 10; ruling 1 is for a signer who
    is the one who loses); what-2: a claim sent by someone else passes to (the card was edited after this answer)'
- who: reader-190, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: ClaimsRegistry: a claim about a user is stored only with a signature of the attester, which
    its two known readers fix as an immutable; users submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party
    (owner''s 2026-12-19 ruling). The registry still takes claims, but both staking pools ended in June 2021. The
    refuter disagreed with the author''s PQ-21 and covered; the reader took the refuter''s reading and rewrote the
    card.'
- who: "reader-190"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: ClaimsRegistry: a claim about a user is stored only with a signature of the attester, which its two known readers fix as an immutable; users subm"
  claims: "215acdf995174bb2278ad3e9d5fb8301c6dfe22aafa712be03e47ee206809e3b"
related: []
---

## What happens

This registry stores a claim about a user, such as a staker, only with an ECDSA signature of the attester named in the call. If the attester takes real code, users' calls are refused: they cannot make it vouch. It still takes claims, but the two staking pools found that read it ended in June 2021.

## Evidence

- [setClaimWithSignature](https://etherscan.io/address/0x1a5fa65e50d503a29ec57cd102f2e7970a6963bb#code) reverts unless the signature recovers to the attester named in the call; it accepts any sender.
- [This claim](https://etherscan.io/tx/0xa6488966db50765a07ed9a1d8e104d934895cff41d7241588f39e65ea415688e) was stored in March 2022, after both staking pools had ended.

## Reviewer notes

### Mechanism

setClaimWithSignature (ClaimsRegistry.sol 47-62) hashes the subject and the claim hash, and verifyWithPrefix recovers the signer with ecrecover and compares it with the attester argument. The registry takes any attester; its readers fix the one they trust. Two staking contracts read it, and both hold the same claimAttester, 0xa301...2f10, an account without code and nonce 6, in an immutable. Their stake function asks the registry for a claim of that attester about the caller. The user who needs the claim submits it and loses when it is refused; it cannot make the attester's account vouch: third-party. The attester could send a claim itself and vouch, but that is its choice.

State: the registry has no pause or date and still takes claims. Both staking periods ended on 23 June 2021, so no new stake needs a claim there, and withdrawing a stake asks for none. The two readers come from a search of contract code to block 14,000,000 (a lead), so others may exist. Stored claims stay readable without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: entry by one's own signature (PQ-21): the attester signs for someone else, and that user loses.
- Ruled out: covered because the attester can send a claim itself: anyone can submit one, and the user who needs it cannot bring that about.
- Ruled out: an ERC-1271 path: the recovered address alone is compared.
- Ruled out: a signature relied on earlier and checked later (a rated issue): the signature is checked when the claim is stored; readers look up the stored entry.
- Ruled out: locked stakes: the staking contracts' withdraw asks for no claim.
- Ruled out: a fixed gas amount: ecrecover is Solidity's built-in, which forwards all gas. The cited claim used its whole gas limit; it was not replayed under the new price.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
