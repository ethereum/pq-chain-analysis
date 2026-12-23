---
id: blue-29fa7d2a-fixed-signer
format: 2
title: BLUE token claims stop if the fixed owner key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code, and no function can replace that key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29fa7d2afedf11419206cea7e18bd0edb0b30e11'
  name: BLUE
  project: aori
  code: verified
  code_url: https://etherscan.io/address/0x29fa7d2afedf11419206cea7e18bd0edb0b30e11#code
  copies: 1
  upgradeable: 'no'
  admin: '0xccd5d0e31161e341d15c339244fd72faafc7cf31'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the owner key's account free of real code while users can still claim; only a new deployment changes
  the key.
evidence_level: source
checks:
- id: compare
  source: '0x29fa7d2afedf11419206cea7e18bd0edb0b30e11'
  file: contracts/BLUE.sol
  lines:
  - 60
  - 73
  has: owner == ecrecover(
  says: mint requires the recovered address to equal owner, else reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x29fa7d2afedf11419206cea7e18bd0edb0b30e11'
  file: contracts/BLUE.sol
  lines:
  - 52
  - 57
  has: msg.sender,
  says: the voucher names the caller, so the claiming user sends the call
  for:
  - what
- id: setonly
  source: '0x29fa7d2afedf11419206cea7e18bd0edb0b30e11'
  file: contracts/BLUE.sol
  lines:
  - 29
  - 31
  has: owner = msg.sender;
  says: owner is set in the constructor, the only write to it in the source
  for:
  - action
  - evidence-1
  - justification
  - what
- id: once
  source: '0x29fa7d2afedf11419206cea7e18bd0edb0b30e11'
  file: contracts/BLUE.sol
  line: 49
  has: require(alreadyClaimed[msg.sender] != true, "Already claimed");
  says: each address claims once
  for:
  - what
- id: mint
  source: '0x29fa7d2afedf11419206cea7e18bd0edb0b30e11'
  file: contracts/BLUE.sol
  line: 77
  has: _mint(msg.sender, 1000 ether);
  says: a passing voucher mints 1,000 tokens to the user who sends it
  for:
  - what
  - whose
- id: owner
  call: '0x29fa7d2afedf11419206cea7e18bd0edb0b30e11'
  fn: owner()(address)
  is: '0xccd5d0e31161e341d15c339244fd72faafc7cf31'
  says: the trusted key at the block
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0xccd5d0e31161e341d15c339244fd72faafc7cf31'
  is: empty
  says: the owner's account has no code at the block, so its signatures recover
  for:
  - evidence-2
  - justification
- id: supply
  call: '0x29fa7d2afedf11419206cea7e18bd0edb0b30e11'
  fn: totalSupply()(uint256)
  is: '89000000000000000000000'
  says: 89,000 tokens exist at the block
  for:
  - what
- id: live
  call: '0x29fa7d2afedf11419206cea7e18bd0edb0b30e11'
  data: '0xbc231952000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x00000000000000000000000000000000000a11ce'
  reverts_with: Server signature does not correspond to sender hash
  says: 'a claim with a wrong signature reaches the signature check at the block: nothing closes the function before
    it'
  for:
  - what
- id: team
  source: '0x29fa7d2afedf11419206cea7e18bd0edb0b30e11'
  file: contracts/BLUE.sol
  lines:
  - 42
  - 45
  has: devs.aori.io
  says: the source gives Aori's developers as the contact for this contract
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-29fa7d2a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-191, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: BLUE: token claims need a voucher signed by the deployer''s key, which nothing replaces, and
    claimants submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). The path
    is open. Refuter agreed.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: BLUE: token claims need a voucher signed by the deployer's key, which nothing replaces, and claimants submit it. PQ-17 INFORMATIONAL, liveness, u"
  claims: "2e59b4c9c06e0f05c827c7f2bbefbb61a33a0e735ccd203d0f51f7453977adb5"
related: []
---

## What happens

BLUE gives 1,000 tokens to each user who submits a voucher signed by its owner, a key set at deployment that no function replaces. If the owner's account takes real code, new claims fail, and users cannot make that key vouch. An EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x29fa7d2afedf11419206cea7e18bd0edb0b30e11#code) requires ecrecover to return the owner, which only the constructor sets.
- The [owner](https://etherscan.io/address/0xccd5d0e31161e341d15c339244fd72faafc7cf31) is an account without code, so its vouchers are accepted today.

## Reviewer notes

### Mechanism

mint(Signature) (BLUE.sol, lines 37-78) refuses a caller that already claimed, hashes msg.sender with the string BLUE, recovers the signer of the eth-signed hash with ecrecover and requires it to equal owner. It then marks the caller as claimed and mints 1,000 tokens to it. owner is written only in the constructor (line 30): the source has no setter, no transfer of ownership and no upgrade path. The signed path is live at the block: mint has no pause, end date or cap, the owner is a nonzero account with no code, and a call with a wrong signature reaches the signature check. 89,000 tokens exist. Whether the team still hands out vouchers is not known. The claimant must be msg.sender, so the user sends the call and cannot make the owner's account vouch. The claim takes no payment. Tokens already claimed still transfer: transfer and approve check no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: mint has none (lines 37-78).
- Ruled out: a second way to mint without the owner's signature: mint holds the only call to _mint, and the constructor mints nothing.
- Ruled out: a setter or upgrade for the key: owner is assigned only at line 30, and the address is not a proxy.
- Ruled out: an unset key: owner() is nonzero, so an empty recovery reverts and never passes.
- Ruled out: a rated fault with nobody migrating: ecrecover gets all remaining gas, no fixed amount.
- Ruled out: a party that already gave something for a voucher: mint is not payable and takes nothing from the claimant.
- Ruled out: a separate issue, not covered here: the token's permit (inherited ERC20, lines 303-371) also accepts only ECDSA; the holder can call approve instead.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
