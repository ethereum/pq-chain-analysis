---
id: nft-7f96f68f-fixed-signer
format: 2
title: SOLOS NFT URI claims stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the stored signer's account takes real code; no function replaces the key and the
  submitter cannot vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  name: NFT
  code: verified
  code_url: https://etherscan.io/address/0x7f96f68fa766d4e9b037417fe4967511152b9272#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa70632ca8173fe5db9fa8e5e7b9e691778fe4d45'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new contract with a replaceable signer, before the
  signer migrates.
evidence_level: source
checks:
- id: init-once
  source: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  file: contracts/NFT.sol
  lines:
  - 54
  - 58
  has: 'require(!isInitialized, "Error: contract is already initialized");'
  says: initialize runs at most once
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-mod
  source: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  file: contracts/NFT.sol
  lines:
  - 65
  - 71
  has: ) public onlyOwner onlyInitializeOnce {
  says: initialize is owner-only and one-time
  for:
  - action
  - evidence-2
  - what
- id: init-set
  source: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  file: contracts/NFT.sol
  line: 78
  has: uriSigner = _uriSigner;
  says: initialize writes uriSigner from its argument
  for:
  - action
  - evidence-2
  - what
- id: state-init
  call: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  fn: isInitialized()(bool)
  is: true
  says: initialization has already run at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  fn: uriSigner()(address)
  is: '0xA70632CA8173FE5db9fa8E5e7b9E691778fe4D45'
  says: the stored signer key is 0xA706…4D45
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xa70632ca8173fe5db9fa8e5e7b9e691778fe4d45'
  is: empty
  says: the signer account is an EOA with no code at the block
  for:
  - action
  - evidence-2
- id: signer-nonce
  nonce: '0xa70632ca8173fe5db9fa8e5e7b9e691778fe4d45'
  min: 1
  says: the signer account has sent transactions
  for:
  - notes
- id: owner
  call: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  fn: owner()(address)
  is: '0xA70632CA8173FE5db9fa8E5e7b9E691778fe4D45'
  says: the owner is the same 0xA706…4D45 account
  for:
  - evidence-2
- id: no-setter
  selector: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  fn: setUriSigner(address)
  absent: true
  says: the contract has no setUriSigner function
  for:
  - action
  - evidence-2
  - what
- id: create-sel
  selector: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  fn: createPermanentURI(bytes,string,uint16)
  says: the deployed code has createPermanentURI
  for:
  - evidence-1
- id: entry
  source: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  file: contracts/NFT.sol
  lines:
  - 157
  - 161
  has: ) public nonReentrant {
  says: createPermanentURI is a public function
  for:
  - evidence-1
  - what
- id: delay
  source: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  file: contracts/NFT.sol
  lines:
  - 175
  - 181
  has: block.timestamp > minterLog[tokenId].timestamp + 3 days,
  says: a caller other than the minter waits three days after minting
  for:
  - notes
- id: check
  source: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  file: contracts/NFT.sol
  line: 184
  has: 'require(_isValidData(tokenId, arweaveHash, signature), "Error: signature did not match");'
  says: createPermanentURI reverts when the signature check fails
  for:
  - what
- id: set-uri
  source: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  file: contracts/NFT.sol
  line: 187
  has: permanentURIArweave[tokenId] = arweaveHash;
  says: a passing call stores the permanent URI
  for:
  - evidence-1
  - what
- id: reward
  source: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  file: contracts/NFT.sol
  line: 190
  has: solos.transfer(msg.sender, baseSolosPerUri);
  says: a passing call pays the caller 40 SOLOS
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  file: contracts/NFT.sol
  lines:
  - 222
  - 228
  has: return ecrecover(message, v, r, s);
  says: recoverSigner calls the ecrecover precompile directly
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  file: contracts/NFT.sol
  line: 219
  has: return (recoverSigner(message, sig) == uriSigner);
  says: the recovered address must equal the stored uriSigner
  for:
  - evidence-1
  - justification
  - what
- id: base-solos
  call: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  fn: baseSolosPerUri()(uint256)
  is: '40000000000000000000'
  says: the reward is 40 SOLOS in base units
  for:
  - evidence-1
  - evidence-3
  - what
- id: solos-addr
  call: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  fn: solos()(address)
  is: '0x8872332b988152D485028dDB68E7Da98962958cd'
  says: the reward token is SoloS at 0x8872…58cd
  for:
  - evidence-3
- id: solos-symbol
  call: '0x8872332b988152d485028ddb68e7da98962958cd'
  fn: symbol()(string)
  is: SoloS
  says: the reward token's symbol is SoloS
  for:
  - evidence-3
- id: solos-balance
  call: '0x8872332b988152d485028ddb68e7da98962958cd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  is: '999841400000000000000000000'
  says: the contract's SoloS balance is 999,841,400 tokens
  for:
  - evidence-3
- id: no-1271
  selector: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 check of the signer's account
  for:
  - justification
  - what
- id: supply
  call: '0x7f96f68fa766d4e9b037417fe4967511152b9272'
  fn: totalSupply()(uint256)
  is: '2747'
  says: 2,747 tokens have been minted at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7f96f68f, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-195, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SOLOS NFT''s createPermanentURI pays the caller 40 SOLOS and sets the URI on a signature that recovers
    to uriSigner, set only in initialize (already run) with no setter or upgrade; the contract holds 999,841,400
    SOLOS. PQ-17 INFORMATIONAL liveness notice, unfixed third-party: the caller sends the claim and cannot make
    the signer vouch; the signer loses nothing. Refuter agreed; no corrections.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: createPermanentURI pays the caller 40 SOLOS and sets the URI on an ECDSA signature recovering to uriSigner, set only in initialize (already run) with no setter or upgrade; the contract holds 999,841,400 SOLOS; the caller sends and cannot make the signer vouch; unfixed third-party."
  claims: "709d45202452510421b3dac9c2566e7b96b6ea88b06fcaf71b3dee3c3e4841fc"
related: []
---

## What happens

createPermanentURI sets a token's permanent URI and pays 40 SOLOS to the caller for a signature from uriSigner. If the signer's account takes real code, recovery returns nothing and the caller cannot set the URI or claim the reward. Nothing replaces the key; the caller cannot make the signer vouch.

## Evidence

- [createPermanentURI](https://etherscan.io/address/0x7f96f68fa766d4e9b037417fe4967511152b9272#code) pays the caller 40 SOLOS and sets the URI on a signature that recovers to uriSigner.
- [uriSigner](https://etherscan.io/address/0xA70632CA8173FE5db9fa8E5e7b9E691778fe4D45) is 0xA706…4D45, set only in initialize, which has run; nothing replaces it. An EIP-7702 delegation still recovers.
- [SoloS](https://etherscan.io/address/0x8872332b988152D485028dDB68E7Da98962958cd) balance of this contract is 999,841,400 SOLOS, covering the 40 SOLOS reward.

## Reviewer notes

### Mechanism

createPermanentURI (contracts/NFT.sol, lines 157-194) is public. It requires the token's permanent URI to be empty, allows the minter to submit at once and another caller after three days, then requires _isValidData(tokenId, arweaveHash, signature). _isValidData (lines 212-220) hashes tokenId and arweaveHash with keccak256 and checks recoverSigner(message, sig) == uriSigner. recoverSigner (lines 222-228) splits the 65-byte signature and calls ecrecover directly; the contract has no ERC-1271 call. On success it stores permanentURIArweave[tokenId] and transfers baseSolosPerUri (40 SOLOS) to msg.sender. uriSigner is written only at line 78 in initialize, which is onlyOwner and onlyInitializeOnce (lines 54-58, 65-71); isInitialized() is true at the block, so initialize cannot run again, and no other function or upgrade writes uriSigner. Under EIP-8151 ecrecover returns no address when the recovered account has real code, so the comparison fails, createPermanentURI reverts and the submitter cannot set the URI or receive the 40 SOLOS. The signer key loses nothing; the submitter, who is not the signer, cannot make the signer's account vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for the signer: the code has no isValidSignature selector and _isValidData only compares ecrecover's answer with uriSigner.
- Ruled out: a setter or upgrade that replaces uriSigner: uriSigner is assigned only at line 78, initialize has already run (isInitialized() true), the contract has no setUriSigner selector, no DELEGATECALL and is not a proxy.
- Ruled out: a second signed path: ecrecover appears only in recoverSigner (line 227), called only by _isValidData (line 219), called only by createPermanentURI (line 184).
- Ruled out: an address not in use: totalSupply() is 2,747 and the contract holds 999,841,400 SOLOS at the block.
- Ruled out: the signer losing: the caller receives the 40 SOLOS and sets the URI; the signer is a separate stored address (it is also the owner, 0xA706…4D45, an EOA with no code and nonce 39 at the block).
- Ruled out: an EIP-7702 delegation at the signer: it still recovers; only real code makes ecrecover return no address.
- Ruled out: warming the signer: warming is the gas amendment, not the vouch; this check fails because ecrecover returns no address, not on gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
