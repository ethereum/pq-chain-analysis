---
id: omnibotxpresaleclaim-38923219-fixed-signer
format: 2
title: OmniBotX presale claims stop if the owner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Presale buyers need the fixed owner''s signature to record a claim; they can''t make it vouch or replace it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38923219e9252b66325386bbf8900f4557b07675'
  name: OmniBotXPresaleClaim
  code: verified
  code_url: https://etherscan.io/address/0x38923219e9252b66325386bbf8900f4557b07675#code
  copies: 11
  family: a675ee3aa6c7c5354dce6d661b2e4625
  upgradeable: 'no'
  admin: '0x4e2abe3059bfd28a677e3cf976f1e3defc7dc107'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new claim contract with another signer before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x38923219e9252b66325386bbf8900f4557b07675'
  file: OmniBotXPresaleClaim.sol
  lines:
  - 30
  - 31
  has: require(signer == owner, "Invalid signature");
  says: claim recovers the signature with ecrecover and requires the owner
  for:
  - evidence-1
  - justification
  - what
- id: mark
  source: '0x38923219e9252b66325386bbf8900f4557b07675'
  file: OmniBotXPresaleClaim.sol
  line: 33
  has: hasClaimed[msg.sender] = true;
  says: a valid claim records the caller as claimed
  for:
  - what
- id: ctor
  source: '0x38923219e9252b66325386bbf8900f4557b07675'
  file: OmniBotXPresaleClaim.sol
  lines:
  - 20
  - 22
  has: owner = msg.sender;
  says: owner is set in the constructor; the source has no other write to it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x38923219e9252b66325386bbf8900f4557b07675'
  fn: owner()(address)
  is: '0x4e2abe3059bfd28a677e3cf976f1e3defc7dc107'
  says: the owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0x4e2abe3059bfd28a677e3cf976f1e3defc7dc107'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: active
  call: '0x38923219e9252b66325386bbf8900f4557b07675'
  fn: isClaimActive()(bool)
  is: 'true'
  says: claiming is open at the block
  for:
  - what
- id: who-sends
  source: '0x38923219e9252b66325386bbf8900f4557b07675'
  file: 'OmniBotXPresaleClaim.sol'
  line: 27
  has: 'keccak256(abi.encodePacked(msg.sender))'
  says: 'the signed message is the caller''s address, so the buyer sends the claim'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-38923219, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OmniBotXPresaleClaim (verified; the old card named DCOMStaking): every claim needs the owner''s
    ECDSA signature, and the owner is set only in the constructor; no owner function records a claim, no ERC-1271
    path. Re-rated from MEDIUM to INFORMATIONAL PQ-17; claiming open, owner plain and live, a claim pays nothing
    and the contract holds 0 ETH. The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (OmniBotXPresaleClaim.sol:24-34) requires ecrecover == owner; owner is written only in the constructor (line 21); the node shows claiming active and an owner with no code"
  claims: "1e1bb77ef4028da66b68bcacf8518f3251d9d9ea526397017accbed5d43d70b7"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim hashes msg.sender and requires the constructor-set owner; presale buyers lose the record and can't make the owner vouch"
  claims: "754ea6f08662d5ea6095dfd4dbed106c95455170a5d134f56d2bfe76015eade3"
related: []
---

## What happens

Each presale claim is recorded only with a signature from the contract's owner, which is set at deployment and never changes. If the owner's account takes real code, every new claim fails. Buyers send the claim and can't make the owner's account vouch. Claiming is open at this block.

## Evidence

- [claim](https://etherscan.io/address/0x38923219e9252b66325386bbf8900f4557b07675#code) recovers the signature and requires it to come from the owner, set only in the constructor.

## Reviewer notes

### Mechanism

claim(v,r,s) (lines 24-34) hashes msg.sender as an Ethereum signed message, recovers it with ecrecover (all gas, no fixed amount) and requires the result to equal owner, then sets hasClaimed[msg.sender]. owner is written only in the constructor (line 21); there is no transfer or setter. toggleClaim pauses or resumes; withdrawTokens/withdrawETH are owner-only direct calls. The claim moves no value itself: it only records the claim. The buyer sends claim and the contract never calls the owner, so the owner's code cannot run first and vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 or code-size path: claim has none (lines 24-34).
- Ruled out: a setter for owner: none in the source; owner is set only at line 21.
- Ruled out: a direct path for a user to be marked claimed without a signature: hasClaimed is written only in claim (line 33).
- Ruled out: a closed path: isClaimActive is true at the block and the owner is an account with no code and 25 sent transactions.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, all gas forwarded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party: presale buyers lose and cannot make the key vouch, and no direct call replaces it.
