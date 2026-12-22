---
id: inscribe-fff10213-signed-shortcut-lost
format: 2
title: Inscribers whose accounts take real code lose signed NFT inscriptions
status: confirmed
severity: INFORMATIONAL
justification: Only an inscriber that moves its account to real code loses the signed path; the direct call stays
  open.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfff10213736c0e6bcc368e7c0e84d159fc3d32d2'
  name: Inscribe
  code: verified
  code_url: https://etherscan.io/address/0xfff10213736c0e6bcc368e7c0e84d159fc3d32d2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell inscribers with real code to call addInscriptionWithNoSig as the NFT owner or an approved address,
  then migrateURI.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfff10213736c0e6bcc368e7c0e84d159fc3d32d2'
  file: Users/jingsongdu/Documents/core/contracts/Inscribe.sol
  line: 300
  has: require(_recoverSigner(digest, sig) == inscriber, "Recovered address does not match inscriber");
  says: the signed add requires the recovered signer to equal the inscriber named in the call
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xfff10213736c0e6bcc368e7c0e84d159fc3d32d2'
  file: Users/jingsongdu/Documents/core/contracts/Inscribe.sol
  line: 478
  has: address signer = ECDSA.recover(_hash, _sig);
  says: the signer is recovered with ECDSA only, no ERC-1271
  for:
  - evidence-1
  - what
- id: sender
  source: '0xfff10213736c0e6bcc368e7c0e84d159fc3d32d2'
  file: Users/jingsongdu/Documents/core/contracts/Inscribe.sol
  line: 302
  has: require(_isApprovedOrOwner(msg.sender, nftAddress, tokenId), "NFT does not belong to msg sender");
  says: whoever submits the signed add must own the NFT or be approved
  for:
  - what
- id: direct
  source: '0xfff10213736c0e6bcc368e7c0e84d159fc3d32d2'
  file: Users/jingsongdu/Documents/core/contracts/Inscribe.sol
  lines:
  - 225
  - 233
  has: _addInscription(nftAddress, tokenId, msg.sender, contentHash, latestInscriptionId, locationHash);
  says: addInscriptionWithNoSig records the caller as inscriber without a signature, after checking it owns the
    NFT or is approved
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approved
  source: '0xfff10213736c0e6bcc368e7c0e84d159fc3d32d2'
  file: Users/jingsongdu/Documents/core/contracts/Inscribe.sol
  line: 378
  has: return (inscriber == owner || getApproved(nftAddress, tokenId) == inscriber || isApprovedForAll(owner, inscriber));
  says: the NFT owner, an address approved for the token, or an operator passes the ownership check
  for:
  - action
  - evidence-2
  - what
- id: migrate
  source: '0xfff10213736c0e6bcc368e7c0e84d159fc3d32d2'
  file: Users/jingsongdu/Documents/core/contracts/Inscribe.sol
  lines:
  - 362
  - 365
  has: _inscriptionURIs[inscriptionId] = inscriptionURI;
  says: migrateURI lets the NFT owner or an approved address set a custom URI on an inscription
  for:
  - action
- id: start
  source: '0xfff10213736c0e6bcc368e7c0e84d159fc3d32d2'
  file: Users/jingsongdu/Documents/core/contracts/Inscribe.sol
  line: 112
  has: latestInscriptionId = 1;
  says: inscription ids start at 1 and each add increments the counter
  for:
  - what
- id: counter
  storage: '0xfff10213736c0e6bcc368e7c0e84d159fc3d32d2'
  slot: '0x9'
  is: 3
  says: 'latestInscriptionId is 3 at the block: two inscriptions have been added'
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fff10213, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-189, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Inscribe: addInscriptionWithSig records an inscription only if the inscriber''s EIP-712 signature
    (chain id, per-location nonce) recovers by plain ecrecover, with no ERC-1271 path; addInscriptionWithNoSig records
    a direct caller who owns or is approved for the NFT as the inscriber. Moved from entry-by-own-signature-only
    to signed-shortcut-lost, PQ-19, INFORMATIONAL: an inscriber whose account takes real code loses only the signed
    way and keeps the direct call, so the signer can send the checking transaction itself and the amended text covers
    it; no unfixed (the census reading third-party does not hold). Two inscriptions exist at the block. Author and
    refuter agree; no corrections.'
- who: "reader-189"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addInscriptionWithSig recovers the inscriber by ecrecover with no 1271; addInscriptionWithNoSig records a direct caller; checks ok: PQ-19, covered"
  claims: "04ea557c25ef8d8d61df15012fb7fbef812a5ef2c16884103cf4805171b4c001"
related: []
---

## What happens

Inscribe adds an inscription to an NFT when its owner or an approved address sends the inscriber's ECDSA signature; two were added. An inscriber whose account takes real code can no longer sign; a 7702 delegation still can. It can still inscribe directly as the NFT owner or an approved address.

## Evidence

- [addInscriptionWithInscriptionUri](https://etherscan.io/address/0xfff10213736c0e6bcc368e7c0e84d159fc3d32d2#code) requires the recovered signer to equal the inscriber named in the call.
- [addInscriptionWithNoSig](https://etherscan.io/address/0xfff10213736c0e6bcc368e7c0e84d159fc3d32d2#code) records the caller as inscriber, with no signature, when it owns the NFT or is approved.

## Reviewer notes

### Mechanism

addInscriptionWithBaseUriId (lines 241-277) and addInscriptionWithInscriptionUri (lines 282-316) check the inscriber's nonce, rebuild an EIP-712 digest, require ECDSA.recover of the signature to equal the inscriber named in the call (lines 259, 300), and require msg.sender to own the NFT or be approved for it (lines 261, 302, 375-379). They then store the inscriber and location and emit InscriptionAdded. There is no ERC-1271 path. addInscriptionWithNoSig (lines 216-236) does the same with msg.sender as inscriber and no signature, when msg.sender owns the NFT or is approved; it needs an existing base URI, which anyone can add with addBaseURI (lines 31-35), and migrateURI (lines 352-366) lets the owner or an approved address then set a custom URI. The NFT owner can approve any address for a token here (approve, lines 178-187) or set an operator (setApprovalForAll). So an inscriber whose account takes real code keeps the same act by a direct call, with the same cooperation of the NFT owner that the signed path already needs. latestInscriptionId (slot 9) starts at 1 and is 3 at the block: two inscriptions were added. No owner, no proxy, no upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: entry-by-own-signature-only: a direct call (addInscriptionWithNoSig) records the caller as inscriber, so this is a signed shortcut beside a direct path, not entry by signature alone.
- Ruled out: signature checked later by another party: the signature is checked in the same call that uses it.
- Ruled out: fixed gas: ECDSA.recover calls ecrecover with all gas (OpenZeppelin ECDSA line 67).
- Ruled out: unfixed third-party: the inscriber is the one who loses, and its direct call needs no signature; the amended text's vouch also restores the signed path.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
