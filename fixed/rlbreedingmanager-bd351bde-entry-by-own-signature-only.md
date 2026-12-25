---
id: rlbreedingmanager-bd351bde-entry-by-own-signature-only
format: 2
title: Renters whose accounts take real code cannot list leaders for breeding
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a renter with real code; the other owner sends and loses the breeding, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd351bde09e79d82bf127cc55426fe641199608a'
  name: RLBreedingManager
  code: verified
  code_url: https://etherscan.io/address/0xbd351bde09e79d82bf127cc55426fe641199608a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x20601758550ea4391cda5a8e2c47b462f3f31c30'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell listing signers to finish breeding listings here before moving their accounts to real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: listing
  source: '0xbd351bde09e79d82bf127cc55426fe641199608a'
  file: home/paras/roaring-leaders/contracts/RLBreedingManager.sol
  lines:
  - 104
  - 117
  has: 'require(renter == hashListing(acceptorIsMaleOwner ? femaleTokenId : maleTokenId, rentalFee, expiry).toEthSignedMessageHash().recover(listingSignature),
    "Invalid listing signature");'
  says: breedUsingMarketplace recovers the listing signer and requires it to equal the renter argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xbd351bde09e79d82bf127cc55426fe641199608a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 79
  - 80
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls ecrecover and rejects an empty answer
  for:
  - action
  - evidence-1
  - evidence-3
  - what
- id: revert
  source: '0xbd351bde09e79d82bf127cc55426fe641199608a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 80
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: recover reverts with invalid signature when the recovery returns no address
  for:
  - action
  - evidence-3
  - what
- id: onlycubs
  source: '0xbd351bde09e79d82bf127cc55426fe641199608a'
  file: home/paras/roaring-leaders/contracts/RLBreedingManager.sol
  lines:
  - 68
  - 71
  has: require(cubsContractAddress == msg.sender, "Caller is not the cubs contract");
  says: only the Cubs contract may call the breeding functions
  for:
  - evidence-2
  - justification
  - what
- id: cubs-call
  source: '0xbd351bde09e79d82bf127cc55426fe641199608a'
  file: home/paras/roaring-leaders/contracts/RLBreedingManager.sol
  line: 104
  has: public onlyCubs {
  says: breedUsingMarketplace carries the onlyCubs modifier
  for:
  - evidence-2
  - what
- id: cooldown-signer
  source: '0xbd351bde09e79d82bf127cc55426fe641199608a'
  file: home/paras/roaring-leaders/contracts/RLBreedingManager.sol
  line: 124
  has: require(_signerAddress == hashCooldowns(maleTokenId, femaleTokenId, hasSignature).toEthSignedMessageHash().recover(signature),
    "Invalid cooldown signature");
  says: cooldowns are checked against the stored signer, a separate path
  for:
  - notes
- id: setaddresses
  source: '0xbd351bde09e79d82bf127cc55426fe641199608a'
  file: home/paras/roaring-leaders/contracts/RLBreedingManager.sol
  lines:
  - 46
  - 50
  has: _signerAddress = newSignerAddress;
  says: the owner replaces the cooldown signer and the Cubs contract address with setAddresses
  for:
  - notes
- id: no1271
  selector: '0xbd351bde09e79d82bf127cc55426fe641199608a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
- id: no1271-legacy
  selector: '0xbd351bde09e79d82bf127cc55426fe641199608a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - evidence-1
- id: code
  code: '0xbd351bde09e79d82bf127cc55426fe641199608a'
  is: contract
  bytes: 9341
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 6,584 recoveries on this code, the last at block 16,356,841
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bd351bde, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RLBreedingManager 0xbd351bde: breedUsingMarketplace (RLBreedingManager.sol 104-118) is onlyCubs (68-71)
    and requires renter == hashListing(tokenId, rentalFee, expiry).toEthSignedMessageHash().recover(listingSignature)
    (117); ECDSA calls ecrecover (79) and rejects an empty answer (80); no ERC-1271 selector. PQ-21 entry-by-own-signature-only,
    migration notice, INFORMATIONAL, liveness: the listing signer (renter) loses the breeding listing; the Cubs
    contract sends the call and the renter''s account is never called before line 117, so the renter cannot vouch;
    unfixed: no-vouch (lead ruling #4197). The cooldown signer is a stored key the owner replaces with setAddresses
    (46-50), a separate PQ-17 path. Refuter r-bd351bde agreed; draft written by the reader session (subagent quota
    unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims are backed by the source checks at the block; the contract holds no funds and the only signed path is the one the card describes, sent by another party, so the signer cannot vouch under the amended EIP-8151."
  claims: "5a026304e13a103fb18a7dbfa46f78243f2313b765f65ccabd6a01b02f5b8362"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the other owner sends the call and loses the breeding when the renter's signature fails, so it calls the renter's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The other owner sends the call and loses the breeding if the renter's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "b36320d5f8c531fe03e3999def3e194e2bd1fddee1598c68f360a93715b5215a"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: listing and onlycubs show the breeding owner sends through Cubs and loses the breeding when the renter's signature fails: covered"
  claims: "b36320d5f8c531fe03e3999def3e194e2bd1fddee1598c68f360a93715b5215a"
related: []
---

## What happens

RLBreedingManager breeds leaders from a listing the renter signed with ECDSA; the owner who breeds calls it through the Cubs contract. The other owner sends the call and loses the breeding if that signature fails, so it can call the renter's wallet first, which vouches.

## Evidence

- [RLBreedingManager.sol](https://etherscan.io/address/0xbd351bde09e79d82bf127cc55426fe641199608a#code) recovers the listing signer with ECDSA and requires it to equal the renter argument, with no ERC-1271 path.
- [RLBreedingManager.sol](https://etherscan.io/address/0xbd351bde09e79d82bf127cc55426fe641199608a#code) lets only the Cubs contract call breedUsingMarketplace, so the renter is not the caller.
- [ECDSA.sol](https://etherscan.io/address/0xbd351bde09e79d82bf127cc55426fe641199608a#code) rejects an empty recovery, so a renter with real code can list only if its wallet vouched first.

## Reviewer notes

### Mechanism

breedUsingMarketplace (RLBreedingManager.sol 104-118) is onlyCubs (68-71: msg.sender must be cubsContractAddress); it checks ownership, verifies cooldowns in _verifyCooldowns (120-128) against the owner-rotatable _signerAddress (37, 46-50, 124), and requires renter == hashListing(tokenId, rentalFee, expiry).toEthSignedMessageHash().recover(listingSignature) (117). The ECDSA library calls ecrecover (79) and reverts on an empty answer (80). No ERC-1271 selector is in the runtime code. The other owner sends the call and loses the breeding when the renter's signature fails, so it can call the renter's wallet first, whose code vouches. The contract holds 0 ETH. The census records 6,584 recoveries on this code, the last at block 16,356,841.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: the runtime code has neither isValidSignature selector and the listing check recovers with ECDSA only.
- Ruled out: a direct call that lists a leader for breeding: breedUsingMarketplace is onlyCubs, and breedOwnLeaders is onlyCubs too and takes no listing.
- Ruled out: the signer is called first: breedUsingMarketplace checks the counters, the staking ownership and the cooldowns, and never calls the renter before line 117.
- Ruled out: the cooldown signer path: _signerAddress is a stored key set in the constructor and replaceable by the owner with setAddresses (46-50), a separate PQ-17 path.
- Ruled out: a fixed or tight gas amount: ECDSA.recover calls ecrecover with all remaining gas.
- Ruled out: a closed path: the contract is not a proxy and has no pause; the census records 6,584 recoveries, the last at block 16,356,841.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
