---
id: chainsairdropv2-1d5b6322-rotate-signer-before-migrating
format: 2
title: Airdrop claims stop if its signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signing key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d5b632296cf97f42fe7c552f08929c61c379978'
  name: ChainsAirdropV2
  code: verified
  code_url: https://etherscan.io/address/0x1d5b632296cf97f42fe7c552f08929c61c379978#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6da00dfd044f3b24c7654ba78e1b376e68f745a5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new key with setSystemAddress before moving the claim-signing account to real code, and sign claims
  with it.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1d5b632296cf97f42fe7c552f08929c61c379978'
  file: contracts/ChainsDropV2.sol
  line: 168
  has: return signedHash.recover(signature) == systemAddress;
  says: the ECDSA-recovered signer must equal the stored systemAddress
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x1d5b632296cf97f42fe7c552f08929c61c379978'
  file: contracts/ChainsDropV2.sol
  line: 73
  has: require(isValidSignature(keccak256(abi.encodePacked(msg.sender, _ownerCount)), _signature), "Invalid signature");
  says: a claim through mint requires the system key's signature over the caller and its holding count
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1d5b632296cf97f42fe7c552f08929c61c379978'
  file: contracts/ChainsDropV2.sol
  lines:
  - 174
  - 176
  has: function setSystemAddress(address _systemAddress) external onlyOwner {
  says: the owner can replace the system key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: keycomment
  source: '0x1d5b632296cf97f42fe7c552f08929c61c379978'
  file: contracts/ChainsDropV2.sol
  line: 173
  has: Sets the system address that corresponds to the private key being used in the API.
  says: the system key is the team's own API signing key
  for:
  - action
- id: owner
  call: '0x1d5b632296cf97f42fe7c552f08929c61c379978'
  fn: owner()(address)
  is: '0x6da00dfd044f3b24c7654ba78e1b376e68f745a5'
  says: the owner that can replace the key
  for:
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x6da00dfd044f3b24c7654ba78e1b376e68f745a5'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x6da00dfd044f3b24c7654ba78e1b376e68f745a5'
  is: 159
  says: the owner has sent transactions, so its key is live
  for:
  - justification
- id: signer
  call: '0x1d5b632296cf97f42fe7c552f08929c61c379978'
  fn: systemAddress()(address)
  is: '0x7b3fa375554ffda2c78c21ebdd22c43804ea1515'
  says: the stored system key is set
  for:
  - what
- id: signercode
  code: '0x7b3fa375554ffda2c78c21ebdd22c43804ea1515'
  is: empty
  says: the system key's account has no code at the block, so it still signs here
  for:
  - what
- id: enabled
  call: '0x1d5b632296cf97f42fe7c552f08929c61c379978'
  fn: mintEnabled()(bool)
  is: true
  says: claiming is enabled at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1d5b6322, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ChainsAirdropV2: mint claims need an ECDSA signature from the stored systemAddress, with no ERC-1271
    path, and minting is on at the block; the owner (a live account without code) replaces the key with setSystemAddress.
    PQ-17 migration notice, re-rated LOW to INFORMATIONAL. The refuter agreed on every part; no corrections.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires the ECDSA signer to equal systemAddress with no ERC-1271 branch (ChainsDropV2.sol:73,168); the live codeless owner can rotate it via setSystemAddress (174), and mintEnabled is true."
  claims: "b84dd8f2eb68a5bb3d5b092abe5bd985f572f07152b7c2a2236951847de1f031"
related: []
---

## What happens

This airdrop lets holders claim their tier of tokens with a signature from one stored system key, checked with ECDSA. Claiming is enabled at this block. If that key's account moves to real code, claims fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x1d5b632296cf97f42fe7c552f08929c61c379978#code) requires the ECDSA signer of each claim to equal the stored systemAddress.
- The [owner](https://etherscan.io/address/0x6da00dfd044f3b24c7654ba78e1b376e68f745a5), an account without code, can replace the key with setSystemAddress.

## Reviewer notes

### Mechanism

mint (ChainsDropV2.sol line 67) requires mintEnabled, marks the caller as minted, then requires isValidSignature over keccak256(msg.sender, _ownerCount) (line 73). isValidSignature (lines 165-169) requires systemAddress to be set, wraps the hash as an Ethereum signed message and compares the ECDSA-recovered address with systemAddress; there is no ERC-1271 branch. On success the caller gets the ERC-1155 tiers matching _ownerCount. setSystemAddress (line 174, onlyOwner) replaces the key; the comment at line 173 says the key is the one used by the team's API. At block 26,438,999 mintEnabled is true, systemAddress is 0x7b3fa375554ffda2c78c21ebdd22c43804ea1515 (no code, nonce 0: it signs off chain only), and the owner is 0x6da00dfd044f3b24c7654ba78e1b376e68f745a5, an account without code with nonce 159, so it is live and can rotate the key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isValidSignature (lines 165-169) has none.
- Ruled out: a direct path for the same claim: PublicFree (lines 104-113) mints only the public free token 11 and PublicMint (lines 95-102) sells token 12; neither gives the holder tiers that mint gives.
- Ruled out: a closed path: mintEnabled is true at the block, and systemAddress is set to an account without code.
- Ruled out: a rated issue: the recovery is the OpenZeppelin ECDSA library, which calls the precompile with all remaining gas; a claim voucher is checked in the same call that uses it and the claimant has given nothing for it, so it is not a signature rechecked later.
- Ruled out: copies: no other address runs this code in the copies table.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
